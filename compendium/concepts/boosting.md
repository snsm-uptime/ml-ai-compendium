---
aliases: [boosting]
courses: [machine-learning]
tags: [aprendizaje-supervisado]
dependencies: [metodos-de-ensamble]
links: [bagging, gradient-boosting, stacking]
created: 2026-12-08T21:13-06:00
updated: 2026-12-08T21:13-06:00
---

# Boosting

> Ensamble que entrena modelos en serie, cada uno corrigiendo los errores del anterior.

> [!abstract] Definición
> El boosting entrena modelos en serie y da más peso en cada iteración a las observaciones que el modelo anterior clasificó mal.[^1][^2][^3][^4]

## Intuición

A diferencia del bagging, que promedia predicciones independientes, cada modelo nuevo intenta corregir los errores de los anteriores.[^5][^1]

## Formalización

En AdaBoost cada muestra de entrenamiento recibe un peso wᵢ, inicialmente wᵢ = 1/N; en cada iteración aumentan los pesos de las mal predichas y bajan los de las bien predichas.[^6]

Las predicciones de todos los aprendices débiles se combinan mediante un voto mayoritario ponderado (o una suma ponderada) para dar la predicción final.[^6]

## Notación

- Algunos algoritmos destacados son AdaBoost, Gradient Boosting Machines (GBM) y XGBoost.[^4]

## Casos de uso

Gradient Boosting conviene cuando se busca la mayor precisión en datos tabulares; es más sensible que Random Forest a learning_rate, n_estimators y max_depth y tarda más en entrenar. Ejemplos: AdaBoost, GBM, XGBoost, LightGBM.[^1]

## Ejemplos

- [[examples/bosque_aleatorio_oob_y_numero_de_arboles/bosque_aleatorio_oob_y_numero_de_arboles]]: comprueba el 36,8 % out-of-bag, compara árbol y bosque en problemas sencillo y complejo y sigue el OOB score frente al test al añadir árboles, con Gradient Boosting como contraste
- [[examples/bagging_vs_boosting/bagging_vs_boosting]]: compara un árbol, bagging, Random Forest y Gradient Boosting, y sigue la pérdida del boosting por iteración y según learning_rate

## Relacionados

- [[concepts/metodos-de-ensamble]]
- [[concepts/bagging]]
- [[concepts/gradient-boosting]]
- [[concepts/stacking]]

## Historial

- 2026-12-08: creado desde `resumen-completo.md`.
- 2026-12-08: creado desde `assets/nb2/410.2-s-Modelos-de-ML.ipynb`.
- 2026-12-08: creado desde `assets/400-Modelos-de-Machine-Learning.pdf`.

[^1]: [[sources/machine-learning/resumen-completo#Boosting y stacking]]
[^2]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 58.
[^3]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 59.
[^4]: [[sources/machine-learning/assets/400-Modelos-de-Machine-Learning.pdf#page=8]]
[^5]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 61.
[^6]: ⚠️ Fuente externa (no provista por el dueño): scikit-learn developers, «Ensembles: Gradient boosting, random forests, bagging, voting, stacking», https://scikit-learn.org/stable/modules/ensemble.html
