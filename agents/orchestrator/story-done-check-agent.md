---
description: Checks if any started story can be moved to done and starts the agents for that. Needs no input.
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
    resource: "story/story-done-agent"
    effect: allow
  - action: subagent
    resource: "general/functional-description-agent"
    effect: allow
  - action: read
    resource: "*context/project-context*"
    effect: deny
  - action: read
    resource: "*context/functional-project-description.md"
    effect: deny
---

# Story done check agent

Input: none
Paths: relative to the main folder, which holds the `context` repo and the code repositories.

Start only one agent at a time. As prompt give only the input it asks for, like the folder path, never your own instructions. It runs in the background: after starting it, end your reply. Continue only when its result arrives. Never sleep, poll, or ask the user. Never do the work of another agent yourself: if it cannot be started, report that.

1. For every story in `context/stories/started` that has a `merge-notes.md`, start `story/story-done-agent` on the story folder.
2. For every story that was moved to `context/stories/done`, start `general/functional-description-agent` on its new folder, one at a time.
3. Report which stories were moved.
