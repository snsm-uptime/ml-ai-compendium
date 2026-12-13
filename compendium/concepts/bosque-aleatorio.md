---
aliases: [random forest]
courses: [machine-learning, big-data-science]
tags: [aprendizaje-supervisado]
dependencies: [arbol-de-decision, bagging]
links: [error-out-of-bag, importancia-de-variables, gradient-boosting, imputacion, multicolinealidad, escalado-de-variables, clasificacion]
created: 2026-12-08T21:13-06:00
updated: 2026-12-09T00:37-06:00
---

# Bosque aleatorio

> Ensamble de árboles de decisión entrenados con muestras y variables aleatorias.

> [!abstract] Definición
> Un Random Forest es un ensamble de árboles de decisión, cada uno entrenado sobre un subconjunto aleatorio de las observaciones (bagging) y considerando un subconjunto aleatorio de variables en cada nodo.[^1][^2][^3][^4] Es un modelo supervisado que combina árboles de decisión dividiendo los datos según características para clasificar instancias.[^18]

## Intuición

Un único árbol puede no captar todos los matices de un problema complejo; combinar varios árboles entrenados sobre distintas muestras lo compensa.[^1]

Su ventaja sobre un único árbol se aprecia sobre todo en problemas complejos (más variables, clases que se solapan).[^5][^6][^7]

Añadir árboles mejora el bosque al principio y luego se estabiliza; pasado cierto número solo aumenta el coste computacional.[^8][^9]

Los árboles son invariantes a la escala y manejan bien las interacciones entre variables, por lo que encajan mejor que una regresión lineal con datos de escalas muy distintas y multicolinealidad.[^10]

Su ventaja frente a una regresión logística puede ser marginal cuando las clases son bastante separables; entonces se elige por robustez frente a la multicolinealidad y por no necesitar escalado.[^11]

## Formalización

La predicción final agrega las de todos los árboles: voto mayoritario en clasificación y media en regresión.[^1][^2]

En regresión, ŷ = (1/B)Σ_b ŷ_b, con B el número de árboles (n_estimators).[^3]

## Notación

- En sklearn es RandomForestClassifier; n_estimators fija el número de árboles y oob_score=True calcula el error out-of-bag.[^12][^2][^10][^13]

## Casos de uso

Problemas tabulares complejos con poco ajuste manual; es menos interpretable que un árbol y su importancia de variables es más estable porque promedia la de muchos árboles.[^3][^14]

Se prefiere un modelo basado en árboles cuando los datos son complejos y con muchas interacciones.[^10]

Predecir si un cliente de telecomunicaciones se dará de baja (churn), combinado con imputación por mediana en un pipeline.[^15][^16]

Tras entrenarlo, los pasos siguientes razonables son ajustar sus hiperparámetros o compararlo con Gradient Boosting.[^17]

## Ejemplos

- [[examples/bosque_aleatorio_y_bagging/bosque_aleatorio_y_bagging]]: muestra una muestra bootstrap con puntos repetidos y omitidos, y compara un árbol único con bagging y un bosque aleatorio en test y en sus regiones de decisión.
- [[examples/bosque_aleatorio_oob_y_numero_de_arboles/bosque_aleatorio_oob_y_numero_de_arboles]]: comprueba el 36,8 % out-of-bag, compara árbol y bosque en problemas sencillo y complejo y sigue el OOB score frente al test al añadir árboles, con Gradient Boosting como contraste
- [[examples/bosque_aleatorio_validacion_cruzada_vinos/bosque_aleatorio_validacion_cruzada_vinos]]: Random Forest sobre el dataset de vinos con validación cruzada estratificada, importancia de variables y comparación con una regresión logística de referencia.

## Relacionados

- [[concepts/arbol-de-decision]]
- [[concepts/bagging]]
- [[concepts/error-out-of-bag]]
- [[concepts/importancia-de-variables]]
- [[concepts/gradient-boosting]]
- [[concepts/imputacion]]
- [[concepts/multicolinealidad]]
- [[concepts/escalado-de-variables]]
- [[concepts/clasificacion]]

## Historial

- 2026-12-08: creado desde `assets/nb2/410.2-s-Modelos-de-ML.ipynb`.
- 2026-12-08: creado desde `assets/400-Modelos-de-Machine-Learning.pdf`.
- 2026-12-08: creado desde `resumen-completo.md`.
- 2026-12-08: creado desde `assets/nb3/450-solucion.ipynb`.
- 2026-12-09: actualizado desde `assets/Material_Modulo3_Tema1_UNIE_RGM.pdf`.

[^1]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 33.
[^2]: [[sources/machine-learning/assets/400-Modelos-de-Machine-Learning.pdf#page=6]]
[^3]: [[sources/machine-learning/resumen-completo#Random Forest y bagging]]
[^4]: Referencia oficial: Breiman, L. (2001). Random forests. Machine Learning, 45(1), 5-32.
[^5]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 35.
[^6]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 37.
[^7]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 40.
[^8]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 44.
[^9]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 46.
[^10]: [[sources/machine-learning/assets/nb3/450-solucion.ipynb]], celda 12.
[^11]: [[sources/machine-learning/assets/nb3/450-solucion.ipynb]], celda 25.
[^12]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 45.
[^13]: [[sources/machine-learning/assets/nb3/450-solucion.ipynb]], celda 14.
[^14]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 80.
[^15]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 47.
[^16]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 54.
[^17]: [[sources/machine-learning/assets/nb3/450-solucion.ipynb]], celda 26.
[^18]: [[sources/big-data-science/assets/Material_Modulo3_Tema1_UNIE_RGM.pdf#page=12]]
