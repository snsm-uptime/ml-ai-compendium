---
aliases: [norm]
courses: [algebra-lineal]
tags: [algebra-lineal]
dependencies: [vector]
links: [producto-escalar, similitud-del-coseno, matriz]
created: 2026-12-09T19:03-06:00
updated: 2026-12-09T19:03-06:00
---

# Norma

> Longitud de un vector o tamaño de una matriz.

> [!abstract] Definición
> La norma de un vector mide su magnitud como la longitud en un espacio euclidiano; para matrices hay varias normas, cuya elección depende del contexto.[^1][^2][^3]

## Intuición

La norma euclidiana ($L_2$) de un vector es su distancia al origen; la norma $L_1$ suma los valores absolutos y la norma infinito toma el mayor valor absoluto: para $(3, 4)$ valen 5, 7 y 4.[^4]

## Formalización

Para un vector, $\lVert v \rVert = \sqrt{v_1^2 + v_2^2 + \dots + v_n^2}$, generalización del teorema de Pitágoras.[^1][^5][^6]

La norma de Frobenius de una matriz es $\lVert A \rVert_F = \sqrt{\sum_{i,j} |a_{i,j}|^2}$.[^2]

## Notación

- Se denota $\lVert v \rVert$; en NumPy, `np.linalg.norm(a)`.[^1][^7]

## Casos de uso

NumPy calcula normas de vectores con `np.linalg.vector_norm`, que usa `ord=2` (norma euclidiana) por defecto.[^8]

## Ejemplos

- [[examples/operaciones_con_vectores_y_producto_escalar/operaciones_con_vectores_y_producto_escalar]]: suma, norma, productos escalar y vectorial, regla del paralelogramo y coseno entre vectores alineados, perpendiculares y opuestos

## Relacionados

- [[concepts/producto-escalar]]
- [[concepts/similitud-del-coseno]]
- [[concepts/matriz]]

## Historial

- 2026-12-09: creado desde `assets/apuntes.pdf`.
- 2026-12-09: creado desde `assets/nb1/110-s-algebra-lineal.ipynb`.

[^1]: [[sources/algebra-lineal/assets/apuntes.pdf#page=4]]
[^2]: [[sources/algebra-lineal/assets/apuntes.pdf#page=7]]
[^3]: [[sources/algebra-lineal/assets/nb1/110-s-algebra-lineal.ipynb]], celda 22.
[^4]: ⚠️ Fuente externa (no provista por el dueño): Eric W. Weisstein, «Vector Norm», Wolfram MathWorld, https://mathworld.wolfram.com/VectorNorm.html
[^5]: [[sources/algebra-lineal/assets/apuntes.pdf#page=5]]
[^6]: [[sources/algebra-lineal/assets/nb1/110-s-algebra-lineal.ipynb]], celda 11.
[^7]: [[sources/algebra-lineal/assets/nb1/110-s-algebra-lineal.ipynb]], celda 12.
[^8]: ⚠️ Fuente externa (no provista por el dueño): NumPy Developers, «numpy.linalg.vector_norm», documentación de NumPy, https://numpy.org/devdocs/reference/generated/numpy.linalg.vector_norm.html
