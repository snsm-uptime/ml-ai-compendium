---
aliases: [eigenvector]
courses: [machine-learning, algebra-lineal]
tags: [algebra-lineal]
dependencies: []
links: [descomposicion-en-valores-singulares, covarianza, analisis-de-componentes-principales]
created: 2026-12-08T21:13-06:00
updated: 2026-12-09T19:03-06:00
---

# Vector propio

> Vector no nulo que una matriz solo escala, sin cambiar su dirección.

> [!abstract] Definición
> Un vector propio de una matriz $A$ es un vector no nulo $v$ cuya dirección no cambia al aplicarle $A$, que solo lo escala por un valor propio $\lambda$.[^1] En general, un vector propio de una transformación lineal $T$ es un vector no nulo que $T$ solo escala por un factor constante $\lambda$, el valor propio: $T(v) = \lambda v$.[^2] Un vector $X \neq 0$ es un vector propio de $A$ asociado al valor propio $\lambda$ si $AX = \lambda X$; al multiplicarse por $A$ conserva su dirección y queda escalado por $\lambda$.[^3][^4]

## Intuición

Aunque la transformación rote, estire o cizalle los vectores, un vector propio conserva su dirección: queda sobre una recta que la transformación lleva en sí misma (un $\lambda$ negativo lo invierte).[^2]

Al aplicar una matriz a vectores del plano, la mayoría cambia de dirección, pero las direcciones de los vectores propios quedan invariantes y solo se escalan.[^5]

## Formalización

$Av = \lambda v$.[^1]

Se obtiene resolviendo $(A - \lambda I)v = 0$ para cada valor propio; cualquier múltiplo no nulo de un vector propio también es vector propio.[^3][^6]

## Notación

- Para una matriz $A$ de $n \times n$, $Av = \lambda v$ equivale a $(A - \lambda I)v = 0$; hay soluciones no nulas solo si $\det(A - \lambda I) = 0$, cuyas raíces son los valores propios.[^2]
- La ecuación de vectores propios se escribe $Av = \lambda v$ o $(A - \lambda I)v = 0$, y el subespacio propio asociado a $\lambda$ se denota $E_\lambda(A)$.[^8]

| Símbolo | machine-learning | algebra-lineal |
|---|---|---|
| Vector propio | $v$ | $X$ (también $v$) |
| Valor propio | $\lambda$ | $\lambda$ |

## Casos de uso

En el análisis de componentes principales, los vectores propios de la matriz de covarianza dan las componentes principales y sus valores propios la varianza que explica cada una.[^2]

En PCA, los vectores propios de la matriz de covarianza representan las direcciones de máxima varianza de los datos.[^7]

El PageRank de Google se obtiene del vector propio principal de una matriz de adyacencia modificada del grafo de la web.[^2]

## Ejemplos

- [[examples/valores_propios_y_diagonalizacion/valores_propios_y_diagonalizacion]]: círculo unitario a elipse, valores y vectores propios a mano y con NumPy, $A = PDP^{-1}$ y un sistema resuelto en la base de vectores propios
- [[examples/pca_desde_cero_con_autovectores/pca_desde_cero_con_autovectores]]: PCA paso a paso sobre el dataset de vinos: covarianza, autovectores, scree plot, umbral del 95 % y proyección en 2D

## Relacionados

- [[concepts/descomposicion-en-valores-singulares]]
- [[concepts/covarianza]]
- [[concepts/analisis-de-componentes-principales]]

## Historial

- 2026-12-08: creado desde `assets/25 Most Important Mathematical Definitions in Data Science.jpeg`.
- 2026-12-09: actualizado desde `assets/apuntes.pdf`.
- 2026-12-09: actualizado desde `assets/nb1/110-s-algebra-lineal.ipynb`.

[^1]: [[sources/machine-learning/assets/25 Most Important Mathematical Definitions in Data Science.jpeg]]
[^2]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Eigenvalues and eigenvectors», https://en.wikipedia.org/wiki/Eigenvalues_and_eigenvectors
[^3]: [[sources/algebra-lineal/assets/apuntes.pdf#page=9]]
[^4]: [[sources/algebra-lineal/assets/nb1/110-s-algebra-lineal.ipynb]], celda 46.
[^5]: [[sources/algebra-lineal/assets/nb1/110-s-algebra-lineal.ipynb]], celda 49.
[^6]: [[sources/algebra-lineal/assets/apuntes.pdf#page=10]]
[^7]: [[sources/algebra-lineal/assets/apuntes.pdf#page=15]]
[^8]: ⚠️ Fuente externa (no provista por el dueño): University of Alberta, «Discovering Linear Algebra», sección de terminología de valores y vectores propios, https://sites.ualberta.ca/~jsylvest/books/DLA1/section-eigen-values-vectors-terminology.html
