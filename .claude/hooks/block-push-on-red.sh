#!/bin/bash
# PreToolUse hook for Bash: no git push while the test suite is red.
command=$(cat | jq -r '.tool_input.command // empty')

if echo "$command" | grep -Eq '\bgit\b.*\bpush\b'; then
  cd "$CLAUDE_PROJECT_DIR" || exit 2
  if ! output=$(npm test 2>&1); then
    echo "BLOCKED: tests are failing, so this push is not allowed." >&2
    echo "$output" | grep -E 'FAIL|Tests ' >&2
    echo "Fix the failing test, run npm test until it is green, then push." >&2
    exit 2
  fi
fi

exit 0
