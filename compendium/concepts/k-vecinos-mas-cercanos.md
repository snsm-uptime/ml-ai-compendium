---
aliases: [k-nearest neighbors (KNN)]
courses: [big-data-science]
tags: [aprendizaje-supervisado]
dependencies: [clasificacion]
links: [aprendizaje-supervisado, escalado-de-variables]
created: 2026-12-09T00:37-06:00
updated: 2026-12-11T00:00-06:00
---

# K vecinos más cercanos

> Clasificar una instancia por la clase mayoritaria de sus vecinos más cercanos.

> [!abstract] Definición
> Algoritmo de clasificación supervisada que clasifica una instancia según la mayoría de las clases de sus vecinos más cercanos.[^1]

## Intuición

KNN es un aprendiz perezoso (instance-based) y no paramétrico sin fase de entrenamiento explícita que memoriza el conjunto de datos y requiere escalado previo de variables por depender de distancias.[^2]

## Formalización

Para una instancia nueva x se calcula su distancia a todas las instancias de entrenamiento, se toman las k más cercanas y se predice:[^2]

- Clasificación: la clase más frecuente entre los k vecinos (votación por pluralidad; con varias clases no hace falta superar el 50 %).
- Regresión: la media de los valores de los k vecinos.

Métricas de distancia habituales entre x y y en ℝⁿ:[^2]

- Euclídea (p = 2), la más usada: d(x, y) = √(Σᵢ (xᵢ − yᵢ)²)
- Manhattan (p = 1): d(x, y) = Σᵢ |xᵢ − yᵢ|
- Minkowski, que generaliza ambas: d(x, y) = (Σᵢ |xᵢ − yᵢ|ᵖ)^(1/p)
- Hamming, para vectores booleanos o cadenas: número de posiciones en que x e y difieren.

## Notación

- k: número de vecinos consultados; con k = 1 la instancia toma la clase de su vecino más cercano.[^2]
- k pequeño: bajo sesgo y alta varianza (tiende al sobreajuste); k grande: alto sesgo y baja varianza (suaviza, puede infraajustar). Datos con ruido o atípicos suelen ir mejor con k mayor.[^2]
- Se recomienda un k impar para evitar empates y elegirlo por validación cruzada.[^2]
- Solo tiene dos hiperparámetros: k y la métrica de distancia.[^2]

## Casos de uso

Es fácil de implementar e incorpora nuevas muestras sin reentrenar, pero escala mal en memoria y tiempo de predicción, sufre la maldición de la dimensionalidad y es propenso al sobreajuste con muchas variables (se mitiga con selección de variables o reducción de dimensionalidad).[^2]

- Imputación de datos faltantes en el preprocesamiento.[^2]
- Sistemas de recomendación a partir de datos de navegación (clickstream).[^2]
- Finanzas: riesgo crediticio, previsión bursátil y de tipos de cambio, detección de blanqueo de capitales.[^2]
- Salud: riesgo de infarto y de cáncer de próstata.[^2]
- Reconocimiento de patrones: clasificación de texto y de dígitos manuscritos.[^2]

## Ejemplos

- Configuración típica en scikit-learn: KNeighborsClassifier(n_neighbors=5, metric='minkowski', p=2), es decir, 5 vecinos con distancia euclídea, dentro de un Pipeline con preprocesamiento (escalado) antes de fit y predict.[^2]

## Relacionados

- [[concepts/clasificacion]]
- [[concepts/aprendizaje-supervisado]]
- [[concepts/escalado-de-variables]]
- [[concepts/validacion-cruzada]]
- [[concepts/sobreajuste]]
- [[concepts/imputacion]]

## Historial

- 2026-12-09: creado desde `assets/Material_Modulo3_Tema1_UNIE_RGM.pdf`.
- 2026-12-11: completadas Formalización, Notación, Casos de uso y Ejemplos desde IBM (fuente externa).

[^1]: [[sources/big-data-science/assets/Material_Modulo3_Tema1_UNIE_RGM.pdf#page=12]]
[^2]: ⚠️ Fuente externa (no provista por el dueño): IBM / Virtual Labs, https://www.ibm.com/think/topics/knn
