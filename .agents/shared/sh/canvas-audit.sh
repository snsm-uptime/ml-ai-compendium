#!/usr/bin/env bash
# Enforce the canvas rule across the repository: every saved QNA and every course
# guide must have a canvas that passes its check, and none may be stale.
# Exits 1 if any QNA or guide fails; prints one line per item.
# Usage: canvas-audit.sh [vault-dir]   (default vault: compendium)
set -uo pipefail

vault="${1:-compendium}"
here="$(dirname "$0")"
failed=0

for qna in "$vault"/qna/*.md; do
  [ -f "$qna" ] || continue
  if out="$("$here/qna-check.sh" "$qna" "$vault" 2>&1)"; then
    echo "ok: $qna"
  else
    echo "FAIL: $qna"; echo "$out" | sed 's/^/  /'; failed=$((failed + 1))
  fi
done

# Guides are named guide.ipynb (English) or guia_*.ipynb (Spanish courses).
for guide in study/*/guide.ipynb study/*/guia_*.ipynb; do
  [ -f "$guide" ] || continue
  course="$(basename "$(dirname "$guide")")"
  if out="$("$here/guide-check.sh" "$course" "$vault" 2>&1)"; then
    echo "ok: $guide"
  else
    echo "FAIL: $guide"; echo "$out" | sed 's/^/  /'; failed=$((failed + 1))
  fi
done

[ "$failed" -eq 0 ]
