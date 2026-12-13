---
aliases: [correlation matrix]
courses: [machine-learning]
tags: [estadistica]
dependencies: [correlacion]
links: [covarianza, multicolinealidad, analisis-exploratorio-de-datos]
created: 2026-12-08T21:13-06:00
updated: 2026-12-08T21:13-06:00
---

# Matriz de correlación

> Tabla con la correlación de cada par de variables de un dataset.

> [!abstract] Definición
> La matriz de correlación organiza el coeficiente de correlación calculado para todos los pares de variables de un dataset.[^1]

## Intuición

Representada como mapa de calor, los tonos rojos indican correlación positiva y los azules, negativa.[^2]

## Formalización

Para variables $X_1, \dots, X_d$ con desviaciones típicas $\sigma_i > 0$, la matriz de correlación tiene entradas $R_{ij} = \mathrm{cov}(X_i, X_j)/(\sigma_i \sigma_j)$: es la matriz de covarianzas estandarizada.[^3]

Es real, simétrica, semidefinida positiva y con unos en la diagonal; recíprocamente, toda matriz con esas propiedades es una matriz de correlación.[^3]

## Notación

$R$ denota la matriz y $R_{ij}$ su entrada en la fila $i$ y la columna $j$, la correlación entre $X_i$ y $X_j$; $\mathrm{cov}$ es la covarianza y $\sigma_i$ la desviación típica de $X_i$.[^3]

## Casos de uso

Antes de ajustar modelos permite ver qué variables se relacionan más con la variable objetivo, una pista de cuáles debe priorizar el modelo.[^4][^2]

## Ejemplos

- [[examples/regresion_multivariable_y_matriz_de_correlacion/regresion_multivariable_y_matriz_de_correlacion]]: mapa de calor de correlaciones, regresión con varias variables, coeficientes en bruto frente a estandarizados y residuos heterocedásticos

## Relacionados

- [[concepts/correlacion]]
- [[concepts/covarianza]]
- [[concepts/multicolinealidad]]
- [[concepts/analisis-exploratorio-de-datos]]

## Historial

- 2026-12-08: creado desde `assets/nb1/410.1-s-Modelos-de-ML.ipynb`.

[^1]: [[sources/machine-learning/assets/nb1/410.1-s-Modelos-de-ML.ipynb]], celda 17.
[^2]: [[sources/machine-learning/assets/nb1/410.1-s-Modelos-de-ML.ipynb]], celda 22.
[^3]: ⚠️ Fuente externa (no provista por el dueño): Wolfram MathWorld, «Correlation Matrix», https://mathworld.wolfram.com/CorrelationMatrix.html
[^4]: [[sources/machine-learning/assets/nb1/410.1-s-Modelos-de-ML.ipynb]], celda 20.
