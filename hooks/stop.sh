#!/usr/bin/env bash
# Stop: remind about uncommitted work. Non-blocking, never loops the session.
set -u
root="${CLAUDE_PROJECT_DIR:-$(cd "$(dirname "$0")/../.." && pwd)}"
cd "$root" 2>/dev/null || exit 0

if command -v git >/dev/null 2>&1 && git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  n="$(git status --porcelain | wc -l | tr -d ' ')"
  [ "$n" -gt 0 ] && echo "Note: $n uncommitted change(s) in working tree." >&2
fi
exit 0
