---
aliases: [imputation]
courses: [machine-learning]
tags: [preprocesamiento]
dependencies: []
links: [analisis-exploratorio-de-datos, validacion-cruzada, escalado-de-variables]
created: 2026-12-08T21:13-06:00
updated: 2026-12-08T21:13-06:00
---

# Imputación

> Relleno de los valores faltantes con valores estimados en lugar de descartar filas.

> [!abstract] Definición
> Imputar es rellenar los valores faltantes con un valor estimado, porque los modelos de scikit-learn no aceptan NaN y descartar filas suele perder demasiados datos.[^1][^2]

## Intuición

Descartar filas suele ser mala idea: si el 20 % de las filas tiene algún NaN, se pierde un quinto de los datos.[^2]

## Formalización

Hay tres mecanismos de datos faltantes: MCAR (falta con la misma probabilidad en cualquier observación), MAR (la probabilidad depende de otras variables observadas) y MNAR (depende del propio valor faltante, el caso más difícil).[^2][^1]

Estrategias habituales: media (datos numéricos MCAR, sensible a atípicos), mediana (robusta a outliers), moda (variables categóricas), valor constante (cuando la ausencia tiene significado propio) y modelos como k-NN, regresión o árboles (recomendados para MAR o MNAR).[^2][^1]

## Notación

- `SimpleImputer` y `KNNImputer` de sklearn cubren la mayoría de los casos y se encadenan con el modelo en un `Pipeline` para aplicarse igual en entrenamiento y predicción.[^2][^3]

## Casos de uso

Un heatmap de `df.isna()` muestra si los NaN se concentran en columnas concretas o están dispersos, lo que orienta la estrategia de imputación.[^4][^5]

Se aplica con `SimpleImputer` o `KNNImputer` dentro de un `Pipeline` y la estrategia se elige con validación cruzada; una columna con más del 40-50 % de NaN suele eliminarse.[^1][^2]

## Ejemplos

- [[examples/imputacion_estrategias_pipeline/imputacion_estrategias_pipeline]]: simula faltantes MCAR, MAR y MNAR y compara por validación cruzada media, mediana, constante y KNNImputer dentro de un Pipeline

## Relacionados

- [[concepts/analisis-exploratorio-de-datos]]
- [[concepts/validacion-cruzada]]
- [[concepts/escalado-de-variables]]

## Historial

- 2026-12-08: creado desde `assets/nb2/410.2-s-Modelos-de-ML.ipynb`.
- 2026-12-08: creado desde `resumen-completo.md`.

[^1]: [[sources/machine-learning/resumen-completo#Imputación de datos faltantes]]
[^2]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 52.
[^3]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 54.
[^4]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 50.
[^5]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 51.
