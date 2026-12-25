---
description: Checks if a feature folder has all expected files and starts the agent that creates a missing one. Give it the feature folder.
mode: subagent
permissions:
  - action: edit
    resource: "*"
    effect: deny
  - action: subagent
    resource: "*"
    effect: deny
  - action: subagent
    resource: "feature/feature-stories-agent"
    effect: allow
  - action: subagent
    resource: "general/answered-questions-agent"
    effect: allow
---

# Feature files check agent

Input: a feature folder in `features/backlog` or `features/started`
Paths: relative to `mpr-context`, the code repositories are the other folders next to it.

1. If `open-questions.md` exists in the feature folder, start `general/answered-questions-agent` on the folder. If `open-questions.md` still exists afterwards, stop.
2. If `description.md` is missing, stop and report that a human has to write it.
3. If `stories.md` is missing, start `feature/feature-stories-agent` on the feature folder.
4. Report what you started.
