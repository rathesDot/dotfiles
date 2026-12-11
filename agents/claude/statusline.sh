#!/bin/bash
# Claude Code status line: model, context use, and claude.ai usage limits.
input=$(cat)

model=$(printf '%s' "$input" | jq -r '.model.display_name // .model.id // "Claude"' 2>/dev/null)

fmt_limit() {
  # $1 = label, $2 = jq path to the window object
  local pct reset
  pct=$(printf '%s' "$input" | jq -r "$2.used_percentage // empty" 2>/dev/null)
  [ -z "$pct" ] && return
  reset=$(printf '%s' "$input" | jq -r "$2.resets_at // empty" 2>/dev/null)
  printf ' | %s %.0f%%' "$1" "$pct"
  if [ -n "$reset" ]; then
    printf ' (resets %s)' "$(date -r "$reset" '+%H:%M' 2>/dev/null || echo "$reset")"
  fi
}

out="$model"
out+="$(fmt_limit '5h' '.rate_limits.five_hour')"
out+="$(fmt_limit '7d' '.rate_limits.seven_day')"

[ -z "$(printf '%s' "$input" | jq -r '.rate_limits // empty' 2>/dev/null)" ] && out+=" | limits n/a"

printf '%s\n' "$out"
