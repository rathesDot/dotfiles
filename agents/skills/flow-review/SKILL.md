---
name: flow-review
description: Runs the review loop for a flow PR. Works through review-bot comments, runs fresh-context code, performance and security reviewers, fixes real findings as new commits, and replies to and resolves every thread. Use after flow-test, before flow-ship.
---

# Flow review

Gets the PR to a state where no blocker or should-fix finding is open.

## Review bots

For each review bot named in the profile:

- Read every comment.
- Fix the comment, or decline it with a reason.
- Reply to every thread, then resolve it.

Use the trigger command from the profile to re-run a bot after you push a fix.

## Reviewer sub-agents

Run these in parallel, on the diff:

- `flow-code-reviewer`
- `flow-performance-reviewer`
- `flow-security-reviewer`

Give each reviewer the goal and the acceptance criteria. Don't give them your reasoning or the plan's rationale. Their findings come back in this format:

`file:line · blocker | should-fix | nit · defect · triggering input · fix`

Each reviewer also says what it didn't check.

## Triage

- **Blocker and should-fix:** fix them, as new commits. Re-run the affected checks from `flow-test`.
- **Nit:** fix it if it's cheap, or decline it with a reason.
- Reject any finding you can't reproduce or don't agree with, but say why in the thread.

## Fix rounds

Allow at most three fix rounds. If a blocker or should-fix finding is still open after three, stop, and tell me what's left and why.

## Exit

The review is done when:

- no blocker or should-fix finding is open
- every bot thread has a reply and is resolved
- the verification report is still current after the fixes

Then set the state to `ready`, and hand over to `flow-ship`.
