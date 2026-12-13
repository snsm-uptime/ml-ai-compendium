---
aliases: [inverse matrix]
courses: [algebra-lineal]
tags: [algebra-lineal]
dependencies: [matriz, determinante, multiplicacion-de-matrices]
links: [sistema-de-ecuaciones-lineales, diagonalizacion]
created: 2026-12-09T19:03-06:00
updated: 2026-12-09T19:03-06:00
---

# Matriz inversa

> Matriz que deshace a otra: su producto da la identidad.

> [!abstract] Definición
> La inversa de una matriz $A$ es otra matriz $A^{-1}$ que, multiplicada por $A$, produce la matriz identidad.[^1][^2]

## Intuición

En punto flotante, $A A^{-1}$ muestra residuos del orden de $10^{-16}$, por lo que se compara con la identidad mediante `np.allclose`.[^3]

## Formalización

$A A^{-1} = I$, donde la identidad es una matriz cuadrada con unos en la diagonal principal y ceros en el resto; $A^{-1}$ existe solo si $A$ es cuadrada y $\det(A) \neq 0$.[^1][^2]

## Notación

- Una matriz con inversa se llama invertible o no singular; en NumPy, `np.linalg.inv(A)`.[^1][^3]

## Casos de uso

En el cálculo numérico rara vez se forma la inversa explícita: para resolver $Ax = b$ se prefieren factorizaciones, más rápidas y estables.[^4]

## Ejemplos

- [[examples/operaciones_con_matrices_y_producto_matriz_vector/operaciones_con_matrices_y_producto_matriz_vector]]: operaciones con matrices pequeñas como mapas de color y producto matriz-vector de una tabla de ventas por precios

## Relacionados

- [[concepts/sistema-de-ecuaciones-lineales]]
- [[concepts/diagonalizacion]]

## Historial

- 2026-12-09: creado desde `assets/apuntes.pdf`.
- 2026-12-09: creado desde `assets/nb1/110-s-algebra-lineal.ipynb`.

[^1]: [[sources/algebra-lineal/assets/apuntes.pdf#page=6]]
[^2]: [[sources/algebra-lineal/assets/nb1/110-s-algebra-lineal.ipynb]], celda 22.
[^3]: [[sources/algebra-lineal/assets/nb1/110-s-algebra-lineal.ipynb]], celda 23.
[^4]: ⚠️ Fuente externa (no provista por el dueño): Nicholas J. Higham, «What Is the Matrix Inverse?», https://nhigham.com/2022/03/28/what-is-the-matrix-inverse
