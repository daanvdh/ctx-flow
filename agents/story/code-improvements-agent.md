---
description: Implements the improvements in code-review.md of a story. Give it the story folder.
mode: subagent
permissions:
  - action: read
    resource: "*context/project-context*"
    effect: deny
  - action: read
    resource: "*context/functional-project-description.md"
    effect: deny
---

# Code improvements agent

Creates: no file, it fills in the `Result:` lines of `code-review.md`
Listens to: `code-review.md` with an empty `Result:` line
Input: the story folder
Paths: relative to the main folder, which holds the `context` repo and the code repositories.

1. Only continue if `open-questions.md` does not exist in the story folder.
2. Read `code-review.md` and `plan.md`.
3. For every improvement with an empty `Result:` line: implement it on the story branch and write `Done`, or why it was not done.
4. For each changed repository: Run `~/.config/opencode/agents/scripts/commit-and-push.sh code-improvements-agent "<story ID> review improvements" <changed files>`.
5. Run `~/.config/opencode/agents/scripts/commit-and-push.sh code-improvements-agent "results for <story ID>" <story folder>/code-review.md`.
