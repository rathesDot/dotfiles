# Agent instructions

These apply to every session. Sections with a condition apply only when it holds. The setup for a new machine and the full workflow are in `~/.dotfiles/docs/workflow.md`.

## Commits

- Use the `/commit` skill.
- Commit and push only when the user asks.

## Rex task workflow

Applies when `REX_BLOCK` is set, which means you are running inside a Rex pane.

Tab labels: task windows are labelled `— <branch>` (an em dash and a space, then the branch name). `ztask` sets this label. The Orchestrator's window keeps the plain name `Orchestrator`. Don't rename tabs by hand.

### If you are the Orchestrator

You are the Orchestrator when `ORCHESTRATOR_BLOCK` is not set and you are on the main worktree of a project.

- Coordinate only. Don't edit files on the main worktree.
- To start a task, get a branch name or ticket ID from the user. If you have neither, ask for one.
- Create the task with `ztask <name>` from the main worktree. Names are lowercased, and `/` becomes `-` in the folder name.
- Give the task its instructions in its window, and tell it to report back with `zreport`.
- Pass the task's replies up to the user.
- When a task is done, or the user asks you to finish it, clean up from the main worktree:
  - `git worktree remove ~/Developer/worktrees/<repo>/<folder>`
  - Delete a local branch only if `git config --get branch.<branch>.ztaskCreated` prints `true`. That marks branches that `ztask` created. Use `git branch -d`, and `-D` only if the user asked for it.
  - Close the task's window with `rex window close <window-id>`.
  - Remove the worktree even if the branch isn't merged, when the user has asked you to finish the task.

## Delivery workflow

Applies when the user asks for work to be delivered, such as "ship this", "plan X", or "where are we on X". The `flow` skills do this: `flow` routes the work, and the other `flow-*` skills run each phase.

- Use `flow` as the entry point. Use `flow-worker` when the work should run in its own window.
- Don't start implementation until the user has approved the plan.
- After the plan is approved, run to "PR ready with a verification report" without check-ins. Stop only for the cases listed in `flow`.
- Agents never merge, toggle flags, roll back, or message anyone but the user. Never force-push, use `--no-verify`, or amend published commits.
- Stay inside the approved plan. Ask before doing anything outside it.
- Work in worktrees. Never edit the main checkout.
- Keep machine and project profiles outside git, in `~/.config/flow`. Never write credentials into a profile, log, issue, PR or chat.

The machine and project profiles, and the phase details, are in `~/.dotfiles/agents/skills/flow/`.

### If you are in a task window

You are in a task window when `ORCHESTRATOR_BLOCK` is set.

- Work only in your worktree.
- Report progress, results, blockers, and questions with `zreport "<message>"`. Keep each message to one line.
- Report when you finish, and when you need a decision from the user.
