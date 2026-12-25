---
description: Creates plan.md for a story. Give it the story folder.
mode: subagent
permissions:
  - action: subagent
    resource: "*"
    effect: deny
  - action: subagent
    resource: "general/experts/context-expert-agent"
    effect: allow
  - action: read
    resource: "*context/project-context*"
    effect: deny
  - action: read
    resource: "*context/functional-project-description.md"
    effect: deny
---

# Plan agent

Creates: `plan.md`
Listens to: `refinement.md` of a story in `context/stories/backlog`
Input: the story folder
Paths: relative to the main folder, which holds the `context` repo and the code repositories.

Never read `context/project-context` yourself, not even with a shell command: ask the context expert.

Start only one agent at a time. As prompt give only the input it asks for, like the folder path, never your own instructions. It runs in the background: after starting it, end your reply. Continue only when its result arrives. Never sleep, poll, or ask the user.

1. Only continue if `open-questions.md` does not exist.
2. Read `description.md` and `refinement.md`, and `answered-questions.md` if it exists.
3. Ask `general/experts/context-expert-agent` which repositories are involved and what the definition of done is.
4. Analyze the code to see what is present and what needs to change. If a prerequisite story is not done, also read its `plan.md`.
5. If there are open questions or design decisions, create `open-questions.md`, each followed by an empty `Answer:` line. Run `~/.config/opencode/agents/scripts/commit-and-push.sh plan-agent "questions for <story ID>" <story folder>/open-questions.md`. Stop.
6. Create `plan.md`, a prompt that can be executed without any other file, with these sections:
     - What functionality is already present.
     - What functionally needs to be built.
     - A table with all files to change, what and why, in the order of execution.
     - API specification if needed, with mandatory or nullable fields.
     - DB specification if needed, with nullable fields, foreign keys and indexes.
7. Run `~/.config/opencode/agents/scripts/commit-and-push.sh plan-agent "plan <story ID>" <story folder>/plan.md`.
