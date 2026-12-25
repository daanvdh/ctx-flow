---
description: Checks if all backlog features and stories are in their priorities.md and starts the agent that adds missing ones. Needs no input.
mode: subagent
permissions:
  - action: edit
    resource: "*"
    effect: deny
  - action: subagent
    resource: "*"
    effect: deny
  - action: subagent
    resource: "feature/feature-priorities-agent"
    effect: allow
  - action: subagent
    resource: "feature/story-priorities-agent"
    effect: allow
---

# Priorities check agent

Input: none
Paths: relative to `mpr-context`, the code repositories are the other folders next to it.

1. Compare the features in `features/backlog` with `features/priorities.md`. If a feature is missing, start `feature/feature-priorities-agent`.
2. Compare the stories in `stories/backlog` with `stories/priorities.md`. If a story is missing, start `feature/story-priorities-agent`.
3. Report what you started.
