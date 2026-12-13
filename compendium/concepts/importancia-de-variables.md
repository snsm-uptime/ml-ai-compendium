---
aliases: [feature importance]
courses: [machine-learning]
tags: [aprendizaje-supervisado]
dependencies: [arbol-de-decision, bosque-aleatorio]
links: [impureza-de-gini, analisis-exploratorio-de-datos, correlacion]
created: 2026-12-08T21:13-06:00
updated: 2026-12-08T21:13-06:00
---

# Importancia de variables

> Cuánto pesa cada variable de entrada en las predicciones de un modelo.

> [!abstract] Definición
> La importancia de variables mide cuánto pesa cada variable de entrada en las predicciones de un modelo, como la que expone un Random Forest en `feature_importances_`.[^3][^4] Permite comprobar si el modelo se apoya en señales con sentido o aprende ruido.[^4][^5]

## Intuición

En un bosque aleatorio la importancia es más estable que en un único árbol porque se promedia la contribución de cada variable a lo largo de todos los árboles.[^2]

Si las variables más importantes coinciden con las que el análisis exploratorio mostraba más correlacionadas con el objetivo, el modelo se apoya en señales con sentido y no aprende ruido.[^4][^5]

## Formalización

Importancia por permutación: con la puntuación de referencia $s$ del modelo y $s_{k,j}$ la puntuación tras barajar la columna $j$ en la repetición $k$, $i_j = s - \frac{1}{K}\sum_{k=1}^{K} s_{k,j}$.[^8]

La importancia basada en impureza (MDI) mide la disminución media de la impureza según el criterio de división (Gini, log-loss o MSE); está sesgada hacia variables de alta cardinalidad y puede inflarse si el modelo sobreajusta.[^8]

## Notación

- En sklearn se lee en el atributo `feature_importances_` del modelo entrenado.[^6][^7]

## Discrepancias

En los modelos basados en árboles, la importancia de variables es una puntuación por variable que mide cuánto reduce la impureza cada variable al usarse para dividir; así la calcula sklearn.[^1][^2]

## Casos de uso

Se visualiza con un gráfico de barras horizontales de las importancias ordenadas.[^3]

## Ejemplos

- [[examples/arbol_de_decision_gini_y_profundidad/arbol_de_decision_gini_y_profundidad]]: calcula a mano la impureza de Gini y la ganancia de información de la raíz, compara Gini y entropía y recorre max_depth de infraajuste a sobreajuste con la importancia de variables.
- [[examples/bosque_aleatorio_oob_y_numero_de_arboles/bosque_aleatorio_oob_y_numero_de_arboles]]: comprueba el 36,8 % out-of-bag, compara árbol y bosque en problemas sencillo y complejo y sigue el OOB score frente al test al añadir árboles, con Gradient Boosting como contraste
- [[examples/bosque_aleatorio_validacion_cruzada_vinos/bosque_aleatorio_validacion_cruzada_vinos]]: Random Forest sobre el dataset de vinos con validación cruzada estratificada, importancia de variables y comparación con una regresión logística de referencia.

## Relacionados

- [[concepts/arbol-de-decision]]
- [[concepts/bosque-aleatorio]]
- [[concepts/impureza-de-gini]]
- [[concepts/analisis-exploratorio-de-datos]]
- [[concepts/correlacion]]

## Historial

- 2026-12-08: creado desde `assets/nb2/410.2-s-Modelos-de-ML.ipynb`.
- 2026-12-08: creado desde `assets/nb3/450-solucion.ipynb`.

[^1]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 9.
[^2]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 41.
[^3]: [[sources/machine-learning/assets/nb3/450-solucion.ipynb]], celda 22.
[^4]: [[sources/machine-learning/assets/nb3/450-solucion.ipynb]], celda 23.
[^5]: [[sources/machine-learning/assets/nb3/450-solucion.ipynb]], celda 26.
[^6]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 10.
[^7]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 42.
[^8]: ⚠️ Fuente externa (no provista por el dueño): scikit-learn developers, «Permutation feature importance», https://scikit-learn.org/stable/modules/permutation_importance.html
