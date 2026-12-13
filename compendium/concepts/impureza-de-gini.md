---
aliases: [Gini impurity]
courses: [machine-learning]
tags: [aprendizaje-supervisado]
dependencies: []
links: [entropia, ganancia-de-informacion, arbol-de-decision]
created: 2026-12-08T21:13-06:00
updated: 2026-12-08T21:13-06:00
---

# Impureza de Gini

> Medida de lo mezcladas que están las clases en un nodo de un árbol.

> [!abstract] Definición
> La impureza de Gini mide lo mezcladas que están las clases en un nodo: vale 0 si todas las observaciones son de la misma clase y es máxima con las clases a partes iguales.[^1][^2][^3]

## Intuición

Es la probabilidad de equivocarse al etiquetar una observación al azar respetando las proporciones del nodo; con dos clases es máxima, 0,5, a partes iguales.[^4][^5][^1]

Gini y entropía suelen dar resultados muy parecidos; Gini es algo más rápido porque no usa logaritmos y es el criterio por defecto en sklearn.[^6][^7][^5]

## Formalización

Gini(S) = 1 − Σᵢ pᵢ², con pᵢ la proporción de elementos de S en la clase Cᵢ; con dos clases, G = 2p(1 − p).[^2][^4][^1]

Con 6 «Sí» y 4 «No» en el nodo, G = 1 − (0.6² + 0.4²) = 0.48.[^3]

Un corte se evalúa con la media ponderada G_corte = (n_izq/n)G_izq + (n_der/n)G_der, y la ganancia es G_padre − G_corte.[^8]

## Notación

- El material la llama «índice de Gini» y escribe Gini(S) = 1 − Σ pᵢ²; el notebook 410.2 escribe G = 1 − Σ_c p_c². Aquí se usa «impureza de Gini», porque el índice de Gini es también una medida de desigualdad en economía.[^9][^3]
- plot_tree muestra el valor de Gini de cada nodo cuando se pasa impurity=True.[^10][^11]

## Casos de uso

Es el criterio por defecto de DecisionTreeClassifier y algo más rápido que la entropía; no se usa en árboles de regresión, que miden los cortes con el error cuadrático.[^1]

## Ejemplos

- [[examples/arbol_de_decision_impureza_de_gini/arbol_de_decision_impureza_de_gini]]: árbol de clasificación con numpy: Gini y ganancia de información de cada corte, búsqueda en puntos medios, regiones según la profundidad y comparación con DecisionTreeClassifier
- [[examples/arbol_de_decision_gini_y_profundidad/arbol_de_decision_gini_y_profundidad]]: calcula a mano la impureza de Gini y la ganancia de información de la raíz, compara Gini y entropía y recorre max_depth de infraajuste a sobreajuste con la importancia de variables.

## Relacionados

- [[concepts/entropia]]
- [[concepts/ganancia-de-informacion]]
- [[concepts/arbol-de-decision]]

## Historial

- 2026-12-08: creado desde `resumen-completo.md`.
- 2026-12-08: creado desde `assets/400-Modelos-de-Machine-Learning.pdf`.
- 2026-12-08: creado desde `assets/nb2/410.2-s-Modelos-de-ML.ipynb`.
- 2026-12-08: creado desde `assets/Ejemplo-Arbol-Decision.ipynb`.

[^1]: [[sources/machine-learning/resumen-completo#Impureza de Gini]]
[^2]: [[sources/machine-learning/assets/400-Modelos-de-Machine-Learning.pdf#page=5]]
[^3]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 14.
[^4]: [[sources/machine-learning/assets/Ejemplo-Arbol-Decision.ipynb]], celda 9.
[^5]: [[sources/machine-learning/assets/Ejemplo-Arbol-Decision.ipynb]], celda 11.
[^6]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 18.
[^7]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 21.
[^8]: [[sources/machine-learning/assets/Ejemplo-Arbol-Decision.ipynb]], celda 14.
[^9]: [[sources/machine-learning/resumen-completo#2. "Índice de Gini" frente a "Impureza de Gini"]]
[^10]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 15.
[^11]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 16.
