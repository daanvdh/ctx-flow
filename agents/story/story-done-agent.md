---
description: Moves a story to stories/done when all its merge requests are merged. Give it the story folder.
mode: subagent
---

# Story done agent

Creates: no file, it moves the story folder to `stories/done`
Listens to: `merge-notes.md` of a story in `stories/started`
Input: the story folder
Paths: relative to `mpr-context`, the code repositories are the other folders next to it.

1. Read `merge-notes.md` and find the merge requests, each with a repository folder and a branch.
2. For each merge request, go to the repository folder and run `glab mr view <branch> --output json`. It is merged when `state` is `merged`.
3. If a merge request is not merged, stop.
4. Move the story folder to `stories/done`.
