---
aliases: [class imbalance]
courses: [machine-learning]
tags: [evaluacion-de-modelos]
dependencies: [matriz-de-confusion, validacion-cruzada]
links: [exactitud, matriz-de-confusion, validacion-cruzada]
created: 2026-12-08T21:13-06:00
updated: 2026-12-08T21:13-06:00
---

# Desbalance de clases

> Diferencia en el número de muestras de cada clase de un problema de clasificación.

> [!abstract] Definición
> Hay desbalance de clases cuando las clases no tienen el mismo número de muestras.[^1][^2]

## Intuición

- Con lotes pequeños, muchos lotes no contienen ningún ejemplo de la clase minoritaria, así que el modelo apenas aprende de ella.[^3]
- El aprendizaje de la mayoría de clasificadores tiende a sesgarse hacia la clase mayoritaria y descuida la minoritaria, que tiene pocos ejemplos.[^4]

## Formalización

- El desbalance se expresa como razón entre clases, p. ej. 1:100 (un ejemplo minoritario por cada 100 mayoritarios); un desbalance leve no suele preocupar y uno severo requiere técnicas específicas.[^4]
- Submuestrear la clase mayoritaria por un factor y multiplicar su pérdida por ese mismo factor (sobreponderar) corrige el sesgo introducido.[^3]

## Notación

- Clase mayoritaria: la etiqueta más común; clase minoritaria: la menos común.[^3]

## Casos de uso

Ante un cierto desbalance conviene evaluar con la matriz de confusión y validación cruzada estratificada en lugar de una única exactitud.[^2]

## Ejemplos

## Relacionados

- [[concepts/exactitud]]
- [[concepts/matriz-de-confusion]]
- [[concepts/validacion-cruzada]]

## Historial

- 2026-12-08: creado desde `assets/nb3/450-solucion.ipynb`.

[^1]: [[sources/machine-learning/assets/nb3/450-solucion.ipynb]], celda 10.
[^2]: [[sources/machine-learning/assets/nb3/450-solucion.ipynb]], celda 11.
[^3]: ⚠️ Fuente externa (no provista por el dueño): Google, Machine Learning Crash Course, «Datasets: Class-imbalanced datasets», https://developers.google.com/machine-learning/crash-course/overfitting/imbalanced-datasets
[^4]: ⚠️ Fuente externa (no provista por el dueño): Jason Brownlee, «A Gentle Introduction to Imbalanced Classification», Machine Learning Mastery, https://machinelearningmastery.com/what-is-imbalanced-classification/
