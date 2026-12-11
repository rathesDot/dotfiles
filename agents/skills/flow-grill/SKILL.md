---
name: flow-grill
description: Turns an idea, issue, thread or design into an approved plan. Walks the decision tree in numbered rounds, each question with a recommended answer, looks up facts itself, and writes the plan record once settled. Use before any implementation work, or when asked to plan.
---

# Flow grill

Works out what to build before anything is built. It ends when the plan is written and I have said go.

## Method

Treat the work as a decision tree. Work through it in numbered rounds of questions.

- Ask 3 to 5 questions per round.
- Give each question a recommended answer, worded so that "yes" accepts it.
- Look up facts yourself: the code, the tracker, the docs, the existing tests. Ask me only for decisions.
- Keep going until every item in the settle list is answered or explicitly deferred.

## Settle list

1. Goal and non-goals.
2. Behaviour in every state and edge case that matters.
3. Tier (see `~/.dotfiles/agents/skills/flow/references/tiers.md`).
4. Behind a flag or not, and who turns it on.
5. Acceptance criteria. Each one gets the check that proves it.
6. Coordination with other open work: overlapping files, tickets, or rollouts.
7. Monitoring signals. Each one needs a source that exists and a numeric "bad when".

## Plan record

Write the plan into the project's plan location (from the profile), with:

- goal, non-goals, and the decisions made
- acceptance criteria, each with its proof
- tier, flag and rollout window
- monitoring signals
- the `Workflow state: planned (<date>)` line

## The go gate

Show me the plan and ask for go. Don't start implementation until I say go. Once I do, set the state to `implementing`, and hand over to `flow-implement`.

If I change the plan, update the record and show me what changed.
