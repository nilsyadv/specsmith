#!/usr/bin/env bash
# PostToolUse (Edit|Write): run the language's formatter on the edited file, if installed.
# Never fails the session: formatting is best-effort.
set -u
input="$(cat)"

if command -v jq >/dev/null 2>&1; then
  file="$(printf '%s' "$input" | jq -r '.tool_input.file_path // empty')"
else
  file="$(printf '%s' "$input" | sed -n 's/.*"file_path"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' | head -n1)"
fi

[ -n "$file" ] && [ -f "$file" ] || exit 0

have() { command -v "$1" >/dev/null 2>&1; }

case "$file" in
  *.go)
    if have goimports; then goimports -w "$file"; elif have gofmt; then gofmt -w "$file"; fi ;;
  *.py)
    if have ruff; then ruff format "$file" >/dev/null 2>&1; elif have black; then black -q "$file"; fi ;;
  *.ts|*.tsx|*.js|*.jsx|*.json|*.css|*.md)
    if have prettier; then prettier --write "$file" >/dev/null 2>&1; fi ;;
  *.rs)
    have rustfmt && rustfmt "$file" ;;
  *.sh)
    : ;;
esac

exit 0
