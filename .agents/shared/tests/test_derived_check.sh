# Tests for .agents/shared/sh/derived-check.sh
# shellcheck shell=bash

dc() { "$REPO_ROOT/.agents/shared/sh/derived-check.sh" "$@"; }

# nb <path> <markdown> <code>
nb() {
  jq -n --arg md "$2" --arg code "$3" '{cells: [{cell_type: "markdown", metadata: {}, source: [$md]},
    {cell_type: "code", metadata: {}, execution_count: null, outputs: [], source: [$code]}], metadata: {}, nbformat: 4, nbformat_minor: 5}' >"$1"
}

setup() {
  vault_new
  G="$TEST_TMP/hw.pdf.txt" N="$TEST_TMP/d.ipynb"
  cat >"$G" <<'TXT'
<<page 1>>
Pregunta 2. Una tienda de bicicletas registra ventas_mensuales durante un año completo de operación.
Calcule el promedio con precio_unitario = 1534.75 y reporte el resultado.
TXT
}

test_clean_pair() {
  setup
  nb "$N" "# Sesgo de la media" $'import numpy as np\nrng = np.random.default_rng(7)\nalturas = rng.normal(170, 8, size=50)\nprint(alturas.mean())'
  dc "$G" "$N"
}

test_shared_identifier() {
  setup
  nb "$N" "# Media" $'ventas_mensuales = [1, 2]'
  local out code=0
  out=$(dc "$G" "$N") || code=$?
  assert_eq "$code" 1
  [[ $out == *"identifier: ventas_mensuales"* ]] || fail "$out"
}

test_shared_number() {
  setup
  nb "$N" "# Media" $'x = 1534.75'
  local out code=0
  out=$(dc "$G" "$N") || code=$?
  assert_eq "$code" 1
  [[ $out == *"number: 1534.75"* ]] || fail "$out"
}

test_short_numbers_ignored() {
  setup
  nb "$N" "# Media con 2 grupos" $'x = 2\ny = 50'
  dc "$G" "$N"
}

test_shared_word_run() {
  setup
  nb "$N" "Una tienda de bicicletas registra ventas mensuales durante un año completo." "x = 1"
  local out code=0
  out=$(dc "$G" "$N") || code=$?
  assert_eq "$code" 1
  [[ $out == *"words: "* ]] || fail "$out"
}
