#!/usr/bin/env bash
# List daily memory files, except today's, that have no `## ddMMYY` anchor in
# docs/memory/history.md. Oldest first, one path per line.
set -euo pipefail

cd "$(git rev-parse --show-toplevel)"

# HARNESS_NOW (YYYY-MM-DD HH:MM, already Costa Rica time) fixes the clock for tests.
now=${HARNESS_NOW:-$(TZ=America/Costa_Rica date '+%Y-%m-%d %H:%M')}
today="${now:8:2}${now:5:2}${now:2:2}"
history=docs/memory/history.md

for file in docs/memory/[0-9][0-9][0-9][0-9][0-9][0-9].md; do
  [ -e "$file" ] || continue
  day=$(basename "$file" .md)
  [ "$day" = "$today" ] && continue
  if [ -f "$history" ] && grep -qx "## $day" "$history"; then continue; fi
  # Sort key YYMMDD so month and year boundaries order by real date.
  printf '%s %s\n' "${day:4:2}${day:2:2}${day:0:2}" "$file"
done | sort | cut -d' ' -f2
