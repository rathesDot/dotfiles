# Tiers

A tier sets how deep verification goes and how long monitoring runs. Pick it during `flow-grill`. Projects can change these defaults in their profile, and a plan can change them for one task.

| Tier | Typical work | Verification depth | Monitoring window |
| --- | --- | --- | --- |
| Low | Copy, config, docs, or a one-line fix with no new logic | Typecheck, lint and existing tests pass. Each criterion has a test or a manual check. | 1 hour |
| Refactor | Same behaviour, different code | Behaviour preservation: same outputs before and after on the same inputs. Characterization tests are required. | 24 hours |
| Medium | New behaviour behind no flag, or a user-visible change | Red-green proof for each criterion. Independent verifier. Preview check if there's a UI. | 24 hours |
| High | Auth, payments, data changes, or anything risky to roll back | Everything in Medium, plus a staging check, a hand-check list for me, and a feature flag. | 72 hours |

These are first-draft defaults. Change them in the project profile.
