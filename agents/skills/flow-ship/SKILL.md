---
name: flow-ship
description: Hands a finished flow PR back to me, with a verdict, the verification summary, the hand-check list, and what I need to do next (hand check, merge, flag). Also runs the retrospective. Agents never merge. Use when review is clean and verification is done.
---

# Flow ship

Hands the work back to me. I do the merge.

## Hand-back message

Send one message, through the routes in the flow `Questions for me` section:

- the PR link
- the verdict: `ready`, `ready with caveats`, or `blocked`, with the reason
- the verification summary, one line per criterion
- the hand-check list
- what I must do next: the hand check, the merge, and the flag change if there is one
- any open `Needs <me>:` lines

## Rules

- Never merge, and never toggle a flag.
- Don't roll anything back. If a rollback looks needed, say so in the message.
- Set the state to `ready` on the plan record, then to `monitoring` once I merge.

## Retrospective

At hand-back, write a short retrospective: what the plan missed, what the tools got wrong, and what took longest.

Propose edits to the skills or the profile as a list. I approve each edit before anything changes. Never edit a skill or profile on your own.

Append one line per run to `~/.local/state/flow/run-log.md`: date, task, tier, verdict, and any proposed edits. Don't include credentials, tokens or cookies.
