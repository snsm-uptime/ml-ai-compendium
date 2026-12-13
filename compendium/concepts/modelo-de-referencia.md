---
aliases: [baseline]
courses: [machine-learning]
tags: [evaluacion-de-modelos]
dependencies: []
links: [exactitud, division-entrenamiento-prueba, validacion-cruzada, desbalance-de-clases]
created: 2026-12-08T21:13-06:00
updated: 2026-12-08T21:13-06:00
---

# Modelo de referencia

> Modelo sencillo con el que se mide cuánto gana el modelo elegido.

> [!abstract] Definición
> Un modelo de referencia (baseline) es un modelo más sencillo que se entrena para ver cuánto gana realmente el modelo elegido.[^1][^2]

## Intuición

Si el modelo de referencia rinde casi igual que el elegido, las clases son bastante separables y la elección del modelo no es crítica.[^3][^4]

## Formalización

`DummyClassifier` ignora las variables de entrada: con `strategy='most_frequent'` siempre predice la clase más frecuente de $y$, así que su exactitud es la proporción de esa clase (0.75 si $y = [0,1,1,1]$).[^5]

## Notación

- En scikit-learn el parámetro `strategy` elige el baseline: `'most_frequent'`, `'prior'` (por defecto), `'stratified'`, `'uniform'` o `'constant'`.[^5]

## Casos de uso

`DummyClassifier` sirve como baseline simple con el que comparar clasificadores más complejos; la estrategia `'constant'` es útil para métricas que evalúan una clase no mayoritaria.[^5]

## Ejemplos

- [[examples/bosque_aleatorio_validacion_cruzada_vinos/bosque_aleatorio_validacion_cruzada_vinos]]: Random Forest sobre el dataset de vinos con validación cruzada estratificada, importancia de variables y comparación con una regresión logística de referencia.

## Relacionados

- [[concepts/exactitud]]
- [[concepts/division-entrenamiento-prueba]]
- [[concepts/validacion-cruzada]]
- [[concepts/desbalance-de-clases]]

## Historial

- 2026-12-08: creado desde `assets/nb3/450-solucion.ipynb`.

[^1]: [[sources/machine-learning/assets/nb3/450-solucion.ipynb]], celda 12.
[^2]: [[sources/machine-learning/assets/nb3/450-solucion.ipynb]], celda 17.
[^3]: [[sources/machine-learning/assets/nb3/450-solucion.ipynb]], celda 25.
[^4]: [[sources/machine-learning/assets/nb3/450-solucion.ipynb]], celda 26.
[^5]: ⚠️ Fuente externa (no provista por el dueño): scikit-learn developers, «sklearn.dummy.DummyClassifier», https://scikit-learn.org/stable/modules/generated/sklearn.dummy.DummyClassifier.html
