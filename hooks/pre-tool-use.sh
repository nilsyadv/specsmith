#!/usr/bin/env bash
# PreToolUse (Bash): block clearly unsafe commands. Exit 2 = block, message on stderr.
set -u
input="$(cat)"

# Extract the command string from the JSON payload.
if command -v jq >/dev/null 2>&1; then
  cmd="$(printf '%s' "$input" | jq -r '.tool_input.command // empty')"
else
  cmd="$input"
fi

block() {
  echo "Blocked by pre-tool-use hook: $1. Ask the user to run it themselves if intended." >&2
  exit 2
}

case "$cmd" in
  *"rm -rf /"*|*"rm -rf ~"*|*"rm -rf \$HOME"*|*"rm -fr /"*) block "recursive delete of root or home" ;;
  *"git push --force"*|*"git push -f "*|*"git push -f"$) block "force push" ;;
  *"git reset --hard"*) block "hard reset can lose work" ;;
  *"git clean -fd"*|*"git clean -df"*) block "git clean deletes untracked files" ;;
  *"DROP TABLE"*|*"DROP DATABASE"*|*"drop table"*|*"drop database"*) block "destructive SQL" ;;
  *"chmod -R 777"*) block "world-writable permissions" ;;
  *"mkfs"*|*"dd if="*" of=/dev/"*) block "disk-destroying command" ;;
  *"curl "*"| sh"*|*"curl "*"| bash"*|*"wget "*"| sh"*|*"wget "*"| bash"*) block "piping a download into a shell" ;;
  *"--no-verify"*) block "skipping git hooks" ;;
esac

exit 0
