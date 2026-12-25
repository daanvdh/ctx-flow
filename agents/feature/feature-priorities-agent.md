---
description: Creates or updates features/priorities.md, the features in the backlog in order of priority. Needs no input.
mode: subagent
---

# Feature priorities agent

Creates: `features/priorities.md`
Listens to: `description.md` of a feature in `features/backlog`
Input: none
Paths: relative to `mpr-context`, the code repositories are the other folders next to it.

1. Only continue if a feature in `features/backlog` is not yet listed in `features/priorities.md`.
2. Read `features/priorities.md` if it exists.
3. Read the `description.md` of every feature in `features/backlog`.
4. Create or update `features/priorities.md`: the IDs of all features in `features/backlog` in order of priority, each with a one-line reason.
5. Keep the existing order, unless a new feature clearly has a higher priority.
