---
aliases: [distributed storage]
courses: [big-data-science]
tags: [big-data]
dependencies: [big-data]
links: [big-data, mapreduce]
created: 2026-12-09T12:39-06:00
updated: 2026-12-09T12:39-06:00
---

# Almacenamiento distribuido

> Datos repartidos entre muchos nodos de un clúster en lugar de un único sistema.

> [!abstract] Definición
> El almacenamiento distribuido guarda grandes volúmenes de datos a través de múltiples nodos o servidores en lugar de depender de un único sistema de almacenamiento.[^1][^2]

## Intuición

Hadoop lo implementa con HDFS, que divide y almacena los datos en varios nodos de un clúster; escala añadiendo nodos y tolera fallos replicando los datos en múltiples nodos.[^1][^3]

Hadoop y Spark suelen usarse juntos: Hadoop aporta el sistema de archivos distribuido (HDFS) y el modelo [[concepts/mapreduce]], y Spark un motor de procesamiento en memoria más rápido y flexible.[^3]

## Formalización

## Notación

## Casos de uso

Además de HDFS, servicios en la nube como Amazon S3 y Google Cloud Storage almacenan grandes conjuntos de datos.[^4]

## Ejemplos

- [[examples/mapreduce_conteo_de_palabras/mapreduce_conteo_de_palabras]]: bloques replicados que sobreviven a la caída de un nodo y trabajo por nodo que baja al añadir nodos.

## Relacionados

- [[concepts/big-data]]
- [[concepts/mapreduce]]

## Historial

- 2026-12-09: creado desde `assets/Material_Modulo3_Tema2_UNIE_RGM.pdf`.

[^1]: [[sources/big-data-science/assets/Material_Modulo3_Tema2_UNIE_RGM.pdf#page=10]]
[^2]: Referencia oficial: Romero, J. A. C. (2019). Big Data. IFCT128PO. IC Editorial. Capítulo no indicado.
[^3]: [[sources/big-data-science/assets/Material_Modulo3_Tema2_UNIE_RGM.pdf#page=11]]
[^4]: [[sources/big-data-science/assets/Material_Modulo3_Tema2_UNIE_RGM.pdf#page=9]]
