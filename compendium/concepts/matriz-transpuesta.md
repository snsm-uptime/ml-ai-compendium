---
aliases: [transpose]
courses: [algebra-lineal]
tags: [algebra-lineal]
dependencies: [matriz]
links: [matriz-de-rotacion, multiplicacion-de-matrices]
created: 2026-12-09T19:03-06:00
updated: 2026-12-09T19:03-06:00
---

# Matriz transpuesta

> Matriz con las filas y columnas de otra intercambiadas.

> [!abstract] Definición
> La transposición de una matriz intercambia sus filas por columnas.[^1][^2]

## Intuición

La transpuesta refleja la matriz sobre su diagonal principal: las filas pasan a ser columnas.[^3]

## Formalización

Si $A$ es $m \times n$, $A^T$ es $n \times m$ con $(A^T)_{ij} = A_{ji}$; una matriz cuadrada con $A^T = A$ es simétrica.[^3]

## Notación

- La transpuesta de $A$ se denota $A^T$.[^1][^2]

## Casos de uso

Se usa en la resolución de sistemas de ecuaciones lineales y en la representación de transformaciones lineales.[^1]

## Ejemplos

- [[examples/operaciones_con_matrices_y_producto_matriz_vector/operaciones_con_matrices_y_producto_matriz_vector]]: operaciones con matrices pequeñas como mapas de color y producto matriz-vector de una tabla de ventas por precios

## Relacionados

- [[concepts/matriz-de-rotacion]]
- [[concepts/multiplicacion-de-matrices]]

## Historial

- 2026-12-09: creado desde `assets/apuntes.pdf`.
- 2026-12-09: creado desde `assets/nb1/110-s-algebra-lineal.ipynb`.

[^1]: [[sources/algebra-lineal/assets/apuntes.pdf#page=5]]
[^2]: [[sources/algebra-lineal/assets/nb1/110-s-algebra-lineal.ipynb]], celda 22.
[^3]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Transpose», https://en.wikipedia.org/wiki/Transpose
