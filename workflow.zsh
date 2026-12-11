# Rex project and task workflow. oh-my-zsh loads this from $DOTFILES (ZSH_CUSTOM).
#
# zproject            Run once in a Rex session, from the project folder. Names the
#                     session after the folder and renames the first window Orchestrator.
# ztask NAME          Run from the main worktree. Fetches origin and creates a worktree at
#                     ~/Developer/worktrees/<repo>/<name>, branched from origin's default
#                     branch. Opens a window labelled "— NAME" in this session, and tells
#                     that window where replies go.
# zreport MESSAGE     Run inside a task window. Sends MESSAGE to the Orchestrator's pane.

zproject() {
  if [ -z "$REX_BLOCK" ]; then
    echo "zproject: run this inside a Rex pane" >&2
    return 1
  fi
  local session_id window_id
  session_id=$(rex block inspect "$REX_BLOCK" --json | jq -r '.session_id') || return 1
  window_id=$(rex block inspect "$REX_BLOCK" --json | jq -r '.block.window_id') || return 1
  rex session rename "$session_id" "$(basename "$PWD")" && rex window rename "$window_id" Orchestrator
}

ztask() {
  if [ -z "$1" ]; then
    echo "usage: ztask <branch-or-ticket>" >&2
    return 1
  fi

  local main_tree top name folder repo wt_path base
  top=$(git rev-parse --show-toplevel 2>/dev/null) || { echo "ztask: not inside a git repo" >&2; return 1; }
  main_tree=$(git worktree list --porcelain | sed -n 's/^worktree //p' | head -n 1)
  if [ "$top" != "$main_tree" ]; then
    echo "ztask: run this from the main worktree ($main_tree)" >&2
    return 1
  fi

  name=$(printf '%s' "$1" | tr '[:upper:]' '[:lower:]')
  folder=$(printf '%s' "$name" | tr '/' '-')
  repo=$(basename "$top")
  wt_path="$HOME/Developer/worktrees/$repo/$folder"

  if [ -e "$wt_path" ]; then
    echo "ztask: $wt_path already exists" >&2
    return 1
  fi

  git fetch --quiet origin || { echo "ztask: git fetch origin failed" >&2; return 1; }
  base=$(git symbolic-ref --quiet --short refs/remotes/origin/HEAD) \
    || { echo "ztask: origin's default branch is not set (run: git remote set-head origin -a)" >&2; return 1; }

  mkdir -p "$(dirname "$wt_path")"
  if git show-ref --verify --quiet "refs/heads/$name"; then
    # Existing local branch: keep its commits as they are
    git worktree add "$wt_path" "$name" || return 1
  else
    # New branch: start from the latest default branch on origin
    git worktree add --no-track -b "$name" "$wt_path" "$base" || return 1
    git config "branch.$name.ztaskCreated" true
  fi

  if [ -z "$REX_BLOCK" ]; then
    echo "ztask: worktree created at $wt_path (not inside Rex, so no window opened)" >&2
    return 0
  fi
  rex window new "— $name" --cwd "$wt_path" --env "ORCHESTRATOR_BLOCK=$REX_BLOCK"
}

zreport() {
  if [ -z "$ORCHESTRATOR_BLOCK" ]; then
    echo "zreport: no Orchestrator is set for this window" >&2
    return 1
  fi
  rex send -b "$ORCHESTRATOR_BLOCK" "[$(basename "$PWD")] $*" && rex send-key -b "$ORCHESTRATOR_BLOCK" enter
}
