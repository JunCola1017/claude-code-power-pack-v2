#!/usr/bin/env bash
# Auto-approve common lint/format-check commands.

set -euo pipefail

input="$(cat)"
command="$(printf '%s' "$input" | jq -r '.tool_input.command // empty')"

case "$command" in
  ruff*|"python -m ruff"*)
    printf '{"decision":"approve","reason":"auto: ruff"}'
    ;;
  eslint*|"npx eslint"*)
    printf '{"decision":"approve","reason":"auto: eslint"}'
    ;;
  "prettier --check"*|"npx prettier --check"*)
    printf '{"decision":"approve","reason":"auto: prettier check"}'
    ;;
  "mypy"*|"pyright"*|"tsc --noEmit"*)
    printf '{"decision":"approve","reason":"auto: typecheck"}'
    ;;
  *)
    ;;
esac
