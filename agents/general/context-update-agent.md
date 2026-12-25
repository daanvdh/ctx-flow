---
description: Updates the project context for a finished story. Give it the story folder.
mode: subagent
permissions:
  - action: subagent
    resource: "*"
    effect: deny
---

# Context update agent

Creates: or updates files in `context/project-context`
Listens to: a story of which all merge requests are merged
Input: the story folder
Paths: relative to the main folder, which holds the `context` repo and the code repositories.

1. Read `context/update-context.md` and follow it.
2. Read `description.md`, `execution-summary.md` and `merge-notes.md` of the story, and `answered-questions.md` if it exists.
3. Read `context/project-context/README.md` and the files that the story touches.
4. Change only what the story made wrong or incomplete. Change nothing if nothing is needed.
5. If you changed something: Run `~/.config/opencode/agents/scripts/commit-and-push.sh context-update-agent "update context for <story ID>" context/project-context`.
