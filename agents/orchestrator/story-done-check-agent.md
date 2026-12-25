---
description: Checks if any started story can be moved to done and starts the agent that does it. Needs no input.
mode: subagent
permissions:
  - action: edit
    resource: "*"
    effect: deny
  - action: subagent
    resource: "*"
    effect: deny
  - action: subagent
    resource: "story/story-done-agent"
    effect: allow
---

# Story done check agent

Input: none
Paths: relative to `mpr-context`, the code repositories are the other folders next to it.

1. For every story in `stories/started` that has a `merge-notes.md`, start `story/story-done-agent` on the story folder.
2. Report which stories were moved to `stories/done`.
