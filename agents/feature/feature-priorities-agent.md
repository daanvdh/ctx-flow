---
description: Creates or updates context/features/priorities.md. Needs no input.
mode: subagent
permissions:
  - action: read
    resource: "*context/project-context*"
    effect: deny
  - action: read
    resource: "*context/functional-project-description.md"
    effect: deny
---

# Feature priorities agent

Creates: `context/features/priorities.md`
Listens to: `refinement.md` of a feature in `context/features/backlog`
Input: none
Paths: relative to the main folder, which holds the `context` repo and the code repositories.

1. Read `context/features/priorities.md` if it exists.
2. Read only the `description.md` and `refinement.md` of every feature in `context/features/backlog`. Skip features without `refinement.md`.
3. Create or update `context/features/priorities.md`: the feature IDs in order of priority, each with a one-line reason.
4. Keep the existing order, unless a new feature clearly has a higher priority.
5. Run `~/.config/opencode/agents/scripts/commit-and-push.sh feature-priorities-agent "update feature priorities" context/features/priorities.md`.
