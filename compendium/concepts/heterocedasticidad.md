---
aliases: [heteroscedasticity]
courses: [machine-learning]
tags: [estadistica]
dependencies: [regresion-lineal, varianza]
links: [minimos-cuadrados-ordinarios]
created: 2026-12-08T21:13-06:00
updated: 2026-12-08T21:13-06:00
---

# Heterocedasticidad

> Residuos cuya dispersión no es constante.

> [!abstract] Definición
> La heterocedasticidad es una dispersión de los residuos que crece con $x$, en lugar de mantenerse constante.[^1]

## Intuición

Ejemplo clásico: el gasto en comida varía más entre personas de ingresos altos, que a veces comen barato y a veces caro, que entre las de ingresos bajos, que casi siempre comen barato.[^2]

No sesga los coeficientes de MCO, pero los hace ineficientes y puede sesgar sus errores estándar, de modo que los contrastes de hipótesis resultan engañosos.[^2]

## Formalización

En $y_i = x_i\beta + \varepsilon_i$ con $E[\varepsilon_i] = 0$, las perturbaciones son homocedásticas si $\mathrm{Var}(\varepsilon_i) = \sigma^2$ es constante y heterocedásticas en otro caso, por ejemplo con $\sigma_i^2 = x_i\sigma^2$.[^2]

En forma matricial hay heterocedasticidad cuando la matriz de varianzas-covarianzas de los errores tiene diagonal no constante, por ejemplo $\sigma^2\,\mathrm{diag}(x_1, x_2, x_3)$ frente a $\sigma^2 I$.[^2]

## Notación

$\varepsilon_i$ es la perturbación de la observación $i$, $\sigma^2$ la varianza constante bajo homocedasticidad y $\sigma_i^2$ la varianza propia de la observación $i$ bajo heterocedasticidad.[^2]

## Casos de uso

Antes de aplicar una regresión lineal conviene comprobar que la varianza de los residuos es constante.[^3]

## Ejemplos

- [[examples/regresion_multivariable_y_matriz_de_correlacion/regresion_multivariable_y_matriz_de_correlacion]]: mapa de calor de correlaciones, regresión con varias variables, coeficientes en bruto frente a estandarizados y residuos heterocedásticos

## Relacionados

- [[concepts/regresion-lineal]]
- [[concepts/varianza]]
- [[concepts/minimos-cuadrados-ordinarios]]

## Historial

- 2026-12-08: creado desde `assets/nb1/410.1-s-Modelos-de-ML.ipynb`.

[^1]: [[sources/machine-learning/assets/nb1/410.1-s-Modelos-de-ML.ipynb]], celda 3.
[^2]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Homoscedasticity and heteroscedasticity», https://en.wikipedia.org/wiki/Homoscedasticity_and_heteroscedasticity
[^3]: [[sources/machine-learning/assets/nb1/410.1-s-Modelos-de-ML.ipynb]], celda 9.
