---
description: Creates plan.md for a story. Give it the story folder.
mode: subagent
---

# Plan agent

Creates: `plan.md`
Listens to: `refinement.md` of a story in `stories/backlog`
Input: the story folder
Paths: relative to `mpr-context`, the code repositories are the other folders next to it.

1. Only continue if `open-questions.md` does not exist.
2. Read `description.md` and `refinement.md`. Check if `answered-questions.md` exists and read it if it does.
3. Check if there are any functional questions remaining.
4. Check if there are design decisions to be made before creating a prompt.
5. If there are any remaining questions or decisions, create `open-questions.md` and put those there, each followed by an empty `Answer:` line.
6. Only if there are no open questions continue.
7. Find the involved repositories in the `market-parties` folder. Analyze the code base to see what is already present and what code changes need to be made. If the story has prerequisites that are not in `stories/done` yet, also read their `plan.md`, their changes are not in the code yet.
8. Create a new file `plan.md` containing a prompt with the following sections:
     - A short summary of what functionality is already present.
     - What functionally needs to be built.
     - A table with all files that need to be changed, include what needs to be changed and why. Make sure the table is ordered in which the code generation can be executed.
     - API specification if needed for this story, include if fields are mandatory or nullable.
     - DB specification if needed for this story, include if fields are nullable, foreign keys or indexes.
