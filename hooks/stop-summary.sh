#!/usr/bin/env bash
# At session end, print a summary of files changed (if inside a git repo).

set -euo pipefail

# Only run if we're inside a git repository.
if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  exit 0
fi

changed="$(git status --porcelain 2>/dev/null || true)"
if [ -z "$changed" ]; then
  exit 0
fi

count="$(printf '%s\n' "$changed" | wc -l | tr -d ' ')"

printf '\n--- session summary ---\n'
printf 'changed files: %s\n' "$count"
printf '%s\n' "$changed" | sed 's/^/  /'
printf '\n'

exit 0
