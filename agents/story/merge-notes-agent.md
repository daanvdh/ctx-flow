---
description: Creates the merge requests and merge-notes.md for a story. Give it the story folder.
mode: subagent
---

# Merge notes agent

Creates: `merge-notes.md`, and a merge request for the story branch in each repository
Listens to: `test-summary.md` of a story in `stories/started`
Input: the story folder
Paths: relative to `mpr-context`, the code repositories are the other folders next to it.

1. Only continue if `open-questions.md` does not exist in the story folder.
2. Read `description.md`, `plan.md`, `execution-summary.md`, `code-review.md` and `test-summary.md`.
3. Create a merge request for the story branch in each repository that has one. Go to the repository folder and run `glab mr create --source-branch <story ID> --title "<story ID> <story name>" --description "<short summary of description.md>" --yes`. Run `glab mr create --help` if a flag is not accepted.
4. Find out what should be taken into account before merging, for example other repositories that must be merged or released first.
5. Create `merge-notes.md` containing for each merge request the repository folder, the branch and the link, and what should be taken into account before merging, including any other repositories.
