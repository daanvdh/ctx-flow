---
description: Checks if more stories from stories/priorities.md can be picked up and starts them, or starts the next feature. Needs no input.
mode: subagent
permissions:
  - action: edit
    resource: "*"
    effect: deny
  - action: subagent
    resource: "*"
    effect: deny
  - action: subagent
    resource: "story/execution-summary-agent"
    effect: allow
  - action: subagent
    resource: "feature/feature-start-agent"
    effect: allow
---

# Pick up check agent

Input: none
Paths: relative to `mpr-context`, the code repositories are the other folders next to it.

1. Read `stories/priorities.md`.
2. For every story in it, in order, that has a `refinement.md`, no `open-questions.md` and of which every prerequisite listed in its `description.md` is in `stories/done`, start `story/execution-summary-agent` on the story folder. Start them one at a time: wait until the story folder is in `stories/started` before you start the next one, do not wait until it is finished.
3. If `stories/priorities.md` is empty, start `feature/feature-start-agent`.
4. Report what you started.
