---
aliases: [decision boundary]
courses: [machine-learning]
tags: [aprendizaje-supervisado]
dependencies: [regresion-logistica]
links: [funcion-sigmoide, umbral-de-decision, arbol-de-decision, sobreajuste, infraajuste]
created: 2026-12-08T21:13-06:00
updated: 2026-12-08T21:13-06:00
---

# Frontera de decisión

> Lugar del espacio de variables donde el clasificador cambia de clase.

> [!abstract] Definición
> La frontera de decisión separa la zona donde el modelo predice la clase 0 de la zona donde predice la clase 1; en la regresión logística son los puntos con probabilidad exactamente 0,5.[^1]

## Intuición

La regresión logística traza una frontera lineal; un árbol de decisión, cuyos cortes miran una sola variable, produce regiones rectangulares.[^2][^3]

Ninguna recta separa por completo dos clases que se mezclan.[^4]

## Formalización

Es una hipersuperficie que divide el espacio de variables en dos conjuntos, uno por clase; si es un hiperplano, el problema de clasificación es lineal.[^5]

En la regresión logística con dos variables, la frontera es $w_0 + w_1x_1 + w_2x_2 = 0$, es decir, z = 0, donde la probabilidad predicha vale 0,5.[^6]

## Notación

- z es la suma ponderada de las variables (entrada de la sigmoide), w₀ el término constante, w₁ y w₂ los pesos de x₁ y x₂, y p la probabilidad predicha de la clase 1 (clase 1 si p ≥ 0,5).[^6]

## Casos de uso

- Visualizarla da intuición de cómo el modelo separa los datos: una frontera recta indica un modelo simple y una muy ondulada uno complejo.[^6]
- Sirve para diagnosticar: una frontera que separa perfectamente todos los puntos de entrenamiento sugiere sobreajuste, y una que apenas separa las clases sugiere infraajuste.[^6]

## Ejemplos

- [[examples/regresion_logistica_desde_cero/regresion_logistica_desde_cero]]: regresión logística con numpy: sigmoide, log-loss, gradiente comprobado con diferencias finitas, evolución de la frontera de decisión y comparación con LogisticRegression con y sin L2

## Relacionados

- [[concepts/regresion-logistica]]
- [[concepts/funcion-sigmoide]]
- [[concepts/umbral-de-decision]]
- [[concepts/arbol-de-decision]]
- [[concepts/sobreajuste]]
- [[concepts/infraajuste]]

## Historial

- 2026-12-08: creado desde `assets/Ejemplo-Regresion-Logistica.ipynb`.
- 2026-12-08: creado desde `assets/nb1/410.1-s-Modelos-de-ML.ipynb`.
- 2026-12-08: creado desde `assets/Ejemplo-Arbol-Decision.ipynb`.

[^1]: [[sources/machine-learning/assets/Ejemplo-Regresion-Logistica.ipynb]], celda 35.
[^2]: [[sources/machine-learning/assets/nb1/410.1-s-Modelos-de-ML.ipynb]], celda 69.
[^3]: [[sources/machine-learning/assets/Ejemplo-Arbol-Decision.ipynb]], celda 30.
[^4]: [[sources/machine-learning/assets/Ejemplo-Regresion-Logistica.ipynb]], celda 51.
[^5]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Decision boundary», https://en.wikipedia.org/wiki/Decision_boundary
[^6]: ⚠️ Fuente externa (no provista por el dueño): ApX Machine Learning, «Decision Boundaries», Introduction to Machine Learning, https://apxml.com/courses/introduction-to-machine-learning/chapter-4-supervised-learning-classification/decision-boundaries
