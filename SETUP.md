# Setup

## 1. Folder layout

One main folder holds the `context` repo and all code repositories of the application:

```
main-folder/
  context/          git repo: features, stories and project context
  <code-repo>/      one git repo per application project
```

## 2. Context repo

Run from the main folder:

```bash
mkdir -p context && cd context && git init -b dev
mkdir -p features/{backlog,started,done} stories/{backlog,started,done} project-context
touch {features,stories}/{backlog,started,done}/.gitkeep
echo "# Feature priorities" > features/priorities.md
echo "# Story priorities" > stories/priorities.md
echo "# Functional project description" > functional-project-description.md
echo "# Definition of done" > project-context/definition-of-done.md
echo "# Testing" > project-context/testing.md
cat > update-context.md <<'END'
# Update context

- Keep `project-context` true to the code and the long term vision.
- Change existing text before adding new text.
END
cat > project-context/README.md <<'END'
# Project context

One file per topic. List every file here.

- `definition-of-done.md`: applies to every story.
- `testing.md`: how to build, run and test each repository locally.
END
git add -A && git commit -m "Initial context"
```

Add a remote and push. The agents commit and push to the checked out branch, so keep it on an unprotected branch like `dev`. The commit script refuses `main` and `master`.

Then fill in the project context. At least describe the code repositories, and in `testing.md` how to test them.

## 3. OpenCode agents

Move any existing `~/.config/opencode/agents` folder away, then link this repo:

```bash
ln -s <path-to>/ctx-flow/agents ~/.config/opencode/agents
```

The agents call `~/.config/opencode/agents/scripts/commit-and-push.sh`, so the link must have this name.

## 4. Allow nested agents

Agents start other agents up to four levels deep, OpenCode allows one by default. Put this in `main-folder/opencode.jsonc`:

```jsonc
{
  "$schema": "https://opencode.ai/config.json",
  "experimental": { "subagent_depth": 4 }
}
```

## 5. Run

From the main folder:

```bash
opencode run --agent orchestrator-agent "Check if there is any work to be done and pick that up."
```

## Save a conversation

For a later retrospective, export a session to a file. Every subagent has its own session, export those too:

```bash
opencode session list
opencode session export <session-id> > conversation.json
```
