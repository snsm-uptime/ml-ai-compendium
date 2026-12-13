# Tests for .agents/shared/sh/example-run.sh
# shellcheck shell=bash

need_examples() {
  uv run -q --no-sync --project "$REPO_ROOT" --group examples python -c 'import nbconvert, ipykernel' >/dev/null 2>&1 ||
    skip "examples group not installed (uv sync --group examples)"
}

# nb <path> <code>
nb() {
  jq -n --arg code "$2" '{cells: [{cell_type: "code", execution_count: 7, id: "c1", metadata: {}, outputs: [], source: [$code]}],
    metadata: {kernelspec: {name: "python3", display_name: "Python 3", language: "python"}, language_info: {name: "python", version: "3.12.0"}, widgets: {}},
    nbformat: 4, nbformat_minor: 5}' >"$1"
}

test_runs_and_strips() {
  need_examples; vault_new
  local src="$TEST_TMP/draft.ipynb" dst="$TEST_TMP/examples/out.ipynb"
  nb "$src" 'print(1)'
  "$REPO_ROOT/.agents/shared/sh/example-run.sh" "$src" "$dst"
  assert_eq "$(jq -c '[.cells[].execution_count] | unique' "$dst")" '[null]'
  assert_eq "$(jq -r '.cells[0].outputs[0].text | join("")' "$dst")" 1 "output kept"
  assert_eq "$(jq -c '[.metadata | has("kernelspec"), has("widgets"), (.language_info | has("version"))]' "$dst")" '[false,false,false]'
}

test_failure_leaves_target() {
  need_examples; vault_new
  local src="$TEST_TMP/bad.ipynb" dst="$TEST_TMP/existing.ipynb"
  nb "$src" 'import no_such_module'
  printf '{"keep": true}\n' >"$dst"
  local h err code=0
  h=$(file_hash "$dst")
  err=$("$REPO_ROOT/.agents/shared/sh/example-run.sh" "$src" "$dst" 2>&1 >/dev/null) || code=$?
  assert_eq "$code" 1
  [[ $err == *"no_such_module"* ]] || fail "error tail missing: $err"
  assert_same_hash "$dst" "$h"
}
