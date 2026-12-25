# Readme for the context for the Market Parties (Markt Partijen)

This describes the central `context` repo for any context related to the Market Parties project.
It lives next to the code repositories in one main folder, see `SETUP.md`.
It is meant to be read and maintained by agents.
It is likely to also slowly become the source of truth to be read by humans, but its purpose is AI context.
All files will be written in Markdown.

This project serves as a springboard towards fully autonomous AI agent software development.
First we will maintain stories, features and implementation plans here.
Over time, we might give agents more access and include story creation on Jira or Feature maintenance on Confluence.
It contains the following folders:
- features
- stories
- project-context

It also contains `functional-project-description.md`, a purely functional description maintained by agents, and `update-context.md`, how to maintain the context.
The definition of done that applies to every story is in `project-context/definition-of-done.md`.


## Features folder

The features folder also contains `priorities.md`, a list of the feature IDs in the backlog in order of priority, each with a one-line reason.
It also contains 3 status folders holding the features:
- backlog
- started
- done

These folders contain a subfolder for every feature following the pattern `PREFIX-1234_Descriptive-name`.
It contains the following files:
- `description.md`
- `refinement.md`
- `stories.md`

A feature is finished when all its stories are done, unless `description.md` says the feature is ongoing.

The `stories.md` contains a list of stories required to implement the feature, in order of priority.
This will serve as input for stories to be created in the stories folder and can be used to determine if a feature is finished.
Open questions about a feature are put in `open-questions.md` and `answered-questions.md` in the feature folder.


## Stories folder

This contains 3 status folders:
- backlog
- started
- done

Each of these subfolders contains story folders.
These story folders are moved from the status folders when implementation has started or if it's finished.
A canceled story is moved to done, with an `execution-summary.md` explaining why it was not done.
The story folder name follows the pattern `GEN-1234_Descriptive-name`.
It contains files, reports or prompts related to the natural progression of the story.
The following files are added in order:
- `description.md` Functional description with acceptance criteria, should be possible to understand this with only the context in this repo.
- `refinement.md` Contains the considered options for implementation, possible refactorings needed and a high level implementation plan.
- `plan.md` A detailed class level document with all methods and classes that need to be changed. This document should be a stand alone file, no stories, features or context should be needed to start execution of the plan.
- `execution-summary.md` What was implemented, where are still doubts about the implementation, what should be reviewed by hand? Are there any special test cases that need to be taken into account?
- `code-review.md` Contains a list of improvements. After one or more iterations each improvement should either have been done, or explained why it was not.
- `test-summary.md` What was tested? What are the results?
- `merge-notes.md` What should be taken into account before merging? Any other repositories?

If any of the agents responsible for the execution of part of this process runs into unknowns or open questions it should create the following file, instead of making assumptions. The rest of the process should then be blocked until those questions are answered.
- `open-questions.md`

For reference, answered questions can be put in:
- `answered-questions.md`

Features and stories refer to each other by ID, never by path, because their folders are moved between the status folders.
The stories folder also contains `priorities.md`, a list of the story IDs in the backlog in order of priority, each with a one-line reason.

## Project context folder

Its `README.md` explains its structure. Agents read it through the context expert.

Contains all general context for the Market Parties.
All involved repos, related projects, use cases and functionality.
This folder should not contain summaries of what is implemented in the code or anything technical.
Technical context should live in the repo's containing the code.
This context is based on what is implemented plus long term visions for the project.
As part of any story this context must be checked and updated if needed.


## Agents

The agents for maintaining this context repo and executing the workflows are in the `ctx-flow` repo, see `agents-README.md`.


## Way of Working
For now all files will be reviewed by a human unless agreed upon otherwise.
This does not mean that agents cannot work ahead.
The goal is that agents will work ahead and a human does the review and merge afterward.
Over time, we want to automate as many steps as possible without compromising on quality.

The workflow has one entry point and two exit points, a human takes over at an exit point:
- The feature `description.md` is the entry point, from there features are prioritized and stories are created, prioritized, implemented and tested.
- If an agent determines a question is too crucial to make the best guess and move forward with the next step, it puts the question in open-questions.md. Agents try to answer these first. Questions that stay open are an exit point, which a human needs to answer before the agents can continue. A human should review all answers in answered-questions.md before merging.
- Otherwise `merge-notes.md` is the exit point.

This project will be maintained on the `dev` branch, to make it easy to directly push to on unprotected branch (`main` branch is always protected).
All team members will work on this branch, because the branch contains state.
Agents need to `pull --rebase` before and `push` after every iteration.
Conflicts will need to be resolved immediately.