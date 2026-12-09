---
aliases: [cross-entropy]
courses: [probabilidad-estadistica]
tags: [teoria-de-la-informacion]
dependencies: [entropia]
links: []
created: 2026-12-08T19:26-06:00
updated: 2026-12-08T19:26-06:00
---

# Entropía cruzada

> Diferencia entre una distribución real y una predicha.

> [!abstract] Definición
> La entropía cruzada cuantifica la diferencia entre dos distribuciones de probabilidad, normalmente la real y la predicha por un modelo.[^1]

## Intuición

Es mayor cuanto más difieren las dos distribuciones.[^1]

## Formalización

H(P, Q) = −Σᵢ P(cᵢ) log₂ Q(cᵢ), donde P es la probabilidad real y Q la predicha.[^1]

## Notación

- En aprendizaje automático también se llama log loss o pérdida de entropía cruzada; no es simétrica, así que el orden de P y Q importa.[^3]

## Casos de uso

Minimizarla es un objetivo común al entrenar modelos de clasificación, porque acerca las predicciones a la distribución real de los datos.[^1][^2]

## Ejemplos

- [[examples/entropia_y_entropia_cruzada]]: entropía binaria y de distribuciones concentradas, y entropía cruzada frente a predicciones

## Relacionados

- [[concepts/entropia]]

## Historial

- 2026-12-08: creado desde `apuntes-probabilidad-y-estadistica.pdf`.
- 2026-12-08: creado desde `solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb`.

[^1]: [[sources/probabilidad-estadistica/apuntes-probabilidad-y-estadistica.pdf#page=15]]
[^2]: [[sources/probabilidad-estadistica/solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb]], celda 17.
[^3]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Cross-entropy», https://en.wikipedia.org/wiki/Cross-entropy
