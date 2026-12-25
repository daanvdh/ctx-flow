---
description: Creates the next story folder and its description.md from the stories.md of a feature. Give it the feature folder.
mode: subagent
---

# Story description agent

Creates: `description.md` of a story in `stories/backlog`
Listens to: `stories.md` of a feature in `features/started` that has a story without an ID
Input: the feature folder
Paths: relative to `mpr-context`, the code repositories are the other folders next to it.

1. Only continue if `open-questions.md` does not exist in the feature folder.
2. Read `stories.md`. Find the first story that has no ID.
3. Generate an ID for the story in the format `GEN-1234`: take the highest number used in the folder names in `stories/backlog`, `stories/started` and `stories/done` and add one. Start at `GEN-0001` if there are none.
4. Write the ID in `stories.md` at that story.
5. Read the `description.md` of the feature, the related context in the `context/mpr` folder and `answered-questions.md` if it exists.
6. Create the folder `stories/backlog/GEN-1234_Descriptive-name` for the story.
7. Create `description.md` in that folder: a functional description with acceptance criteria. Include everything from the feature that is needed for this story. It must be possible to understand it with only the context in this repo.
8. If the story has `Prerequisites:` in `stories.md`, add them to `description.md` as `Prerequisites:` with the IDs of those stories.
