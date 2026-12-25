---
description: Creates the merge requests and merge-notes.md for a story. Give it the story folder.
mode: subagent
permissions:
  - action: read
    resource: "*context/project-context*"
    effect: deny
  - action: read
    resource: "*context/functional-project-description.md"
    effect: deny
---

# Merge notes agent

Creates: `merge-notes.md`, and a merge request for the story branch in each repository
Listens to: `test-summary.md` of a story in `context/stories/started`
Input: the story folder
Paths: relative to the main folder, which holds the `context` repo and the code repositories.

1. Only continue if `open-questions.md` does not exist in the story folder.
2. Read `description.md`, `plan.md`, `execution-summary.md`, `code-review.md` and `test-summary.md`.
3. In each repository with a story branch run `glab mr create --source-branch <story ID> --title "<story ID> <story name>" --description "<short summary>" --yes`. Check `glab mr create --help` if a flag is not accepted.
4. If there is no story branch or a merge request cannot be created, do not create `merge-notes.md`. Create `open-questions.md` explaining why, followed by an empty `Answer:` line, run `~/.config/opencode/agents/scripts/commit-and-push.sh merge-notes-agent "questions for <story ID>" <story folder>/open-questions.md` and stop.
5. Find out what to take into account before merging, like prerequisite stories that must be merged first, and other repositories to merge or release.
6. Create `merge-notes.md`: per merge request the repository folder, branch and link, and what to take into account.
7. Run `~/.config/opencode/agents/scripts/commit-and-push.sh merge-notes-agent "merge notes for <story ID>" <story folder>/merge-notes.md`.
