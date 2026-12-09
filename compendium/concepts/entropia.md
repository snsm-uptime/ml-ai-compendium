---
aliases: [entropy]
courses: [probabilidad-estadistica]
tags: [teoria-de-la-informacion]
dependencies: [distribucion-de-probabilidad]
links: [entropia-cruzada, incertidumbre, distribucion-uniforme]
created: 2026-12-08T19:26-06:00
updated: 2026-12-08T19:26-06:00
---

# Entropía

> Sorpresa media de una variable aleatoria.

> [!abstract] Definición
> La entropía de Shannon cuantifica la cantidad promedio de sorpresa o incertidumbre de una variable aleatoria.[^1][^2]

## Intuición

−log pᵢ es la sorpresa de observar xᵢ; la entropía es la sorpresa media. Es máxima si todos los resultados son igual de probables y mínima si uno es seguro.[^1][^2]

## Formalización

H(X) = −Σᵢ pᵢ log_b pᵢ, con el convenio 0·log 0 = 0.[^1][^2]

Es no negativa, está acotada por log_b n (alcanzado solo con la distribución uniforme) y es aditiva para variables independientes: H(X, Y) = H(X) + H(Y).[^1][^2]

## Notación

- La base b fija las unidades: bits (b = 2), nats (b = e) o hartleys (b = 10).[^2]

## Casos de uso

Aparece en aprendizaje automático como criterio de partición en árboles de decisión y, como entropía cruzada, como función de pérdida en clasificación.[^2]

## Ejemplos

- [[examples/entropia_y_entropia_cruzada]]: entropía binaria y de distribuciones concentradas, y entropía cruzada frente a predicciones

## Relacionados

- [[concepts/distribucion-de-probabilidad]]
- [[concepts/entropia-cruzada]]
- [[concepts/incertidumbre]]
- [[concepts/distribucion-uniforme]]

## Historial

- 2026-12-08: creado desde `apuntes-probabilidad-y-estadistica.pdf`.
- 2026-12-08: creado desde `solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb`.

[^1]: [[sources/probabilidad-estadistica/apuntes-probabilidad-y-estadistica.pdf#page=15]]
[^2]: [[sources/probabilidad-estadistica/solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb]], celda 17.
