#!/usr/bin/env bash
# SessionStart: put the always-on rules, team memory and planning status into context.
set -u
proj="${CLAUDE_PROJECT_DIR:-$PWD}"
plugin="${CLAUDE_PLUGIN_ROOT:-$(cd "$(dirname "$0")/.." && pwd)}"

if [ -d "$plugin/rules" ]; then
  echo "## specsmith: always-on rules"
  for f in "$plugin"/rules/*.md; do
    [ -f "$f" ] && { cat "$f"; echo; }
  done
fi

if [ -f "$proj/memory/MEMORY.md" ]; then
  echo "## Team memory (memory/MEMORY.md)"
  cat "$proj/memory/MEMORY.md"
fi

if [ -f "$proj/docs/design/STATE.md" ]; then
  echo "## Planning state (docs/design/STATE.md)"
  sed -n '/^## Stages/,/^## Counters/p' "$proj/docs/design/STATE.md" | sed '$d'
  echo "Run /specsmith:plan-status for details, /specsmith:plan-start to continue."
elif [ -f "$proj/input/app-requirement.md" ]; then
  echo "## Planning: input/app-requirement.md found, planning not started. Run /specsmith:plan-start."
fi
if [ -f "$proj/docs/dev/DEV-STATE.md" ]; then
  echo "## Development state (docs/dev/DEV-STATE.md)"
  sed -n '/^## Milestones/,/^## Fingerprints/p' "$proj/docs/dev/DEV-STATE.md" | sed '$d'
  echo "Run /specsmith:dev-status for details, /specsmith:dev-start to continue."
elif [ -f "$proj/output/HANDOFF.md" ]; then
  echo "## Development: approved design found (output/HANDOFF.md), development not started. Run /specsmith:dev-start."
fi

if [ -f "$proj/docs/test/TEST-STATE.md" ]; then
  echo "## Testing state (docs/test/TEST-STATE.md)"
  sed -n '/^## Steps/,/^## Counters/p' "$proj/docs/test/TEST-STATE.md" | sed '$d'
  echo "Run /specsmith:test-status for details, /specsmith:test-start to continue."
fi
exit 0
