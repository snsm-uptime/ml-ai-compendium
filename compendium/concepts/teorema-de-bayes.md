---
aliases: [Bayes' theorem]
courses: [probabilidad-estadistica]
tags: [probabilidad]
dependencies: [regla-del-producto]
links: [regla-de-la-suma, sensibilidad, especificidad]
created: 2026-12-08T19:26-06:00
updated: 2026-12-08T19:26-06:00
---

# Teorema de Bayes

> Regla para actualizar una probabilidad a priori con nueva evidencia.

> [!abstract] Definición
> El teorema de Bayes relaciona la probabilidad posterior de A dado B con la probabilidad a priori de A, la probabilidad de B dado A y la probabilidad marginal de B.[^1][^2][^8]

## Intuición

Describe cómo actualizar una creencia con nueva información: se parte de la prior, se combina con la verosimilitud de la evidencia y se obtiene la posterior, que a su vez puede servir de prior ante la siguiente evidencia.[^2]

Si la prior es muy baja (una enfermedad rara), incluso una prueba con alta sensibilidad deja una posterior sorprendentemente baja: es el efecto de la tasa base.[^2][^5]

## Formalización

P(A | B) = P(B | A)·P(A) / P(B).[^3][^2]

En problemas binarios la probabilidad marginal se descompone con la ley de la probabilidad total: P(B) = P(B | A)P(A) + P(B | Ā)P(Ā).[^2][^4]

## Notación

- P(A | B) es la probabilidad posterior, P(B | A) la verosimilitud, P(A) la probabilidad a priori (prior) y P(B) la probabilidad marginal.[^3][^2]

## Casos de uso

Es esencial en muchos aspectos del aprendizaje automático.[^1]

Se aplica para calcular la probabilidad de padecer una enfermedad tras un resultado positivo en una prueba diagnóstica.[^6][^7]

## Ejemplos

- [[examples/bayes_tasa_base_prueba_diagnostica/bayes_tasa_base_prueba_diagnostica]]: posterior de una prueba diagnóstica, efecto de la tasa base y pruebas encadenadas

## Relacionados

- [[concepts/regla-del-producto]]
- [[concepts/regla-de-la-suma]]
- [[concepts/sensibilidad]]
- [[concepts/especificidad]]

## Historial

- 2026-12-08: creado desde `apuntes-probabilidad-y-estadistica.pdf`.
- 2026-12-08: creado desde `solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb`.

[^1]: [[sources/probabilidad-estadistica/assets/apuntes-probabilidad-y-estadistica.pdf#page=4]]
[^2]: [[sources/probabilidad-estadistica/assets/solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb]], celda 24.
[^3]: [[sources/probabilidad-estadistica/assets/apuntes-probabilidad-y-estadistica.pdf#page=5]]
[^4]: [[sources/probabilidad-estadistica/assets/solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb]], celda 28.
[^5]: [[sources/probabilidad-estadistica/assets/solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb]], celda 26.
[^6]: [[sources/probabilidad-estadistica/assets/solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb]], celda 25.
[^7]: [[sources/probabilidad-estadistica/assets/solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb]], celda 27.
[^8]: Referencia oficial: DeGroot, M. H. y Schervish, M. J. (2012). Probability and Statistics. Pearson Education. Capítulo no indicado.
