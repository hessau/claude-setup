#!/usr/bin/env bash
# Installs the global Claude setup on this computer, Mac or Linux. Safe to run again after a git pull.
#
#   ./install.sh                        skills, agents, status line and settings
#   ./install.sh --with-account-skills  also the two skills that normally come with your Claude account
#
# A file that would change is first copied to ~/.claude/backups/claude-setup-<date>/.
# Settings you already have on this computer are kept.
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
target=${CLAUDE_CONFIG_DIR:-$HOME/.claude}
backup="$target/backups/claude-setup-$(date +%Y%m%d-%H%M%S)"

with_account=no
case "${1:-}" in
  "") ;;
  --with-account-skills) with_account=yes ;;
  *) echo "Unknown option: $1" >&2; exit 2 ;;
esac
for tool in jq bc; do
  command -v "$tool" >/dev/null || { echo "$tool is missing. Install it first. Mac: brew install $tool. Ubuntu or Debian: sudo apt install $tool" >&2; exit 1; }
done
if [ -f "$target/settings.json" ] && ! jq -e 'type == "object"' "$target/settings.json" >/dev/null 2>&1; then
  echo "$target/settings.json is not valid. Fix it first. Nothing was changed." >&2; exit 1
fi

put() { # put <source file> <path inside the Claude folder>
  local to="$target/$2"
  if cmp -s "$1" "$to"; then return; fi
  if [ -e "$to" ]; then
    mkdir -p "$(dirname "$backup/$2")"; cp -p "$to" "$backup/$2"; echo "updated  $2"
  else
    echo "added    $2"
  fi
  mkdir -p "$(dirname "$to")"; cp "$1" "$to"
}
put_all() { # put_all <source folder> <folder inside the Claude folder>
  while IFS= read -r -d '' file; do put "$file" "$2/${file#"$1"/}"; done < <(find "$1" -type f ! -name .DS_Store -print0)
}

put_all "$here/global/skills" skills
put_all "$here/global/agents" agents
[ "$with_account" = no ] || put_all "$here/account/skills" skills
put "$here/global/statusline-command.sh" statusline-command.sh

current=$(mktemp); merged=$(mktemp); trap 'rm -f "$current" "$merged"' EXIT
if [ -f "$target/settings.json" ]; then jq . "$target/settings.json" >"$current"; else echo '{}' >"$current"; fi
jq -s --arg script "$target/statusline-command.sh" \
  '.[0] + {statusLine: {type: "command", command: ("bash " + ($script | @sh))}} + .[1]' \
  "$here/global/settings.json" "$current" >"$merged"
if ! cmp -s "$current" "$merged"; then put "$merged" settings.json; fi

[ ! -d "$backup" ] || echo "Older versions saved in $backup"
echo "Done. Start a new Claude session to use it."
