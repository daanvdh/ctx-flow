---
description: Answers open questions with expert agents and moves answered questions to answered-questions.md. Give it the folder that contains open-questions.md.
mode: subagent
permissions:
  - action: subagent
    resource: "*"
    effect: deny
  - action: subagent
    resource: "general/experts/*"
    effect: allow
  - action: read
    resource: "*context/project-context*"
    effect: deny
  - action: read
    resource: "*context/functional-project-description.md"
    effect: deny
---

# Answered questions agent

Creates: `answered-questions.md`
Listens to: `open-questions.md`
Input: the feature or story folder that contains `open-questions.md`
Paths: relative to the main folder, which holds the `context` repo and the code repositories.

Start only one agent at a time. As prompt give only the input it asks for, like the folder path, never your own instructions. It runs in the background: after starting it, end your reply. Continue only when its result arrives. Never sleep, poll, or ask the user.

1. Read `open-questions.md`.
2. For every question without an answer, decide what it is about: the feature or story, the project context, or the implementation.
3. Look in `~/.config/opencode/agents/general/experts` for a fitting expert agent. If there is none, create one there in the same format as the others.
4. Start that expert agent and give it the question and the folder it was asked in.
5. Only if the expert is reasonably certain, write the answer in the `Answer:` line, followed by the name of the expert agent. Otherwise leave it empty for a human.
6. Move every answered question with its answer to `answered-questions.md` in the same folder.
7. If no questions remain, delete `open-questions.md`.
8. Run `~/.config/opencode/agents/scripts/commit-and-push.sh answered-questions-agent "answer questions in <folder name>" <folder>`.
