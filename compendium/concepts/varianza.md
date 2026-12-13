---
aliases: [variance]
courses: [probabilidad-estadistica]
tags: [probabilidad]
dependencies: [valor-esperado]
links: [desviacion-estandar, covarianza]
created: 2026-12-08T19:26-06:00
updated: 2026-12-08T19:26-06:00
---

# Varianza

> Media de las desviaciones al cuadrado respecto al valor esperado.

> [!abstract] Definición
> La varianza mide la dispersión de una variable aleatoria en torno a su valor esperado.[^1][^2][^5]

## Intuición

Las desviaciones se elevan al cuadrado porque, sin hacerlo, las positivas y negativas se cancelarían; el cuadrado elimina el signo y penaliza mucho más los valores alejados, por lo que un único dato extremo puede disparar la varianza.[^2][^3]

Geométricamente, la varianza es el promedio de las áreas de los cuadrados cuyo lado es la desviación |xᵢ − μ| de cada dato.[^3]

## Formalización

Var(X) = E[(X − E[X])²], es decir, la media de los cuadrados de las diferencias entre cada valor de X y su valor esperado.[^1][^2]

## Notación

- La varianza queda en unidades al cuadrado; su raíz cuadrada es la desviación estándar σ.[^2]

## Casos de uso

La varianza calculada sobre una muestra se usa como estimación de la varianza de la población completa.[^4]

## Ejemplos

- [[examples/estadisticos_descriptivos_dos_variables/estadisticos_descriptivos_dos_variables]]: media, varianza, desviación estándar, covarianza y correlación de dos variables sintéticas, y estandarización con el Z-Score

## Relacionados

- [[concepts/valor-esperado]]
- [[concepts/desviacion-estandar]]
- [[concepts/covarianza]]

## Historial

- 2026-12-08: creado desde `apuntes-probabilidad-y-estadistica.pdf`.
- 2026-12-08: creado desde `solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb`.

[^1]: [[sources/probabilidad-estadistica/assets/apuntes-probabilidad-y-estadistica.pdf#page=4]]
[^2]: [[sources/probabilidad-estadistica/assets/solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb]], celda 7.
[^3]: [[sources/probabilidad-estadistica/assets/solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb]], celda 9.
[^4]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Variance», https://en.wikipedia.org/wiki/Variance
[^5]: Referencia oficial: Wasserman, L. (2013). All of Statistics: A Concise Course in Statistical Inference. Springer. Capítulo no indicado.
