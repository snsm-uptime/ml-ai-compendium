---
aliases: [information gain]
courses: [machine-learning]
tags: [aprendizaje-supervisado]
dependencies: [entropia]
links: [impureza-de-gini, arbol-de-decision]
created: 2026-12-08T21:13-06:00
updated: 2026-12-08T21:13-06:00
---

# Ganancia de información

> Cuánto baja la entropía al dividir un conjunto por un atributo.

> [!abstract] Definición
> La ganancia de información es la diferencia entre la entropía del conjunto original y la suma ponderada de las entropías de los subconjuntos tras dividir por un atributo.[^1][^2] Con el criterio de entropía, en cada división de un árbol se elige la variable y el umbral que la maximizan.[^3]

## Intuición

La entropía tiende a favorecer divisiones algo más balanceadas que Gini, aunque en la práctica las diferencias de accuracy entre ambos criterios son marginales.[^3][^4][^5]

## Formalización

IG(S, A) = H(S) − Σ_v (|S_v|/|S|) H(S_v); con Gini, ganancia = G_padre − (n_izq/n · G_izq + n_der/n · G_der).[^6][^7][^8]

## Notación

- En $IG(T,a) = H(T) − H(T \mid a)$, T es el conjunto de entrenamiento, a el atributo evaluado, H la entropía de Shannon y H(T | a) la entropía condicional esperada tras dividir por a.[^9]
- vals(a) es el conjunto de valores posibles de a, S_a(v) el subconjunto de T donde a vale v y |S_a(v)|/|T| la fracción de ejemplos con ese valor.[^9]

## Discrepancias

Otra definición, de alcance más amplio: la reducción de la impureza que produce un corte, es decir, la impureza del nodo padre menos la media de la impureza de los hijos, ponderada por su número de observaciones.[^6]

## Casos de uso

Se elige el atributo de mayor ganancia para dividir el nodo; con entropía favorece indebidamente a los atributos de muchos valores, por lo que se usa a menudo Gini o la razón de ganancia.[^6][^8]

## Ejemplos

- [[examples/arbol_de_decision_impureza_de_gini/arbol_de_decision_impureza_de_gini]]: árbol de clasificación con numpy: Gini y ganancia de información de cada corte, búsqueda en puntos medios, regiones según la profundidad y comparación con DecisionTreeClassifier
- [[examples/arbol_de_decision_gini_y_profundidad/arbol_de_decision_gini_y_profundidad]]: calcula a mano la impureza de Gini y la ganancia de información de la raíz, compara Gini y entropía y recorre max_depth de infraajuste a sobreajuste con la importancia de variables.

## Relacionados

- [[concepts/entropia]]
- [[concepts/impureza-de-gini]]
- [[concepts/arbol-de-decision]]

## Historial

- 2026-12-08: creado desde `assets/400-Modelos-de-Machine-Learning.pdf`.
- 2026-12-08: creado desde `assets/nb2/410.2-s-Modelos-de-ML.ipynb`.
- 2026-12-08: creado desde `resumen-completo.md`.

[^1]: [[sources/machine-learning/assets/400-Modelos-de-Machine-Learning.pdf#page=5]]
[^2]: Referencia oficial: Quinlan, J. R. (1986). Induction of decision trees. Machine Learning, 1(1), 81-106.
[^3]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 18.
[^4]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 20.
[^5]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 21.
[^6]: [[sources/machine-learning/resumen-completo#Entropía y ganancia de información]]
[^7]: [[sources/machine-learning/resumen-completo#Construcción del árbol]]
[^8]: [[sources/machine-learning/assets/400-Modelos-de-Machine-Learning.pdf#page=6]]
[^9]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Information gain (decision tree)», https://en.wikipedia.org/wiki/Information_gain_(decision_tree)
