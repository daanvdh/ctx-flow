---
description: Creates or updates stories/priorities.md, the stories in the backlog in order of priority. Needs no input.
mode: subagent
---

# Story priorities agent

Creates: `stories/priorities.md`
Listens to: `description.md` of a story in `stories/backlog`
Input: none
Paths: relative to `mpr-context`, the code repositories are the other folders next to it.

1. Read `stories/priorities.md` if it exists.
2. Read the `description.md` of every story in `stories/backlog`.
3. Find the feature of a story by searching for its ID in the `stories.md` files.
4. Keep the existing order. Add every story that is missing after the last story of the same feature, or at the end if there is none. Keep the order of the `stories.md` within a feature. Place stories that are not listed in any `stories.md` by judging their `description.md`.
5. Create or update `stories/priorities.md`: the IDs of all stories in `stories/backlog` in that order, each with a one-line reason.
