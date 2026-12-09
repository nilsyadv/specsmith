#!/usr/bin/env bash
# Run Claude Code with this plugin loaded straight from the folder (no install needed).
# For a real install see README.md.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"

if ! command -v claude >/dev/null 2>&1; then
  echo "claude CLI not found. Install Claude Code first." >&2
  exit 1
fi

# Run this from the project you want to plan or build, e.g.:  /path/to/agent-skill/run.sh
exec claude --plugin-dir "$here" "$@"
