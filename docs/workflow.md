# Working setup

How this Mac is set up and how I work on projects. Read this first on a new machine.

## 1. New Mac

1. Follow the steps in the [README](../README.md): install Xcode tools, copy SSH keys, clone this repo to `~/.dotfiles`, then run `install.sh`.
2. `install.sh` runs `scripts/link.sh` (symlinks config), installs everything in the [Brewfile](../Brewfile), and makes Homebrew's zsh the default shell.
3. Sign in to the things that aren't handled by the repo:
   - `gh auth login`
   - Claude Code, Codex, and OpenCode
   - Rex, Herdr, Claude desktop, Granola, and Wispr Flow
   - MCP credentials, kept in Keychain or 1Password, never in git
4. Run `dotfiles doctor`. It checks links, Brewfile dependencies, `gh` login, repo cleanliness, and tracked secret-like files.

## 2. Keeping the repo in sync

| Command | What it does |
| --- | --- |
| `dotfiles` | Goes to the repo |
| `dotfiles doctor` | Read-only check of this Mac against the repo |
| `dotfiles sync` | `git pull --ff-only`, then re-links everything |

`scripts/link.sh` is safe to re-run. A real file that's in the way is moved to `<name>.bak.<timestamp>` before the symlink is made.

## 3. Agent configuration

| Path in repo | Linked to | Purpose |
| --- | --- | --- |
| `agents/AGENTS.md` | `~/.claude/CLAUDE.md`, `~/.codex/AGENTS.md`, `~/.config/opencode/AGENTS.md` | Shared instructions: commits, the Rex task workflow, and the delivery workflow |
| `agents/skills/flow*/` | `~/.claude/skills/`, `~/.codex/skills/`, `~/.config/opencode/skills/` | Delivery workflow skills (see section 5) |
| `agents/claude/agents/flow-*.md` | `~/.claude/agents/` | Delivery workflow sub-agents, Claude Code only |
| `agents/skills/commit/` | `~/.claude/skills/commit` | `/commit`: gitmoji, atomic commits, one-line messages, no attribution |
| `agents/claude/statusline.sh` | `~/.claude/statusline.sh` | Status line: model and usage limits |
| `agents/claude/settings.template.json` | copied to `~/.claude/settings.json` only if that file doesn't exist | Plugins, status line, UI settings |

Not tracked, on purpose:
- Claude's hooks. Superset, Rex, and Herdr install their own.
- `autoMode` and `skipDangerousModePermissionPrompt` in settings. They are machine- or work-specific.
- `~/.claude.json`, the Claude history file, `.aws`, `.railway`, `.npmrc`, `.mcp-auth`, and `settings.local.json`. The global gitignore in the repo covers these.

## 4. Working in Rex

The setup is one Rex session per project, with one window per task and panes for extra terminals inside that window.

| Thing | In Rex |
| --- | --- |
| Project | A session, named after the project folder |
| Orchestrator | The first window of the project session, on the main worktree |
| Task | A window labelled `— <branch>` (or `— <ticket ID>`), with its own worktree |
| Extra terminals for a task | Panes inside that task's window |

Worktrees live at `~/Developer/worktrees/<repo>/<folder>`. The folder is the lowercased branch name with `/` replaced by `-`. For example, `rathes/core-1234` gets the folder `rathes-core-1234`.

Commands, defined in [workflow.zsh](../workflow.zsh):

| Command | Run from | What it does |
| --- | --- | --- |
| `zproject` | Any Rex pane in the project folder | Names the session after the folder and renames the first window `Orchestrator` |
| `ztask <name>` | The Orchestrator, on the main worktree | Fetches origin, creates the worktree on a new branch from origin's default branch, opens a window labelled `— <branch>`, and sets `ORCHESTRATOR_BLOCK` in it. An existing local branch is used as it is. |
| `zreport <message>` | A task window | Sends `[<folder>] <message>` to the Orchestrator's pane and presses Enter |

### Starting and finishing a project

1. Open a Rex session for the project, `cd` into the project folder, and run `zproject`. This is a one-time step per session.
2. Work with the Orchestrator from there. It creates tasks with `ztask`, and it cleans them up when they're done.

The rules that agents follow for tasks, the Orchestrator, and cleanup are in `agents/AGENTS.md`. That file is linked to `~/.claude/CLAUDE.md`, `~/.codex/AGENTS.md`, and `~/.config/opencode/AGENTS.md`, so the same rules apply in every tool.

### Requirements

- Rex, with `REX_BLOCK` set in each pane (Rex sets it).
- `jq`, `gh`, and `git` (all in the Brewfile).

### Open items

- Cleanup isn't a command yet. The Orchestrator does it by hand, following the steps in `agents/AGENTS.md`.
- `ztask` opens task windows with focus. Change `rex window new` in `workflow.zsh` if you'd rather keep the Orchestrator focused.
- `zreport` sends one line. Multi-line replies have to be split up.
- The session name is the folder name exactly as it is on disk, so capitalization is kept.

## 5. Delivery workflow

A set of `flow` skills takes work from idea to merged PR, with a verification report and monitoring after the merge. They work in any project, because each project's details live in a profile outside git.

| Skill | Phase |
| --- | --- |
| `flow` | Entry point. Works out where the work stands from evidence, and routes it. `flow status` reports without changing anything. |
| `flow-setup` | First-run setup: detects tools, asks only what it can't detect, and saves profiles |
| `flow-grill` | Turns an idea into an approved plan, in numbered rounds of questions |
| `flow-implement` | Implements the plan in a worktree, with small commits and a ready PR |
| `flow-test` | Proves each acceptance criterion, and posts a verification report to the PR |
| `flow-review` | Runs review bots and reviewer sub-agents, and fixes real findings. At most three fix rounds. |
| `flow-ship` | Hands the PR back with a verdict and the hand-check list. I merge. |
| `flow-monitor` | Watches the rollout window, alerts on regression, and cleans up after a healthy rollout |
| `flow-worker` | Runs implement through monitor for one task in its own window |

### The plan gate

The plan is approved once, in `flow-grill`. After that, the work runs without check-ins until "PR ready with a verification report". It stops only for the cases listed in `flow`.

### Where things live

| What | Where |
| --- | --- |
| Machine profile (terminal app, worktree root, alerts, sub-agent model) | `~/.config/flow/machine.md` |
| Project profile (tracker, commands, PR rules, bots, environments, monitoring) | `~/.config/flow/projects/<host>-<owner>-<repo>.md` |
| Run log and in-flight list | `~/.local/state/flow/` |
| Plan record and `Workflow state:` line | The project's issue tracker or plan document |

Profiles are plain Markdown and live outside every repo, so nothing needs to be added to gitignore. Templates are in `agents/skills/flow/references/profile-templates.md`.

### Sub-agents and other tools

Claude Code uses the `flow-*` sub-agents. Codex and OpenCode don't have sub-agents, so the skills open a new pane running the same agent with the same brief. The commands for each terminal app are in `agents/skills/flow/references/terminal-apps.md`.

### Resetting

- To re-run setup, say `flow-setup --edit`. Profiles are edited in place.
- To forget a machine or project, delete its profile in `~/.config/flow`. The next run asks again.
- To clear the run log and in-flight list, delete files in `~/.local/state/flow/`. Check that no task is still in flight first.

### Tier defaults

See `agents/skills/flow/references/tiers.md`. The defaults there are a first draft, and a project profile can change them.
