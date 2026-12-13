---
aliases: [system of linear equations]
courses: [algebra-lineal]
tags: [algebra-lineal]
dependencies: [matriz, matriz-inversa]
links: [determinante, diagonalizacion, subespacio-vectorial]
created: 2026-12-09T19:03-06:00
updated: 2026-12-09T19:03-06:00
---

# Sistema de ecuaciones lineales

> Conjunto de ecuaciones lineales que se escribe como $AX = B$.

> [!abstract] Definición
> Un sistema de ecuaciones lineales es un conjunto de ecuaciones lineales en varias incógnitas que admite la formulación matricial $AX = B$.[^1][^2]

## Intuición

Un sistema de ecuaciones lineales tiene una única solución, ninguna (sistema incompatible) o infinitas.[^3]

## Formalización

Si $A$ es invertible, $X = A^{-1}B$; numéricamente es más estable resolverlo con una factorización LU mediante `np.linalg.solve(A, B)`.[^4]

## Notación

## Casos de uso

Un modelo lineal con tantos parámetros como observaciones se ajusta resolviendo un sistema, pero sin margen para el ruido sus predicciones no son fiables.[^5][^6]

## Ejemplos

- [[examples/valores_propios_y_diagonalizacion/valores_propios_y_diagonalizacion]]: círculo unitario a elipse, valores y vectores propios a mano y con NumPy, $A = PDP^{-1}$ y un sistema resuelto en la base de vectores propios

## Relacionados

- [[concepts/determinante]]
- [[concepts/diagonalizacion]]
- [[concepts/subespacio-vectorial]]

## Historial

- 2026-12-09: creado desde `assets/apuntes.pdf`.
- 2026-12-09: creado desde `assets/nb1/110-s-algebra-lineal.ipynb`.

[^1]: [[sources/algebra-lineal/assets/apuntes.pdf#page=10]]
[^2]: [[sources/algebra-lineal/assets/nb1/110-s-algebra-lineal.ipynb]], celda 51.
[^3]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «System of linear equations», https://en.wikipedia.org/wiki/System_of_linear_equations
[^4]: [[sources/algebra-lineal/assets/nb1/110-s-algebra-lineal.ipynb]], celda 52.
[^5]: [[sources/algebra-lineal/assets/nb1/110-s-algebra-lineal.ipynb]], celda 53.
[^6]: [[sources/algebra-lineal/assets/nb1/110-s-algebra-lineal.ipynb]], celda 58.
