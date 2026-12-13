---
aliases: [determinant]
courses: [algebra-lineal]
tags: [algebra-lineal]
dependencies: [matriz]
links: [matriz-inversa, sistema-de-ecuaciones-lineales, valor-propio]
created: 2026-12-09T19:03-06:00
updated: 2026-12-09T19:03-06:00
---

# Determinante

> Escalar de una matriz cuadrada que indica si es invertible y cuánto escala áreas.

> [!abstract] Definición
> El determinante es un escalar que se calcula a partir de los elementos de una matriz cuadrada y aporta información sobre ella.[^1][^2]

## Intuición

El valor absoluto del determinante de una matriz de transformación es el factor por el que se escala el área o el volumen de una figura.[^3]

## Formalización

Si $\det(A) \neq 0$ la matriz es invertible; si $\det(A) = 0$ es singular y no tiene inversa.[^3][^2]

## Notación

- Se denota $\det(A)$ o $|A|$; en NumPy, `np.linalg.det(A)`.[^1][^4]

## Casos de uso

Se usa en el método de Cramer: si el determinante es distinto de cero, el sistema de ecuaciones lineales tiene solución única.[^3]

## Ejemplos

- [[examples/operaciones_con_matrices_y_producto_matriz_vector/operaciones_con_matrices_y_producto_matriz_vector]]: operaciones con matrices pequeñas como mapas de color y producto matriz-vector de una tabla de ventas por precios

## Relacionados

- [[concepts/matriz-inversa]]
- [[concepts/sistema-de-ecuaciones-lineales]]
- [[concepts/valor-propio]]

## Historial

- 2026-12-09: creado desde `assets/apuntes.pdf`.
- 2026-12-09: creado desde `assets/nb1/110-s-algebra-lineal.ipynb`.

[^1]: [[sources/algebra-lineal/assets/apuntes.pdf#page=5]]
[^2]: [[sources/algebra-lineal/assets/nb1/110-s-algebra-lineal.ipynb]], celda 22.
[^3]: [[sources/algebra-lineal/assets/apuntes.pdf#page=6]]
[^4]: [[sources/algebra-lineal/assets/nb1/110-s-algebra-lineal.ipynb]], celda 23.
