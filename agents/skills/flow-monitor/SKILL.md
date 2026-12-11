---
name: flow-monitor
description: Watches a flow rollout for the window set in the plan, against a baseline, and alerts me on regression. Prepares a revert PR without merging it, and cleans up after a healthy rollout. Use after a PR is merged, or when asked to check a rollout.
---

# Flow monitor

Checks a rollout until its window ends. Monitoring is scheduled, not remembered: use the session's scheduler to set each check, and write the next check time into the run log.

## Schedule

- Set checks with until-loops or the session's scheduler, so they survive the machine sleeping.
- When a session wakes, run any check that is past due before doing anything else.
- Record each check, its time and its result in `~/.local/state/flow/run-log.md`.

## Signals

Use only the signals from the plan and the profile. Each one needs:

- a source that exists and is reachable
- a numeric "bad when" threshold, set in the plan
- a baseline from the period before the rollout

Count errors per session against the baseline. Set aside anything on the known-noise list in the profile. Don't set aside new error types.

## Regression

If a signal crosses its "bad when" threshold:

1. Message me through the alert route in the profile, with the signal, the numbers and the baseline.
2. Prepare a revert PR. Open it as a draft, and don't merge it.
3. Don't toggle flags or roll back. Those are mine to do.

## Window ends

- **Healthy:** clean up, then finish the retrospective.
- **Regressed:** leave the revert PR for me, and finish the retrospective.
- **Inconclusive:** say so, with what would settle it, and leave the window open if I agree.

## Clean-up

Inspect before you remove anything. Stop if there is uncommitted or unpushed work.

1. Remove the worktree: `git worktree remove <path>`.
2. Close the task's terminal window or pane.
3. Delete the local branch only if `git config --get branch.<branch>.ztaskCreated` prints `true`. Use `git branch -d`, never `-D` unless I asked.

Then set the state to `done`.

## Retrospective

Run it at the end of the window, using the same format as `flow-ship`: proposed edits only, approved by me.
