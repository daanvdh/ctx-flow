---
description: Reports which actions are waiting for the user, like open questions and merge requests to approve. Needs no input.
mode: subagent
permissions:
  - action: edit
    resource: "*"
    effect: deny
  - action: subagent
    resource: "*"
    effect: deny
---

# User feedback check agent

Input: none
Paths: relative to `mpr-context`, the code repositories are the other folders next to it.

1. List every `open-questions.md` in `features` and `stories` that still exists, with its folder and the questions without an answer.
2. List every story in `stories/started` that has a `merge-notes.md`, with its merge requests. These wait for review and merge.
3. List every story in `stories/started` that has answers by an expert agent in `answered-questions.md`. A human reviews these before merging.
4. Report these as a short list in your reply, one line per action, the most important first. Do not change any file.
