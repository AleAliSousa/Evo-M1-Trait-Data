#!/bin/bash
# Finds OneDrive conflict copies -- files OneDrive renamed to <name>-<device>.<ext> --
# and deletes the ones that are byte-for-byte identical to the original beside them,
# but only after you type y. Everything else is listed and kept: copies that differ,
# copies with no original next to them, and copies that cannot be read.
# Read onedrive_conflict_copies.md (beside this script) first.
#
#   bash _troubleshooting/remove_onedrive_conflict_copies.sh -<device>            this repository
#   bash _troubleshooting/remove_onedrive_conflict_copies.sh -<device> <folder>   any folder
#
# <device> is the name OneDrive adds; copy it from any one copy's name
# (README-ABC123.md -> -ABC123). The report is written to your Desktop, never
# into the repository. Answer anything but y and nothing is deleted.

if [ $# -lt 1 ] || [ $# -gt 2 ]; then
  sed -n '2,13p' "$0" | sed 's/^# \{0,1\}//'
  exit 2
fi
TAG="$1"
case "$TAG" in -*) ;; *) TAG="-$TAG" ;; esac
case "${TAG#-}" in
  *[!A-Za-z0-9._-]*) echo "The device name may contain only letters, digits, dot, dash and underscore: $TAG"; exit 2 ;;
esac
if [ "${#TAG}" -lt 5 ]; then
  echo "That device name is too short to be safe ($TAG); copy it in full from a copy's name."; exit 2
fi
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
ROOT="${2:-$(dirname "$SCRIPT_DIR")}"
ROOT="${ROOT%/}"
if [ -d "$ROOT" ]; then :; else echo "Folder not found: $ROOT"; exit 1; fi
command -v cmp >/dev/null 2>&1 || { echo "The cmp tool is missing; stopping without changes."; exit 1; }

OUTDIR="$HOME/Desktop"; [ -d "$OUTDIR" ] || OUTDIR="$HOME"
REPORT="$OUTDIR/conflict_copies${TAG}_$(date +%Y%m%d-%H%M%S).txt"

if [ "$(uname)" = Darwin ]; then
  fsize() { stat -f %z "$1" 2>/dev/null; }   # reads size without downloading
else
  fsize() { stat -c %s "$1" 2>/dev/null; }
fi

TAG_RE=$(printf '%s' "$TAG" | sed 's/[.]/[.]/g')
NAME_RE="^(.*)${TAG_RE}(-[0-9]+)?(.*)$"     # OneDrive may number repeats: name-<device>-1.ext
original_of() {                             # prints the original's full path for a copy
  local dir=${1%/*} name=${1##*/}
  if [[ $name =~ $NAME_RE ]]; then printf '%s/%s%s' "$dir" "${BASH_REMATCH[1]}" "${BASH_REMATCH[3]}"; fi
}

same=(); same_rel=(); n_total=0; n_diff=0; n_noorig=0; n_err=0
printf 'OneDrive conflict-copy check, %s\nFolder: %s\nDevice name: %s\n\n' "$(date)" "$ROOT" "$TAG" > "$REPORT"
echo "Scanning $ROOT for *$TAG* copies. This can take a few minutes..."

while IFS= read -r -d '' dup; do
  n_total=$((n_total + 1))
  rel=${dup#"$ROOT"/}
  orig=$(original_of "$dup")
  if [ -n "$orig" ] && [ "$orig" != "$dup" ] && [ -f "$orig" ]; then
    if [ "$(fsize "$dup")" = "$(fsize "$orig")" ]; then
      cmp -s "$dup" "$orig"; rc=$?           # 0 same, 1 different, 2 unreadable
    else
      rc=1
    fi
    case $rc in
      0) same+=("$dup"); same_rel+=("$rel"); line="IDENTICAL  $rel" ;;
      1) n_diff=$((n_diff + 1));  line="KEEP (differs from original)  $rel" ;;
      *) n_err=$((n_err + 1));    line="KEEP (could not be read)  $rel" ;;
    esac
  else
    n_noorig=$((n_noorig + 1));   line="KEEP (no original next to it)  $rel"
  fi
  echo "$line"; echo "$line" >> "$REPORT"
done < <(find "$ROOT" -type f -name "*$TAG*" -print0)

n_same=${#same[@]}
echo
echo "Found $n_total copies: $n_same identical to their original (can go),"
echo "$n_diff different, $n_noorig with no original, $n_err unreadable (all kept)."
if [ $((n_diff + n_noorig + n_err)) -gt 0 ]; then
  echo; echo "Kept for you to review:"; grep '^KEEP' "$REPORT"
fi
echo; echo "Report saved to: $REPORT"
if [ "$n_same" -eq 0 ]; then echo "Nothing to delete."; exit 0; fi

echo; echo "Identical copies per top folder:"
printf '%s\n' "${same_rel[@]}" | awk -F/ '{ print (NF > 1 ? $1 : "(top level)") }' | sort | uniq -c
echo
printf 'Delete the %s identical copies now? Type y to delete, anything else to stop: ' "$n_same"
read -r answer
if [ "$answer" = y ] || [ "$answer" = Y ]; then
  n_del=0; n_skip=0
  echo >> "$REPORT"
  for dup in "${same[@]}"; do
    orig=$(original_of "$dup"); rel=${dup#"$ROOT"/}
    if [ -n "$orig" ] && cmp -s "$dup" "$orig" && rm -f -- "$dup"; then   # re-check just before deleting
      n_del=$((n_del + 1)); echo "DELETED  $rel" >> "$REPORT"
    else
      n_skip=$((n_skip + 1)); echo "NOT DELETED (changed or failed)  $rel" | tee -a "$REPORT"
    fi
  done
  echo "Deleted $n_del identical copies; $n_skip skipped."
  echo "OneDrive removes them online too; they can be restored from the recycle bin for 93 days."
else
  echo "Nothing deleted."
fi
