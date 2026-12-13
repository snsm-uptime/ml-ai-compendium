---
aliases: [rotation matrix]
courses: [algebra-lineal]
tags: [algebra-lineal]
dependencies: [matriz, transformacion-lineal]
links: [matriz-transpuesta, determinante]
created: 2026-12-09T19:03-06:00
updated: 2026-12-09T19:03-06:00
---

# Matriz de rotación

> Matriz que gira los puntos del plano un ángulo $\theta$ alrededor del origen.

> [!abstract] Definición
> Una matriz de rotación transforma las coordenadas de un punto girándolo un ángulo $\theta$ alrededor del origen al multiplicarlo por ella.[^1][^2][^3][^4]

## Intuición

Una matriz de rotación es ortogonal con determinante 1, por lo que su inversa es su transpuesta: deshacer una rotación es transponer la matriz.[^5]

## Formalización

$R(\theta) = \begin{pmatrix} \cos\theta & -\sin\theta \\ \sin\theta & \cos\theta \end{pmatrix}$; para $\theta = 90°$ en sentido antihorario es $\begin{pmatrix} 0 & -1 \\ 1 & 0 \end{pmatrix}$.[^1][^6]

## Notación

- En el plano, $R(\theta) = \begin{pmatrix} \cos\theta & -\sin\theta \\ \sin\theta & \cos\theta \end{pmatrix}$ rota en sentido antihorario para $\theta$ positivo.[^5]

## Casos de uso

Rotar una imagen es multiplicar las coordenadas de sus píxeles por una matriz de rotación y recentrarla con una transformación afín; en la práctica se usan `scipy.ndimage.rotate` o `cv2.warpAffine`.[^1][^7][^8]

El escalado usa la matriz diagonal $S(s_x, s_y) = \mathrm{diag}(s_x, s_y)$, que cambia el tamaño de la imagen; en la práctica se usa `scipy.ndimage.zoom`.[^1][^9][^10]

## Ejemplos

- [[examples/matrices_como_transformaciones_de_imagenes/matrices_como_transformaciones_de_imagenes]]: imagen como matrices por canal, escala de grises por producto escalar y rotación y escalado de puntos, cuadrículas e imágenes

## Relacionados

- [[concepts/matriz-transpuesta]]
- [[concepts/determinante]]

## Historial

- 2026-12-09: creado desde `assets/apuntes.pdf`.
- 2026-12-09: creado desde `assets/nb1/110-s-algebra-lineal.ipynb`.

[^1]: [[sources/algebra-lineal/assets/apuntes.pdf#page=8]]
[^2]: [[sources/algebra-lineal/assets/nb1/110-s-algebra-lineal.ipynb]], celda 32.
[^3]: [[sources/algebra-lineal/assets/nb1/110-s-algebra-lineal.ipynb]], celda 33.
[^4]: Referencia oficial: Szeliski, R. (2010). Computer Vision: Algorithms and Applications. Springer.
[^5]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Rotation matrix», https://en.wikipedia.org/wiki/Rotation_matrix
[^6]: [[sources/algebra-lineal/assets/apuntes.pdf#page=14]]
[^7]: [[sources/algebra-lineal/assets/nb1/110-s-algebra-lineal.ipynb]], celda 34.
[^8]: [[sources/algebra-lineal/assets/nb1/110-s-algebra-lineal.ipynb]], celda 35.
[^9]: [[sources/algebra-lineal/assets/apuntes.pdf#page=9]]
[^10]: [[sources/algebra-lineal/assets/nb1/110-s-algebra-lineal.ipynb]], celda 39.
