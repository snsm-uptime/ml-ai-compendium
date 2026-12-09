---
aliases: [train-test split]
courses: [machine-learning]
tags: [evaluacion-de-modelos]
dependencies: []
links: [validacion-cruzada, sobreajuste, modelo-de-referencia, desbalance-de-clases, exactitud]
created: 2026-12-08T21:13-06:00
updated: 2026-12-08T21:13-06:00
---

# División entrenamiento-prueba

> Partición de los datos en entrenamiento y prueba con una semilla fija.

> [!abstract] Definición
> Se dividen los datos en entrenamiento y prueba, por ejemplo 80/20 con `train_test_split`, fijando `random_state` para que el resultado sea reproducible.[^1][^2]

## Intuición

Con pocos datos el conjunto de prueba es pequeño y un par de aciertos o fallos cambian mucho la métrica, por lo que conviene complementarlo con validación cruzada.[^1][^3][^4]

## Formalización

`train_test_split` divide arrays o matrices en subconjuntos aleatorios de entrenamiento y prueba; por defecto baraja los datos antes de dividir (`shuffle=True`) y, si no se indica tamaño, reserva 0,25 para prueba.[^5]

Con `stratify`, la división se hace de forma estratificada usando esas etiquetas de clase; con `shuffle=False`, `stratify` debe ser `None`.[^5]

## Notación

- `test_size` y `train_size` son proporciones entre 0 y 1 (o números absolutos de muestras); `random_state` fija el barajado; el resultado se desempaqueta como `X_train, X_test, y_train, y_test`.[^5]

## Casos de uso

Proporciones habituales son 80/20, 67/33 y 50/50.[^6]

## Ejemplos

- [[examples/exactitud_test_pequeno_vs_validacion_cruzada]]: cómo varía la exactitud en un test de 30 casos según la semilla de la división, frente a la estabilidad de la validación cruzada estratificada.

## Relacionados

- [[concepts/validacion-cruzada]]
- [[concepts/sobreajuste]]
- [[concepts/modelo-de-referencia]]
- [[concepts/desbalance-de-clases]]
- [[concepts/exactitud]]

## Historial

- 2026-12-08: creado desde `assets/nb3/450-solucion.ipynb`.

[^1]: [[sources/machine-learning/assets/nb3/450-solucion.ipynb]], celda 13.
[^2]: [[sources/machine-learning/assets/nb3/450-solucion.ipynb]], celda 14.
[^3]: [[sources/machine-learning/assets/nb3/450-solucion.ipynb]], celda 17.
[^4]: [[sources/machine-learning/assets/nb3/450-solucion.ipynb]], celda 26.
[^5]: ⚠️ Fuente externa (no provista por el dueño): scikit-learn developers, «sklearn.model_selection.train_test_split», https://scikit-learn.org/stable/modules/generated/sklearn.model_selection.train_test_split.html
[^6]: ⚠️ Fuente externa (no provista por el dueño): Jason Brownlee, Machine Learning Mastery, «Train-Test Split for Evaluating Machine Learning Algorithms», https://machinelearningmastery.com/train-test-split/
