---
aliases: [policy gradient]
courses: [big-data-science]
tags: [aprendizaje-por-refuerzo]
dependencies: [aprendizaje-por-refuerzo]
links: [q-learning, descenso-de-gradiente]
created: 2026-12-09T00:37-06:00
updated: 2026-12-09T00:37-06:00
---

# Gradiente de política

> Optimizar directamente la política del agente.

> [!abstract] Definición
> Familia de algoritmos de aprendizaje por refuerzo basada en la optimización directa de políticas.[^1]

## Intuición

## Formalización

Los métodos de gradiente de política maximizan el retorno esperado J(θ) = E[R(τ)] mediante ascenso de gradiente usando el teorema del gradiente de política: ∇_θ J(θ) = E[Σ ∇_θ log π_θ(a_t|s_t) G_t].[^2]

## Notación

## Casos de uso

## Ejemplos

## Relacionados

- [[concepts/aprendizaje-por-refuerzo]]
- [[concepts/q-learning]]
- [[concepts/descenso-de-gradiente]]

## Historial

- 2026-12-09: creado desde `assets/Material_Modulo3_Tema1_UNIE_RGM.pdf`.

[^1]: [[sources/big-data-science/assets/Material_Modulo3_Tema1_UNIE_RGM.pdf#page=13]]
[^2]: ⚠️ Fuente externa (no provista por el dueño): Stanford / OpenAI, https://vertexaisearch.cloud.google.com/grounding-api-redirect/AUZIYQE_eOwF07rPUoU66kFsh7_BGrsQjFAN-rrstzAI8sRn_4QLoV3zhwWuL2tuIODPiAyr2lBHdwPa8MUPA7Zu8S6xl9xRjApzxp7q5Bb3BniJWkGNepITA7TqKFfhRhYGosdq60D0SkM7zHb9LSoBVWGJYQ==
