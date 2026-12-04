#!/usr/bin/env python3
"""check_file_sizes.py -- files too big for GitHub (AGENTS.md, "File size and GitHub").

Reads and reports; changes nothing. For each repository given (default: the one that holds
this script) it lists the files Git tracks, and the untracked files `git add -A` would add,
that are over 100 MiB: GitHub refuses a push that carries one. Files over 50 MiB are listed
too, as allowed: Git pushes them with a warning. It also lists the <file>.OUTSIDE_REPO.txt
notes of files kept in the OneDrive large-file folder.

    python3 _checks/check_file_sizes.py                    # this repo
    python3 _checks/check_file_sizes.py <restricted repo>  # the restricted repo
    python3 _checks/check_file_sizes.py --history          # also large files already in a commit

A folder without Git information (no .git) is walked instead, so tracked and untracked files
cannot be told apart there. Exit status 1: at least one file over the limit would go to
GitHub, or (with --history) a commit already holds one. The report is only printed, so
nothing from the restricted repo is written into the public one.
"""
import argparse
import os
import subprocess
import sys

MiB = 1024 * 1024
NOTE = ".OUTSIDE_REPO.txt"


def git(repo, *args):
    return subprocess.run(["git", "-C", repo, *args], capture_output=True, check=True).stdout


def git_root(repo):
    try:
        out = git(repo, "rev-parse", "--show-toplevel").decode("utf-8", "replace").strip()
        return out or None
    except (OSError, subprocess.CalledProcessError):
        return None


def null_split(raw):
    return [p for p in raw.decode("utf-8", "replace").split("\0") if p]


def sized(base, rel_paths):
    out = []
    for rel in rel_paths:
        try:
            out.append((rel, os.path.getsize(os.path.join(base, rel))))
        except OSError:
            pass  # listed by Git but deleted from the working tree
    return out


def report(title, rows, limit, warn):
    """Print files over `warn`; return how many are over `limit`."""
    big = sorted([x for x in rows if x[1] > min(limit, warn)], key=lambda x: -x[1])
    over = [x for x in big if x[1] > limit]
    allowed = [x for x in big if x[1] <= limit]
    print(f"  {title}: {len(over)} over {limit / MiB:g} MiB; {len(allowed)} over {warn / MiB:g} MiB (allowed, Git warns)")
    for rel, n in over:
        print(f"    {n / MiB:9.1f} MiB  OVER THE LIMIT  {rel}")
    for rel, n in allowed:
        print(f"    {n / MiB:9.1f} MiB  allowed         {rel}")
    return len(over)


def history_blobs(root, threshold):
    revs = subprocess.Popen(["git", "-C", root, "rev-list", "--objects", "--all"], stdout=subprocess.PIPE)
    batch = subprocess.run(
        ["git", "-C", root, "cat-file", "--batch-check=%(objecttype) %(objectname) %(objectsize) %(rest)"],
        stdin=revs.stdout, capture_output=True, check=True)
    revs.stdout.close()
    revs.wait()
    found = {}
    for line in batch.stdout.decode("utf-8", "replace").splitlines():
        parts = line.split(" ", 3)
        if len(parts) >= 3 and parts[0] == "blob" and int(parts[2]) > threshold:
            found[(parts[3] if len(parts) > 3 else "(no path)", parts[1][:10])] = int(parts[2])
    return sorted(found.items(), key=lambda kv: -kv[1])


def main():
    ap = argparse.ArgumentParser(description="Files too big for GitHub (AGENTS.md, 'File size and GitHub').")
    ap.add_argument("repos", nargs="*", help="repository folders (default: the one holding this script)")
    ap.add_argument("--limit-mib", type=float, default=100.0,
                    help="largest file allowed in Git, in MiB (default 100: GitHub refuses a push with a larger file)")
    ap.add_argument("--warn-mib", type=float, default=50.0,
                    help="files over this many MiB are listed as allowed (default 50: Git warns above it)")
    ap.add_argument("--history", action="store_true", help="also list large files already in a commit")
    a = ap.parse_args()
    limit, warn = int(a.limit_mib * MiB), int(a.warn_mib * MiB)
    repos = a.repos or [os.path.dirname(os.path.dirname(os.path.abspath(__file__)))]
    failing = 0
    for repo in repos:
        repo = os.path.abspath(os.path.expanduser(repo))
        print(f"\n{repo}")
        if not os.path.isdir(repo):
            print("  not a folder")
            failing += 1
            continue
        root = git_root(repo)
        if root:
            tracked = sized(root, null_split(git(root, "ls-files", "-z")))
            others = sized(root, null_split(git(root, "ls-files", "-z", "--others", "--exclude-standard")))
            failing += report("tracked by Git", tracked, limit, warn)
            failing += report("not tracked, not ignored (git add -A would add them)", others, limit, warn)
            notes = [p for p, _ in tracked + others if p.endswith(NOTE)]
            if a.history:
                blobs = history_blobs(root, min(limit, warn))
                n_over = sum(1 for _, n in blobs if n > limit)
                print(f"  in a commit: {n_over} over {limit / MiB:g} MiB; {len(blobs) - n_over} over {warn / MiB:g} MiB")
                for (path, sha), n in blobs:
                    print(f"    {n / MiB:9.1f} MiB  {'OVER THE LIMIT' if n > limit else 'allowed       '}  {path}  (blob {sha})")
                failing += n_over
        else:
            print("  no Git information here: the folder is walked, so tracked and untracked files are not told apart")
            walked = []
            for d, dirs, files in os.walk(repo):
                dirs[:] = [x for x in dirs if x != ".git"]
                walked += [os.path.relpath(os.path.join(d, f), repo) for f in files]
            failing += report("files", sized(repo, walked), limit, warn)
            notes = [p for p in walked if p.endswith(NOTE)]
        print(f"  kept in the OneDrive large-file folder ({NOTE} notes): {len(notes)}")
        for p in sorted(notes):
            print(f"    {p[:-len(NOTE)]}")
    print(f"\nOver {a.limit_mib:g} MiB: slice the file, keep it whole in the OneDrive large-file folder, or split it "
          "into byte parts (AGENTS.md, 'File size and GitHub')." if failing else f"\nNothing over {a.limit_mib:g} MiB.")
    sys.exit(1 if failing else 0)


if __name__ == "__main__":
    main()
