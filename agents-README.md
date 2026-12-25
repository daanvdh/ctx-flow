# Agents

Every agent creates at most one file.
The paths in the agents are relative to `mpr-context`, the code repositories are the other folders next to it.
OpenCode is started from the `mpr` folder, where `.opencode/agents` links to this folder.
Start a pass with: `opencode run --agent orchestrator-agent "Check if there is any work to be done in this repo and pick that up."`
Run it again to continue, every pass moves each feature and story forward.

The flow of a feature:
`feature description → stories.md → story description → refinement → plan → execution summary → code review → test summary → merge notes → merge → done`

## Folders

- `agents/orchestrator-agent.md` checks the repo for work and starts the check agents in `orchestrator`, in the order of its 7 tasks.
- `orchestrator` contains the check agents. Each checks one thing and starts the feature, story or general agents to do the work.
- `feature` contains the agents for features, all prioritization, and the agent that writes the story descriptions.
- `story` contains the agents for a story, from refinement to done.
- `general` contains the agent that answers questions for both features and stories, and its expert agents in `experts`.

## Start conditions

An agent starts when the file it listens to exists, its own file does not exist yet, and there is no `open-questions.md` in the folder it works in.
Questions in `open-questions.md` are each followed by an empty `Answer:` line, a human fills these in.
When all questions are answered, `open-questions.md` is removed and the blocked agent starts again.

## Files

| File | Created by | Listened to by |
|---|---|---|
| feature `description.md` | human | feature-priorities-agent, feature-stories-agent |
| `../context/features` | feature-priorities-agent | feature-start-agent |
| feature `stories.md` | feature-stories-agent | story-description-agent |
| story `description.md` | story-description-agent | story-priorities-agent, refinement-agent |
| `../context/stories` | story-priorities-agent | execution-summary-agent |
| `refinement.md` | refinement-agent | plan-agent |
| `plan.md` | plan-agent | execution-summary-agent |
| `execution-summary.md` | execution-summary-agent | code-review-agent |
| `code-review.md` | code-review-agent | code-improvements-agent, test-summary-agent |
| `test-summary.md` | test-summary-agent (placeholder) | merge-notes-agent |
| `merge-notes.md` | merge-notes-agent | human (exit point, merges the merge requests), story-done-agent |
| `open-questions.md` | any agent | human, answered-questions-agent |
| `answered-questions.md` | answered-questions-agent | the agents that read it |

The feature-start-agent, code-improvements-agent and story-done-agent create no file.
The expert agents answer questions for the answered-questions-agent, they create no file.
