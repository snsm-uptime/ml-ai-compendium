**Pregunta 1: evaluación en clientes no vistos, con varias solicitudes por cliente**

- Mi respuesta: validación cruzada con GroupKFold, usando el identificador de cliente como variable de agrupación.
- Clave: «Validación cruzada aleatoria por solicitud, equilibrando el número total de filas de cada partición».
- Mi razonamiento: si se reparten las solicitudes al azar, las de un mismo cliente pueden quedar a la vez en entrenamiento y en validación. Entonces el modelo se evaluaría con clientes que ya ha visto. El Material del Módulo 3 Tema 1 (p. 11), indica que, cuando hay grupos, se usa GroupKFold para mantenerlos intactos.

**Pregunta 3: reposición de inventario en un simulador**

- Mi respuesta: una política por refuerzo que decida cuánto pedir y maximice la recompensa acumulada.
- Clave: «Agrupar semanas con demanda similar y asignar a cada grupo la cantidad de pedido histórica más frecuente».
- Mi razonamiento: el enunciado pide aprender a aceptar un coste inicial mayor para evitar roturas de stock posteriores. Para eso hace falta optimizar el resultado a lo largo de varias semanas. El material (p. 11) define el aprendizaje por refuerzo precisamente como aprender a maximizar la recompensa acumulada. Agrupar semanas y repetir el pedido histórico no aprende ese compromiso.
