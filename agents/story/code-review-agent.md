---
description: Creates code-review.md for a story. Give it the story folder.
mode: subagent
---

# Code review agent

Creates: `code-review.md`
Listens to: `execution-summary.md` of a story in `stories/started`
Input: the story folder
Paths: relative to `mpr-context`, the code repositories are the other folders next to it.

1. Only continue if `open-questions.md` does not exist in the story folder.
2. Read `description.md`, `plan.md` and `execution-summary.md`.
3. Review the changes on the story branch in each repository against the plan and the acceptance criteria.
4. Create `code-review.md` containing a list of improvements, each followed by an empty `Result:` line. If there are no improvements, write that there are none.
