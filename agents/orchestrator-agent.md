---
description: Checks the context repo for work and starts the check agents that pick it up. Needs no input.
mode: primary
permissions:
  - action: edit
    resource: "*"
    effect: deny
  - action: subagent
    resource: "*"
    effect: deny
  - action: subagent
    resource: "orchestrator/*"
    effect: allow
  - action: shell
    resource: "*"
    effect: deny
---

# Orchestrator agent

Input: none
Paths: relative to `mpr-context`, the code repositories are the other folders next to it. Give the check agents folder paths that start with `context/`.

Do the following tasks in sequence. Do not do the work of a task yourself, only start the check agent. Wait until all check agents of a task have reported before you start the next task.

1. For each folder in `features/backlog` and `features/started`, start `orchestrator/feature-files-check-agent` on that folder. These can run at the same time.
2. For each folder in `features/started`, start `orchestrator/feature-stories-check-agent` on that folder, one after the other, because the story IDs are numbered.
3. Start `orchestrator/priorities-check-agent`.
4. For each folder in `stories/backlog` and `stories/started`, start `orchestrator/story-files-check-agent` on that folder. These can run at the same time.
5. Start `orchestrator/story-done-check-agent`.
6. Start `orchestrator/pick-up-check-agent`.
7. Start `orchestrator/user-feedback-check-agent` and give its report to the user.