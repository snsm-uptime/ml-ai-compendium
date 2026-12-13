---
aliases: [train-test split]
courses: [machine-learning, big-data-science]
tags: [evaluacion-de-modelos]
dependencies: []
links: [validacion-cruzada, sobreajuste, modelo-de-referencia, desbalance-de-clases, exactitud, validacion-prospectiva, validacion-retrospectiva]
created: 2026-12-08T21:13-06:00
updated: 2026-12-09T00:37-06:00
---

# División entrenamiento-prueba

> Partición de los datos en entrenamiento y prueba con una semilla fija.

> [!abstract] Definición
> Se dividen los datos en entrenamiento y prueba, por ejemplo 80/20 con `train_test_split`, fijando `random_state` para que el resultado sea reproducible.[^1][^2]

## Intuición

Con pocos datos el conjunto de prueba es pequeño y un par de aciertos o fallos cambian mucho la métrica, por lo que conviene complementarlo con validación cruzada.[^1][^3][^4]

El objetivo de dividir el conjunto de datos es entrenar el modelo con suficientes datos para aprender patrones mientras se reserva un conjunto independiente para evaluar su capacidad de generalización a datos no vistos; antes de la división los datos pueden mezclarse aleatoriamente para evitar sesgos.[^7]

## Formalización

`train_test_split` divide arrays o matrices en subconjuntos aleatorios de entrenamiento y prueba; por defecto baraja los datos antes de dividir (`shuffle=True`) y, si no se indica tamaño, reserva 0,25 para prueba.[^5]

Con `stratify`, la división se hace de forma estratificada usando esas etiquetas de clase; con `shuffle=False`, `stratify` debe ser `None`.[^5]

## Notación

- `test_size` y `train_size` son proporciones entre 0 y 1 (o números absolutos de muestras); `random_state` fija el barajado; el resultado se desempaqueta como `X_train, X_test, y_train, y_test`.[^5]

## Discrepancias

La división tradicional separa entre el 70 % y el 80 % de los datos para entrenamiento y el 20 % a 30 % restante como datos de validación para evaluar el modelo durante el entrenamiento, ajustar hiperparámetros y tomar decisiones de diseño.[^7]

## Casos de uso

Proporciones habituales son 80/20, 67/33 y 50/50.[^6]

Proporciones habituales en la división tradicional son 70–80 % para entrenamiento y 20–30 % para validación; ante clases desequilibradas se usa división estratificada, en series temporales Time Series Split para preservar el orden temporal, y con grupos o clústeres GroupKFold para mantenerlos intactos.[^7]

## Ejemplos

- [[examples/exactitud_test_pequeno_vs_validacion_cruzada/exactitud_test_pequeno_vs_validacion_cruzada]]: cómo varía la exactitud en un test de 30 casos según la semilla de la división, frente a la estabilidad de la validación cruzada estratificada.

## Relacionados

- [[concepts/validacion-cruzada]]
- [[concepts/sobreajuste]]
- [[concepts/modelo-de-referencia]]
- [[concepts/desbalance-de-clases]]
- [[concepts/exactitud]]
- [[concepts/validacion-prospectiva]]
- [[concepts/validacion-retrospectiva]]

## Historial

- 2026-12-08: creado desde `assets/nb3/450-solucion.ipynb`.
- 2026-12-09: actualizado desde `assets/Material_Modulo3_Tema1_UNIE_RGM.pdf`.

[^1]: [[sources/machine-learning/assets/nb3/450-solucion.ipynb]], celda 13.
[^2]: [[sources/machine-learning/assets/nb3/450-solucion.ipynb]], celda 14.
[^3]: [[sources/machine-learning/assets/nb3/450-solucion.ipynb]], celda 17.
[^4]: [[sources/machine-learning/assets/nb3/450-solucion.ipynb]], celda 26.
[^5]: ⚠️ Fuente externa (no provista por el dueño): scikit-learn developers, «sklearn.model_selection.train_test_split», https://scikit-learn.org/stable/modules/generated/sklearn.model_selection.train_test_split.html
[^6]: ⚠️ Fuente externa (no provista por el dueño): Jason Brownlee, Machine Learning Mastery, «Train-Test Split for Evaluating Machine Learning Algorithms», https://machinelearningmastery.com/train-test-split/
[^7]: [[sources/big-data-science/assets/Material_Modulo3_Tema1_UNIE_RGM.pdf#page=11]]
