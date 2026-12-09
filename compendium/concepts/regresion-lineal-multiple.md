---
aliases: [multiple linear regression]
courses: [machine-learning]
tags: [aprendizaje-supervisado]
dependencies: [regresion-lineal]
links: [regresion-lineal, minimos-cuadrados-ordinarios, ecuacion-normal, multicolinealidad]
created: 2026-12-08T21:13-06:00
updated: 2026-12-08T21:13-06:00
---

# Regresión lineal múltiple

> Regresión lineal con varias variables de entrada.

> [!abstract] Definición
> La regresión lineal múltiple modela la relación entre una variable respuesta continua y varias variables explicativas, continuas o categóricas.[^1]

## Intuición

- Cada coeficiente es el cambio medio de la respuesta por cada unidad que aumenta su predictor, manteniendo constantes los demás.[^1]
- Ajustar regresiones simples por separado ignora los otros predictores y puede dar coeficientes engañosos si están correlacionados; incluirlos en un solo modelo lo corrige.[^1]

## Formalización

- $y = X\beta + \varepsilon$ con $\varepsilon \sim N(0, \sigma^2 V)$; si $V = I_n$ los errores son i.i.d.[^2]
- Equivale a $y = \sum_{i=1}^{p} \beta_i x_i + \varepsilon$; el intercepto se incluye añadiendo a $X$ una columna de unos.[^2]

## Notación

- $y$ ($n \times 1$) son los datos medidos, $X$ ($n \times p$) la matriz de diseño con $n$ observaciones y $p$ predictores, $\beta$ los coeficientes de regresión, $\varepsilon$ ($n \times 1$) los errores, $\sigma^2$ la varianza del ruido y $V$ ($n \times n$) la estructura de covarianza.[^2]

## Casos de uso

Se opta por una regresión lineal múltiple cuando las relaciones entre las variables son lineales.[^3]

## Ejemplos

## Relacionados

- [[concepts/ecuacion-normal]]
- [[concepts/minimos-cuadrados-ordinarios]]
- [[concepts/multicolinealidad]]
- [[concepts/regresion-lineal]]

## Historial

- 2026-12-08: creado desde `assets/nb3/450-solucion.ipynb`.

[^1]: ⚠️ Fuente externa (no provista por el dueño): JMP, Statistics Knowledge Portal, «Multiple Regression», https://www.jmp.com/en/statistics-knowledge-portal/what-is-multiple-regression
[^2]: ⚠️ Fuente externa (no provista por el dueño): The Book of Statistical Proofs, «Definition: Multiple linear regression», https://statproofbook.github.io/D/mlr
[^3]: [[sources/machine-learning/assets/nb3/450-solucion.ipynb]], celda 12.
