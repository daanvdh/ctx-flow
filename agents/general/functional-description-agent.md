---
description: Keeps context/functional-project-description.md up to date after a story is done. Give it the story folder.
mode: subagent
permissions:
  - action: subagent
    resource: "*"
    effect: deny
---

# Functional description agent

Creates: or updates `context/functional-project-description.md`
Listens to: a story that was moved to `context/stories/done`
Input: the story folder
Paths: relative to the main folder, which holds the `context` repo and the code repositories.

1. Read `description.md` and `execution-summary.md` of the story.
2. Read `context/functional-project-description.md`. It describes only what the application does, nothing technical.
3. Decide if the new functionality matters for a high level overview. If not, or if the story was not done, stop.
4. Fit it into an existing section. Rewrite that section if it reads better. Add a section only if none fits.
5. Add only what is valuable for the description, nothing more.
6. Run `~/.config/opencode/agents/scripts/commit-and-push.sh functional-description-agent "describe <story ID>" context/functional-project-description.md`.
