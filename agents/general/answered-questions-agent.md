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
---

# Answered questions agent

Creates: `answered-questions.md`
Listens to: `open-questions.md`
Input: the folder that contains `open-questions.md`, a feature folder or a story folder
Paths: relative to `mpr-context`, the code repositories are the other folders next to it.

1. Read `open-questions.md`.
2. For every question without an answer, decide what kind of question it is: a question about the feature or story, about the context of the market parties, or about the implementation.
3. Look in `agents/general/experts` for an expert agent that fits the question. If there is none, create a new expert agent there in the same format as the other expert agents.
4. Start that expert agent as a subagent and give it the question and the folder it was asked in.
5. Only if the expert agent is reasonably certain of its answer, write the answer in the `Answer:` line, followed by the name of the expert agent. Otherwise leave the question without an answer, a human answers it.
6. Move every question that has an answer to `answered-questions.md` in the same folder, together with its answer. Create the file if it does not exist.
7. If no questions remain, delete `open-questions.md`.
