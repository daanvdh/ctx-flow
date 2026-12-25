---
description: Creates stories.md for a feature. Give it the feature folder.
mode: subagent
---

# Feature stories agent

Creates: `stories.md` in the feature folder
Listens to: `description.md` of a feature that has no `stories.md`
Input: the feature folder
Paths: relative to `mpr-context`, the code repositories are the other folders next to it.

1. Only continue if `open-questions.md` does not exist in the feature folder.
2. Read `description.md`. Check if `answered-questions.md` exists and read it if it does.
3. Read the context in the `market-parties` folder that relates to the feature.
4. If there are questions that are too crucial to make a best guess, create `open-questions.md` in the feature folder and put those there, each followed by an empty `Answer:` line. Stop.
5. Split the feature into stories that can each be implemented and merged on their own.
6. Create `stories.md`: a list of the stories, each with a short description of what it delivers.
7. Put the stories in order of priority. A story always comes after the stories it depends on.
8. For every story that depends on other stories of the feature, add a line `Prerequisites:` with the names of those stories.
