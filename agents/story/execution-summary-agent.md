---
description: Implements the plan of a story and creates execution-summary.md. Give it the story folder.
mode: subagent
---

# Execution summary agent

Creates: `execution-summary.md`
Listens to: `plan.md` of a story in `stories/backlog`, and `stories/priorities.md`
Input: the story folder
Paths: relative to `mpr-context`, the code repositories are the other folders next to it.

1. If the story is in `stories/started`, only continue if it has no `execution-summary.md` and no `open-questions.md`. Then continue at step 4.
2. Only continue if the story has a `plan.md`, no `open-questions.md` and every prerequisite listed in its `description.md` is in `stories/done`.
3. Move the story folder to `stories/started` and remove its ID from `stories/priorities.md`. Do this in one commit and push it, so other agents see that the story is taken.
4. Read `plan.md`. Check if `answered-questions.md` exists and read it if it does.
5. Check that the plan still fits the code. If it does not, create `open-questions.md` explaining what does not fit, followed by an empty `Answer:` line. Stop.
6. Implement the plan in the order of its table. Use a new branch named after the story ID in each repository that needs changes. Commit and push the branch.
7. Create `execution-summary.md` containing what was implemented, where there are still doubts about the implementation, what should be reviewed by hand and any special test cases that need to be taken into account.
