---
aliases: [Q-learning]
courses: [big-data-science]
tags: [aprendizaje-por-refuerzo]
dependencies: [aprendizaje-por-refuerzo]
links: [gradiente-de-politica, tasa-de-aprendizaje]
created: 2026-12-09T00:37-06:00
updated: 2026-12-09T00:37-06:00
---

# Q-Learning

> Aprender el valor de cada acción en cada estado a partir de recompensas.

> [!abstract] Definición
> Algoritmo de aprendizaje por refuerzo que aprende a tomar decisiones óptimas en un entorno basado en recompensas.[^1]

## Intuición

## Formalización

Q-learning es un algoritmo libre de modelo y fuera de política que actualiza la tabla Q mediante la regla de Bellman: Q(s,a) ← Q(s,a) + α [R(s,a) + γ max_{a'} Q(s',a') − Q(s,a)].[^2]

## Notación

## Casos de uso

## Ejemplos

## Relacionados

- [[concepts/aprendizaje-por-refuerzo]]
- [[concepts/gradiente-de-politica]]
- [[concepts/tasa-de-aprendizaje]]

## Historial

- 2026-12-09: creado desde `assets/Material_Modulo3_Tema1_UNIE_RGM.pdf`.

[^1]: [[sources/big-data-science/assets/Material_Modulo3_Tema1_UNIE_RGM.pdf#page=13]]
[^2]: ⚠️ Fuente externa (no provista por el dueño): Hugging Face / Machine Learning Mastery, https://vertexaisearch.cloud.google.com/grounding-api-redirect/AUZIYQGFzG9Ot9zt3eub9FAfUWaqvMOdprvbooq5herM6Ei6ozJ-gak8hWWtIgSA5UmoiTUvVsXbIi4y_6c4GmQQV8weAbVUjcD17tgYfBfOgFTV6dXthMWJ34dpsuaOLWK6lWxU58qPRtttJdykRCl5EX6MkvyP0Q==
