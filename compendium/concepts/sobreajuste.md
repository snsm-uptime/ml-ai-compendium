---
aliases: [overfitting]
courses: [machine-learning]
tags: [aprendizaje-supervisado]
dependencies: []
links: [infraajuste, regularizacion, validacion-cruzada, curva-de-aprendizaje, poda, regresion-polinomial, maquina-de-soporte-vectorial]
created: 2026-12-08T21:13-06:00
updated: 2026-12-08T21:13-06:00
---

# Sobreajuste

> El modelo aprende el ruido del entrenamiento y generaliza mal.

> [!abstract] Definición
> Hay sobreajuste cuando el modelo se ajusta tanto a los datos de entrenamiento que captura el ruido o las fluctuaciones aleatorias.[^1][^2][^3] El modelo empieza a memorizar el conjunto de entrenamiento y aumentar su complejidad deja de mejorar su rendimiento en validación.[^4]

## Intuición

Es como memorizar los ejercicios resueltos sin entender el concepto: se bordan los idénticos y se falla en cuanto cambian un poco.[^2][^5][^3]

El modelo muestra bajo sesgo y alta varianza y rinde mal con datos nuevos.[^5][^6]

Un $R^2$ de entrenamiento que sube mientras el de test baja es el diagnóstico de libro del sobreajuste.[^7][^8]

También se reconoce cuando la accuracy de entrenamiento sigue alta mientras la de test cae; en una SVM con $\gamma$ grande aparecen «burbujas» alrededor de los puntos de cada clase.[^9][^10]

## Formalización

Si el número de parámetros es igual o mayor que el de observaciones, el modelo puede reproducir los datos de entrenamiento por memorización: una regresión lineal con $p$ variables y $p$ puntos pasa por todos ellos.[^11]

Durante el entrenamiento, la señal es que el error de validación crece mientras el de entrenamiento sigue bajando; el mejor modelo está donde el error de validación alcanza su mínimo.[^11]

## Notación

## Casos de uso

Se detecta cuando la métrica de entrenamiento es alta y la de datos no vistos baja; el diagnóstico debe hacerse con validación cruzada o curvas de aprendizaje, no con una sola partición.[^3]

Se combate con más datos, más regularización o un modelo más simple; en árboles de decisión, podando ramas.[^6][^1][^12][^13][^14]

Para elegir la profundidad de un árbol conviene tomar la más pequeña a partir de la cual la accuracy de validación cruzada deja de mejorar, porque más profundidad solo añade riesgo de sobreajuste.[^15][^4]

## Ejemplos

- [[examples/sobreajuste_grado_polinomial_y_curvas_de_aprendizaje/sobreajuste_grado_polinomial_y_curvas_de_aprendizaje]]: polinomios de grado 1, 4 y 15 con R² de entrenamiento frente a validación cruzada, y curvas de aprendizaje que distinguen alto sesgo de alta varianza
- [[examples/seleccion_de_modelo_regresion_con_validacion_cruzada/seleccion_de_modelo_regresion_con_validacion_cruzada]]: lineal, Ridge, Lasso y polinomial de grado 2 comparadas con R² de test y validación cruzada de 5 pliegues, con variables colineales
- [[examples/arbol_de_decision_gini_y_profundidad/arbol_de_decision_gini_y_profundidad]]: calcula a mano la impureza de Gini y la ganancia de información de la raíz, compara Gini y entropía y recorre max_depth de infraajuste a sobreajuste con la importancia de variables.
- [[examples/poda_coste_complejidad/poda_coste_complejidad]]: elige max_depth con validación cruzada y recorre el camino de poda por coste-complejidad, graficando accuracy y número de hojas frente a α

## Relacionados

- [[concepts/infraajuste]]
- [[concepts/regularizacion]]
- [[concepts/validacion-cruzada]]
- [[concepts/curva-de-aprendizaje]]
- [[concepts/poda]]
- [[concepts/regresion-polinomial]]
- [[concepts/maquina-de-soporte-vectorial]]

## Historial

- 2026-12-08: creado desde `assets/400-Modelos-de-Machine-Learning.pdf`.
- 2026-12-08: creado desde `assets/nb1/410.1-s-Modelos-de-ML.ipynb`.
- 2026-12-08: creado desde `resumen-completo.md`.
- 2026-12-08: creado desde `assets/Underfitting and Overfitting.png`.
- 2026-12-08: creado desde `assets/nb2/410.2-s-Modelos-de-ML.ipynb`.

[^1]: [[sources/machine-learning/assets/400-Modelos-de-Machine-Learning.pdf#page=4]]
[^2]: [[sources/machine-learning/assets/nb1/410.1-s-Modelos-de-ML.ipynb]], celda 45.
[^3]: [[sources/machine-learning/resumen-completo#Sobreajuste e infraajuste]]
[^4]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 28.
[^5]: [[sources/machine-learning/assets/Underfitting and Overfitting.png]]
[^6]: [[sources/machine-learning/assets/nb1/410.1-s-Modelos-de-ML.ipynb]], celda 49.
[^7]: [[sources/machine-learning/assets/nb1/410.1-s-Modelos-de-ML.ipynb]], celda 79.
[^8]: [[sources/machine-learning/assets/nb1/410.1-s-Modelos-de-ML.ipynb]], celda 77.
[^9]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 32.
[^10]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 78.
[^11]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Overfitting», https://en.wikipedia.org/wiki/Overfitting
[^12]: [[sources/machine-learning/assets/400-Modelos-de-Machine-Learning.pdf#page=6]]
[^13]: [[sources/machine-learning/resumen-completo#Curvas de aprendizaje]]
[^14]: [[sources/machine-learning/resumen-completo#Regularización L1 y L2]]
[^15]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 23.
