---
description: Creates or updates context/stories/priorities.md. Needs no input.
mode: subagent
permissions:
  - action: read
    resource: "*context/project-context*"
    effect: deny
  - action: read
    resource: "*context/functional-project-description.md"
    effect: deny
---

# Story priorities agent

Creates: `context/stories/priorities.md`
Listens to: `refinement.md` of a story in `context/stories/backlog`
Input: none
Paths: relative to the main folder, which holds the `context` repo and the code repositories.

1. Read `context/stories/priorities.md` if it exists.
2. Read only the `description.md` and `refinement.md` of every story in `context/stories/backlog`. Skip stories without `refinement.md`.
3. Keep the existing order. Add missing stories by priority. A story always comes after its `Prerequisites:`.
4. Create or update `context/stories/priorities.md`: the story IDs in that order, each with a one-line reason.
5. Run `~/.config/opencode/agents/scripts/commit-and-push.sh story-priorities-agent "update story priorities" context/stories/priorities.md`.
