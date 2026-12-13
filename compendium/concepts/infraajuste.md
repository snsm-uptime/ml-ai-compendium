---
aliases: [underfitting]
courses: [machine-learning]
tags: [aprendizaje-supervisado]
dependencies: []
links: [sobreajuste, curva-de-aprendizaje, regularizacion, frontera-de-decision]
created: 2026-12-08T21:13-06:00
updated: 2026-12-08T21:13-06:00
---

# Infraajuste

> Modelo demasiado simple que rinde mal en entrenamiento y en datos nuevos.

> [!abstract] Definición
> Hay infraajuste cuando el modelo es demasiado simple y no capta los patrones de los datos.[^1][^2][^3] Un ejemplo es un árbol con max_depth=1, demasiado simple para captar la estructura de los datos.[^4]

## Intuición

Rinde mal tanto en los datos de entrenamiento como en los nuevos y muestra alto sesgo y baja varianza.[^2][^1]

En una SVM con γ pequeño la frontera es casi lineal y no captura la curvatura de los datos.[^5][^6]

Es como un estudiante que apenas estudia y falla en todo.[^3]

## Formalización

El análisis sesgo-varianza descompone el error de un modelo en error de sesgo, error de varianza y error irreducible; el infraajuste es el caso de sesgo alto y varianza baja, inverso al sobreajuste.[^9]

## Notación

## Casos de uso

Se detecta porque la métrica es baja en entrenamiento y en validación; más datos no ayudan, hace falta un modelo más expresivo o menos regularización.[^3][^7][^8]

## Ejemplos

- [[examples/sobreajuste_grado_polinomial_y_curvas_de_aprendizaje/sobreajuste_grado_polinomial_y_curvas_de_aprendizaje]]: polinomios de grado 1, 4 y 15 con R² de entrenamiento frente a validación cruzada, y curvas de aprendizaje que distinguen alto sesgo de alta varianza
- [[examples/arbol_de_decision_gini_y_profundidad/arbol_de_decision_gini_y_profundidad]]: calcula a mano la impureza de Gini y la ganancia de información de la raíz, compara Gini y entropía y recorre max_depth de infraajuste a sobreajuste con la importancia de variables.

## Relacionados

- [[concepts/sobreajuste]]
- [[concepts/curva-de-aprendizaje]]
- [[concepts/regularizacion]]
- [[concepts/frontera-de-decision]]

## Historial

- 2026-12-08: creado desde `assets/nb1/410.1-s-Modelos-de-ML.ipynb`.
- 2026-12-08: creado desde `assets/Underfitting and Overfitting.png`.
- 2026-12-08: creado desde `assets/nb2/410.2-s-Modelos-de-ML.ipynb`.
- 2026-12-08: creado desde `resumen-completo.md`.

[^1]: [[sources/machine-learning/assets/nb1/410.1-s-Modelos-de-ML.ipynb]], celda 45.
[^2]: [[sources/machine-learning/assets/Underfitting and Overfitting.png]]
[^3]: [[sources/machine-learning/resumen-completo#Sobreajuste e infraajuste]]
[^4]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 28.
[^5]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 76.
[^6]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 78.
[^7]: [[sources/machine-learning/resumen-completo#Curvas de aprendizaje]]
[^8]: [[sources/machine-learning/assets/nb1/410.1-s-Modelos-de-ML.ipynb]], celda 49.
[^9]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Overfitting», https://en.wikipedia.org/wiki/Overfitting
