#!/usr/bin/env bash
# PreToolUse (Edit|Write): block edits to files listed in docs/dev/frozen.txt.
# Exit 2 = block, message on stderr. This is a guardrail, not security: it cannot tell which
# agent is writing. The main session's sha256 check against the recorded hashes is the real control.
set -u
proj="${CLAUDE_PROJECT_DIR:-$PWD}"
list="$proj/docs/dev/frozen.txt"
[ -f "$list" ] || exit 0

input="$(cat)"
if command -v jq >/dev/null 2>&1; then
  file="$(printf '%s' "$input" | jq -r '.tool_input.file_path // .tool_input.path // empty')"
else
  file="$(printf '%s' "$input" | sed -n 's/.*"file_path"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' | head -1)"
fi
[ -n "$file" ] || exit 0

# Make the path relative to the project.
case "$file" in
  "$proj"/*) rel="${file#"$proj"/}" ;;
  /*) exit 0 ;;          # outside the project: not ours to judge
  *) rel="${file#./}" ;;
esac

while IFS= read -r pat || [ -n "$pat" ]; do
  pat="${pat%%#*}"                       # strip comments
  pat="$(printf '%s' "$pat" | sed 's/[[:space:]]*$//; s/^[[:space:]]*//')"
  [ -n "$pat" ] || continue
  case "$pat" in
    */\*\*) prefix="${pat%/\*\*}/"; case "$rel" in "$prefix"*) hit=1 ;; *) hit=0 ;; esac ;;
    *) case "$rel" in $pat) hit=1 ;; *) hit=0 ;; esac ;;
  esac
  if [ "$hit" = 1 ]; then
    echo "Blocked by frozen-guard: '$rel' is frozen (listed in docs/dev/frozen.txt). Approved designs and approved or locked tests change only through a gate or a test change request the user approves." >&2
    exit 2
  fi
done < "$list"
exit 0
