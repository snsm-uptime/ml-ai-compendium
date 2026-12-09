---
aliases: [z-score]
courses: [probabilidad-estadistica]
tags: [estadistica]
dependencies: [valor-esperado, desviacion-estandar]
links: [distribucion-normal]
created: 2026-12-08T19:26-06:00
updated: 2026-12-08T19:26-06:00
---

# Z-Score

> Distancia a la media medida en desviaciones estándar.

> [!abstract] Definición
> El Z-Score expresa un valor en términos de cuántas desviaciones estándar está por encima o por debajo de la media.[^1][^2]

## Intuición

Un Z positivo indica que el valor está por encima de la media y uno negativo por debajo; cuanto mayor es su valor absoluto, más lejos está de la media.[^3]

## Formalización

Z = (X − μ)/σ con σ > 0; es una transformación afín con E[Z] = 0 y Var(Z) = 1.[^1][^2]

## Notación

- Sobre una muestra con media x̄ y desviación s se escribe zᵢ = (xᵢ − x̄)/s.[^2]

## Casos de uso

Sirve para comparar magnitudes en escalas distintas, detectar valores atípicos (|z| > 2 inusual, |z| > 3 muy raro según la regla 68-95-99.7) y preprocesar variables para modelos sensibles a la escala, como hace StandardScaler en scikit-learn.[^1][^2][^4]

## Ejemplos

- [[examples/estadisticos_descriptivos_dos_variables]]: media, varianza, desviación estándar, covarianza y correlación de dos variables sintéticas, y estandarización con el Z-Score

## Relacionados

- [[concepts/valor-esperado]]
- [[concepts/desviacion-estandar]]
- [[concepts/distribucion-normal]]

## Historial

- 2026-12-08: creado desde `apuntes-probabilidad-y-estadistica.pdf`.
- 2026-12-08: creado desde `solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb`.

[^1]: [[sources/probabilidad-estadistica/apuntes-probabilidad-y-estadistica.pdf#page=15]]
[^2]: [[sources/probabilidad-estadistica/solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb]], celda 16.
[^3]: [[sources/probabilidad-estadistica/apuntes-probabilidad-y-estadistica.pdf#page=16]]
[^4]: [[sources/probabilidad-estadistica/solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb]], celda 56.
