#!/bin/bash

input=$(cat)

# --- Data extraction ---
cwd=$(echo "$input" | jq -r '.workspace.current_dir // .cwd // "?"')
folder=$(basename "$cwd")
model=$(echo "$input" | jq -r '.model.display_name // "?"')
used_pct=$(echo "$input" | jq -r '.context_window.used_percentage // empty')

# --- Git branch ---
git_branch=$(git -C "$cwd" --no-optional-locks symbolic-ref --short HEAD 2>/dev/null)

# --- Progress bar ---
build_bar() {
  local pct="${1:-0}"
  local width=10
  local filled=$(echo "$pct $width" | awk '{printf "%d", ($1 / 100) * $2 + 0.5}')
  local empty=$(( width - filled ))
  local bar=""
  for ((i=0; i<filled; i++)); do bar="${bar}█"; done
  for ((i=0; i<empty; i++)); do bar="${bar}░"; done
  echo "$bar"
}

# --- Assemble output ---
parts=()

# Folder
parts+=("$(printf '\033[1;34m%s\033[0m' "$folder")")

# Git branch
if [ -n "$git_branch" ]; then
  parts+=("$(printf '\033[0;33m\xee\x82\xa0 %s\033[0m' "$git_branch")")
fi

# Model
parts+=("$(printf '\033[0;36m%s\033[0m' "$model")")

# Context bar
if [ -n "$used_pct" ]; then
  bar=$(build_bar "$used_pct")
  pct_str=$(printf "%.0f" "$used_pct")
  if (( $(echo "$used_pct >= 80" | bc -l) )); then
    color="\033[0;31m"
  elif (( $(echo "$used_pct >= 50" | bc -l) )); then
    color="\033[0;33m"
  else
    color="\033[0;32m"
  fi
  parts+=("$(printf "${color}%s %s%%\033[0m" "$bar" "$pct_str")")
fi

# Join with separator
sep="$(printf '\033[2m · \033[0m')"
out=""
for part in "${parts[@]}"; do
  if [ -z "$out" ]; then
    out="$part"
  else
    out="${out}${sep}${part}"
  fi
done

printf "%s" "$out"
