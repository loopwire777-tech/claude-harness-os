#!/bin/bash
# Stop hook: Claude can't call the task done while the test suite is red.
cd "$CLAUDE_PROJECT_DIR" || exit 0

if ! output=$(npm test 2>&1); then
  echo "Tests are failing, so you're not done:" >&2
  echo "$output" | grep -E 'FAIL|Tests ' >&2
  echo "Fix the code (never skip or delete the test), get npm test green, then finish." >&2
  exit 2
fi

exit 0
