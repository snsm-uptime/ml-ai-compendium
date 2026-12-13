---
aliases: [accuracy]
courses: [probabilidad-estadistica, machine-learning]
tags: [evaluacion-de-modelos]
dependencies: [matriz-de-confusion]
links: [precision, f1-score, validacion-cruzada, division-entrenamiento-prueba, modelo-de-referencia]
created: 2026-12-08T19:26-06:00
updated: 2026-12-08T21:13-06:00
---

# Exactitud

> Proporción de predicciones correctas.

> [!abstract] Definición
> La exactitud mide la proporción de predicciones correctas sobre el total de predicciones realizadas por el modelo.[^1]

## Intuición

La exactitud engaña cuando las clases están desbalanceadas y no distingue entre tipos de error.[^3]

La accuracy global no revela qué tipos de error comete el modelo; en churn no pesa igual un falso negativo que un falso positivo.[^4]

Con un conjunto de prueba pequeño la exactitud es muy sensible: con 36 muestras un solo error baja una exactitud de 1.00 a 0.97.[^5]

## Formalización

Exactitud = (TP + TN)/(TP + FP + TN + FN).[^1]

## Notación

- Los apuntes llaman 'Precisión' a esta métrica (accuracy), mientras que el notebook reserva 'precisión' para el valor predictivo positivo.[^1][^2]
- El notebook de Machine Learning calcula `accuracy_score` pero imprime el resultado como 'Precisión del modelo'.[^6]

## Casos de uso

Es adecuada cuando todas las clases tienen la misma importancia y están balanceadas en el conjunto de datos.[^1]

La accuracy media de validación cruzada se usa para comparar criterios de partición, profundidades y modelos (árbol, Random Forest, Gradient Boosting).[^7][^8][^9][^10]

En clasificación multiclase se complementa con la matriz de confusión y la validación cruzada estratificada.[^11][^5]

## Ejemplos

- [[examples/metricas_clasificacion_regresion_logistica/metricas_clasificacion_regresion_logistica]]: matriz de confusión y métricas de una regresión logística, Fβ y el efecto del umbral
- [[examples/exactitud_test_pequeno_vs_validacion_cruzada/exactitud_test_pequeno_vs_validacion_cruzada]]: cómo varía la exactitud en un test de 30 casos según la semilla de la división, frente a la estabilidad de la validación cruzada estratificada.

## Relacionados

- [[concepts/matriz-de-confusion]]
- [[concepts/precision]]
- [[concepts/f1-score]]
- [[concepts/validacion-cruzada]]
- [[concepts/division-entrenamiento-prueba]]
- [[concepts/modelo-de-referencia]]

## Historial

- 2026-12-08: creado desde `apuntes-probabilidad-y-estadistica.pdf`.
- 2026-12-08: creado desde `solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb`.
- 2026-12-08: actualizado desde `assets/nb2/410.2-s-Modelos-de-ML.ipynb`.
- 2026-12-08: actualizado desde `assets/nb3/450-solucion.ipynb`.

[^1]: [[sources/probabilidad-estadistica/assets/apuntes-probabilidad-y-estadistica.pdf#page=5]]
[^2]: [[sources/probabilidad-estadistica/assets/solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb]], celda 32.
[^3]: ⚠️ Fuente externa (no provista por el dueño): Google, Machine Learning Crash Course, «Classification: Accuracy, recall, precision, and related metrics», https://developers.google.com/machine-learning/crash-course/classification/accuracy
[^4]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 55.
[^5]: [[sources/machine-learning/assets/nb3/450-solucion.ipynb]], celda 17.
[^6]: [[sources/machine-learning/assets/nb3/450-solucion.ipynb]], celda 16.
[^7]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 20.
[^8]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 27.
[^9]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 35.
[^10]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 60.
[^11]: [[sources/machine-learning/assets/nb3/450-solucion.ipynb]], celda 11.
