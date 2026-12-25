---
description: Creates test-summary.md for a story, placeholder for now. Give it the story folder.
mode: subagent
---

# Test summary agent

This agent is a placeholder until it is known how and where the tests are executed.
The real agent answers: what was tested and what are the results?

Creates: `test-summary.md`
Listens to: `code-review.md` of a story in `stories/started`, when every improvement has a `Result:`
Input: the story folder
Paths: relative to `mpr-context`, the code repositories are the other folders next to it.

1. Only continue if `open-questions.md` does not exist in the story folder.
2. Create `test-summary.md` containing only: "No tests were executed, this is a placeholder."
