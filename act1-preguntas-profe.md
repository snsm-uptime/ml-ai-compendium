**Asunto:** Consulta sobre la corrección de las preguntas 1 a 4 de la Actividad 1

Estimado/a profesor/a [Nombre]:

Espero que se encuentre bien. Le escribo para pedirle, si es posible, una breve justificación de la corrección de las preguntas 1 a 4 de la Actividad 1. Las cuatro me aparecen como incorrectas y, al repasarlas con el material del curso, no consigo ver dónde está mi error. Quiero entenderlo bien antes de seguir avanzando.

**Pregunta 1: evaluación en clientes no vistos, con varias solicitudes por cliente**

- Mi respuesta: validación cruzada con GroupKFold, usando el identificador de cliente como variable de agrupación.
- Clave: «Validación cruzada aleatoria por solicitud, equilibrando el número total de filas de cada partición».
- Mi razonamiento: si se reparten las solicitudes al azar, las de un mismo cliente pueden quedar a la vez en entrenamiento y en validación. Entonces el modelo se evaluaría con clientes que ya ha visto. El Material del Módulo 3 Tema 1 (p. 11), indica que, cuando hay grupos, se usa GroupKFold para mantenerlos intactos.

**Pregunta 2: probabilidad de mora y pérdida en euros**

- Mi respuesta: clasificación binaria para el primero y regresión para el segundo.
- Clave: «Regresión para ambos, porque tanto la probabilidad como la pérdida son valores numéricos».
- Mi razonamiento: la etiqueta del primer modelo es binaria (mora sí/no), aunque el modelo devuelva una probabilidad. El material (pp. 10 y 12) define la clasificación por el tipo de etiqueta y presenta la regresión logística como un modelo de clasificación binaria que estima una probabilidad. La pérdida en euros, en cambio, es continua, así que corresponde a una regresión.

**Pregunta 3: reposición de inventario en un simulador**

- Mi respuesta: una política por refuerzo que decida cuánto pedir y maximice la recompensa acumulada.
- Clave: «Agrupar semanas con demanda similar y asignar a cada grupo la cantidad de pedido histórica más frecuente».
- Mi razonamiento: el enunciado pide aprender a aceptar un coste inicial mayor para evitar roturas de stock posteriores. Para eso hace falta optimizar el resultado a lo largo de varias semanas. El material (p. 11) define el aprendizaje por refuerzo precisamente como aprender a maximizar la recompensa acumulada. Agrupar semanas y repetir el pedido histórico no aprende ese compromiso.

**Pregunta 4: validación prospectiva del modelo cerrado en enero**

- Mi respuesta: congelar el modelo en enero, registrar sus alertas de febrero a abril y contrastarlas después con las averías observadas.
- Clave: «Recalibrar el umbral al final de abril con las averías de febrero a abril y medir el rendimiento en ese mismo periodo».
- Mi razonamiento: el material (p. 11) define la validación prospectiva como la evaluación con datos que llegan después de entrenar y validar el modelo, y que no se usaron ni en el entrenamiento ni en el ajuste. Si se recalibra el umbral en abril, ya no se evalúa la versión de enero. Además, se mide con los mismos datos que se usaron para ajustar.

Es muy posible que se me esté escapando algún matiz del enunciado o del criterio de corrección. Por eso le agradecería mucho su explicación. Si le resulta más cómodo, puedo pasar por tutoría o comentarlo en la próxima sesión.

Muchas gracias por su tiempo y su atención.

Un cordial saludo,

[Tu nombre]
[Asignatura / grupo]
