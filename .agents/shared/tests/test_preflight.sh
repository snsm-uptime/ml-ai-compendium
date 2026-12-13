# Tests for .agents/shared/sh/compile-preflight.sh
# shellcheck shell=bash

# A PATH that holds only the basic tools the script needs plus the stubs named.
stub_path() {
  STUB_BIN="$TEST_TMP/bin"
  mkdir -p "$STUB_BIN"
  local t
  for t in bash env cat sort find awk jq date stat cut sha256sum mkdir mktemp rm mv dirname basename tr grep sed head tail git uniq; do
    ln -sf "$(command -v "$t")" "$STUB_BIN/$t"
  done
  for t in "$@"; do
    printf '#!/bin/sh\nexit 0\n' >"$STUB_BIN/$t"
    chmod +x "$STUB_BIN/$t"
  done
}

# fake uv: `uv run --no-sync --group <g> …` succeeds only for groups in UV_GROUPS_OK
stub_uv() {
  cat >"$STUB_BIN/uv" <<'SH'
#!/bin/sh
g=""
while [ $# -gt 0 ]; do [ "$1" = --group ] && g=$2; shift; done
case " $UV_GROUPS_OK " in *" $g "*) exit 0 ;; *) exit 1 ;; esac
SH
  chmod +x "$STUB_BIN/uv"
}

pre() { PATH="$STUB_BIN" "$REPO_ROOT/.agents/shared/sh/compile-preflight.sh" "$@"; }

test_missing_pdftotext() {
  vault_new; course_new demo
  mkfile demo a.pdf 1 "2026-01-01 00:00:00"
  stub_path pdfinfo pdftoppm; stub_uv
  local out code=0
  out=$(UV_GROUPS_OK="compile" pre demo 2>&1) || code=$?
  assert_eq "$code" 3
  [[ $out == *"missing: pdftotext (needed for .pdf)"* ]] || fail "no missing line: $out"
  [[ $out == *"sudo apt install poppler-utils"* ]] || fail "no install line: $out"
  [[ $out != *"pdfinfo"* ]] || fail "pdfinfo reported: $out"
}

test_missing_group() {
  vault_new; course_new demo
  mkfile demo a.xlsx 1 "2026-01-01 00:00:00"
  stub_path; stub_uv
  local out code=0
  out=$(UV_GROUPS_OK="" pre demo 2>&1) || code=$?
  assert_eq "$code" 3
  [[ $out == *"uv sync --group compile"* ]] || fail "no group install line: $out"
}

test_markdown_only_passes() {
  vault_new; course_new demo
  mkfile demo a.md 1 "2026-01-01 00:00:00"
  stub_path; stub_uv
  UV_GROUPS_OK="" pre demo
}

test_unchanged_extensions_not_checked() {
  vault_new; course_new demo
  mkfile demo a.pdf 1 "2026-01-01 00:00:00"
  "$REPO_ROOT/.agents/shared/sh/sources-sync.sh" demo 2026-12-08T14:30-06:00 >/dev/null
  mkfile demo b.md 1 "2026-01-02 00:00:00"
  stub_path; stub_uv
  UV_GROUPS_OK="" pre demo
}

test_removed_pdf_not_checked() {
  vault_new; course_new demo
  mkfile demo a.pdf 1 "2026-01-01 00:00:00"
  "$REPO_ROOT/.agents/shared/sh/sources-sync.sh" demo 2026-12-08T14:30-06:00 >/dev/null
  rm "$COMPENDIUM_DIR/sources/demo/a.pdf"
  stub_path; stub_uv
  UV_GROUPS_OK="" pre demo
}

test_ipynb_needs_jq() {
  vault_new; course_new demo
  mkfile demo a.ipynb 1 "2026-01-01 00:00:00"
  stub_path; stub_uv
  UV_GROUPS_OK="" pre demo
}

test_examples_group() {
  vault_new
  stub_path; stub_uv
  local out code=0
  out=$(UV_GROUPS_OK="compile" pre --examples 2>&1) || code=$?
  assert_eq "$code" 3
  [[ $out == *"uv sync --group examples"* ]] || fail "no examples install line: $out"
  UV_GROUPS_OK="examples" pre --examples
}

test_bad_arguments() {
  vault_new
  stub_path; stub_uv
  assert_exit 2 pre
  assert_exit 2 pre compendium/concepts
}
