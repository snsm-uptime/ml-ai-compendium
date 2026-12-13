#!/usr/bin/env bash
# Check a QNA file before it is saved, or before a saved one is reused.
# Errors (exit 1): a missing frontmatter field, a wikilink that does not
# resolve under compendium/, or a cited Concept or Example missing from the
# `concepts`/`examples` lists.
# Warnings (exit 0): `stale: <slug>` for each listed Concept updated after
# the QNA's `validated` time.
# Usage: qna-check.sh <qna-file> [vault-dir]   (default vault: compendium)
set -euo pipefail

qna="${1:-}"
vault="${2:-compendium}"
[ -f "$qna" ] || { echo "usage: qna-check.sh <qna-file> [vault-dir]" >&2; exit 2; }

field() {
  awk -v key="$1" '
    NR == 1 && /^---$/ { fm = 1; next }
    fm && /^---$/ { exit }
    fm && index($0, key ":") == 1 { sub(/^[a-z]+: */, ""); gsub(/^\[|\]$/, ""); print; exit }
  ' "$qna"
}
list() { field "$1" | tr ',' '\n' | sed 's/^ *//; s/ *$//' | grep -v '^$' || true; }

errors=0
err() { echo "error: $*"; errors=$((errors + 1)); }

for key in question concepts created validated; do
  [ -n "$(field "$key")" ] || err "missing frontmatter field: $key"
done

concepts="$(list concepts)"
examples="$(list examples)"

# Every wikilink must resolve; every cited Concept or Example must be listed.
while IFS= read -r link; do
  target="${link%%[#|]*}"
  case "$target" in
    concepts/*) slug="${target#concepts/}"
      [ -f "$vault/$target.md" ] || err "unresolved link: [[$link]]"
      grep -qxF "$slug" <<<"$concepts" || err "cited but not in concepts: $slug" ;;
    examples/*) name="${target#examples/}"; name="${name%%/*}"
      [ -f "$vault/examples/$name/$name.ipynb" ] || err "unresolved link: [[$link]]"
      grep -qxF "$name" <<<"$examples" || err "cited but not in examples: $name" ;;
    *) [ -f "$vault/$target.md" ] || [ -f "$vault/$target" ] || err "unresolved link: [[$link]]" ;;
  esac
done < <(grep -o '\[\[[^]]*\]\]' "$qna" | sed 's/^\[\[//; s/\]\]$//' | sort -u)

# Every QNA links the canvas drawn for it: `## Visual` names
# qna/<slug>/<slug>-<YYYYMMDDHHMM>.canvas, a sibling of the QNA. That file must exist, draw every cited
# Concept, and pass canvas-check.sh, which also rejects a canvas its Concepts
# have outgrown.
slug="$(basename "$qna" .md)"
visual="$(grep -o "\[\[qna/$slug/$slug-[0-9]\{12\}\.canvas\]\]" "$qna" | head -1 | sed 's/^\[\[//; s/\]\]$//' || true)"
if [ -z "$visual" ]; then
  err "missing canvas link in ## Visual: [[qna/$slug/$slug-<YYYYMMDDHHMM>.canvas]]"
elif [ ! -f "$vault/$visual" ]; then
  err "linked canvas does not exist: $visual"
else
  for slug_c in $(printf '%s\n' "$concepts"); do
    grep -qF "\"concepts/$slug_c.md\"" "$vault/$visual" || err "canvas $visual does not draw concept: $slug_c"
  done
  canvas_out="$("$(dirname "$0")/canvas-check.sh" "$vault/$visual" "$vault" 2>&1)" || { echo "$canvas_out" | sed "s|^|canvas $visual: |"; errors=$((errors + 1)); }
fi

# Staleness: timestamps share the -06:00 offset, so they compare as strings.
validated="$(field validated)"
while IFS= read -r slug; do
  [ -n "$slug" ] || continue
  file="$vault/concepts/$slug.md"
  if [ ! -f "$file" ]; then err "listed Concept does not exist: $slug"; continue; fi
  updated="$(awk '/^updated:/ { sub(/^updated: */, ""); print; exit }' "$file")"
  [[ -n "$validated" && "$updated" > "$validated" ]] && echo "stale: $slug (updated $updated)"
done <<<"$concepts"

[ "$errors" -eq 0 ]
