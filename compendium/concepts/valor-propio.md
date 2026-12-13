---
aliases: [eigenvalue]
courses: [algebra-lineal]
tags: [algebra-lineal]
dependencies: [matriz, determinante]
links: [vector-propio, diagonalizacion, analisis-de-componentes-principales, varianza-explicada]
created: 2026-12-09T19:03-06:00
updated: 2026-12-09T19:03-06:00
---

# Valor propio

> Factor por el que una matriz escala la dirección de un vector propio.

> [!abstract] Definición
> Un escalar $\lambda$ es un valor propio de una matriz cuadrada $A$ si existe un vector $X \neq 0$ tal que $AX = \lambda X$.[^1][^2]

## Intuición

Un valor propio es el factor por el que la matriz escala la dirección de su vector propio; al aplicar $A$ al círculo unitario se obtiene una elipse cuyos ejes siguen esas direcciones.[^3][^4]

## Formalización

Los valores propios son las raíces de la ecuación característica $\det(A - \lambda I_n) = 0$, porque $(A - \lambda I_n)X = 0$ solo tiene soluciones no nulas si su matriz es singular.[^1]

## Notación

- También se llama autovalor o eigenvalor; en NumPy se obtienen con `np.linalg.eig`, o con `np.linalg.eigh` para matrices simétricas.[^2][^4][^5]

## Casos de uso

En PCA, los valores propios de la matriz de covarianza indican cuánta varianza recoge cada componente principal.[^6]

## Ejemplos

- [[examples/valores_propios_y_diagonalizacion/valores_propios_y_diagonalizacion]]: círculo unitario a elipse, valores y vectores propios a mano y con NumPy, $A = PDP^{-1}$ y un sistema resuelto en la base de vectores propios

## Relacionados

- [[concepts/vector-propio]]
- [[concepts/diagonalizacion]]
- [[concepts/analisis-de-componentes-principales]]
- [[concepts/varianza-explicada]]

## Historial

- 2026-12-09: creado desde `assets/apuntes.pdf`.
- 2026-12-09: creado desde `assets/nb1/110-s-algebra-lineal.ipynb`.

[^1]: [[sources/algebra-lineal/assets/apuntes.pdf#page=9]]
[^2]: [[sources/algebra-lineal/assets/nb1/110-s-algebra-lineal.ipynb]], celda 45.
[^3]: [[sources/algebra-lineal/assets/nb1/110-s-algebra-lineal.ipynb]], celda 49.
[^4]: [[sources/algebra-lineal/assets/nb1/110-s-algebra-lineal.ipynb]], celda 50.
[^5]: [[sources/algebra-lineal/assets/apuntes.pdf#page=16]]
[^6]: [[sources/algebra-lineal/assets/apuntes.pdf#page=15]]
