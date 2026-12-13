#!/usr/bin/env bash
# Enforce the canvas rule across the repository: every saved QNA and every course
# guide must have a canvas that passes its check, and none may be stale.
# Exits 1 if any QNA or guide fails; prints one line per item.
# Usage: canvas-audit.sh [vault-dir]   (default vault: compendium)
set -uo pipefail

vault="${1:-compendium}"
here="$(dirname "$0")"
failed=0

# A QNA is <vault>/qna/<slug>/<slug>.md, in a folder of its own name beside its canvases.
for qna in "$vault"/qna/*/*.md; do
  [ -f "$qna" ] || continue
  [ "$(basename "$(dirname "$qna")")" = "$(basename "$qna" .md)" ] || continue
  if out="$("$here/qna-check.sh" "$qna" "$vault" 2>&1)"; then
    echo "ok: $qna"
  else
    echo "FAIL: $qna"; echo "$out" | sed 's/^/  /'; failed=$((failed + 1))
  fi
done

# A guide is <vault>/study/<course>/<name>/<name>.ipynb: the notebook sits in a
# folder of its own name (practicas/<slug>/<slug>.ipynb is one level deeper and not a guide).
for guide in "$vault"/study/*/*/*.ipynb; do
  [ -f "$guide" ] || continue
  dir="$(dirname "$guide")"
  [ "$(basename "$guide" .ipynb)" = "$(basename "$dir")" ] || continue
  course="$(basename "$(dirname "$dir")")"
  if out="$("$here/guide-check.sh" "$course" "$vault" 2>&1)"; then
    echo "ok: $guide"
  else
    echo "FAIL: $guide"; echo "$out" | sed 's/^/  /'; failed=$((failed + 1))
  fi
done

[ "$failed" -eq 0 ]
