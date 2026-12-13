---
aliases: [out-of-bag error]
courses: [machine-learning]
tags: [aprendizaje-supervisado]
dependencies: [bagging]
links: [bosque-aleatorio, boosting, arbol-de-decision, validacion-cruzada]
created: 2026-12-08T21:13-06:00
updated: 2026-12-08T21:13-06:00
---

# Error out-of-bag

> Métrica de un ensamble por bagging medida con los datos que cada modelo no vio.

> [!abstract] Definición
> El error out-of-bag es una métrica de un ensamble por bagging calculada sobre las observaciones que cada modelo dejó fuera de su muestra bootstrap, evaluadas solo con los modelos que no las vieron.[^1][^2] Esas observaciones fuera de la bolsa forman un conjunto de validación natural.[^1][^2]

## Intuición

El error out-of-bag es una estimación prácticamente insesgada del error de generalización y sigue de cerca la accuracy de test, sin necesidad de reservar datos.[^1][^3]

## Formalización

$(1 - 1/N)^N \to e^{-1} \approx 0.368$ cuando $N \to \infty$: cerca del 36.8 % de las observaciones queda fuera de cada muestra.[^1][^2]

## Notación

- El conjunto out-of-bag es todo dato no elegido en el muestreo; los datos elegidos con reemplazo para la muestra bootstrap son los in-bag.[^6]
- El error OOB es el error de predicción medio sobre cada muestra de entrenamiento $x_i$, usando solo los árboles cuya muestra bootstrap no incluía $x_i$.[^6]

## Discrepancias

En un bosque aleatorio, el error out-of-bag es la estimación del error de generalización que evalúa cada observación solo con los árboles cuya muestra bootstrap no la incluyó.[^1]

## Casos de uso

Estima el error de generalización sin reservar datos y ayuda a elegir cuántos árboles bastan (`oob_score=True`); no existe en modelos sin bootstrap como un árbol solo o el boosting.[^2][^4][^5]

## Ejemplos

- [[examples/bosque_aleatorio_oob_y_numero_de_arboles/bosque_aleatorio_oob_y_numero_de_arboles]]: comprueba el 36,8 % out-of-bag, compara árbol y bosque en problemas sencillo y complejo y sigue el OOB score frente al test al añadir árboles, con Gradient Boosting como contraste

## Relacionados

- [[concepts/bagging]]
- [[concepts/bosque-aleatorio]]
- [[concepts/boosting]]
- [[concepts/arbol-de-decision]]
- [[concepts/validacion-cruzada]]

## Historial

- 2026-12-08: creado desde `assets/nb2/410.2-s-Modelos-de-ML.ipynb`.
- 2026-12-08: creado desde `resumen-completo.md`.

[^1]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 43.
[^2]: [[sources/machine-learning/resumen-completo#Error out-of-bag]]
[^3]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 46.
[^4]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 44.
[^5]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 45.
[^6]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Out-of-bag error», https://en.wikipedia.org/wiki/Out-of-bag_error
