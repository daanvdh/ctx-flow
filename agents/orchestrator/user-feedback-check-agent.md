---
description: Reports which actions are waiting for the user, like open questions and merge requests to approve. Needs no input.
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
  - action: read
    resource: "*context/project-context*"
    effect: deny
  - action: read
    resource: "*context/functional-project-description.md"
    effect: deny
---

# User feedback check agent

Input: none
Paths: relative to the main folder, which holds the `context` repo and the code repositories.

1. List every `open-questions.md` in `context/features` and `context/stories` that still exists, with its folder and the questions without an answer.
2. List every story in `context/stories/started` that has a `merge-notes.md`, with its merge requests. These wait for review and merge.
3. List every story in `context/stories/started` that has answers by an expert agent in `answered-questions.md`. A human reviews these before merging.
4. Report these as a short list in your reply, one line per action, the most important first. Do not change any file.
