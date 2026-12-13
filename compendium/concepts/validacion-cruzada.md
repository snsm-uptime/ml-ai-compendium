---
aliases: [cross-validation]
courses: [machine-learning, big-data-science]
tags: [evaluacion-de-modelos]
dependencies: [division-entrenamiento-prueba]
links: [curva-de-aprendizaje, coeficiente-de-determinacion, desbalance-de-clases, bosque-aleatorio, regresion-logistica]
created: 2026-12-08T21:13-06:00
updated: 2026-12-09T00:37-06:00
---

# Validación cruzada

> Entrenar y evaluar con varias particiones de los datos y promediar el resultado.

> [!abstract] Definición
> La validación cruzada repite el experimento de entrenar y evaluar con particiones distintas de los datos y promedia el resultado.[^1][^2][^3]

## Intuición

Un único train/test depende de qué muestra haya quedado en cada lado; la validación cruzada amortigua esa varianza y usa todos los datos para entrenar y validar.[^1][^4]

Con un conjunto de prueba pequeño una sola partición engaña: la validación cruzada da una imagen más realista y honesta del rendimiento que una exactitud perfecta en un único test.[^5][^3][^6]

## Formalización

En k-fold se divide el dataset en k pliegues, se entrena con k − 1 y se evalúa con el restante, y CV_k = (1/k) Σᵢ mᵢ.[^1][^4]

En la validación cruzada k-fold el conjunto de datos se divide en k subconjuntos (folds); el modelo se entrena k veces usando k − 1 folds como entrenamiento y el fold restante como validación, promediando los resultados.[^11]

## Notación

- Valores típicos son k = 5 o 10; k = n es leave-one-out, y `StratifiedKFold` conserva la proporción de clases en cada pliegue.[^1][^4][^7][^2]
- En scikit-learn se usa `cross_val_score` con un objeto cv como `StratifiedKFold(n_splits=5, shuffle=True, random_state=42)` y `scoring='accuracy'`.[^2]

## Casos de uso

- En scikit-learn se aplica con `cross_val_score`, por ejemplo para obtener el R² en 5 pliegues de una regresión lineal.[^8]
- Se usa para comparar modelos sobre las mismas particiones, por ejemplo un Random Forest frente a una regresión logística de referencia.[^2][^9]
- Sirve para estimar el rendimiento con datos no vistos y comparar modelos (a igual media, se prefiere el de menor dispersión entre pliegues); con datos ordenados hay que barajar antes.[^4][^1][^10]

## Ejemplos

- [[examples/sobreajuste_grado_polinomial_y_curvas_de_aprendizaje/sobreajuste_grado_polinomial_y_curvas_de_aprendizaje]]: polinomios de grado 1, 4 y 15 con R² de entrenamiento frente a validación cruzada, y curvas de aprendizaje que distinguen alto sesgo de alta varianza
- [[examples/seleccion_de_modelo_regresion_con_validacion_cruzada/seleccion_de_modelo_regresion_con_validacion_cruzada]]: lineal, Ridge, Lasso y polinomial de grado 2 comparadas con R² de test y validación cruzada de 5 pliegues, con variables colineales
- [[examples/bosque_aleatorio_validacion_cruzada_vinos/bosque_aleatorio_validacion_cruzada_vinos]]: Random Forest sobre el dataset de vinos con validación cruzada estratificada, importancia de variables y comparación con una regresión logística de referencia.
- [[examples/exactitud_test_pequeno_vs_validacion_cruzada/exactitud_test_pequeno_vs_validacion_cruzada]]: cómo varía la exactitud en un test de 30 casos según la semilla de la división, frente a la estabilidad de la validación cruzada estratificada.

## Relacionados

- [[concepts/division-entrenamiento-prueba]]
- [[concepts/curva-de-aprendizaje]]
- [[concepts/coeficiente-de-determinacion]]
- [[concepts/desbalance-de-clases]]
- [[concepts/bosque-aleatorio]]
- [[concepts/regresion-logistica]]

## Historial

- 2026-12-08: creado desde `assets/nb1/410.1-s-Modelos-de-ML.ipynb`.
- 2026-12-08: creado desde `assets/nb3/450-solucion.ipynb`.
- 2026-12-08: creado desde `resumen-completo.md`.
- 2026-12-09: actualizado desde `assets/Material_Modulo3_Tema1_UNIE_RGM.pdf`.

[^1]: [[sources/machine-learning/assets/nb1/410.1-s-Modelos-de-ML.ipynb]], celda 35.
[^2]: [[sources/machine-learning/assets/nb3/450-solucion.ipynb]], celda 20.
[^3]: [[sources/machine-learning/assets/nb3/450-solucion.ipynb]], celda 21.
[^4]: [[sources/machine-learning/resumen-completo#Validación cruzada]]
[^5]: [[sources/machine-learning/assets/nb3/450-solucion.ipynb]], celda 17.
[^6]: [[sources/machine-learning/assets/nb3/450-solucion.ipynb]], celda 26.
[^7]: [[sources/machine-learning/assets/nb3/450-solucion.ipynb]], celda 11.
[^8]: [[sources/machine-learning/assets/nb1/410.1-s-Modelos-de-ML.ipynb]], celda 37.
[^9]: [[sources/machine-learning/assets/nb3/450-solucion.ipynb]], celda 24.
[^10]: [[sources/machine-learning/assets/nb1/410.1-s-Modelos-de-ML.ipynb]], celda 38.
[^11]: [[sources/big-data-science/assets/Material_Modulo3_Tema1_UNIE_RGM.pdf#page=11]]
