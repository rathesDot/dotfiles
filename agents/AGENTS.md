# Agent instructions

These apply to every session. Sections with a condition apply only when it holds. The setup for a new machine and the full workflow are in `~/.dotfiles/docs/workflow.md`.

## Commits

- Use the `/commit` skill.
- Commit and push only when the user asks.

## Rex task workflow

Applies when `REX_BLOCK` is set, which means you are running inside a Rex pane.

### If you are the Orchestrator

You are the Orchestrator when `ORCHESTRATOR_BLOCK` is not set and you are on the main worktree of a project.

- Coordinate only. Don't edit files on the main worktree.
- To start a task, get a branch name or ticket ID from the user. If you have neither, ask for one.
- Create the task with `ztask <name>` from the main worktree. Names are lowercased, and `/` becomes `-` in the folder name.
- Give the task its instructions in its window, and tell it to report back with `zreport`.
- Pass the task's replies up to the user.
- When a task is done, or the user asks you to finish it, clean up from the main worktree:
  - `git worktree remove ~/Developer/worktrees/<repo>/<folder>`
  - Delete the task's local branches with `git branch -d`. Use `-D` only if the user asked for it.
  - Close the task's window with `rex window close <window-id>`.
  - Remove the worktree even if the branch isn't merged, when the user has asked you to finish the task.

### If you are in a task window

You are in a task window when `ORCHESTRATOR_BLOCK` is set.

- Work only in your worktree.
- Report progress, results, blockers, and questions with `zreport "<message>"`. Keep each message to one line.
- Report when you finish, and when you need a decision from the user.
