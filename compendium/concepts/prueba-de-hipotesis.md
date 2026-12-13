---
aliases: [hypothesis test]
courses: [probabilidad-estadistica]
tags: [estadistica]
dependencies: []
links: [valor-p, prueba-a-b, prueba-de-bondad-de-ajuste, distribucion-binomial]
created: 2026-12-08T19:26-06:00
updated: 2026-12-08T19:26-06:00
---

# Prueba de hipótesis

> Procedimiento para contrastar una hipótesis nula frente a una alternativa con datos.

> [!abstract] Definición
> La prueba de hipótesis evalúa dos afirmaciones mutuamente excluyentes sobre una población: la hipótesis nula H₀ (status quo) y la alternativa H₁, que se quiere probar contra ella.[^1][^4]

## Intuición

Forma parte de la inferencia estadística, que permite hacer afirmaciones sobre poblaciones a partir de muestras.[^1]

## Formalización

Para saber si una moneda está cargada se contrasta H₀: p = 0,5 frente a H₁: p ≠ 0,5 con la distribución binomial.[^1]

## Notación

- Las hipótesis se escriben H₀ y H₁, el nivel de significancia α, y el resultado es «rechazar H₀ a favor de H₁» o «no rechazar H₀».[^3]

## Casos de uso

Se rechaza H₀ cuando el valor p es inferior a un umbral como 0,05.[^1][^2]

## Ejemplos

- [[examples/prueba_ab_tasa_conversion/prueba_ab_tasa_conversion]]: prueba A/B de tasas de conversión, distribución del valor p bajo H₀ y potencia

## Relacionados

- [[concepts/valor-p]]
- [[concepts/prueba-a-b]]
- [[concepts/prueba-de-bondad-de-ajuste]]
- [[concepts/distribucion-binomial]]

## Historial

- 2026-12-08: creado desde `apuntes-probabilidad-y-estadistica.pdf`.

[^1]: [[sources/probabilidad-estadistica/assets/apuntes-probabilidad-y-estadistica.pdf#page=16]]
[^2]: [[sources/probabilidad-estadistica/assets/apuntes-probabilidad-y-estadistica.pdf#page=18]]
[^3]: ⚠️ Fuente externa (no provista por el dueño): Newcastle University, Academic Skills Kit, «Introduction to Hypothesis Testing», https://www.mas.ncl.ac.uk/ask/numeracy-maths-statistics/business/hypothesis-tests/introduction-to-hypothesis-testing.html
[^4]: Referencia oficial: Casella, G. y Berger, R. L. (2002). Statistical Inference. Duxbury. Capítulo no indicado.
