---
aliases: [confusion matrix]
courses: [probabilidad-estadistica, machine-learning]
tags: [evaluacion-de-modelos]
dependencies: []
links: [exactitud, precision, sensibilidad, especificidad, valor-predictivo-negativo, f1-score]
created: 2026-12-08T19:26-06:00
updated: 2026-12-08T21:13-06:00
---

# Matriz de confusión

> Tabla que cruza las clases predichas con las reales.

> [!abstract] Definición
> La matriz de confusión resume las predicciones de un modelo de clasificación contrastándolas con las clases reales.[^1][^2]

## Intuición

El nombre viene de que la matriz muestra si el modelo confunde dos clases, etiquetando una como otra de forma sistemática.[^5]

Una matriz de confusión diagonal indica que el modelo no se confundió en ninguna clase.[^9][^10]

## Formalización

En un problema binario tiene cuatro celdas: verdaderos positivos, falsos positivos, verdaderos negativos y falsos negativos.[^1][^2]

Una matriz multiclase se reduce a matrices binarias 2x2 con la estrategia one-vs-all: la clase de interés es la positiva y el resto, negativas.[^4]

## Notación

- Los apuntes usan las siglas inglesas TP, TN, FP, FN y ponen la predicción en filas; el notebook usa VP, VN, FP, FN y pone la clase real en filas.[^3][^1][^2]

## Casos de uso

La matriz se extiende a más de dos clases y puede normalizarse por clase real (filas), por clase predicha (columnas) o sobre el total.[^6]

En la predicción de churn complementa la accuracy mostrando cómo se reparten falsos negativos y falsos positivos.[^7][^8]

En clasificación multiclase se obtiene con `confusion_matrix` y se acompaña del `classification_report`, con precisión, recall y F1 por clase y sus medias macro y ponderada.[^9]

## Ejemplos

- [[examples/metricas_clasificacion_regresion_logistica/metricas_clasificacion_regresion_logistica]]: matriz de confusión y métricas de una regresión logística, Fβ y el efecto del umbral
- [[examples/f1_multiclase_macro_micro_ponderado/f1_multiclase_macro_micro_ponderado]]: Macro, Micro y F1 ponderado a mano desde una matriz multiclase desbalanceada

## Relacionados

- [[concepts/exactitud]]
- [[concepts/precision]]
- [[concepts/sensibilidad]]
- [[concepts/especificidad]]
- [[concepts/valor-predictivo-negativo]]
- [[concepts/f1-score]]

## Historial

- 2026-12-08: creado desde `apuntes-probabilidad-y-estadistica.pdf`.
- 2026-12-08: creado desde `solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb`.
- 2026-12-08: actualizado desde `assets/nb2/410.2-s-Modelos-de-ML.ipynb`.
- 2026-12-08: actualizado desde `assets/nb3/450-solucion.ipynb`.

[^1]: [[sources/probabilidad-estadistica/assets/apuntes-probabilidad-y-estadistica.pdf#page=6]]
[^2]: [[sources/probabilidad-estadistica/assets/solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb]], celda 31.
[^3]: [[sources/probabilidad-estadistica/assets/apuntes-probabilidad-y-estadistica.pdf#page=5]]
[^4]: [[sources/probabilidad-estadistica/assets/apuntes-probabilidad-y-estadistica.pdf#page=7]]
[^5]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Confusion matrix», https://en.wikipedia.org/wiki/Confusion_matrix
[^6]: ⚠️ Fuente externa (no provista por el dueño): scikit-learn developers, «sklearn.metrics.confusion_matrix», https://scikit-learn.org/stable/modules/generated/sklearn.metrics.confusion_matrix.html
[^7]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 55.
[^8]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 56.
[^9]: [[sources/machine-learning/assets/nb3/450-solucion.ipynb]], celda 18.
[^10]: [[sources/machine-learning/assets/nb3/450-solucion.ipynb]], celda 19.
