# Tests for .agents/shared/sh/candidates-group.sh
# shellcheck shell=bash

test_groups_by_slug_and_english_name() {
  vault_new; course_new demo
  local cache="$TEST_TMP/run" p="$TEST_TMP/run/proposals/demo"
  mkdir -p "$p"
  cat >"$p/b01.json" <<'J'
{"batch": "b01",
 "terms": [{"es": "Sesgo", "en": "Bias", "slug": "sesgo", "sources": [{"path": "a.pdf", "pos": "page=1"}]},
           {"es": "Regresión", "en": "Regression", "slug": "regresion", "sources": [{"path": "a.pdf", "pos": "page=2"}]}],
 "concepts": [{"slug": "sesgo", "es": "Sesgo", "en": "Bias", "claims": [{"section": "Definición", "text": "x", "sources": [{"path": "a.pdf", "pos": "page=1"}]}]}],
 "examples": [{"name": "e1", "concepts": ["sesgo"]}], "discrepancies": [], "references": []}
J
  cat >"$p/b02.json" <<'J'
{"batch": "b02",
 "terms": [{"es": "Sesgo", "en": "Bias", "slug": "sesgo", "sources": [{"path": "b.pdf", "pos": "page=9"}]},
           {"es": "Regresion lineal", "en": "REGRESSIÓN", "slug": "regresion-lineal", "sources": [{"path": "b.pdf", "pos": "page=3"}]}],
 "concepts": [{"slug": "sesgo-estadistico", "es": "Sesgo", "en": "bías", "claims": []},
              {"slug": "varianza", "es": "Varianza", "en": "Variance", "claims": []}],
 "examples": [], "discrepancies": [], "references": [{"slug": "sesgo", "ref": "ESL"}]}
J
  "$REPO_ROOT/.agents/shared/sh/candidates-group.sh" "$cache" demo
  local g="$cache/proposals/demo.grouped.json"
  assert_eq "$(jq -c '[.terms[] | [.slug, (.candidates | length)]]' "$g")" '[["sesgo",2],["regresion",2]]'
  assert_eq "$(jq -c '[.terms[0].sources[].path]' "$g")" '["a.pdf","b.pdf"]'
  assert_eq "$(jq -c '[.concepts[] | [.slug, (.candidates | map(.batch))]]' "$g")" '[["sesgo",["b01","b02"]],["varianza",["b02"]]]'
  assert_eq "$(jq -c '[.examples[].batch, .references[].batch]' "$g")" '["b01","b02"]'
}
