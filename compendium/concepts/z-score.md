---
aliases: [z-score]
courses: [probabilidad-estadistica, machine-learning]
tags: [estadistica]
dependencies: [valor-esperado, desviacion-estandar]
links: [distribucion-normal]
created: 2026-12-08T19:26-06:00
updated: 2026-12-08T21:13-06:00
---

# Z-Score

> Distancia a la media medida en desviaciones estándar.

> [!abstract] Definición
> El Z-Score expresa un valor en términos de cuántas desviaciones estándar está por encima o por debajo de la media.[^1][^2]

## Intuición

Un Z positivo indica que el valor está por encima de la media y uno negativo por debajo; cuanto mayor es su valor absoluto, más lejos está de la media.[^3]

## Formalización

Z = (X − μ)/σ con σ > 0; es una transformación afín con E[Z] = 0 y Var(Z) = 1.[^1][^2]

Escrito sobre los parámetros de la población: z = (x − μ)/σ.[^5]

## Notación

- Sobre una muestra con media x̄ y desviación s se escribe zᵢ = (xᵢ − x̄)/s.[^2]

## Casos de uso

Sirve para comparar magnitudes en escalas distintas, detectar valores atípicos (|z| > 2 inusual, |z| > 3 muy raro según la regla 68-95-99.7) y preprocesar variables para modelos sensibles a la escala, como hace StandardScaler en scikit-learn.[^1][^2][^4]

Estandarizar las variables antes de una regresión lineal (media 0, desviación 1) hace comparables sus coeficientes; StandardScaler de scikit-learn hace esa transformación.[^6][^7]

## Ejemplos

- [[examples/estadisticos_descriptivos_dos_variables/estadisticos_descriptivos_dos_variables]]: media, varianza, desviación estándar, covarianza y correlación de dos variables sintéticas, y estandarización con el Z-Score
- [[examples/regresion_multivariable_y_matriz_de_correlacion/regresion_multivariable_y_matriz_de_correlacion]]: mapa de calor de correlaciones, regresión con varias variables, coeficientes en bruto frente a estandarizados y residuos heterocedásticos

## Relacionados

- [[concepts/valor-esperado]]
- [[concepts/desviacion-estandar]]
- [[concepts/distribucion-normal]]

## Historial

- 2026-12-08: creado desde `apuntes-probabilidad-y-estadistica.pdf`.
- 2026-12-08: creado desde `solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb`.
- 2026-12-08: actualizado desde `assets/25 Most Important Mathematical Definitions in Data Science.jpeg`.
- 2026-12-08: actualizado desde `assets/nb1/410.1-s-Modelos-de-ML.ipynb`.
- 2026-12-08: actualizado desde `resumen-completo.md`.

[^1]: [[sources/probabilidad-estadistica/assets/apuntes-probabilidad-y-estadistica.pdf#page=15]]
[^2]: [[sources/probabilidad-estadistica/assets/solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb]], celda 16.
[^3]: [[sources/probabilidad-estadistica/assets/apuntes-probabilidad-y-estadistica.pdf#page=16]]
[^4]: [[sources/probabilidad-estadistica/assets/solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb]], celda 56.
[^5]: [[sources/machine-learning/assets/25 Most Important Mathematical Definitions in Data Science.jpeg]]
[^6]: [[sources/machine-learning/assets/nb1/410.1-s-Modelos-de-ML.ipynb]], celda 31.
[^7]: [[sources/machine-learning/resumen-completo#Interpretación de coeficientes]]
