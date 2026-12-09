---
aliases: [t-distributed stochastic neighbor embedding (t-SNE)]
courses: [big-data-science]
tags: [aprendizaje-no-supervisado]
dependencies: [reduccion-de-dimensionalidad]
links: [analisis-de-componentes-principales, divergencia-de-kullback-leibler, descenso-de-gradiente]
created: 2026-12-09T00:37-06:00
updated: 2026-12-09T00:37-06:00
---

# t-SNE

> Proyección no lineal para visualizar datos de alta dimensión.

> [!abstract] Definición
> Técnica no supervisada de reducción de dimensionalidad que visualiza datos de alta dimensión en un espacio de menor dimensión manteniendo las relaciones entre ellos.[^1]

## Intuición

## Formalización

t-SNE modela similitudes locales con una distribución gaussiana en el espacio original y una distribución t de Student con un grado de libertad en el espacio reducido, minimizando la divergencia de Kullback-Leibler mediante descenso de gradiente.[^2]

## Notación

## Casos de uso

## Ejemplos

## Relacionados

- [[concepts/reduccion-de-dimensionalidad]]
- [[concepts/analisis-de-componentes-principales]]
- [[concepts/divergencia-de-kullback-leibler]]
- [[concepts/descenso-de-gradiente]]

## Historial

- 2026-12-09: creado desde `assets/Material_Modulo3_Tema1_UNIE_RGM.pdf`.

[^1]: [[sources/big-data-science/assets/Material_Modulo3_Tema1_UNIE_RGM.pdf#page=13]]
[^2]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, https://vertexaisearch.cloud.google.com/grounding-api-redirect/AUZIYQGdo0Y0a-hnxquVPMmqaVScgy3HgY096Ai8LuW7mc9IOxGz3U1QL7jeYrF9kje7UYoQawF3mO3ULVPmqTxqGEoTr8EBwNOsFicX-FgygHLxpMJ0DiFZnMXrIt2PFLb1-f_LgD2QD9RQN9gVQVsnkv8w9BO1POrTHUwQfpKOZLYK
