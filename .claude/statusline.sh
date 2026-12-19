#!/usr/bin/env bash
# Claude Code status line: model, git branch, and token usage for this session.
# Claude Code pipes a JSON blob describing the session to stdin.

input=$(cat)

model=$(echo "$input" | jq -r '.model.display_name // "unknown"')
dir=$(echo "$input" | jq -r '.workspace.current_dir // .cwd // "."')
in_tokens=$(echo "$input" | jq -r '.context_window.total_input_tokens // 0')
out_tokens=$(echo "$input" | jq -r '.context_window.total_output_tokens // 0')
cost=$(echo "$input" | jq -r '.cost.total_cost_usd // 0')

branch=$(git -C "$dir" symbolic-ref --short HEAD 2>/dev/null || git -C "$dir" rev-parse --short HEAD 2>/dev/null)
[ -z "$branch" ] && branch="no git"

total=$((in_tokens + out_tokens))

# Format a number as 1.2k / 3.4M
fmt() {
  awk -v n="$1" 'BEGIN {
    if (n >= 1000000) printf "%.1fM", n/1000000;
    else if (n >= 1000) printf "%.1fk", n/1000;
    else printf "%d", n;
  }'
}

CYAN=$'\033[36m'; GREEN=$'\033[32m'; YELLOW=$'\033[33m'; DIM=$'\033[2m'; RESET=$'\033[0m'

printf "%s🤖 %s%s ${DIM}|${RESET} %s🌿 %s%s ${DIM}|${RESET} %s🔥 %s tokens${RESET} ${DIM}(in %s / out %s)${RESET} ${DIM}|${RESET} 💰 \$%.2f\n" \
  "$CYAN" "$model" "$RESET" \
  "$GREEN" "$branch" "$RESET" \
  "$YELLOW" "$(fmt "$total")" "$(fmt "$in_tokens")" "$(fmt "$out_tokens")" \
  "$cost"
