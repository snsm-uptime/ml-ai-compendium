# Tests for .agents/shared/sh/rebuild-compare.sh
# shellcheck shell=bash disable=SC2016 # expected text holds literal backticks

rcmp() { "$REPO_ROOT/.agents/shared/sh/rebuild-compare.sh" "$@"; }

before_concept() {
  cat >"$1" <<'MD'
---
aliases: [Bias]
courses: [demo]
tags: [estadistica]
dependencies: []
links: []
created: 2026-12-08T14:30-06:00
updated: 2026-12-08T14:30-06:00
---

# Sesgo

> Resumen.

> [!abstract] Definición
> El sesgo es la diferencia entre la esperanza y el parámetro.[^1]

## Intuición

Falla siempre hacia el mismo lado.[^2]

## Casos de uso

- Elegir estimadores.[^1]

## Historial

- 2026-12-08: creado desde `a.pdf`.

[^1]: [[sources/demo/a.pdf#page=3]]
[^2]: [[sources/demo/a.pdf#page=4]]
MD
}

setup() {
  vault_new
  B="$TEST_TMP/before.md" A="$TEST_TMP/after.md"
  before_concept "$B"
  before_concept "$A"
}

expect_fail() {
  local code=0
  rcmp "$B" "$A" >/dev/null || code=$?
  assert_eq "$code" 1 "expected a difference: $1"
}

test_structure_change_passes() {
  setup
  # Rename a heading, move a section, renumber footnotes, add the Formato actualizado bullet.
  python3 - "$A" <<'PY'
import sys
p = sys.argv[1]; s = open(p).read()
s = s.replace("## Casos de uso\n\n- Elegir estimadores.[^1]\n\n", "")
s = s.replace("## Intuición\n\nFalla siempre hacia el mismo lado.[^2]\n\n",
              "## Casos de aplicación\n\n- Elegir estimadores.[^2]\n\n## Intuición\n\nFalla siempre hacia el mismo lado.[^1]\n\n")
s = s.replace("> El sesgo es la diferencia entre la esperanza y el parámetro.[^1]", "> El sesgo es la diferencia entre la esperanza y el parámetro.[^2]")
s = s.replace("[^1]: [[sources/demo/a.pdf#page=3]]\n[^2]: [[sources/demo/a.pdf#page=4]]", "[^1]: [[sources/demo/a.pdf#page=4]]\n[^2]: [[sources/demo/a.pdf#page=3]]")
s = s.replace("- 2026-12-08: creado desde `a.pdf`.\n", "- 2026-12-08: creado desde `a.pdf`.\n- 2026-12-20: Formato actualizado (Casos de aplicación).\n")
open(p, "w").write(s)
PY
  rcmp "$B" "$A"
}

test_reworded_claim_fails() {
  setup
  sed -i 's/Falla siempre hacia el mismo lado/Falla casi siempre hacia el mismo lado/' "$A"
  expect_fail "reworded claim"
}

test_changed_footnote_target_fails() {
  setup
  sed -i 's/page=4/page=5/' "$A"
  expect_fail "footnote target"
}

test_removed_historial_bullet_fails() {
  setup
  sed -i '/creado desde/d' "$A"
  expect_fail "historial removed"
}

test_second_new_bullet_fails() {
  setup
  sed -i 's/^- 2026-12-08: creado desde `a.pdf`.$/&\n- 2026-12-20: Formato actualizado (x).\n- 2026-12-20: Formato actualizado (y)./' "$A"
  expect_fail "two new bullets"
}

nb() { # nb <path> <markdown> <code>
  jq -n --arg md "$2" --arg code "$3" '{cells: [{cell_type: "markdown", metadata: {}, source: [$md]},
    {cell_type: "code", metadata: {}, execution_count: null, outputs: [], source: [$code]}], metadata: {}, nbformat: 4, nbformat_minor: 5}' >"$1"
}

test_notebook_markdown() {
  vault_new
  nb "$TEST_TMP/b.ipynb" $'# Título\nTexto de la idea.' 'x = 1'
  nb "$TEST_TMP/a.ipynb" $'## Título nuevo\nTexto de la idea.' 'x = 1'
  rcmp "$TEST_TMP/b.ipynb" "$TEST_TMP/a.ipynb"
  nb "$TEST_TMP/c.ipynb" $'# Título\nOtro texto.' 'x = 1'
  assert_exit 1 rcmp "$TEST_TMP/b.ipynb" "$TEST_TMP/c.ipynb"
}

test_glossary_entries() {
  vault_new
  printf '# demo\n\nAlcance.\n\n## Estadística\n\n**Sesgo** (Bias):\nDiferencia entre esperanza y parámetro.\nConcepto: [[concepts/sesgo]]\n' >"$TEST_TMP/b.md"
  printf '# demo\n\nAlcance.\n\n## Estimación\n\n**Sesgo** (Bias):\nDiferencia entre esperanza y parámetro.\nConcepto: [[concepts/sesgo]]\n' >"$TEST_TMP/a.md"
  rcmp "$TEST_TMP/b.md" "$TEST_TMP/a.md"
  printf '# demo\n\n## Estadística\n\n**Sesgo** (Bias):\nDiferencia entre media y parámetro.\nConcepto: [[concepts/sesgo]]\n' >"$TEST_TMP/c.md"
  assert_exit 1 rcmp "$TEST_TMP/b.md" "$TEST_TMP/c.md"
}
