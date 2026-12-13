---
aliases: [ensemble methods]
courses: [machine-learning]
tags: [aprendizaje-supervisado]
dependencies: []
links: [bagging, boosting, stacking, bosque-aleatorio, gradient-boosting, arbol-de-decision]
created: 2026-12-08T21:13-06:00
updated: 2026-12-08T21:13-06:00
---

# Métodos de ensamble

> Combinar varios modelos para obtener uno más preciso y robusto.

> [!abstract] Definición
> Los modelos de ensamble combinan múltiples modelos para resolver un problema, con el objetivo de mejorar rendimiento, precisión y robustez.[^1][^2]

## Intuición

Los ensambles rinden mejor cuando hay mucha diversidad entre los modelos: los errores individuales de aprendices débiles y diversos se compensan en parte al combinarlos.[^3]

Algoritmos más aleatorios, como árboles de decisión aleatorios, pueden formar un ensamble más fuerte que algoritmos muy deliberados.[^3]

## Formalización

Hay tres familias clásicas: bagging, boosting y stacking; el stacking combina modelos de tipos distintos mediante un metamodelo que aprende a ponderarlos.[^2][^1]

## Notación

- En gradient boosting: $\hat{y}_i = F_M(x_i) = \sum_{m=1}^{M} h_m(x_i)$, donde $h_m$ son aprendices débiles (árboles) y $M$ es n_estimators; se construye como $F_m(x) = F_{m-1}(x) + \nu\, h_m(x)$ con tasa de aprendizaje $\nu$.[^4]
- En votación suave la etiqueta es el argmax del promedio (opcionalmente ponderado) de las probabilidades predichas; en votación dura, la moda de las predicciones.[^4]

## Casos de uso

Sobre dígitos manuscritos, tanto un Random Forest como un Gradient Boosting superan claramente a un único árbol de decisión.[^5][^6]

## Ejemplos

- [[examples/bosque_aleatorio_y_bagging/bosque_aleatorio_y_bagging]]: muestra una muestra bootstrap con puntos repetidos y omitidos, y compara un árbol único con bagging y un bosque aleatorio en test y en sus regiones de decisión.
- [[examples/bagging_vs_boosting/bagging_vs_boosting]]: compara un árbol, bagging, Random Forest y Gradient Boosting, y sigue la pérdida del boosting por iteración y según learning_rate

## Relacionados

- [[concepts/bagging]]
- [[concepts/boosting]]
- [[concepts/stacking]]
- [[concepts/bosque-aleatorio]]
- [[concepts/gradient-boosting]]
- [[concepts/arbol-de-decision]]

## Historial

- 2026-12-08: creado desde `assets/400-Modelos-de-Machine-Learning.pdf`.
- 2026-12-08: creado desde `assets/nb2/410.2-s-Modelos-de-ML.ipynb`.

[^1]: [[sources/machine-learning/assets/400-Modelos-de-Machine-Learning.pdf#page=8]]
[^2]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 58.
[^3]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Ensemble learning», https://en.wikipedia.org/wiki/Ensemble_learning
[^4]: ⚠️ Fuente externa (no provista por el dueño): scikit-learn developers, «Ensembles: Gradient boosting, random forests, bagging, voting, stacking», https://scikit-learn.org/stable/modules/ensemble.html
[^5]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 60.
[^6]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 61.
