---
aliases: [expected value]
courses: [probabilidad-estadistica]
tags: [probabilidad]
dependencies: []
links: [varianza, distribucion-de-probabilidad]
created: 2026-12-08T19:26-06:00
updated: 2026-12-08T19:26-06:00
---

# Valor esperado

> Promedio de los resultados de una variable aleatoria ponderado por sus probabilidades.

> [!abstract] Definición
> El valor esperado de una variable aleatoria es el promedio de sus posibles resultados ponderados por sus probabilidades.[^1][^2][^5]

## Intuición

Es una media ponderada: los resultados más probables empujan la media hacia ellos y los improbables apenas cuentan.[^2]

El valor esperado no tiene por qué ser un valor que la variable pueda tomar (el de un dado es 3,5) y describe el promedio a largo plazo al repetir el experimento muchas veces.[^1][^2]

## Formalización

Para una variable aleatoria discreta X, E[X] = Σ_x x·P(X = x) = x₁p₁ + x₂p₂ + … + xₙpₙ; para una variable continua la suma se sustituye por una integral.[^1][^2]

## Notación

- Se denota E[X] o 𝔼[X], donde X es la variable aleatoria de interés.[^1][^2]

## Casos de uso

Permite calcular el pago esperado de una aseguradora a partir de la probabilidad de un siniestro y su coste.[^3][^4]

## Ejemplos

- [[examples/estadisticos_descriptivos_dos_variables/estadisticos_descriptivos_dos_variables]]: media, varianza, desviación estándar, covarianza y correlación de dos variables sintéticas, y estandarización con el Z-Score

## Relacionados

- [[concepts/varianza]]
- [[concepts/distribucion-de-probabilidad]]

## Historial

- 2026-12-08: creado desde `apuntes-probabilidad-y-estadistica.pdf`.
- 2026-12-08: creado desde `solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb`.

[^1]: [[sources/probabilidad-estadistica/assets/apuntes-probabilidad-y-estadistica.pdf#page=3]]
[^2]: [[sources/probabilidad-estadistica/assets/solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb]], celda 6.
[^3]: [[sources/probabilidad-estadistica/assets/solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb]], celda 13.
[^4]: [[sources/probabilidad-estadistica/assets/solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb]], celda 14.
[^5]: Referencia oficial: Wasserman, L. (2013). All of Statistics: A Concise Course in Statistical Inference. Springer. Capítulo no indicado.
