---
name: flow
description: Delivery entry point. Takes an idea, issue, thread, design, branch or PR, works out where the work stands from evidence, and routes it to the right phase. Use for "ship this", "where are we on X", or "status" requests. Runs flow-setup first on a new machine or project.
---

# Flow

Routes delivery work through the phases. Each phase is its own skill. This skill decides which phase runs next and keeps the plan record current.

## Start every run

1. Read the machine profile at `~/.config/flow/machine.md` and the project profile at `~/.config/flow/projects/<host>-<owner>-<repo>.md`.
2. If either is missing, run `flow-setup` first.
3. Run the preflight from `flow-setup`: check that each tool the profile names still answers or is signed in. Name any that need signing in again, and carry on with the phases that don't need them.
4. Read the plan record for the task, if there is one.

## Status mode

`flow status [task]` reports without changing anything:

- the phase, from the `Workflow state:` line
- open blockers and any `Needs <me>:` lines
- whether a rollout window is open, and what monitoring has found
- worktrees and windows in flight, from `~/.local/state/flow/in-flight`

## Routing

| Evidence | Phase |
| --- | --- |
| No plan record, or the input is an idea | `flow-grill` |
| Plan approved, no branch | `flow-implement` |
| Branch with commits, no PR | `flow-implement` |
| PR open, criteria not verified | `flow-test` |
| PR open, verification done, review open | `flow-review` |
| Review clean and verification done | `flow-ship` |
| Merged, rollout window open | `flow-monitor` |
| Rollout window ended | Retrospective in `flow-monitor` |

Use `flow-worker` when the work should run in its own worktree and terminal, rather than in this session.

## One planned stop

After the plan gate, the work runs to "PR ready with a verification report" without check-ins. Stop only for:

- a question the plan doesn't answer
- a gate that three fix rounds in review can't clear
- anything outside the plan: new dependencies, schema or data changes, flag changes, deploys, or work on other tasks
- a credential or sign-in you don't have
- a destructive git action: force-push, reset, amend, or rebase of published commits

## Questions for me

Send each question by every route that applies:

1. In this session, or the orchestrator window.
2. As a dated `Needs <me>: <question>` line in the issue or plan record.
3. To my alert channel from the machine profile.

## Hard rules

These hold even without this skill:

- Agents never merge, toggle flags, roll back, or message anyone but me.
- No force-push, no `--no-verify`, no amending published commits.
- Stay inside the plan. Ask before doing anything outside it.
- Never write credentials, tokens or cookies into a profile, log, issue, PR or chat.
- Never edit the main checkout. Work happens in worktrees.

## Plan record

The plan, the acceptance criteria and a `Workflow state:` line live in the project's issue tracker or plan document. Every phase updates the state line, so a new session can resume:

```
Workflow state: <grill | planned | implementing | testing | reviewing | ready | monitoring | done> (<date>)
```

## Sub-agents and panes

Use a sub-agent when the tool has one. Where it doesn't (Codex, OpenCode), open a new pane running that agent, in the task's worktree, with the same brief. The terminal commands for each app are in `~/.dotfiles/agents/skills/flow/references/terminal-apps.md`.
