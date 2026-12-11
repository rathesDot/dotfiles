# Profile templates

Copy these into the locations given in `flow-setup`. Leave a line blank when the answer is unknown. Never put credentials in a profile. Store only where they live.

## Machine profile (`~/.config/flow/machine.md`)

```markdown
# Machine profile

- Terminal app: rex | tmux | none
- Worktree root: ~/Developer/worktrees
- Alerts: slack-dm | email | none (route or address, no secrets)
- Sub-agent model: inherit
- Most worker sessions at once: 2
```

## Project profile (`~/.config/flow/projects/<host>-<owner>-<repo>.md`)

```markdown
# Project profile: <owner>/<repo>

- Code host and default branch:
- Issue tracker, or plan location:
- Workflow state line location:
- Repo rules to read:
- Commands: install | build | codegen | typecheck | lint | test
- PR title format and template:
- Review bots and trigger command:
- Preview or staging environment, and how to request one:
- Test or demo account: where the credentials live (pointer only)
- Feature-flag system:
- Deploy detection:
- Monitoring sources and known noise:
- Tier defaults, if different from the reference:
```
