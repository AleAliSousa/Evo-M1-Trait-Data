#!/usr/bin/env python3
"""check_file_sizes.py -- files too big for GitHub (AGENTS.md, "File size and GitHub").

Reads and reports; changes nothing. For each repository given (default: the one that holds
this script) it lists the files Git tracks, and the untracked files `git add -A` would add,
that are over 25 MiB, GitHub's limit for a file added in the browser and the house limit.
It also marks files over 50 MiB (Git warns) and over 100 MiB (GitHub refuses the push),
and lists the <file>.OUTSIDE_REPO.txt notes of files kept in the OneDrive large-file folder.

    python3 _checks/check_file_sizes.py                    # this repo
    python3 _checks/check_file_sizes.py <restricted repo>  # the restricted repo
    python3 _checks/check_file_sizes.py --history          # also large files already in a commit

A folder without Git information (no .git) is walked instead, so tracked and untracked files
cannot be told apart there. Exit status 1: at least one file over the limit would go to
GitHub (or, with --history, a commit already holds a file over 100 MiB). The report is only
printed, so nothing from the restricted repo is written into the public one.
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


def label(n):
    if n > 100 * MiB:
        return "GitHub refuses (over 100 MiB)"
    if n > 50 * MiB:
        return "Git warns (over 50 MiB)"
    if n > 25 * MiB:
        return "too big for the browser (over 25 MiB)"
    return "over the limit given"


def history_blobs(root, limit):
    revs = subprocess.Popen(["git", "-C", root, "rev-list", "--objects", "--all"], stdout=subprocess.PIPE)
    batch = subprocess.run(
        ["git", "-C", root, "cat-file", "--batch-check=%(objecttype) %(objectname) %(objectsize) %(rest)"],
        stdin=revs.stdout, capture_output=True, check=True)
    revs.stdout.close()
    revs.wait()
    found = {}
    for line in batch.stdout.decode("utf-8", "replace").splitlines():
        parts = line.split(" ", 3)
        if len(parts) >= 3 and parts[0] == "blob" and int(parts[2]) > limit:
            found[(parts[3] if len(parts) > 3 else "(no path)", parts[1][:10])] = int(parts[2])
    return sorted(found.items(), key=lambda kv: -kv[1])


def report(title, rows):
    print(f"  {title}: {len(rows)}")
    for rel, n in rows:
        print(f"    {n / MiB:9.1f} MiB  {label(n):40s} {rel}")


def main():
    ap = argparse.ArgumentParser(description="Files too big for GitHub (AGENTS.md, 'File size and GitHub').")
    ap.add_argument("repos", nargs="*", help="repository folders (default: the one holding this script)")
    ap.add_argument("--limit-mib", type=float, default=25.0, help="house limit in MiB (default 25)")
    ap.add_argument("--history", action="store_true", help="also list large files already in a commit")
    a = ap.parse_args()
    limit = int(a.limit_mib * MiB)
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
            big_t = sorted([x for x in tracked if x[1] > limit], key=lambda x: -x[1])
            big_o = sorted([x for x in others if x[1] > limit], key=lambda x: -x[1])
            report(f"tracked by Git and over {a.limit_mib:g} MiB", big_t)
            report(f"not tracked, not ignored (git add -A would add them) and over {a.limit_mib:g} MiB", big_o)
            failing += len(big_t) + len(big_o)
            notes = [p for p, _ in tracked + others if p.endswith(NOTE)]
            if a.history:
                blobs = history_blobs(root, limit)
                print(f"  in a commit and over {a.limit_mib:g} MiB: {len(blobs)}")
                for (path, sha), n in blobs:
                    print(f"    {n / MiB:9.1f} MiB  {label(n):40s} {path}  (blob {sha})")
                failing += sum(1 for _, n in blobs if n > 100 * MiB)
        else:
            print("  no Git information here: the folder is walked, so tracked and untracked files are not told apart")
            walked = []
            for d, dirs, files in os.walk(repo):
                dirs[:] = [x for x in dirs if x != ".git"]
                walked += [os.path.relpath(os.path.join(d, f), repo) for f in files]
            big = sorted([x for x in sized(repo, walked) if x[1] > limit], key=lambda x: -x[1])
            report(f"files over {a.limit_mib:g} MiB", big)
            failing += len(big)
            notes = [p for p in walked if p.endswith(NOTE)]
        print(f"  kept in the OneDrive large-file folder ({NOTE} notes): {len(notes)}")
        for p in sorted(notes):
            print(f"    {p[:-len(NOTE)]}")
    print("\nAbove the limit: slice the file, keep it whole in the OneDrive large-file folder, or split it into "
          "20 MiB parts (AGENTS.md, 'File size and GitHub')." if failing else "\nNothing over the limit.")
    sys.exit(1 if failing else 0)


if __name__ == "__main__":
    main()
