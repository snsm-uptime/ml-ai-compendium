# Tests for .agents/shared/sh/concept-check.sh
# shellcheck shell=bash

cc() { "$REPO_ROOT/.agents/shared/sh/concept-check.sh" "$@"; }

# good_concept <path>: a valid Concept citing sources/demo/a.pdf
good_concept() {
  cat >"$1" <<'MD'
---
aliases: [Bias]
courses: [demo]
tags: [estadistica]
dependencies: []
links: [varianza]
created: 2026-12-08T14:30-06:00
updated: 2026-12-08T14:30-06:00
---

# Sesgo

> Diferencia entre el valor esperado de un estimador y el valor real.

> [!abstract] Definición
> El sesgo de un estimador es la diferencia entre su valor esperado y el parámetro.[^1]

## Intuición

Un estimador sesgado falla siempre hacia el mismo lado.[^1]

## Formalización

$$
\operatorname{Sesgo}(\hat\theta) = E[\hat\theta] - \theta
$$

La fórmula compara la media del estimador con el parámetro.[^2]

## Notación

| Símbolo | Significado |
|---|---|
| $\hat\theta$ | estimador |

## Casos de uso

- Elegir entre estimadores en un análisis.[^3]

## Ejemplos

- [[examples/sesgo_demo]]: muestra el sesgo de la media muestral.

## Relacionados

- [[concepts/varianza]]

## Historial

- 2026-12-08: creado desde `a.pdf`.

[^1]: [[sources/demo/a.pdf#page=3]]
[^2]: [[sources/demo/notes.md#Sesgo]]
[^3]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, "Bias of an estimator", https://en.wikipedia.org/wiki/Bias_of_an_estimator
MD
}

setup() {
  vault_new; course_new demo
  mkfile demo a.pdf 1 "2026-01-01 00:00:00"
  mkfile demo notes.md 1 "2026-01-01 00:00:00"
  C="$COMPENDIUM_DIR/concepts/sesgo.md"
  good_concept "$C"
}

expect_problem() { # expect_problem <text>
  local out code=0
  out=$(cc "$C" 2>&1) || code=$?
  assert_eq "$code" 1 "expected a finding: $1"
  [[ $out == *"$1"* ]] || fail "finding '$1' not in: $out"
  [[ $out =~ sesgo\.md:[0-9]+: ]] || fail "no file:line prefix in: $out"
}

test_valid_concept_passes() {
  setup
  cc "$C"
}

test_missing_front_matter_key() {
  setup
  sed -i '/^links:/d' "$C"
  expect_problem "links"
}

test_section_out_of_order() {
  setup
  sed -i 's/^## Intuición$/## TEMP/; s/^## Formalización$/## Intuición/; s/^## TEMP$/## Formalización/' "$C"
  expect_problem "order"
}

test_bad_created_time() {
  setup
  sed -i 's/^created: .*/created: 2026-12-08/' "$C"
  expect_problem "created"
}

test_footnote_to_missing_file() {
  setup
  sed -i 's|\[\[sources/demo/a.pdf#page=3\]\]|[[sources/demo/nope.pdf#page=3]]|' "$C"
  expect_problem "sources/demo/nope.pdf"
}

test_claim_without_footnote() {
  setup
  sed -i 's/^Un estimador sesgado falla siempre hacia el mismo lado.\[^1\]$/Un estimador sesgado falla siempre hacia el mismo lado./' "$C"
  expect_problem "no footnote"
}

test_deleted_source_and_external_accepted() {
  setup
  sed -i 's|^\[^1\]: .*|[^1]: ~~[[sources/demo/old.pdf#page=3]]~~ (eliminada) #deleted|; s/^tags: \[estadistica\]/tags: [estadistica, deleted-source]/' "$C"
  cc "$C"
}

test_deleted_source_needs_tag() {
  setup
  sed -i 's|^\[^1\]: .*|[^1]: ~~[[sources/demo/old.pdf#page=3]]~~ (eliminada) #deleted|' "$C"
  expect_problem "deleted-source"
}

test_discrepancias_optional_and_ordered() {
  setup
  sed -i 's/^## Casos de uso$/## Discrepancias\n\nOtra fuente define el sesgo solo para estimadores insesgados asintóticamente.[^1]\n\n## Casos de uso/' "$C"
  cc "$C"
}

test_positions_stripped() {
  setup
  sed -i 's|^\[^2\]: .*|[^2]: [[sources/demo/a.pdf]], diapositiva 4.|' "$C"
  cc "$C"
}
