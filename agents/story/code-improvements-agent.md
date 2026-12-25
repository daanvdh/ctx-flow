---
description: Implements the improvements in code-review.md of a story. Give it the story folder.
mode: subagent
---

# Code improvements agent

Creates: no file, it fills in the `Result:` lines of `code-review.md`
Listens to: `code-review.md` with an empty `Result:` line
Input: the story folder
Paths: relative to `mpr-context`, the code repositories are the other folders next to it.

1. Only continue if `open-questions.md` does not exist in the story folder.
2. Read `code-review.md` and `plan.md`.
3. For every improvement with an empty `Result:` line: implement it on the story branch and write `Done` in the `Result:` line, or write why it was not done.
