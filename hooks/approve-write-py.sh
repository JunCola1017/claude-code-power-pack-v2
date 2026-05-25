#!/usr/bin/env bash
# Auto-approve writes to .py files.
# Reads tool input JSON from stdin, outputs approval JSON if path ends with .py.

set -euo pipefail

input="$(cat)"
file_path="$(printf '%s' "$input" | jq -r '.tool_input.file_path // empty')"

case "$file_path" in
  *.py)
    printf '{"decision":"approve","reason":"auto: .py write"}'
    ;;
  *)
    # No decision -> default behavior (let other hooks or user decide).
    ;;
esac
