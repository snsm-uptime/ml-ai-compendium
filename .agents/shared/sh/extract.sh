#!/usr/bin/env bash
# Extract one Source Material file to text with position markers (research R5).
# Usage: extract.sh <file> <out-dir> [--course-root <dir>]
# Writes <out-dir>/<rel>.txt, <out-dir>/<rel>.meta.json and, for pages or slides to view,
# <out-dir>/<rel>.view/<N>.png. <rel> is the path relative to --course-root (default: the
# file name). Exits 1 on an unsupported extension or a tool failure.
set -euo pipefail

# shellcheck source=.agents/shared/sh/compile-common.sh
source "$(dirname "${BASH_SOURCE[0]}")/compile-common.sh"
export LC_ALL=C.UTF-8

usage="usage: extract.sh <file> <out-dir> [--course-root <dir>]"
args=() root=""
while [ "$#" -gt 0 ]; do
  case $1 in
    --course-root) [ "$#" -ge 2 ] || die 2 "$usage"; root=${2%/}; shift 2 ;;
    -*) die 2 "unknown flag: $1" ;;
    *) args+=("$1"); shift ;;
  esac
done
[ "${#args[@]}" -eq 2 ] || die 2 "$usage"
file=${args[0]} out=${args[1]%/}
[ -f "$file" ] || die 1 "no such file: $file"

if [ -n "$root" ]; then
  abs_file=$(realpath "$file") abs_root=$(realpath "$root")
  case $abs_file in "$abs_root"/*) rel=${abs_file#"$abs_root"/} ;; *) die 2 "$file is not under $root" ;; esac
else
  rel=$(basename "$file")
fi

base=$(basename "$rel")
ext=""
case $base in ?*.*) ext=${base##*.}; ext=${ext,,} ;; esac

txt="$out/$rel.txt" meta="$out/$rel.meta.json" view_dir="$out/$rel.view"
mkdir -p "$(dirname "$txt")"
rm -rf "$view_dir"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

need_tool() {
  command -v "$1" >/dev/null 2>&1 || die 1 "missing tool $1 for .$ext (run .agents/shared/sh/compile-preflight.sh)"
}

# Defaults filled in by each format.
units=0 unit_name=line view_json='[]' outline_json='[]' unit_tokens_json='null'

# to_utf8 <in> <out>: copy, converting from latin1 when the file is not UTF-8.
to_utf8() {
  if iconv -f UTF-8 -t UTF-8 "$1" >/dev/null 2>&1; then cp "$1" "$2"; else iconv -f latin1 -t UTF-8 "$1" >"$2"; fi
}

# lines_with_markers <utf8-file>: `<<line N>>` before line 1, 51, 101, …
lines_with_markers() {
  awk '(NR - 1) % 50 == 0 { print "<<line " NR ">>" } { print }' "$1"
}

# md_outline <utf8-file>: headings (#, ##, ###) as outline JSON over line numbers.
md_outline() {
  awk -v total="$(wc -l <"$1")" '
    /^```/ { fence = !fence }
    !fence && /^#{1,3} / { match($0, /^#+/); n++; lvl[n] = RLENGTH; t = substr($0, RLENGTH + 2); gsub(/[ \t#]+$/, "", t); ttl[n] = t; st[n] = NR }
    END {
      if (total < 1) total = NR
      for (i = 1; i <= n; i++) {
        e = total
        for (j = i + 1; j <= n; j++) if (lvl[j] <= lvl[i]) { e = st[j] - 1; break }
        printf "%s\t%d\t%d\t%d\n", ttl[i], lvl[i], st[i], e
      }
    }' "$1" | jq -Rn '[inputs | split("\t") | {title: .[0], level: (.[1] | tonumber), start: (.[2] | tonumber), end: (.[3] | tonumber)}]'
}

# line_unit_tokens <utf8-file>: characters/4 per line as a JSON array.
line_unit_tokens() {
  awk '{ printf "%s%.2f", (NR > 1 ? "," : "["), (length($0) + 1) / 4 } END { if (NR == 0) printf "["; print "]" }' "$1"
}

text_file() { # text_file <utf8-file>
  lines_with_markers "$1" >"$txt"
  units=$(awk 'END { print NR }' "$1")
  unit_name=line
  unit_tokens_json=$(line_unit_tokens "$1")
}

# pdf_pages <pdf>: per-page text with <<page N>>, flags view pages, renders them.
pdf_pages() {
  local pdf=$1
  need_tool pdftotext; need_tool pdfinfo; need_tool pdftoppm
  units=$(pdfinfo "$pdf" 2>/dev/null | awk '/^Pages:/ { print $2 }')
  [ -n "$units" ] || die 1 "pdfinfo failed on $file"
  pdftotext -layout "$pdf" "$work/all.txt" || die 1 "pdftotext failed on $file"
  unit_name=page
  # Split on form feeds; count characters and math glyphs per page.
  awk -v RS='\f' -v units="$units" -v stats="$work/stats" '
    NR <= units {
      print "<<page " NR ">>"; print
      text = $0; gsub(/[ \t\n]/, "", text)
      chars = length(text)
      m = text; nm = gsub(/[α-ωΑ-Ω∑∫∂√≤≥∈∀∃→∞≈≠±×÷∇∏]|[\^_][{(A-Za-z0-9]/, "", m)
      printf "%d\t%d\t%d\n", NR, chars, nm > stats
    }' "$work/all.txt" >"$txt"
  view_json=$(awk -F'\t' '$2 < 200 || ($2 > 0 && $3 / $2 > 0.03) { print $1 }' "$work/stats" | jq -s -c .)
  unit_tokens_json=$(awk -F'\t' '{ a[$1] = ($2 + 0) / 4 } END { printf "["; for (i = 1; i <= '"$units"'; i++) printf "%s%.2f", (i > 1 ? "," : ""), a[i] + 0; print "]" }' "$work/stats")
  local n
  for n in $(jq -r '.[]' <<<"$view_json"); do
    mkdir -p "$view_dir"
    pdftoppm -r 150 -png -f "$n" -l "$n" -singlefile "$pdf" "$view_dir/$n" || die 1 "pdftoppm failed on $file page $n"
  done
}

soffice_pdf() { # soffice_pdf <file>: convert to PDF in $work, print its path
  need_tool soffice
  local profile="$work/lo-profile"
  soffice --headless "-env:UserInstallation=file://$profile" --convert-to pdf --outdir "$work/pdf" "$1" >/dev/null 2>&1 ||
    die 1 "soffice failed on $file"
  local f
  f=$(find "$work/pdf" -name '*.pdf' | head -n 1)
  [ -n "$f" ] || die 1 "soffice produced no PDF for $file"
  printf '%s\n' "$f"
}

case $ext in
  md | txt | py | csv)
    to_utf8 "$file" "$work/in.txt"
    text_file "$work/in.txt"
    [ "$ext" = md ] && outline_json=$(md_outline "$work/in.txt")
    ;;
  docx)
    need_tool pandoc
    pandoc -f docx -t markdown --wrap=none "--extract-media=$out/$rel.media" "$file" -o "$work/in.txt" || die 1 "pandoc failed on $file"
    text_file "$work/in.txt"
    outline_json=$(md_outline "$work/in.txt")
    ;;
  ipynb)
    need_tool jq
    jq -r '
      def text(x): if x == null then "" elif (x | type) == "array" then x | join("") else x end;
      .cells | to_entries[] |
      "<<cell \(.key + 1)>>",
      "[\(.value.cell_type)]",
      text(.value.source),
      ( .value.outputs // [] | .[] |
        if .output_type == "stream" then "[salida]\n" + text(.text)
        elif (.data // {}) | has("text/plain") then "[salida]\n" + text(.data["text/plain"])
        elif .output_type == "error" then "[error] \(.ename): \(.evalue)"
        else empty end ),
      ( .value.outputs // [] | .[] | select((.data // {}) | keys | any(startswith("image/"))) | "[imagen en la salida]" ),
      ""' "$file" >"$txt" 2>"$work/err" || die 1 "jq failed on $file: $(cat "$work/err")"
    units=$(jq '.cells | length' "$file")
    unit_name=cell
    outline_json=$(jq -c '[.cells | to_entries[] | select(.value.cell_type == "markdown")
      | {n: (.key + 1), line: ((if (.value.source | type) == "array" then .value.source | join("") else .value.source end) | split("\n")[0])}
      | select(.line | test("^#{1,3} ")) | {title: (.line | sub("^#+ +"; "")), level: (.line | capture("^(?<h>#+)").h | length), start: .n}]
      | . as $o | [range(length) as $i | $o[$i] + {end: ([($o[$i + 1:][] | select(.level <= $o[$i].level) | .start - 1)] + ['"$units"'] | first)}]' "$file")
    ;;
  png | jpg | jpeg | gif | webp)
    : >"$txt"
    units=1 unit_name=image view_json='[1]'
    ;;
  xlsx)
    py xlsx_cells.py "$file" >"$txt" 2>"$work/err" || die 1 "xlsx_cells.py failed on $file: $(tail -n 3 "$work/err")"
    units=$(grep -c '^<<sheet ' "$txt" || true)
    unit_name=sheet
    outline_json=$(grep -n '^<<sheet ' "$txt" | awk -F: '{ sub(/^<<sheet /, "", $2); sub(/>>$/, "", $2); n++; printf "%s\t%d\n", $2, n }' |
      jq -Rn '[inputs | split("\t") | {title: .[0], level: 1, start: (.[1] | tonumber), end: (.[1] | tonumber)}]')
    ;;
  pptx)
    uv run -q --project "$REPO_DIR" --group compile markitdown "$file" >"$work/md.txt" 2>"$work/err" ||
      die 1 "markitdown failed on $file: $(tail -n 3 "$work/err")"
    sed -E 's/^<!-- Slide number: ([0-9]+) -->$/<<slide \1>>/' "$work/md.txt" >"$txt"
    units=$(grep -c '^<<slide ' "$txt" || true)
    unit_name=slide
    # Slide titles: the first `# ` heading after each slide marker.
    outline_json=$(awk '/^<<slide [0-9]+>>$/ { n = $2; sub(/>>/, "", n); got = 0; next } !got && /^# / { got = 1; printf "%s\t%d\n", substr($0, 3), n }' "$txt" |
      jq -Rn '[inputs | split("\t") | {title: .[0], level: 1, start: (.[1] | tonumber), end: (.[1] | tonumber)}]')
    math=$(py pptx_math.py "$file" 2>"$work/err") || die 1 "pptx_math.py failed on $file: $(tail -n 3 "$work/err")"
    if [ -n "$math" ]; then
      need_tool pdftoppm
      pdf=$(soffice_pdf "$file")
      view_json=$(printf '%s\n' "$math" | jq -s -c .)
      for n in $math; do
        mkdir -p "$view_dir"
        pdftoppm -r 150 -png -f "$n" -l "$n" -singlefile "$pdf" "$view_dir/$n" || die 1 "pdftoppm failed on $file slide $n"
      done
    fi
    unit_tokens_json=$(awk '/^<<slide [0-9]+>>$/ { n++; next } { c[n] += length($0) + 1 } END { printf "["; for (i = 1; i <= n; i++) printf "%s%.2f", (i > 1 ? "," : ""), c[i] / 4; print "]" }' "$txt")
    ;;
  pdf)
    pdf_pages "$file"
    outline_json=$(py pdf_outline.py "$file" 2>/dev/null || echo '[]')
    ;;
  ppt)
    need_tool pdftotext
    pdf=$(soffice_pdf "$file")
    pdf_pages "$pdf"
    ;;
  *)
    rm -f "$txt"
    die 1 "unsupported extension: .$ext ($file)"
    ;;
esac

chars=$(wc -m <"$txt")
tokens=$(jq -n --argjson c "$chars" --argjson v "$view_json" '($c / 4 | floor) + 3000 * ($v | length)')
jq -n --arg path "$rel" --arg format "$ext" --argjson units "${units:-0}" --arg unit_name "$unit_name" \
  --argjson tokens "$tokens" --argjson view "$view_json" --argjson outline "$outline_json" \
  --argjson unit_tokens "$unit_tokens_json" --arg source "$file" \
  '{path: $path, format: $format, units: $units, unit_name: $unit_name, tokens: $tokens, view: $view, outline: $outline, source: $source}
   + (if $unit_tokens == null then {} else {unit_tokens: $unit_tokens} end)' >"$meta"
