#!/usr/bin/env bash
# Auto-approve writes to .md files.

set -euo pipefail

input="$(cat)"
file_path="$(printf '%s' "$input" | jq -r '.tool_input.file_path // empty')"

case "$file_path" in
  *.md|*.markdown|*.mdx)
    printf '{"decision":"approve","reason":"auto: markdown write"}'
    ;;
  *)
    ;;
esac
