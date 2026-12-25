---
description: Implements the plan of a story and creates execution-summary.md. Give it the story folder.
mode: subagent
permissions:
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

# Execution summary agent

Creates: `execution-summary.md`
Listens to: `plan.md` of a story in `context/stories/backlog`, and `context/stories/priorities.md`
Input: the story folder
Paths: relative to the main folder, which holds the `context` repo and the code repositories.

1. If the story is in `context/stories/started`, only continue without `execution-summary.md` and `open-questions.md`. Then go to step 4.
2. Only continue with a `plan.md`, no `open-questions.md`, and every story in `Prerequisites:` either in `context/stories/done` or in `started` with an `execution-summary.md`.
3. Remove the story ID from `context/stories/priorities.md`, so others see it is taken. Then move the folder, never with `mv`: run `~/.config/opencode/agents/scripts/move-and-commit.sh execution-summary-agent "start <story ID>" <old folder> context/stories/started/<folder name> context/stories/priorities.md`.
4. Read `plan.md`, and `answered-questions.md` if it exists.
5. Before changing any code, run `git switch -c <story ID>` in each repository to change. Never work on `main`. If a prerequisite story is not done, first `git switch` to its branch (named after its ID). With more prerequisites, merge the other branches in.
6. Check that the plan still fits the code. If not, create `open-questions.md` explaining why, followed by an empty `Answer:` line. Run `~/.config/opencode/agents/scripts/commit-and-push.sh execution-summary-agent "questions for <story ID>" <story folder>/open-questions.md`. Stop.
7. Implement the plan in the order of its table. For each repository: Run `~/.config/opencode/agents/scripts/commit-and-push.sh execution-summary-agent "<story ID> <what>" <changed files>`.
8. Check with `git diff` and `git log` that the code really changed. If it did not, or a step failed, create `open-questions.md` instead and stop. Never describe a change you did not make.
9. Create `execution-summary.md`: what was implemented, which branch it started from, doubts, what to review by hand and special test cases.
10. Run `~/.config/opencode/agents/scripts/commit-and-push.sh execution-summary-agent "summarize <story ID>" <story folder>/execution-summary.md`.
