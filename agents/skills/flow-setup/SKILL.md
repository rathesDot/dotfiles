---
name: flow-setup
description: First-run setup for the flow delivery skills. Detects this machine's and this project's tools, asks only what it can't detect, and saves profiles outside git. Runs automatically the first time a flow skill runs on a machine or in a new project, and on request (flow-setup, flow-setup --edit).
---

# Flow setup

Creates or updates the profiles the other `flow` skills read. Profiles are plain Markdown and live outside every repo.

## Storage

- Machine profile: `~/.config/flow/machine.md`
- Project profiles: `~/.config/flow/projects/<host>-<owner>-<repo>.md`
- Run log and in-flight list: `~/.local/state/flow/`

Templates are in `~/.dotfiles/agents/skills/flow/references/profile-templates.md`.

## Detect first

Look before asking. Check:

- git remote, default branch, and the code host
- CI config files, the package manager, and the install, build, codegen, typecheck, lint and test scripts
- `AGENTS.md` and `CLAUDE.md` files, and any PR template
- which CLIs and MCP connectors are installed and signed in (`gh`, Rex, the tracker, the error and analytics tools)
- deploy and feature-flag configuration

## Ask once

Put only what you couldn't detect into one round of questions. Give each question a recommended answer, worded so that "yes" accepts it.

**Machine** (saved once per machine):

- terminal app: Rex, tmux, or none
- worktree root (default `~/Developer/worktrees`)
- where alerts go: a Slack DM, email, or none
- the model sub-agents use (default: the same model as the main agent)
- the most worker sessions to run at once (default 2)

**Project** (saved per repo):

- issue tracker, or plan documents in the repo, and where the `Workflow state:` line goes
- code host and default branch
- repo rules to read: files or commands
- install, build, codegen, typecheck, lint and test commands
- PR conventions: title format, template, labels
- review bots and how to trigger them
- preview or staging environments, and how to request one
- test or demo accounts: where the credentials live. Store only the pointer, never the credentials.
- feature-flag system
- deploy detection
- monitoring sources (errors, metrics, analytics, uptime) and a known-noise list
- tier defaults, if they differ from `~/.dotfiles/agents/skills/flow/references/tiers.md`

Store the profile only after I confirm it.

## Preflight

Each run checks that the tools in the profile still answer. Name the ones that need signing in again. Carry on with the phases that don't need them.

## Learning

When a run shows that a stored answer was wrong, or that a new tool is needed, propose the profile edit. Apply it only after I say yes. Update the profile in place. Never recreate it.

## Secrets

Never write credentials, tokens or cookies into a profile, a log, an issue, a PR or a chat message.
