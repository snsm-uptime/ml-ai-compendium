---
aliases: [explained variance ratio]
courses: [algebra-lineal]
tags: [aprendizaje-no-supervisado]
dependencies: [valor-propio, analisis-de-componentes-principales]
links: [reduccion-de-dimensionalidad, vector-propio]
created: 2026-12-09T19:03-06:00
updated: 2026-12-09T19:03-06:00
---

# Varianza explicada

> Fracción de la varianza total que recoge cada componente principal.

> [!abstract] Definición
> La varianza explicada de un componente principal es la fracción de la varianza total que recoge, igual a su valor propio dividido entre la suma de todos los valores propios.[^1][^2]

## Intuición

El scree plot muestra la proporción de varianza explicada por cada componente principal.[^3]

## Formalización

La varianza acumulada es la suma acumulada de las varianzas explicadas; el número de componentes a conservar es el menor $k$ cuya varianza acumulada alcanza el umbral elegido, por ejemplo el 95 %.[^1][^4]

## Notación

- El scree plot muestra el porcentaje de varianza explicada por cada componente y la varianza acumulada.[^5][^2]

## Casos de uso

La proporción de varianza explicada suele ser el único resumen cuantitativo que se informa de un PCA.[^3]

## Ejemplos

- [[examples/pca_desde_cero_con_autovectores/pca_desde_cero_con_autovectores]]: PCA paso a paso sobre el dataset de vinos: covarianza, autovectores, scree plot, umbral del 95 % y proyección en 2D

## Relacionados

- [[concepts/reduccion-de-dimensionalidad]]
- [[concepts/vector-propio]]

## Historial

- 2026-12-09: creado desde `assets/nb2.ipynb`.
- 2026-12-09: creado desde `assets/nb1/110-s-algebra-lineal.ipynb`.

[^1]: [[sources/algebra-lineal/assets/nb2.ipynb]], celda 12.
[^2]: [[sources/algebra-lineal/assets/nb1/110-s-algebra-lineal.ipynb]], celda 83.
[^3]: ⚠️ Fuente externa (no provista por el dueño): arXiv, artículo 2402.16725, https://arxiv.org/abs/2402.16725
[^4]: [[sources/algebra-lineal/assets/nb2.ipynb]], celda 14.
[^5]: [[sources/algebra-lineal/assets/nb1/110-s-algebra-lineal.ipynb]], celda 82.
