---
aliases: [gradient boosting]
courses: [machine-learning]
tags: [aprendizaje-supervisado]
dependencies: [boosting, arbol-de-decision]
links: [metodos-de-ensamble, bosque-aleatorio, descenso-de-gradiente, tasa-de-aprendizaje]
created: 2026-12-08T21:13-06:00
updated: 2026-12-08T21:13-06:00
---

# Gradient Boosting

> Boosting en el que cada nuevo árbol corrige los errores de los anteriores.

> [!abstract] Definición
> Gradient Boosting es la implementación más habitual del boosting: construye cada nuevo árbol tratando de corregir los errores cometidos por los anteriores.[^1][^2]

## Intuición

Suele ser más potente que el promediado de Random Forest, pero más sensible a hiperparámetros como `learning_rate`, `n_estimators` o `max_depth`.[^2]

## Formalización

El modelo es aditivo, $\hat{y}_i = F_M(x_i) = \sum_{m=1}^{M} h_m(x_i)$, y se construye por etapas: $F_m(x) = F_{m-1}(x) + \nu h_m(x)$, con $\nu$ la tasa de aprendizaje (`learning_rate`) y $M$ = `n_estimators`.[^3]

Cada árbol $h_m$ se ajusta para predecir los gradientes negativos de la pérdida $g_i = \left[\partial l(y_i, F(x_i)) / \partial F(x_i)\right]_{F=F_{m-1}}$, una especie de descenso de gradiente en el espacio de funciones.[^3]

## Notación

- En sklearn es `GradientBoostingClassifier`; es la base de bibliotecas como XGBoost o LightGBM.[^1][^4]

## Casos de uso

Buscar la mayor precisión posible en datos tabulares, a cambio de más ajuste de hiperparámetros y más tiempo de entrenamiento.[^5]

## Ejemplos

- [[examples/bagging_vs_boosting/bagging_vs_boosting]]: compara un árbol, bagging, Random Forest y Gradient Boosting, y sigue la pérdida del boosting por iteración y según learning_rate

## Relacionados

- [[concepts/boosting]]
- [[concepts/arbol-de-decision]]
- [[concepts/metodos-de-ensamble]]
- [[concepts/bosque-aleatorio]]
- [[concepts/descenso-de-gradiente]]
- [[concepts/tasa-de-aprendizaje]]

## Historial

- 2026-12-08: creado desde `assets/nb2/410.2-s-Modelos-de-ML.ipynb`.

[^1]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 59.
[^2]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 61.
[^3]: ⚠️ Fuente externa (no provista por el dueño): scikit-learn developers, «Ensembles: Gradient boosting, random forests, bagging, voting, stacking», https://scikit-learn.org/stable/modules/ensemble.html
[^4]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 60.
[^5]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 80.
