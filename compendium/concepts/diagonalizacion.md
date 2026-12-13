---
aliases: [diagonalization]
courses: [algebra-lineal]
tags: [algebra-lineal]
dependencies: [valor-propio, vector-propio, matriz-inversa]
links: [sistema-de-ecuaciones-lineales, descomposicion-en-valores-singulares]
created: 2026-12-09T19:03-06:00
updated: 2026-12-09T19:03-06:00
---

# Diagonalización

> Escritura de una matriz como $PDP^{-1}$ con sus vectores y valores propios.

> [!abstract] Definición
> Una matriz cuadrada $A$ de orden $n$ es diagonalizable si tiene $n$ vectores propios linealmente independientes; entonces se descompone en una matriz de vectores propios, una matriz diagonal y la inversa de la primera.[^1][^2]

## Intuición

Diagonalizar facilita calcular potencias: $A^k = PD^kP^{-1}$, y basta elevar los elementos de la diagonal de $D$.[^3]

## Formalización

$A = PDP^{-1}$, con los vectores propios en las columnas de $P$ y los valores propios en la diagonal de $D$ en el mismo orden; equivalentemente $D = P^{-1}AP$.[^1][^4]

Para diagonalizar: hallar los valores propios, hallar los vectores propios, formar $P$ y $D$, invertir $P$ y comprobar la igualdad.[^1][^5]

## Notación

- Se escribe $D = P^{-1}AP$, con los vectores propios como columnas de $P$ y los valores propios en la diagonal de $D$.[^6]

## Casos de uso

Simplifica cálculos y resuelve sistemas lineales: con $u = Pz$, el sistema $Au = b$ pasa a $Dz = P^{-1}b$, que se resuelve ecuación a ecuación.[^1][^4]

## Ejemplos

- [[examples/valores_propios_y_diagonalizacion/valores_propios_y_diagonalizacion]]: círculo unitario a elipse, valores y vectores propios a mano y con NumPy, $A = PDP^{-1}$ y un sistema resuelto en la base de vectores propios

## Relacionados

- [[concepts/sistema-de-ecuaciones-lineales]]
- [[concepts/descomposicion-en-valores-singulares]]

## Historial

- 2026-12-09: creado desde `assets/apuntes.pdf`.
- 2026-12-09: creado desde `assets/nb1/110-s-algebra-lineal.ipynb`.

[^1]: [[sources/algebra-lineal/assets/apuntes.pdf#page=10]]
[^2]: [[sources/algebra-lineal/assets/nb1/110-s-algebra-lineal.ipynb]], celda 47.
[^3]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Diagonalizable matrix», https://en.wikipedia.org/wiki/Diagonalizable_matrix
[^4]: [[sources/algebra-lineal/assets/apuntes.pdf#page=11]]
[^5]: [[sources/algebra-lineal/assets/nb1/110-s-algebra-lineal.ipynb]], celda 48.
[^6]: ⚠️ Fuente externa (no provista por el dueño): Marco Taboga, «Matrix diagonalization», StatLect, https://www.statlect.com/matrix-algebra/matrix-diagonalization
