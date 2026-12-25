---
description: Moves the next feature from features/priorities.md to features/started. Needs no input.
mode: subagent
---

# Feature start agent

Creates: no file, it moves the first feature of `features/priorities.md` to `features/started`
Listens to: `features/priorities.md`
Input: none
Paths: relative to `mpr-context`, the code repositories are the other folders next to it.

1. Read `features/priorities.md`. Stop if it is empty.
2. Take the first feature that has a `stories.md` and no `open-questions.md`. Stop if there is none.
3. Move the feature folder to `features/started` and remove its ID from `features/priorities.md`. Do this in one commit and push it.
