---
description: Checks if all refined backlog features and stories are in their priorities.md and starts the agent that adds missing ones. Needs no input.
mode: subagent
permissions:
  - action: "*"
    resource: "*"
    effect: deny
  - action: read
    resource: "*"
    effect: allow
  - action: glob
    resource: "*"
    effect: allow
  - action: grep
    resource: "*"
    effect: allow
  - action: subagent
    resource: "feature/feature-priorities-agent"
    effect: allow
  - action: subagent
    resource: "feature/story-priorities-agent"
    effect: allow
  - action: read
    resource: "*context/project-context*"
    effect: deny
  - action: read
    resource: "*context/functional-project-description.md"
    effect: deny
---

# Priorities check agent

Input: none
Paths: relative to the main folder, which holds the `context` repo and the code repositories.

Start only one agent at a time. As prompt give only the input it asks for, like the folder path, never your own instructions. It runs in the background: after starting it, end your reply. Continue only when its result arrives. Never sleep, poll, or ask the user. Never do the work of another agent yourself: if it cannot be started, report that.

1. If a feature in `context/features/backlog` with a `refinement.md` is missing in `context/features/priorities.md`, start `feature/feature-priorities-agent`.
2. If a story in `context/stories/backlog` with a `refinement.md` is missing in `context/stories/priorities.md`, start `feature/story-priorities-agent`.
3. Report what you started.
