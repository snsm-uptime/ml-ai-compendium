---
aliases: [MapReduce]
courses: [big-data-science]
tags: [big-data]
dependencies: [almacenamiento-distribuido]
links: [big-data, almacenamiento-distribuido]
created: 2026-12-09T12:39-06:00
updated: 2026-12-09T12:39-06:00
---

# MapReduce

> Modelo de programación de Hadoop para cálculos distribuidos sobre datos en HDFS.

> [!abstract] Definición
> MapReduce es el modelo de programación de Hadoop para procesar y generar cálculos distribuidos sobre grandes conjuntos de datos almacenados en HDFS.[^1]

## Intuición

Apache Hadoop es el framework que procesa datos en clústeres distribuidos con el paradigma MapReduce; Spark tiende a ser más rápido que Hadoop MapReduce porque procesa en memoria.[^2][^3]

Fue publicado por Jeffrey Dean y Sanjay Ghemawat (Google, 2004): el usuario define una función map que produce pares clave-valor intermedios y una función reduce que combina los valores de cada clave.[^4]

## Formalización

## Notación

## Casos de uso

Por el constante movimiento de datos entre fases es poco adecuado para algoritmos iterativos como los de aprendizaje automático, donde Apache Spark resulta más flexible y rápido.[^5]

## Ejemplos

- [[examples/mapreduce_conteo_de_palabras/mapreduce_conteo_de_palabras]]: fases map, shuffle y reduce que cuentan palabras de un corpus repartido y coinciden con el conteo secuencial.

## Relacionados

- [[concepts/big-data]]
- [[concepts/almacenamiento-distribuido]]

## Historial

- 2026-12-09: creado desde `assets/Material_Modulo3_Tema2_UNIE_RGM.pdf`.

[^1]: [[sources/big-data-science/assets/Material_Modulo3_Tema2_UNIE_RGM.pdf#page=10]]
[^2]: [[sources/big-data-science/assets/Material_Modulo3_Tema2_UNIE_RGM.pdf#page=9]]
[^3]: [[sources/big-data-science/assets/Material_Modulo3_Tema2_UNIE_RGM.pdf#page=11]]
[^4]: ⚠️ Fuente externa (no provista por el dueño): Dean, J. y Ghemawat, S., «MapReduce: Simplified Data Processing on Large Clusters» (OSDI 2004), https://www.cs.princeton.edu/courses/archive/spring16/cos598F/dean.pdf
[^5]: ⚠️ Fuente externa (no provista por el dueño): Databricks, «What is MapReduce?», https://www.databricks.com/blog/what-is-mapreduce
