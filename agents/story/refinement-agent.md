---
description: Creates refinement.md for a story. Give it the story folder.
mode: subagent
---

# Refinement agent

Creates: `refinement.md`
Listens to: `description.md` of a story in `stories/backlog`
Input: the story folder
Paths: relative to `mpr-context`, the code repositories are the other folders next to it.

1. Only continue if `open-questions.md` does not exist in the story folder.
2. Read `description.md`. Check if `answered-questions.md` exists and read it if it does.
3. Find the involved repositories in the `market-parties` folder and analyze their code to see what is already present.
4. If there are questions that are too crucial to make a best guess, create `open-questions.md` and put those there, each followed by an empty `Answer:` line. Stop.
5. Create `refinement.md` containing the considered options for implementation, possible refactorings needed and a high level implementation plan based on the best option.
6. State every assumption that was made in `refinement.md`.
