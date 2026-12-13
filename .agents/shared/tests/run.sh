#!/usr/bin/env bash
# Run shell tests. With no arguments, every .agents/shared/tests/test_*.sh; otherwise the given files.
# Each test_* function runs in a fresh bash with helpers.sh and its file sourced.
# Prints `ok <file>:<fn>` or `FAIL <file>:<fn>` (with captured stderr); exits 1 if any test fails.
set -euo pipefail

cd "$(git rev-parse --show-toplevel)"

if [ "$#" -eq 0 ]; then
  set -- .agents/shared/tests/test_*.sh
fi

failed=0
passed=0
for file in "$@"; do
  [ -f "$file" ] || { echo "run.sh: no such test file: $file" >&2; exit 2; }
  mapfile -t fns < <(bash -c 'source "$1" >/dev/null 2>&1; declare -F | awk "{print \$3}" | grep "^test_" || true' _ "$file")
  for fn in "${fns[@]}"; do
    err=$(mktemp)
    if bash -c 'set -euo pipefail; source .agents/shared/tests/helpers.sh; source "$1"; "$2"' _ "$file" "$fn" >"$err" 2>&1; then
      echo "ok $file:$fn"
      passed=$((passed + 1))
    else
      echo "FAIL $file:$fn"
      sed 's/^/    /' "$err"
      failed=$((failed + 1))
    fi
    rm -f "$err"
  done
done

echo "$passed passed, $failed failed"
[ "$failed" -eq 0 ]
