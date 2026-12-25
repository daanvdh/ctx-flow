---
description: Checks if a story folder has all expected files and starts the agent that creates the next missing one. Give it the story folder.
mode: subagent
permissions:
  - action: edit
    resource: "*"
    effect: deny
  - action: subagent
    resource: "*"
    effect: deny
  - action: subagent
    resource: "story/*"
    effect: allow
  - action: subagent
    resource: "general/answered-questions-agent"
    effect: allow
---

# Story files check agent

Input: a story folder in `stories/backlog` or `stories/started`
Paths: relative to `mpr-context`, the code repositories are the other folders next to it.

1. If `open-questions.md` exists in the story folder, start `general/answered-questions-agent` on the folder. If `open-questions.md` still exists afterwards, stop.
2. Find the first file in this list that is missing and start the agent that creates it on the story folder:
   - `refinement.md`: `story/refinement-agent`
   - `plan.md`: `story/plan-agent`
   - `execution-summary.md`: `story/execution-summary-agent`
   - `code-review.md`: `story/code-review-agent`
   - `test-summary.md`: `story/test-summary-agent`
   - `merge-notes.md`: `story/merge-notes-agent`
3. If the first missing file is `execution-summary.md` and the story is in `stories/backlog`, stop, another check picks up that story.
4. If `code-review.md` has an empty `Result:` line, start `story/code-improvements-agent` instead of `story/test-summary-agent`.
5. Stop if the agent did not create its file. Otherwise repeat from step 1.
6. Report what you started.
