---
description: Moves the next feature from context/features/priorities.md to started. Needs no input.
mode: subagent
permissions:
  - action: read
    resource: "*context/project-context*"
    effect: deny
  - action: read
    resource: "*context/functional-project-description.md"
    effect: deny
  - action: shell
    resource: "*mv *"
    effect: deny
---

# Feature start agent

Creates: no file, it moves a feature to `context/features/started`
Listens to: `context/features/priorities.md`
Input: none
Paths: relative to the main folder, which holds the `context` repo and the code repositories.

1. Read `context/features/priorities.md`. Stop if it lists no features.
2. Take the first feature that has a `stories.md` and no `open-questions.md`. Stop if there is none.
3. Remove its ID from `context/features/priorities.md`. Then move the folder, never with `mv`: run `~/.config/opencode/agents/scripts/move-and-commit.sh feature-start-agent "start <feature ID>" <old folder> context/features/started/<folder name> context/features/priorities.md`.
