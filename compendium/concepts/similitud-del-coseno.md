---
aliases: [cosine similarity]
courses: [machine-learning, algebra-lineal]
tags: [algebra-lineal]
dependencies: []
links: [k-medias]
created: 2026-12-08T21:13-06:00
updated: 2026-12-09T19:03-06:00
---

# Similitud del coseno

> Coseno del ángulo entre dos vectores, usado como medida de similitud.

> [!abstract] Definición
> La similitud del coseno mide la similitud entre dos vectores no nulos como el coseno del ángulo que forman.[^1] Compara dos vectores de características a partir del ángulo que forman, sin considerar su magnitud.[^3]

## Intuición

Vale 1 si los vectores apuntan en la misma dirección, 0 si son ortogonales y −1 si apuntan en direcciones opuestas; con componentes no negativas queda en $[0, 1]$.[^1]

Cuanto más cerca de 1, más similares son los vectores; −1 indica que son diametralmente opuestos.[^3]

Depende solo de la orientación y no de la longitud de los vectores, así que dos documentos de distinto largo pueden ser muy similares.[^1]

## Formalización

$\text{similitud} = \dfrac{A \cdot B}{\lVert A \rVert \lVert B \rVert}$.[^2]

$\text{similitud}(A, B) = \dfrac{A \cdot B}{\lVert A \rVert \, \lVert B \rVert}$, con valores en $[-1, 1]$.[^3]

## Notación

- $A = [a_1, \dots, a_n]$ y $B = [b_1, \dots, b_n]$ son los vectores; $A \cdot B = \sum_i a_i b_i$ es el producto escalar y $\lVert A \rVert = \sqrt{A \cdot A}$ la longitud de $A$.[^1]
- Se escribe $\operatorname{sim}(x, y) = \dfrac{x \cdot y}{\lVert x \rVert \lVert y \rVert}$, y la distancia del coseno es $1 - \operatorname{sim}(x, y)$.[^1]

## Casos de uso

En análisis de texto compara documentos representados como vectores de frecuencia de términos, con una coordenada por palabra.[^1]

Se usa en recuperación de información para comparar documentos por sus vectores de términos y encontrar los más similares a una consulta, y para comparar representaciones de palabras.[^3]

En minería de datos se usa para medir la cohesión dentro de los clústeres.[^1]

## Ejemplos

- [[examples/operaciones_con_vectores_y_producto_escalar/operaciones_con_vectores_y_producto_escalar]]: suma, norma, productos escalar y vectorial, regla del paralelogramo y coseno entre vectores alineados, perpendiculares y opuestos

## Relacionados

- [[concepts/k-medias]]

## Historial

- 2026-12-08: creado desde `assets/25 Most Important Mathematical Definitions in Data Science.jpeg`.
- 2026-12-09: actualizado desde `assets/apuntes.pdf`.

[^1]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Cosine similarity», https://en.wikipedia.org/wiki/Cosine_similarity
[^2]: [[sources/machine-learning/assets/25 Most Important Mathematical Definitions in Data Science.jpeg]]
[^3]: [[sources/algebra-lineal/assets/apuntes.pdf#page=13]]
