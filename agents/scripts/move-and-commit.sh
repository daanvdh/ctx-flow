#!/bin/bash
# Usage: move-and-commit.sh <agent-name> "<message>" <old-folder> <new-folder> [<other-path>...]
# Moves a folder and commits and pushes the move, together with the other changed paths.
set -euo pipefail

[ $# -ge 4 ] || { echo "Usage: $0 <agent-name> \"<message>\" <old-folder> <new-folder> [<other-path>...]" >&2; exit 2; }
agent="$1"; message="$2"; old="${3%/}"; new="${4%/}"; shift 4

[ -d "$old" ] || { echo "Folder not found: $old" >&2; exit 1; }
[ ! -e "$new" ] || { echo "Already exists: $new" >&2; exit 1; }
case "$new" in
  *stories/done/*)
    [ -f "$old/merge-notes.md" ] || { echo "Refusing: a story without merge-notes.md is not done" >&2; exit 1; } ;;
  *features/done/*)
    done_dir="$(dirname "$(dirname "$(dirname "$new")")")/stories/done"
    for id in $(grep -oE 'GEN-[0-9]+' "$old/stories.md" | sort -u); do
      ls -d "$done_dir/${id}"_* >/dev/null 2>&1 || { echo "Refusing: story $id is not done" >&2; exit 1; }
    done ;;
esac
mkdir -p "$(dirname "$new")"
mv "$old" "$new"
exec "$(dirname "$0")/commit-and-push.sh" "$agent" "$message" "$old" "$new" "$@"
