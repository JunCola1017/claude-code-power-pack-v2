#!/usr/bin/env bash
# Auto-approve common test commands.

set -euo pipefail

input="$(cat)"
command="$(printf '%s' "$input" | jq -r '.tool_input.command // empty')"

# Approve if the command starts with a known test runner.
case "$command" in
  pytest*|"python -m pytest"*|"python3 -m pytest"*)
    printf '{"decision":"approve","reason":"auto: pytest"}'
    ;;
  "npm test"*|"npm run test"*|"yarn test"*|"pnpm test"*)
    printf '{"decision":"approve","reason":"auto: node test"}'
    ;;
  "cargo test"*|"go test"*)
    printf '{"decision":"approve","reason":"auto: native test"}'
    ;;
  *)
    ;;
esac
