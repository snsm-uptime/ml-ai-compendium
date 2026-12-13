---
aliases: [multicollinearity]
courses: [machine-learning]
tags: [estadistica]
dependencies: [correlacion, regresion-lineal]
links: [matriz-de-correlacion, regresion-ridge, regresion-lasso, arbol-de-decision]
created: 2026-12-08T21:13-06:00
updated: 2026-12-08T21:13-06:00
---

# Multicolinealidad

> Varias variables predictoras muy correlacionadas entre sí.

> [!abstract] Definición
> Hay multicolinealidad cuando varias variables predictoras están altamente correlacionadas, lo que puede afectar a la estabilidad de algunos algoritmos.[^1][^2]

## Intuición

Coeficientes grandes con signos opuestos en variables relacionadas sugieren multicolinealidad.[^3]

Es un problema típico de las regresiones lineales, pero los modelos basados en árboles son mucho menos sensibles a ella.[^2][^4]

## Formalización

Con multicolinealidad perfecta una variable predictora es función lineal exacta de las demás; entonces el rango de $X$, y por tanto el de $X^\top X$, es menor que $k+1$ y $X^\top X$ no es invertible.[^5]

## Notación

$X$ es la matriz de diseño con $N$ observaciones y $k$ variables explicativas, más la columna del intercepto, de ahí el rango completo $k+1$.[^5]

## Casos de uso

Se detecta en el análisis exploratorio con un mapa de calor de la matriz de correlaciones.[^6][^2]

Ridge y Lasso ayudan a estabilizar los coeficientes en presencia de multicolinealidad.[^3]

## Ejemplos

- [[examples/seleccion_de_modelo_regresion_con_validacion_cruzada/seleccion_de_modelo_regresion_con_validacion_cruzada]]: lineal, Ridge, Lasso y polinomial de grado 2 comparadas con R² de test y validación cruzada de 5 pliegues, con variables colineales

## Relacionados

- [[concepts/correlacion]]
- [[concepts/matriz-de-correlacion]]
- [[concepts/regresion-lineal]]
- [[concepts/regresion-ridge]]
- [[concepts/regresion-lasso]]
- [[concepts/arbol-de-decision]]

## Historial

- 2026-12-08: creado desde `assets/400-Modelos-de-Machine-Learning.pdf`.
- 2026-12-08: creado desde `assets/nb1/410.1-s-Modelos-de-ML.ipynb`.
- 2026-12-08: creado desde `assets/nb3/450-solucion.ipynb`.

[^1]: [[sources/machine-learning/assets/400-Modelos-de-Machine-Learning.pdf#page=3]]
[^2]: [[sources/machine-learning/assets/nb3/450-solucion.ipynb]], celda 9.
[^3]: [[sources/machine-learning/assets/nb1/410.1-s-Modelos-de-ML.ipynb]], celda 79.
[^4]: [[sources/machine-learning/assets/nb3/450-solucion.ipynb]], celda 12.
[^5]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Multicollinearity», https://en.wikipedia.org/wiki/Multicollinearity
[^6]: [[sources/machine-learning/assets/nb3/450-solucion.ipynb]], celda 8.
