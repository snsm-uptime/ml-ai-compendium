---
aliases: [stacking]
courses: [machine-learning]
tags: [aprendizaje-supervisado]
dependencies: [metodos-de-ensamble]
links: [bagging, boosting, validacion-cruzada, regresion-logistica]
created: 2026-12-08T21:13-06:00
updated: 2026-12-08T21:13-06:00
---

# Stacking

> Ensamble que aprende a combinar las predicciones de modelos distintos con un metamodelo.

> [!abstract] Definición
> En stacking se entrenan varios modelos de diferentes tipos cuyas predicciones son la entrada de un metamodelo que aprende a combinarlas en la predicción final.[^1][^2]

## Intuición

En lugar de aplicar una regla fija como promediar, el stacking aprende cuánto confiar en cada modelo base.[^3]

Es una forma de combinar estimadores para reducir sus sesgos; el predictor apilado rinde tan bien como el mejor modelo base y a veces lo supera, a costa de un entrenamiento caro.[^4]

## Formalización

Los estimadores base se ajustan con todo el conjunto de entrenamiento, pero el estimador final se entrena con sus predicciones fuera de muestra, obtenidas internamente con `cross_val_predict`.[^4]

Usar predicciones de validación cruzada de los modelos base evita el sobreajuste del combinador; a menudo el combinador es una regresión logística.[^3]

## Notación

En `StackingClassifier` y `StackingRegressor`, `estimators` es la lista de modelos base y `final_estimator` el metamodelo; `stack_method` (`'auto'`) elige `predict_proba`, `decision_function` o `predict` como entrada.[^4]

## Casos de uso

Se ha aplicado a regresión, clasificación, aprendizaje de distancias y estimación de densidad; los dos mejores equipos del premio Netflix usaron blending, una forma de stacking.[^3]

## Ejemplos

## Relacionados

- [[concepts/metodos-de-ensamble]]
- [[concepts/bagging]]
- [[concepts/boosting]]
- [[concepts/validacion-cruzada]]
- [[concepts/regresion-logistica]]

## Historial

- 2026-12-08: creado desde `assets/400-Modelos-de-Machine-Learning.pdf`.
- 2026-12-08: creado desde `resumen-completo.md`.

[^1]: [[sources/machine-learning/assets/400-Modelos-de-Machine-Learning.pdf#page=8]]
[^2]: [[sources/machine-learning/resumen-completo#Boosting y stacking]]
[^3]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Ensemble learning», https://en.wikipedia.org/wiki/Ensemble_learning
[^4]: ⚠️ Fuente externa (no provista por el dueño): scikit-learn developers, «Ensembles: Gradient boosting, random forests, bagging, voting, stacking», https://scikit-learn.org/stable/modules/ensemble.html
