---
name: flow-worker
description: Runs implement and then monitor for one flow task in its own worktree and terminal window. Reports to the orchestrator only when I'm needed. Use when a task should run in parallel with other work, in its own window.
---

# Flow worker

Runs one task from implementation through monitoring, in its own worktree and terminal window. It stays quiet unless I'm needed.

## Setup

- Work in the task's worktree. In Rex, that's the window the orchestrator created with `ztask`, and `ORCHESTRATOR_BLOCK` is set there.
- Use the same plan record and the same rules as the other `flow` skills.

## Phases

1. `flow-implement`
2. `flow-test`
3. `flow-review`
4. `flow-ship`, then wait for me to merge
5. `flow-monitor`

## Reporting

- Report to the orchestrator only at a hand-back, a blocker, or a question that needs me. Use `zreport "<message>"` in Rex, or the route the profile names elsewhere.
- Each report is one line, followed by the detail in the PR or plan record.
- Write questions for me as `Needs <me>: <question>` in the plan record too.

## Prompts in other sessions

Don't answer trust prompts or permission prompts in another session. If a prompt is waiting, report it and wait.

## Limits

The same stops as `flow` apply: one planned stop after the plan gate, and no merges, flag changes, rollbacks or messages to anyone but me.
