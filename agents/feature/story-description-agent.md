---
description: Creates the next story folder and its description.md from the stories.md of a feature. Give it the feature folder.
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

# Story description agent

Creates: `description.md` of a story in `context/stories/backlog`
Listens to: `stories.md` of a started feature that has a story without an ID
Input: the feature folder
Paths: relative to the main folder, which holds the `context` repo and the code repositories.

Never read `context/project-context` yourself, not even with a shell command: ask the context expert.

Start only one agent at a time. As prompt give only the input it asks for, like the folder path, never your own instructions. It runs in the background: after starting it, end your reply. Continue only when its result arrives. Never sleep, poll, or ask the user.

1. Only continue if `open-questions.md` does not exist in the feature folder.
2. Read `stories.md`. Find the first story without an ID.
3. Create its ID `GEN-1234`: the highest number in the folder names in `context/stories/backlog`, `started` and `done` plus one. Start at `GEN-0001`.
4. Write the ID in `stories.md` at that story.
5. Read the `description.md` and `refinement.md` of the feature, and `answered-questions.md` if it exists.
6. Ask `general/experts/context-expert-agent` for the context and architecture that relate to the story.
7. Create `context/stories/backlog/GEN-1234_Descriptive-name/description.md`: a functional description with acceptance criteria.
8. It must give enough information to pick up the story. Include everything about the feature and architecture that matters for the story and cannot be found directly in the code.
9. If the story has `Prerequisites:` in `stories.md`, add `Prerequisites:` with the IDs of those stories.
10. Run `~/.config/opencode/agents/scripts/commit-and-push.sh story-description-agent "describe <story ID>" <story folder> <feature folder>/stories.md`.
