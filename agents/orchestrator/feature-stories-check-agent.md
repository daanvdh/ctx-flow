---
description: Checks if all stories of a started feature have a story folder and starts the agent that creates missing ones. Give it the feature folder.
mode: subagent
permissions:
  - action: edit
    resource: "*"
    effect: deny
  - action: subagent
    resource: "*"
    effect: deny
  - action: subagent
    resource: "feature/story-description-agent"
    effect: allow
  - action: subagent
    resource: "general/answered-questions-agent"
    effect: allow
---

# Feature stories check agent

Input: a feature folder in `features/started`
Paths: relative to `mpr-context`, the code repositories are the other folders next to it.

1. If `open-questions.md` exists in the feature folder, start `general/answered-questions-agent` on the folder. If `open-questions.md` still exists afterwards, stop.
2. If `stories.md` is missing, stop.
3. While `stories.md` contains a story without an ID in the format `GEN-1234`, start `feature/story-description-agent` on the feature folder, one at a time. Stop if `open-questions.md` exists afterwards.
4. Report what you started.
