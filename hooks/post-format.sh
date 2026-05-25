#!/usr/bin/env bash
# After Claude saves a file, run a formatter on it.

set -euo pipefail

input="$(cat)"
file_path="$(printf '%s' "$input" | jq -r '.tool_input.file_path // empty')"

# Skip if no file path or file doesn't exist.
[ -n "$file_path" ] || exit 0
[ -f "$file_path" ] || exit 0

case "$file_path" in
  *.py)
    command -v black >/dev/null 2>&1 && black --quiet "$file_path" >/dev/null 2>&1 || true
    ;;
  *.js|*.jsx|*.ts|*.tsx|*.json|*.md|*.yml|*.yaml)
    command -v prettier >/dev/null 2>&1 && prettier --write "$file_path" >/dev/null 2>&1 || true
    ;;
  *.rs)
    command -v rustfmt >/dev/null 2>&1 && rustfmt --quiet "$file_path" >/dev/null 2>&1 || true
    ;;
  *.go)
    command -v gofmt >/dev/null 2>&1 && gofmt -w "$file_path" >/dev/null 2>&1 || true
    ;;
esac

exit 0
