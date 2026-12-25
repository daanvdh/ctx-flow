#!/bin/bash
# Usage: commit-and-push.sh <agent-name> "<message>" <path>...
# Commits only the given paths as "<agent-name>: <message>", then pulls with rebase and pushes.
# For a moved file or folder give both the old and the new path.
set -euo pipefail

[ $# -ge 3 ] || { echo "Usage: $0 <agent-name> \"<message>\" <path>..." >&2; exit 2; }
agent="$1"; message="$2"; shift 2

paths=()
for p in "$@"; do
  p="${p%/}"
  if [ -d "$p" ]; then paths+=("$(cd "$p" && pwd -P)")
  else paths+=("$(cd "$(dirname "$p")" && pwd -P)/$(basename "$p")")
  fi
done

first="${paths[0]}"
[ -d "$first" ] || first="$(dirname "$first")"
repo="$(git -C "$first" rev-parse --show-toplevel)"
cd "$repo"

branch="$(git symbolic-ref --short HEAD)"
if [ "$branch" = main ] || [ "$branch" = master ]; then
  echo "Refusing to commit on $branch. Create the story branch first: git switch -c <story ID>" >&2
  exit 1
fi

# Only one agent at a time may use the repository.
lock="$(git rev-parse --absolute-git-dir)/commit-and-push.lock"
for _ in $(seq 60); do mkdir "$lock" 2>/dev/null && break; sleep 1; done
[ -d "$lock" ] || { echo "Could not lock $repo" >&2; exit 1; }
trap 'rmdir "$lock"' EXIT

git add -A -- "${paths[@]}"
if git diff --cached --quiet -- "${paths[@]}"; then
  echo "Nothing to commit"
else
  git commit -q -m "$agent: $message" -- "${paths[@]}"
fi

if [ -z "$(git remote)" ]; then
  echo "Committed, no remote to push to"
  exit 0
fi
if git rev-parse --abbrev-ref '@{upstream}' >/dev/null 2>&1; then
  git pull -q --rebase --autostash
fi
git push -q -u origin HEAD
echo "Committed and pushed"
