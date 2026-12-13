---
aliases: [matrix]
courses: [algebra-lineal]
tags: [algebra-lineal]
dependencies: [vector]
links: [multiplicacion-de-matrices, matriz-transpuesta, tensor, transformacion-lineal, sistema-de-ecuaciones-lineales]
created: 2026-12-09T19:03-06:00
updated: 2026-12-09T19:03-06:00
---

# Matriz

> Arreglo bidimensional de números en filas y columnas.

> [!abstract] Definición
> Una matriz es un arreglo bidimensional de números organizados en filas y columnas, donde cada número se identifica por dos índices.[^1][^2][^3][^4][^5]

## Intuición

Una matriz representa una aplicación lineal, y multiplicar matrices corresponde a componer esas aplicaciones.[^6]

## Formalización

Suma y resta se hacen elemento a elemento y exigen la misma dimensión; la multiplicación por escalar multiplica cada entrada; la suma de matrices es conmutativa y asociativa.[^7][^8]

## Notación

- Se denota con mayúsculas como $A$, y $A_{ij}$ es el elemento de la fila $i$ y la columna $j$; una matriz es un tensor de orden 2.[^1][^2]

## Casos de uso

Una imagen en escala de grises es una matriz cuyos elementos son intensidades de píxel, normalmente entre 0 (negro) y 255 (blanco); una imagen RGB se descompone en tres matrices, una por canal.[^9][^10][^11]

Las matrices representan sistemas de ecuaciones, transformaciones lineales y conjuntos de datos con múltiples instancias y características.[^2]

Una matriz de compras (clientes por categorías) multiplicada por un vector de precios por categoría da el gasto total de cada cliente.[^12][^13][^14]

## Ejemplos

- [[examples/operaciones_con_matrices_y_producto_matriz_vector/operaciones_con_matrices_y_producto_matriz_vector]]: operaciones con matrices pequeñas como mapas de color y producto matriz-vector de una tabla de ventas por precios
- [[examples/matrices_como_transformaciones_de_imagenes/matrices_como_transformaciones_de_imagenes]]: imagen como matrices por canal, escala de grises por producto escalar y rotación y escalado de puntos, cuadrículas e imágenes

## Relacionados

- [[concepts/multiplicacion-de-matrices]]
- [[concepts/matriz-transpuesta]]
- [[concepts/tensor]]
- [[concepts/transformacion-lineal]]
- [[concepts/sistema-de-ecuaciones-lineales]]

## Historial

- 2026-12-09: creado desde `assets/apuntes.pdf`.
- 2026-12-09: creado desde `assets/nb1/110-s-algebra-lineal.ipynb`.
- 2026-12-09: creado desde `assets/nb3.ipynb`.
- 2026-12-09: creado desde `assets/nb4.ipynb`.

[^1]: [[sources/algebra-lineal/assets/apuntes.pdf#page=2]]
[^2]: [[sources/algebra-lineal/assets/apuntes.pdf#page=3]]
[^3]: [[sources/algebra-lineal/assets/nb1/110-s-algebra-lineal.ipynb]], celda 20.
[^4]: Referencia oficial: Gilbert, J. R., Strang, G. (2014). Linear Algebra and Learning from Data. Wellesley-Cambridge Press.
[^5]: Referencia oficial: Gonzalez, R. C., Woods, R. E. (2008). Digital Image Processing (3rd ed.). Pearson/Prentice Hall.
[^6]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Linear algebra», https://en.wikipedia.org/wiki/Linear_algebra
[^7]: [[sources/algebra-lineal/assets/apuntes.pdf#page=5]]
[^8]: [[sources/algebra-lineal/assets/nb1/110-s-algebra-lineal.ipynb]], celda 22.
[^9]: [[sources/algebra-lineal/assets/apuntes.pdf#page=7]]
[^10]: [[sources/algebra-lineal/assets/nb1/110-s-algebra-lineal.ipynb]], celda 30.
[^11]: [[sources/algebra-lineal/assets/nb1/110-s-algebra-lineal.ipynb]], celda 31.
[^12]: [[sources/algebra-lineal/assets/nb3.ipynb]], celda 7.
[^13]: [[sources/algebra-lineal/assets/nb3.ipynb]], celda 8.
[^14]: [[sources/algebra-lineal/assets/nb4.ipynb]], celda 8.
