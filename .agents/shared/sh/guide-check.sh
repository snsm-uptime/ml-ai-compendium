#!/usr/bin/env bash
# Check the canvas of a course guide made by /create-guide.
# A guide is backed by compendium/study/<course>/<name>/guide-<course>-<YYYYMMDDHHMM>.canvas,
# next to the guide notebook <name>.ipynb.
# Errors (exit 1): no such canvas, a Concept of the course pool missing from it,
# or canvas-check.sh failing (invalid JSON, broken links, or stale Concepts).
# Usage: guide-check.sh <course> [vault-dir]   (default vault: compendium)
set -euo pipefail

course="${1:-}"
vault="${2:-compendium}"
[ -n "$course" ] || { echo "usage: guide-check.sh <course> [vault-dir]" >&2; exit 2; }

canvas="$(ls -1 "$vault/study/$course/"*/"guide-$course-"[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9].canvas 2>/dev/null | tail -1 || true)"
if [ -z "$canvas" ]; then
  echo "error: no guide canvas for $course: expected $vault/study/$course/<name>/guide-$course-<YYYYMMDDHHMM>.canvas"
  exit 1
fi

errors=0

# The course pool is the set of Concepts the guide teaches; the canvas must draw
# every one of them.
pool="$(python3 -I .agents/skills/qna-ipynb/scripts/select_context.py --course "$course" --filter-only --top 500 --max-concepts 500 --json \
  | python3 -I -c 'import json, sys; [print(c["slug"]) for c in json.load(sys.stdin)["concepts"]]')"
while IFS= read -r slug; do
  [ -n "$slug" ] || continue
  grep -qF "\"concepts/$slug.md\"" "$canvas" || { echo "error: guide canvas $canvas does not draw concept: $slug"; errors=$((errors + 1)); }
done <<<"$pool"

canvas_out="$(.agents/shared/sh/canvas-check.sh "$canvas" "$vault" 2>&1)" || { echo "$canvas_out"; errors=$((errors + 1)); }

if [ "$errors" -eq 0 ]; then
  echo "ok: $canvas"
fi
[ "$errors" -eq 0 ]
