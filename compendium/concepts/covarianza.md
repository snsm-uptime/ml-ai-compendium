---
aliases: [covariance]
courses: [probabilidad-estadistica, machine-learning]
tags: [probabilidad]
dependencies: [valor-esperado]
links: [correlacion, varianza]
created: 2026-12-08T19:26-06:00
updated: 2026-12-08T21:13-06:00
---

# Covarianza

> Medida del sentido de la relación lineal entre dos variables aleatorias.

> [!abstract] Definición
> La covarianza cuantifica la relación lineal entre dos variables aleatorias: es positiva si tienden a crecer y decrecer juntas y negativa si se mueven en sentido opuesto.[^1][^2][^5]

## Intuición

Se multiplica la desviación de X respecto a su media por la de Y: si suelen tener el mismo signo el producto medio es positivo, si tienen signos opuestos es negativo y, sin patrón, los productos se cancelan y la covarianza queda cerca de cero.[^2][^3]

La covarianza solo capta relaciones lineales: dos variables perfectamente relacionadas de forma no lineal (por ejemplo, circular) pueden tener covarianza nula.[^2]

Su magnitud depende de la escala: medir alturas en metros en vez de centímetros cambia la covarianza 100 veces aunque la relación sea la misma.[^6]

## Formalización

Cov(X, Y) = E[(X − E[X])(Y − E[Y])].[^1][^2]

Con las medias muestrales: Cov(X, Y) = E[(X − x̄)(Y − ȳ)].[^6]

## Notación

- Su magnitud depende de las unidades de las variables, por lo que suele normalizarse al intervalo [−1, 1] como correlación.[^2][^3]

## Casos de uso

Con varias variables, las covarianzas se organizan en la matriz de covarianzas, cuyo elemento (i, j) es la covarianza entre la variable i y la variable j.[^4]

## Ejemplos

- [[examples/estadisticos_descriptivos_dos_variables/estadisticos_descriptivos_dos_variables]]: media, varianza, desviación estándar, covarianza y correlación de dos variables sintéticas, y estandarización con el Z-Score
- [[examples/covarianza_relaciones_no_lineales/covarianza_relaciones_no_lineales]]: covarianza positiva, nula y negativa, una relación circular con covarianza casi nula y el efecto de las unidades

## Relacionados

- [[concepts/valor-esperado]]
- [[concepts/correlacion]]
- [[concepts/varianza]]

## Historial

- 2026-12-08: creado desde `apuntes-probabilidad-y-estadistica.pdf`.
- 2026-12-08: creado desde `solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb`.
- 2026-12-08: actualizado desde `assets/nb1/410.1-s-Modelos-de-ML.ipynb`.

[^1]: [[sources/probabilidad-estadistica/assets/apuntes-probabilidad-y-estadistica.pdf#page=4]]
[^2]: [[sources/probabilidad-estadistica/assets/solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb]], celda 10.
[^3]: [[sources/probabilidad-estadistica/assets/solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb]], celda 12.
[^4]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Covariance matrix», https://en.wikipedia.org/wiki/Covariance_matrix
[^5]: Referencia oficial: Wasserman, L. (2013). All of Statistics: A Concise Course in Statistical Inference. Springer. Capítulo no indicado.
[^6]: [[sources/machine-learning/assets/nb1/410.1-s-Modelos-de-ML.ipynb]], celda 17.
