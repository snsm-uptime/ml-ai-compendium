---
aliases: [matrix multiplication]
courses: [algebra-lineal]
tags: [algebra-lineal]
dependencies: [matriz, producto-escalar]
links: [transformacion-lineal, matriz-inversa, producto-de-kronecker]
created: 2026-12-09T19:03-06:00
updated: 2026-12-09T19:03-06:00
---

# Multiplicación de matrices

> Producto de filas por columnas que compone transformaciones lineales.

> [!abstract] Definición
> La multiplicación de matrices multiplica filas de la primera matriz por columnas de la segunda y suma los productos; exige que el número de columnas de la primera sea igual al de filas de la segunda.[^1]

## Intuición

No es conmutativa: $AB$ no es necesariamente igual a $BA$.[^1]

## Formalización

$C = AB$ con $c_{ij} = \sum_k a_{ik} b_{kj}$.[^2]

## Notación

- En NumPy se escribe `A @ B`.[^2]

## Casos de uso

Componer dos transformaciones lineales equivale a multiplicar sus matrices.[^3]

## Ejemplos

- [[examples/operaciones_con_matrices_y_producto_matriz_vector/operaciones_con_matrices_y_producto_matriz_vector]]: operaciones con matrices pequeñas como mapas de color y producto matriz-vector de una tabla de ventas por precios

## Relacionados

- [[concepts/transformacion-lineal]]
- [[concepts/matriz-inversa]]
- [[concepts/producto-de-kronecker]]

## Historial

- 2026-12-09: creado desde `assets/apuntes.pdf`.
- 2026-12-09: creado desde `assets/nb1/110-s-algebra-lineal.ipynb`.

[^1]: [[sources/algebra-lineal/assets/apuntes.pdf#page=5]]
[^2]: [[sources/algebra-lineal/assets/nb1/110-s-algebra-lineal.ipynb]], celda 22.
[^3]: [[sources/algebra-lineal/assets/apuntes.pdf#page=14]]
