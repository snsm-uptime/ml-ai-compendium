---
aliases: [Kronecker product]
courses: [algebra-lineal]
tags: [algebra-lineal]
dependencies: [matriz]
links: [multiplicacion-de-matrices, tensor]
created: 2026-12-09T19:03-06:00
updated: 2026-12-09T19:03-06:00
---

# Producto de Kronecker

> Producto por bloques de dos matrices que da una matriz mayor.

> [!abstract] Definición
> El producto de Kronecker toma dos matrices y produce una matriz de mayor dimensión.[^1]

## Intuición

El producto de Kronecker $A \otimes B$ forma una matriz por bloques donde cada bloque es un elemento de $A$ multiplicado por toda $B$; no es la multiplicación usual de matrices y no es conmutativo.[^2]

## Formalización

$A \otimes B$ es la matriz por bloques cuyo bloque $(i, j)$ es $a_{ij} B$.[^1]

## Notación

- Se denota $A \otimes B$; en NumPy, `np.kron(A, B)`.[^1][^3]

## Casos de uso

Es habitual al trabajar con tensores y señales multidimensionales.[^4]

## Ejemplos

- [[examples/operaciones_con_matrices_y_producto_matriz_vector/operaciones_con_matrices_y_producto_matriz_vector]]: operaciones con matrices pequeñas como mapas de color y producto matriz-vector de una tabla de ventas por precios

## Relacionados

- [[concepts/multiplicacion-de-matrices]]
- [[concepts/tensor]]

## Historial

- 2026-12-09: creado desde `assets/apuntes.pdf`.
- 2026-12-09: creado desde `assets/nb1/110-s-algebra-lineal.ipynb`.

[^1]: [[sources/algebra-lineal/assets/apuntes.pdf#page=6]]
[^2]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Kronecker product», https://en.wikipedia.org/wiki/Kronecker_product
[^3]: [[sources/algebra-lineal/assets/nb1/110-s-algebra-lineal.ipynb]], celda 23.
[^4]: [[sources/algebra-lineal/assets/nb1/110-s-algebra-lineal.ipynb]], celda 22.
