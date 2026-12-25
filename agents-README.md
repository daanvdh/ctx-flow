# Agents

Every agent creates at most one file, and commits and pushes it with `agents/scripts/commit-and-push.sh` as `<agent-name>: <message>`. Folders are moved with `agents/scripts/move-and-commit.sh`. Neither commits on `main` or `master`.
The paths in the agents are relative to the main folder, which holds the `context` repo and the code repositories.
OpenCode is started from the main folder, see `SETUP.md`.
Start a pass with: `opencode run --agent orchestrator-agent "Check if there is any work to be done and pick that up."`
Run it again to continue, every pass moves each feature and story forward.

The flow of a feature:
`feature description → feature refinement → stories.md → story description → refinement → plan → execution summary → code review → test summary → merge notes → merge → done`

## Folders

- `agents/orchestrator-agent.md` checks the repo for work and starts the check agents in `orchestrator`, in the order of its 8 tasks.
- `orchestrator` contains the check agents. Each checks one thing and starts the feature, story or general agents to do the work.
- `feature` contains the agents for features, all prioritization, and the agent that writes the story descriptions.
- `story` contains the agents for a story, from refinement to done.
- `general` contains the agent that answers questions, the agents that maintain the context, and the expert agents in `experts`. Only experts and context agents read `project-context`.

## Start conditions

An agent starts when the file it listens to exists, its own file does not exist yet, and there is no `open-questions.md` in the folder it works in.
Questions in `open-questions.md` are each followed by an empty `Answer:` line, a human fills these in.
When all questions are answered, `open-questions.md` is removed and the blocked agent starts again.

## Files

| File | Created by | Listened to by |
|---|---|---|
| feature `description.md` | human | feature-refinement-agent |
| feature `refinement.md` | feature-refinement-agent | feature-priorities-agent, feature-stories-agent |
| `features/priorities.md` | feature-priorities-agent | feature-start-agent |
| feature `stories.md` | feature-stories-agent | story-description-agent |
| story `description.md` | story-description-agent | refinement-agent |
| `stories/priorities.md` | story-priorities-agent | execution-summary-agent |
| story `refinement.md` | refinement-agent | story-priorities-agent, plan-agent |
| `plan.md` | plan-agent | execution-summary-agent |
| `execution-summary.md` | execution-summary-agent | code-review-agent |
| `code-review.md` | code-review-agent | code-improvements-agent, test-summary-agent |
| `test-summary.md` | test-summary-agent | merge-notes-agent |
| `merge-notes.md` | merge-notes-agent | human (exit point, merges the merge requests), story-done-agent |
| `open-questions.md` | any agent | human, answered-questions-agent |
| `answered-questions.md` | answered-questions-agent | the agents that read it |
| `project-context/` | context-generation-agent, context-update-agent | context-expert-agent |
| `functional-project-description.md` | functional-description-agent | context-expert-agent |

The feature-start-agent, feature-done-agent, code-improvements-agent and story-done-agent create no file.
The context-generation-agent runs when the refinement-agent finds outdated context, the context-update-agent before a story is moved to done, and the functional-description-agent after it.
The expert agents answer questions for the answered-questions-agent, they create no file.
