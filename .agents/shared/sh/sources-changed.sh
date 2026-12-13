#!/usr/bin/env bash
# Print each changed Course (Source Material differs from its Source Index), one per line, sorted.
# Usage: sources-changed.sh [<course>]. Writes nothing.
set -euo pipefail

# shellcheck source=.agents/shared/sh/compile-common.sh
source "$(dirname "${BASH_SOURCE[0]}")/compile-common.sh"

[ "$#" -le 1 ] || die 2 "usage: sources-changed.sh [<course>]"
case ${1:-} in -*) die 2 "unknown flag: $1" ;; esac

if [ "$#" -eq 1 ]; then
  courses=$(resolve_course "$1")
else
  courses=$(list_courses)
fi

while IFS= read -r course; do
  [ -n "$course" ] || continue
  current=$(list_files "$course")
  indexed=$(read_index "$course")
  [ "$current" = "$indexed" ] || printf '%s\n' "$course"
done <<<"$courses"
