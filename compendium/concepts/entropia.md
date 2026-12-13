---
aliases: [entropy]
courses: [probabilidad-estadistica, machine-learning]
tags: [teoria-de-la-informacion]
dependencies: [distribucion-de-probabilidad]
links: [entropia-cruzada, incertidumbre, distribucion-uniforme, ganancia-de-informacion, impureza-de-gini, arbol-de-decision]
created: 2026-12-08T19:26-06:00
updated: 2026-12-08T21:13-06:00
---

# Entropía

> Sorpresa media de una variable aleatoria.

> [!abstract] Definición
> La entropía de Shannon cuantifica la cantidad promedio de sorpresa o incertidumbre de una variable aleatoria.[^1][^2]

## Intuición

−log pᵢ es la sorpresa de observar xᵢ; la entropía es la sorpresa media. Es máxima si todos los resultados son igual de probables y mínima si uno es seguro.[^1][^2]

## Formalización

H(X) = −Σᵢ pᵢ log_b pᵢ, con el convenio 0·log 0 = 0.[^1][^2]

Es no negativa, está acotada por log_b n (alcanzado solo con la distribución uniforme) y es aditiva para variables independientes: H(X, Y) = H(X) + H(Y).[^1][^2]

En base 2 se escribe Entropía = −Σᵢ pᵢ log₂(pᵢ).[^3]

## Notación

- La base b fija las unidades: bits (b = 2), nats (b = e) o hartleys (b = 10).[^2]

## Casos de uso

Aparece en aprendizaje automático como criterio de partición en árboles de decisión y, como entropía cruzada, como función de pérdida en clasificación.[^2]

La entropía es uno de los criterios de partición de DecisionTreeClassifier: en cada división se eligen la variable y el umbral que maximizan la ganancia de información.[^4]

En árboles de decisión la entropía es otra medida de impureza (criterion='entropy'); en la práctica da árboles muy parecidos a los de la impureza de Gini.[^5][^6][^7]

## Ejemplos

- [[examples/entropia_y_entropia_cruzada/entropia_y_entropia_cruzada]]: entropía binaria y de distribuciones concentradas, y entropía cruzada frente a predicciones
- [[examples/arbol_de_decision_impureza_de_gini/arbol_de_decision_impureza_de_gini]]: árbol de clasificación con numpy: Gini y ganancia de información de cada corte, búsqueda en puntos medios, regiones según la profundidad y comparación con DecisionTreeClassifier

## Relacionados

- [[concepts/distribucion-de-probabilidad]]
- [[concepts/entropia-cruzada]]
- [[concepts/incertidumbre]]
- [[concepts/distribucion-uniforme]]
- [[concepts/ganancia-de-informacion]]
- [[concepts/impureza-de-gini]]
- [[concepts/arbol-de-decision]]

## Historial

- 2026-12-08: creado desde `apuntes-probabilidad-y-estadistica.pdf`.
- 2026-12-08: creado desde `solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb`.
- 2026-12-08: actualizado desde `assets/25 Most Important Mathematical Definitions in Data Science.jpeg`.
- 2026-12-08: actualizado desde `assets/nb2/410.2-s-Modelos-de-ML.ipynb`.
- 2026-12-08: actualizado desde `resumen-completo.md`.
- 2026-12-08: actualizado desde `assets/400-Modelos-de-Machine-Learning.pdf`.
- 2026-12-08: actualizado desde `assets/Ejemplo-Arbol-Decision.ipynb`.

[^1]: [[sources/probabilidad-estadistica/assets/apuntes-probabilidad-y-estadistica.pdf#page=15]]
[^2]: [[sources/probabilidad-estadistica/assets/solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb]], celda 17.
[^3]: [[sources/machine-learning/assets/25 Most Important Mathematical Definitions in Data Science.jpeg]]
[^4]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 18.
[^5]: [[sources/machine-learning/resumen-completo#Entropía y ganancia de información]]
[^6]: [[sources/machine-learning/assets/400-Modelos-de-Machine-Learning.pdf#page=5]]
[^7]: [[sources/machine-learning/assets/Ejemplo-Arbol-Decision.ipynb]], celda 11.
