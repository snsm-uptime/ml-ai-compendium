# Tests for .agents/shared/sh/rejected-append.sh and .agents/shared/sh/rejected-check.sh
# shellcheck shell=bash disable=SC2016 # expected text holds literal backticks

ra() { "$REPO_ROOT/.agents/shared/sh/rejected-append.sh" "$@"; }
rcheck() { "$REPO_ROOT/.agents/shared/sh/rejected-check.sh" "$@"; }
RT=2026-12-08T14:30-06:00

test_append_creates_file_once() {
  vault_new; course_new demo
  mkfile demo slides/02.pptx 5 "2026-11-30 09:00:00"
  ra demo "$RT" concepto:sesgo-varianza "Sesgo y varianza" slides/02.pptx 2026-11-30T09:00:00
  ra demo "$RT" externa:sesgo-varianza:3f2a "Afirmación | con barra" https://example.org/x —
  local f="$COMPENDIUM_DIR/sources/demo/rejected.md"
  assert_eq "$(cat "$f")" '# Rechazados: demo

| Fecha | Elemento | Fuente | Última modificación |
|---|---|---|---|
| 2026-12-08T14:30-06:00 | `concepto:sesgo-varianza` Sesgo y varianza | `slides/02.pptx` | 2026-11-30T09:00:00 |
| 2026-12-08T14:30-06:00 | `externa:sesgo-varianza:3f2a` Afirmación \| con barra | https://example.org/x | — |'
}

test_check_suppression_follows_files() {
  vault_new; course_new demo
  mkfile demo a.pdf 5 "2026-11-30 09:00:00"
  mkfile demo b.pdf 5 "2026-11-30 09:00:00"
  ra demo "$RT" concepto:uno "Uno" a.pdf 2026-11-30T09:00:00
  ra demo "$RT" concepto:uno "Uno" b.pdf 2026-11-30T09:00:00
  ra demo "$RT" concepto:dos "Dos" b.pdf 2026-11-30T09:00:00
  ra demo "$RT" externa:uno:ab12 "Ext" https://example.org —
  assert_eq "$(rcheck demo)" $'concepto:dos\nconcepto:uno\nexterna:uno:ab12'
  touch -d "2026-12-01 00:00:00" "$COMPENDIUM_DIR/sources/demo/a.pdf"
  assert_eq "$(rcheck demo)" $'concepto:dos\nexterna:uno:ab12'
  rm "$COMPENDIUM_DIR/sources/demo/b.pdf"
  assert_eq "$(rcheck demo)" 'externa:uno:ab12'
}

test_check_json() {
  vault_new; course_new demo
  mkfile demo a.pdf 5 "2026-11-30 09:00:00"
  ra demo "$RT" glosario:demo:sesgo "Sesgo" a.pdf 2026-11-30T09:00:00
  ra demo "$RT" externa:sesgo:ff00 "Ext" https://example.org —
  assert_eq "$(rcheck demo --json | jq -c .)" \
    '{"glosario:demo:sesgo":[{"source":"a.pdf","last_change":"2026-11-30T09:00:00"}],"externa:sesgo:ff00":[{"source":"https://example.org","last_change":"—"}]}'
}

test_check_without_file() {
  vault_new; course_new demo
  assert_eq "$(rcheck demo)" ""
  assert_eq "$(rcheck demo --json | jq -c .)" '{}'
}
