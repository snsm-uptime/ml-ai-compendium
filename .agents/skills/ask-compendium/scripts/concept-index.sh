#!/usr/bin/env bash
# Print one tab-separated line per Concept:
# slug, title, aliases, tags, courses, dependencies, links, summary.
# Usage: concept-index.sh [concepts-dir]   (default: compendium/concepts)
set -euo pipefail

dir="${1:-compendium/concepts}"
[ -d "$dir" ] || { echo "concept-index.sh: no such directory: $dir" >&2; exit 2; }

printf 'slug\ttitle\taliases\ttags\tcourses\tdependencies\tlinks\tsummary\n'
for f in "$dir"/*.md; do
  awk -v slug="$(basename "$f" .md)" '
    function val(line) { sub(/^[a-z]+: */, "", line); gsub(/^\[|\]$/, "", line); return line }
    NR == 1 && /^---$/ { fm = 1; next }
    fm && /^---$/      { fm = 0; next }
    fm && /^aliases:/      { aliases = val($0) }
    fm && /^tags:/         { tags = val($0) }
    fm && /^courses:/      { courses = val($0) }
    fm && /^dependencies:/ { deps = val($0) }
    fm && /^links:/        { links = val($0) }
    !fm && /^# / && title == "" { title = substr($0, 3); next }
    !fm && title != "" && summary == "" && /^> / && !/^> \[!/ { summary = substr($0, 3) }
    END { printf "%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\n", slug, title, aliases, tags, courses, deps, links, summary }
  ' "$f"
done
