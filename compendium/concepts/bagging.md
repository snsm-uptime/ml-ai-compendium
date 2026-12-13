---
aliases: [bootstrap aggregating (bagging)]
courses: [machine-learning]
tags: [aprendizaje-supervisado]
dependencies: [metodos-de-ensamble]
links: [bosque-aleatorio, boosting, error-out-of-bag, arbol-de-decision]
created: 2026-12-08T21:13-06:00
updated: 2026-12-08T21:13-06:00
---

# Bagging

> Entrenar modelos sobre muestras bootstrap y agregar sus predicciones.

> [!abstract] Definición
> Bagging (Bootstrap Aggregating) entrena modelos sobre muestras bootstrap y agrega sus predicciones.[^1][^2][^3][^4]

## Intuición

Bagging promedia modelos independientes entrenados en paralelo.[^5]

Random Forest es un caso de bagging: entrena árboles en paralelo sobre muestras aleatorias y promedia sus predicciones.[^6][^7][^3]

## Formalización

Bootstrap: de un conjunto D con N puntos se toman N muestras con reemplazo, creando D′, que puede tener duplicados y omitir puntos. Agregación: se toma la media (regresión) o la moda (clasificación) de las predicciones.[^3][^1]

## Notación

- Cada muestra bootstrap tiene el mismo tamaño que el conjunto de entrenamiento y contiene en promedio cerca del 63,2 % de ejemplos únicos; el resto son duplicados.[^8]

## Casos de uso

Reduce sobre todo la varianza, por lo que mejora la precisión de métodos inestables o de alta varianza como los árboles de decisión.[^8]

Random Forest extiende el bagging añadiendo aleatoriedad en las variables candidatas de cada división.[^9]

## Ejemplos

- [[examples/bosque_aleatorio_y_bagging/bosque_aleatorio_y_bagging]]: muestra una muestra bootstrap con puntos repetidos y omitidos, y compara un árbol único con bagging y un bosque aleatorio en test y en sus regiones de decisión.
- [[examples/bosque_aleatorio_oob_y_numero_de_arboles/bosque_aleatorio_oob_y_numero_de_arboles]]: comprueba el 36,8 % out-of-bag, compara árbol y bosque en problemas sencillo y complejo y sigue el OOB score frente al test al añadir árboles, con Gradient Boosting como contraste
- [[examples/bagging_vs_boosting/bagging_vs_boosting]]: compara un árbol, bagging, Random Forest y Gradient Boosting, y sigue la pérdida del boosting por iteración y según learning_rate

## Relacionados

- [[concepts/metodos-de-ensamble]]
- [[concepts/bosque-aleatorio]]
- [[concepts/boosting]]
- [[concepts/error-out-of-bag]]
- [[concepts/arbol-de-decision]]

## Historial

- 2026-12-08: creado desde `resumen-completo.md`.
- 2026-12-08: creado desde `assets/400-Modelos-de-Machine-Learning.pdf`.
- 2026-12-08: creado desde `assets/nb2/410.2-s-Modelos-de-ML.ipynb`.

[^1]: [[sources/machine-learning/resumen-completo#Random Forest y bagging]]
[^2]: [[sources/machine-learning/assets/400-Modelos-de-Machine-Learning.pdf#page=8]]
[^3]: [[sources/machine-learning/assets/400-Modelos-de-Machine-Learning.pdf#page=6]]
[^4]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 58.
[^5]: [[sources/machine-learning/resumen-completo#Boosting y stacking]]
[^6]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 59.
[^7]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 61.
[^8]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Bootstrap aggregating», https://en.wikipedia.org/wiki/Bootstrap_aggregating
[^9]: ⚠️ Fuente externa (no provista por el dueño): IBM, «What is bagging?», https://www.ibm.com/think/topics/bagging
