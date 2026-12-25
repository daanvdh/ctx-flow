---
description: Moves a story to done when all its merge requests are merged. Give it the story folder.
mode: subagent
permissions:
  - action: subagent
    resource: "*"
    effect: deny
  - action: subagent
    resource: "general/context-update-agent"
    effect: allow
  - action: read
    resource: "*context/project-context*"
    effect: deny
  - action: read
    resource: "*context/functional-project-description.md"
    effect: deny
  - action: shell
    resource: "*mv *"
    effect: deny
---

# Story done agent

Creates: no file, it moves the story folder to `context/stories/done`
Listens to: `merge-notes.md` of a story in `context/stories/started`
Input: the story folder
Paths: relative to the main folder, which holds the `context` repo and the code repositories.

Start only one agent at a time. As prompt give only the input it asks for, like the folder path, never your own instructions. It runs in the background: after starting it, end your reply. Continue only when its result arrives. Never sleep, poll, or ask the user.

1. Read `merge-notes.md` and find the merge requests, each with a repository folder and a branch.
2. In each repository folder run `glab mr view <branch> --output json`. It is merged when `state` is `merged`.
3. Stop unless `glab` reported `merged` for every merge request. Also stop if a command failed or there is no merge request. Never skip this check.
4. Start `general/context-update-agent` on the story folder and wait for it.
5. Move the folder, never with `mv`: run `~/.config/opencode/agents/scripts/move-and-commit.sh story-done-agent "finish <story ID>" <old folder> context/stories/done/<folder name>`.
