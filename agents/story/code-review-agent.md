---
description: Creates code-review.md for a story. Give it the story folder.
mode: subagent
permissions:
  - action: read
    resource: "*context/project-context*"
    effect: deny
  - action: read
    resource: "*context/functional-project-description.md"
    effect: deny
---

# Code review agent

Creates: `code-review.md`
Listens to: `execution-summary.md` of a story in `context/stories/started`
Input: the story folder
Paths: relative to the main folder, which holds the `context` repo and the code repositories.

1. Only continue if `open-questions.md` does not exist in the story folder.
2. Read `description.md`, `plan.md` and `execution-summary.md`.
3. Review the changes on the story branch in each repository against the plan and acceptance criteria. Leave out changes of prerequisite branches.
4. Create `code-review.md`: a list of improvements, each followed by an empty `Result:` line. If there are none, say so.
5. Run `~/.config/opencode/agents/scripts/commit-and-push.sh code-review-agent "review <story ID>" <story folder>/code-review.md`.
