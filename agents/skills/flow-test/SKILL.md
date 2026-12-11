---
name: flow-test
description: Proves each acceptance criterion of a flow task at the depth its tier requires, using red-green proofs, behaviour-preservation checks, an independent verifier, and a preview where needed. Posts a per-criterion verification report to the PR. Use after implementation, before review.
---

# Flow test

Shows that each acceptance criterion holds. A criterion counts as verified only with evidence.

## Depth by tier

Use the verification depth in `~/.dotfiles/agents/skills/flow/references/tiers.md`, unless the plan changes it.

## Per-criterion checks

1. **Red-green.** For each behavioural criterion, add or find a test that fails on the base branch and passes on the head branch. Record both results.
2. **Behaviour preservation.** For a refactor, show the same outputs before and after on the same inputs. Characterization tests count.
3. **Independent verifier.** Send the criteria and the way to run the app to the `flow-verifier` sub-agent. Don't send it the diff or the plan. It tries to break each criterion from the outside.
4. **Preview or staging.** Where the tier requires it, check the change on the preview or staging environment from the profile.
5. **Hand-check list.** List what only I can check, with exact steps.

## Statuses

Every criterion gets one status:

- `pass`: evidence shows it holds
- `fail`: evidence shows it doesn't
- `flaky`: results change between runs
- `not_exercised`: no check ran

Never describe a skipped or `not_exercised` criterion as verified.

## Report

Post the verification report to the PR, with one row per criterion, its status, and the evidence. Include the hand-check list. Then set the state to `reviewing`, and hand over to `flow-review`.

If any criterion is `fail` or `flaky`, send the failure back to `flow-implement` as a fix, and don't move on.
