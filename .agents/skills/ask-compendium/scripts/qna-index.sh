#!/usr/bin/env bash
# Print one tab-separated line per saved QNA:
# slug, question, aliases, concepts, validated.
# A QNA is <qna-dir>/<slug>/<slug>.md: it sits in a folder of its own name, beside its canvases.
# Usage: qna-index.sh [qna-dir]   (default: compendium/qna)
set -euo pipefail

dir="${1:-compendium/qna}"
printf 'slug\tquestion\taliases\tconcepts\tvalidated\n'
[ -d "$dir" ] || exit 0
for f in "$dir"/*/*.md; do
  [ -e "$f" ] || continue
  [ "$(basename "$(dirname "$f")")" = "$(basename "$f" .md)" ] || continue
  awk -v slug="$(basename "$f" .md)" '
    function val(line) { sub(/^[a-z]+: */, "", line); gsub(/^\[|\]$/, "", line); return line }
    NR == 1 && /^---$/ { fm = 1; next }
    fm && /^---$/ { exit }
    fm && /^question:/  { question = val($0) }
    fm && /^aliases:/   { aliases = val($0) }
    fm && /^concepts:/  { concepts = val($0) }
    fm && /^validated:/ { validated = val($0) }
    END { printf "%s\t%s\t%s\t%s\t%s\n", slug, question, aliases, concepts, validated }
  ' "$f"
done
