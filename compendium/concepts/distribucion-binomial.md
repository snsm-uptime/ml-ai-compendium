---
aliases: [binomial distribution]
courses: [probabilidad-estadistica]
tags: [probabilidad]
dependencies: [distribucion-de-probabilidad]
links: [distribucion-normal, distribucion-de-poisson, prueba-de-hipotesis]
created: 2026-12-08T19:26-06:00
updated: 2026-12-08T19:26-06:00
---

# Distribución binomial

> Número de éxitos en n ensayos independientes con probabilidad p.

> [!abstract] Definición
> La distribución binomial modela el número de éxitos en un número fijo n de ensayos independientes, cada uno con dos resultados posibles y probabilidad constante p de éxito.[^1][^2][^3][^5]

## Intuición

Es una distribución puente: con n grande y p moderado se aproxima a una normal, y con n grande y p muy pequeño a una Poisson de parámetro λ = np (ley de los pequeños números).[^3][^4]

## Formalización

P(X = k) = C(n, k)·pᵏ·(1 − p)ⁿ⁻ᵏ, con k = 0, 1, …, n, donde C(n, k) es el coeficiente binomial.[^2][^3]

E[X] = np y Var[X] = np(1 − p).[^2]

## Notación

## Casos de uso

Modela lanzamientos repetidos de una moneda, artículos defectuosos en una línea de producción o tiros libres encestados.[^2][^3]

## Ejemplos

- [[examples/distribuciones_discretas_y_continuas/distribuciones_discretas_y_continuas]]: muestras de seis distribuciones frente a su PMF o PDF, sus medias y varianzas, y binomial ≈ Poisson

## Relacionados

- [[concepts/distribucion-de-probabilidad]]
- [[concepts/distribucion-normal]]
- [[concepts/distribucion-de-poisson]]
- [[concepts/prueba-de-hipotesis]]

## Historial

- 2026-12-08: creado desde `apuntes-probabilidad-y-estadistica.pdf`.
- 2026-12-08: creado desde `solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb`.

[^1]: [[sources/probabilidad-estadistica/assets/apuntes-probabilidad-y-estadistica.pdf#page=8]]
[^2]: [[sources/probabilidad-estadistica/assets/apuntes-probabilidad-y-estadistica.pdf#page=9]]
[^3]: [[sources/probabilidad-estadistica/assets/solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb]], celda 47.
[^4]: [[sources/probabilidad-estadistica/assets/solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb]], celda 50.
[^5]: Referencia oficial: DeGroot, M. H. y Schervish, M. J. (2012). Probability and Statistics. Pearson Education. Capítulo no indicado.
