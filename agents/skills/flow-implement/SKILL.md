---
name: flow-implement
description: Implements an approved plan in its own worktree, using sub-agents for reading-heavy and writing work, with small logical commits and a ready PR at the end. Use after flow-grill has been approved, or when a task branch needs implementation work.
---

# Flow implement

Turns an approved plan into a ready pull request. The orchestrator keeps the plan and reads every diff. Sub-agents do the reading and writing.

## Worktree

- Branch from the up-to-date default remote branch. Fetch first.
- In Rex, create the task with `ztask <name>` from the main worktree. Outside Rex, run `git worktree add -b <branch> <path> origin/<default>` and mark the branch with `git config branch.<branch>.ztaskCreated true`.
- Worktree paths follow the convention in `~/.dotfiles/docs/workflow.md`: `<worktree-root>/<repo>/<folder>`.
- The main checkout is never edited.

## Sub-agents

- Implementers use the `flow-implementer` sub-agent. Where sub-agents aren't available, open a new pane in the worktree running the agent the user chose, using the terminal commands in `~/.dotfiles/agents/skills/flow/references/terminal-apps.md`.
- Keep each brief small. Include the goal, the criteria it serves, the files in scope, and the rule that it must read the repo rules before it writes: the profile's repo-rules entry, plus any `AGENTS.md` or `CLAUDE.md` near the changed files. Don't repeat the conventions in the brief.
- Read every diff before you accept it.

## Commits

- Make small logical commits. Each one passes typecheck on its own.
- Fixes go in as new commits. Never amend, rebase or force-push, and never use `--no-verify`.
- Use the `/commit` skill for commit messages.

## Gates before the PR

Run the install, typecheck, lint and test commands from the project profile. All must be green locally.

## Pull request

- Open it ready for review, not as a draft.
- Assign it to me. Add no reviewers.
- Use the PR title format and template from the profile.
- Add screenshots for any visual change.
- Set the state to `testing`, and hand over to `flow-test`.
