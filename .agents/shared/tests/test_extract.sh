# Tests for .agents/shared/sh/extract.sh
# shellcheck shell=bash

ex() { "$REPO_ROOT/.agents/shared/sh/extract.sh" "$@"; }

meta_keys_ok() {
  jq -e 'has("path") and has("format") and has("units") and has("unit_name") and has("tokens") and has("view") and has("outline")' "$1" >/dev/null ||
    fail "meta keys missing in $1: $(cat "$1")"
}

test_markdown_line_markers_and_outline() {
  vault_new; course_new demo
  local src="$COMPENDIUM_DIR/sources/demo/notes/a.md" out="$TEST_TMP/out"
  mkdir -p "$(dirname "$src")"
  { echo "# Uno"; for i in $(seq 2 60); do echo "linea $i"; done; echo "## Dos"; for i in $(seq 62 120); do echo "linea $i"; done; } >"$src"
  ex "$src" "$out" --course-root "$COMPENDIUM_DIR/sources/demo"
  local txt="$out/notes/a.md.txt" meta="$out/notes/a.md.meta.json"
  assert_eq "$(grep -c '^<<line ' "$txt")" 3
  assert_eq "$(grep '^<<line ' "$txt" | tr '\n' ' ')" "<<line 1>> <<line 51>> <<line 101>> "
  meta_keys_ok "$meta"
  assert_eq "$(jq -c '[.path, .format, .units, .unit_name, .view]' "$meta")" '["notes/a.md","md",120,"line",[]]'
  assert_eq "$(jq -c '.outline' "$meta")" '[{"title":"Uno","level":1,"start":1,"end":120},{"title":"Dos","level":2,"start":61,"end":120}]'
}

test_latin1_converted() {
  vault_new
  local src="$TEST_TMP/l.txt" out="$TEST_TMP/out"
  printf 'informaci\xf3n\n' >"$src"
  ex "$src" "$out"
  assert_contains "$out/l.txt.txt" "información"
  assert_eq "$(jq -r .unit_name "$out/l.txt.meta.json")" line
}

test_python_file() {
  vault_new
  local src="$TEST_TMP/m.py" out="$TEST_TMP/out"
  printf 'import numpy as np\nprint(1)\n' >"$src"
  ex "$src" "$out"
  assert_eq "$(head -n 1 "$out/m.py.txt")" "<<line 1>>"
  meta_keys_ok "$out/m.py.meta.json"
}

test_notebook_cells() {
  vault_new
  local src="$TEST_TMP/n.ipynb" out="$TEST_TMP/out"
  cat >"$src" <<'NB'
{"cells": [
 {"cell_type": "markdown", "metadata": {}, "source": ["# Regresión\n", "texto"]},
 {"cell_type": "code", "metadata": {}, "execution_count": 1, "source": "print(42)",
  "outputs": [{"output_type": "stream", "name": "stdout", "text": ["42\n"]},
              {"output_type": "display_data", "metadata": {}, "data": {"image/png": "AAAA", "text/plain": ["<Figure>"]}}]}
], "metadata": {}, "nbformat": 4, "nbformat_minor": 5}
NB
  ex "$src" "$out"
  local txt="$out/n.ipynb.txt"
  assert_contains "$txt" "<<cell 1>>"
  assert_contains "$txt" "<<cell 2>>"
  assert_contains "$txt" "print(42)"
  assert_contains "$txt" "42"
  assert_contains "$txt" "[imagen en la salida]"
  assert_eq "$(jq -c '[.units, .unit_name, .outline]' "$out/n.ipynb.meta.json")" '[2,"cell",[{"title":"Regresión","level":1,"start":1,"end":2}]]'
}

test_image_is_view_only() {
  vault_new
  local src="$TEST_TMP/fig.PNG" out="$TEST_TMP/out"
  printf '\x89PNG\r\n' >"$src"
  ex "$src" "$out"
  assert_eq "$(wc -c <"$out/fig.PNG.txt")" 0
  assert_eq "$(jq -c '[.format, .view, .tokens]' "$out/fig.PNG.meta.json")" '["png",[1],3000]'
}

test_xlsx_cells() {
  vault_new
  local src="$TEST_TMP/b.xlsx" out="$TEST_TMP/out"
  uv run -q --project "$REPO_ROOT" --group compile python - "$src" <<'PY' || skip "openpyxl not available"
import sys
from openpyxl import Workbook
wb = Workbook(); ws = wb.active; ws.title = "Datos"
ws["A1"] = 2; ws["A2"] = 3; ws["A3"] = "=A1+A2"
wb.create_sheet("Otra")["B2"] = "hola"
wb.save(sys.argv[1])
PY
  ex "$src" "$out"
  local txt="$out/b.xlsx.txt"
  assert_contains "$txt" "<<sheet Datos>>"
  assert_contains "$txt" "Datos!A1 = 2"
  assert_contains "$txt" "Datos!A3 = "
  assert_contains "$txt" "⟨=A1+A2⟩"
  assert_contains "$txt" "Otra!B2 = hola"
  assert_eq "$(jq -c '[.units, .unit_name]' "$out/b.xlsx.meta.json")" '[2,"sheet"]'
}

test_pdf_pages() {
  if ! command -v pdftotext >/dev/null || ! command -v pdfinfo >/dev/null || ! command -v pdftoppm >/dev/null; then
    skip "poppler-utils not installed"
  fi
  vault_new
  local src="$TEST_TMP/d.pdf" out="$TEST_TMP/out"
  uv run -q --project "$REPO_ROOT" --group compile python - "$src" <<'PY'
import sys
lines = ["Texto largo de la pagina uno. " * 12, "x"]
objs = []
kids = []
for i, t in enumerate(lines):
    stream = f"BT /F1 9 Tf 20 700 Td ({t}) Tj ET".encode()
    objs.append(b"<< /Length %d >>\nstream\n" % len(stream) + stream + b"\nendstream")
    kids.append(len(objs))
n_font = len(objs) + 1
pages = []
for c in kids:
    pages.append(f"<< /Type /Page /Parent {n_font + 1 + len(kids)} 0 R /MediaBox [0 0 612 792] /Contents {c} 0 R /Resources << /Font << /F1 {n_font} 0 R >> >> >>".encode())
objs.append(b"<< /Type /Font /Subtype /Type1 /BaseFont /Helvetica >>")
first_page = len(objs) + 1
objs += pages
kids_ref = " ".join(f"{first_page + i} 0 R" for i in range(len(pages)))
objs.append(f"<< /Type /Pages /Kids [{kids_ref}] /Count {len(pages)} >>".encode())
objs.append(f"<< /Type /Catalog /Pages {len(objs)} 0 R >>".encode())
out = b"%PDF-1.4\n"
offs = []
for i, o in enumerate(objs, 1):
    offs.append(len(out))
    out += b"%d 0 obj\n" % i + o + b"\nendobj\n"
x = len(out)
out += b"xref\n0 %d\n0000000000 65535 f \n" % (len(objs) + 1)
out += b"".join(b"%010d 00000 n \n" % o for o in offs)
out += b"trailer\n<< /Size %d /Root %d 0 R >>\nstartxref\n%d\n%%%%EOF\n" % (len(objs) + 1, len(objs), x)
open(sys.argv[1], "wb").write(out)
PY
  ex "$src" "$out"
  assert_contains "$out/d.pdf.txt" "<<page 1>>"
  assert_contains "$out/d.pdf.txt" "<<page 2>>"
  assert_eq "$(jq -c '[.units, .unit_name, .view]' "$out/d.pdf.meta.json")" '[2,"page",[2]]'
  [ -f "$out/d.pdf.view/2.png" ] || fail "page 2 not rendered"
}

test_unsupported_extension() {
  vault_new
  printf 'x' >"$TEST_TMP/a.zip"
  assert_exit 1 ex "$TEST_TMP/a.zip" "$TEST_TMP/out"
}
