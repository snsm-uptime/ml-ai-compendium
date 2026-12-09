# Big Data Science

Fundamentos de la inteligencia artificial y sus tipos, paradigmas de aprendizaje automático (supervisado, no supervisado y por refuerzo), evaluación de modelos, aprendizaje profundo, procesamiento del lenguaje natural, visión por computadora, Big Data y ética en la IA.

## Aprendizaje automático

**Aprendizaje automático** (machine learning):
Rama de la inteligencia artificial que desarrolla algoritmos y modelos capaces de aprender patrones a partir de datos y mejorar su rendimiento en tareas específicas mediante la experiencia, sin programación explícita para cada acción.
Concepto: [[concepts/aprendizaje-automatico]]

## Aprendizaje no supervisado

**Agrupamiento** (clustering):
Tipo de aprendizaje no supervisado cuyo objetivo es identificar grupos o clústeres dentro de los datos en función de similitudes o características comunes.
Concepto: [[concepts/agrupamiento]]

**Agrupamiento jerárquico** (hierarchical clustering):
Algoritmo de aprendizaje no supervisado que organiza los datos en una estructura de árbol jerárquica según su similitud.
Concepto: [[concepts/agrupamiento-jerarquico]]

**Análisis de componentes principales** (principal component analysis (PCA)):
Técnica no supervisada de reducción de dimensionalidad que proyecta los datos a un espacio menor conservando la mayor variabilidad posible.
Concepto: [[concepts/analisis-de-componentes-principales]]

**Aprendizaje no supervisado** (unsupervised learning):
Paradigma de aprendizaje automático que se entrena con conjuntos de datos no etiquetados, sin guía externa ni salidas esperadas, para descubrir patrones y estructuras intrínsecas.
Concepto: [[concepts/aprendizaje-no-supervisado]]

**Reducción de dimensionalidad** (dimensionality reduction):
Conjunto de técnicas de aprendizaje no supervisado destinadas a representar datos de alta dimensión en espacios de menor dimensión conservando su variabilidad o relaciones.
Concepto: [[concepts/reduccion-de-dimensionalidad]]

**t-SNE** (t-distributed stochastic neighbor embedding (t-SNE)):
Técnica de reducción de dimensionalidad que visualiza datos de alta dimensión en un espacio de menor dimensión preservando las relaciones locales entre ellos.
Concepto: [[concepts/t-sne]]

## Aprendizaje por refuerzo

**Aprendizaje por refuerzo** (reinforcement learning):
Paradigma de aprendizaje automático en el que un agente aprende interactuando con un entorno y recibiendo señales de recompensa o castigo para maximizar la recompensa a lo largo del tiempo.
Concepto: [[concepts/aprendizaje-por-refuerzo]]

**Gradiente de política** (policy gradient):
Enfoque de aprendizaje por refuerzo basado en la optimización directa de la política de decisión del agente.
Concepto: [[concepts/gradiente-de-politica]]

**Q-Learning** (Q-learning):
Algoritmo de aprendizaje por refuerzo que aprende a tomar decisiones óptimas en un entorno a partir de recompensas.
Concepto: [[concepts/q-learning]]

## Aprendizaje supervisado

**Aprendizaje supervisado** (supervised learning):
Paradigma de aprendizaje automático en el que el modelo se entrena con datos etiquetados, donde se conoce la salida deseada, para predecir o clasificar nuevas observaciones.
Concepto: [[concepts/aprendizaje-supervisado]]

**Clasificación** (classification):
Subcategoría del aprendizaje supervisado empleada cuando la salida deseada es una etiqueta o categoría predefinida a la que el modelo aprende a asignar las instancias de entrada.
Concepto: [[concepts/clasificacion]]

**K vecinos más cercanos** (k-nearest neighbors (KNN)):
Algoritmo de clasificación supervisada que asigna a una instancia la clase mayoritaria entre sus k vecinos más cercanos.
Concepto: [[concepts/k-vecinos-mas-cercanos]]

**Regresión** (regression):
Subcategoría del aprendizaje supervisado empleada cuando la variable de salida es un valor continuo; busca una función que mapee las características de entrada a dicha salida.
Concepto: [[concepts/regresion]]

## Big Data

**Almacenamiento distribuido** (distributed storage):
Almacenamiento de grandes volúmenes de datos repartidos entre múltiples nodos o servidores de un clúster en lugar de depender de un único sistema de almacenamiento.
Concepto: [[concepts/almacenamiento-distribuido]]

**Big Data** (big data):
Conjuntos de datos masivos y diversos, estructurados y no estructurados, que se procesan y analizan como materia prima para que los algoritmos de IA aprendan y generen conocimiento.
Concepto: [[concepts/big-data]]

**Calidad de datos** (data quality):
Grado en que los datos son precisos, confiables, consistentes y útiles para su uso; se mantiene con evaluaciones periódicas, limpieza de datos inconsistentes, duplicados o inexactos y normalización de formatos.

**Computación en el borde** (edge computing):
Procesamiento de los datos cerca de su origen, como dispositivos IoT o sensores, para reducir la latencia y el ancho de banda.
Concepto: [[concepts/computacion-en-el-borde]]

**Gobernanza de datos** (data governance):
Conjunto de reglas, procesos, roles y responsabilidades para el uso, acceso, almacenamiento y gestión de los datos en una organización.
Concepto: [[concepts/gobernanza-de-datos]]

**MapReduce** (MapReduce):
Modelo de programación de Hadoop para procesar y generar cálculos distribuidos sobre grandes conjuntos de datos almacenados en HDFS.
Concepto: [[concepts/mapreduce]]

**V del Big Data** (V's of big data):
Atributos que caracterizan los conjuntos de datos del Big Data: las tres V principales (volumen, velocidad y variedad) y, como extensión, veracidad, valor y variabilidad.
Concepto: [[concepts/v-del-big-data]]

## Ética en la IA

**Ética en la inteligencia artificial** (AI ethics):
Conjunto de principios, auditorías, diseño ético y marcos normativos orientados a asegurar que el desarrollo y uso de la IA sea equitativo, transparente, responsable y respetuoso con la privacidad.
Concepto: [[concepts/etica-en-la-ia]]

**Sesgo algorítmico** (algorithmic bias):
Distorsión que ocurre cuando los datos utilizados para entrenar sistemas de IA reflejan sesgos inherentes de la sociedad y conducen a decisiones discriminatorias o injustas.
Concepto: [[concepts/sesgo-algoritmico]]

## Evaluación de modelos

**Validación prospectiva** (prospective validation):
Evaluación del rendimiento de un modelo con datos futuros que llegan después de entrenarlo y validarlo, y que no estuvieron disponibles durante su construcción ni ajuste.
Concepto: [[concepts/validacion-prospectiva]]

**Validación retrospectiva** (retrospective validation):
Evaluación del rendimiento de un modelo mediante datos históricos previos disponibles hasta cierto momento del pasado, que pudieron haber influido en su entrenamiento o ajuste.
Concepto: [[concepts/validacion-retrospectiva]]

## Inteligencia artificial

**IA débil** (narrow AI):
Tipo de inteligencia artificial especializada en una tarea específica, sin capacidades cognitivas generales más allá de ese dominio.
_Avoid_: IA estrecha
Concepto: [[concepts/ia-debil]]

**IA fuerte** (artificial general intelligence (strong AI)):
Tipo teórico de inteligencia artificial que aspira a replicar la amplitud de habilidades cognitivas humanas en múltiples dominios.
_Avoid_: IA general
Concepto: [[concepts/ia-fuerte]]

**Inteligencia artificial** (artificial intelligence):
Simulación de procesos y funciones cognitivas humanas por sistemas computacionales capaces de aprender, razonar, tomar decisiones y resolver problemas.
Concepto: [[concepts/inteligencia-artificial]]

**Superinteligencia** (artificial superintelligence):
Forma teórica y especulativa de inteligencia artificial que supera significativamente la inteligencia humana en todos los aspectos.
Concepto: [[concepts/superinteligencia]]

## Procesamiento del lenguaje natural

**Análisis de sentimientos** (sentiment analysis):
Tarea de comprensión del lenguaje que determina la polaridad emocional (positiva, negativa o neutra) de un texto.
Concepto: [[concepts/analisis-de-sentimientos]]

**Etiquetado gramatical** (part-of-speech tagging (POS tagging)):
Tarea del procesamiento del lenguaje natural que asigna una categoría gramatical (sustantivo, verbo, etc.) a cada palabra de una oración.
Concepto: [[concepts/etiquetado-gramatical]]

**Lematización y stemming** (lemmatization and stemming):
Técnicas de análisis de texto que reducen las palabras a su forma base o raíz para facilitar su procesamiento.
Concepto: [[concepts/lematizacion-y-stemming]]

**Modelo de lenguaje preentrenado** (pretrained language model):
Modelo de aprendizaje profundo para procesamiento del lenguaje natural, como BERT, GPT-3 o Transformer, entrenado previamente sobre grandes volúmenes de texto.
Concepto: [[concepts/modelo-de-lenguaje-preentrenado]]

**Procesamiento del lenguaje natural** (natural language processing (NLP)):
Rama de la inteligencia artificial que estudia la interacción entre computadoras y el lenguaje humano natural para entender, interpretar y generar texto o habla.
Concepto: [[concepts/procesamiento-del-lenguaje-natural]]

**Tokenización** (tokenization):
Tarea de análisis de texto en procesamiento del lenguaje natural que divide un texto en unidades más pequeñas, como palabras o frases.
Concepto: [[concepts/tokenizacion]]

## Redes neuronales

**Aprendizaje profundo** (deep learning):
Enfoque del aprendizaje automático basado en redes neuronales que permite procesar datos complejos como imágenes, secuencias o lenguaje natural.
Concepto: [[concepts/aprendizaje-profundo]]

**Red neuronal artificial** (artificial neural network):
Modelo de aprendizaje profundo inspirado en la estructura y funcionamiento de las redes neuronales biológicas del cerebro humano, capaz de procesar datos complejos.
Concepto: [[concepts/red-neuronal-artificial]]

**Red neuronal convolucional** (convolutional neural network (CNN)):
Tipo de red neuronal artificial especializada en procesar y extraer características de datos tipo imagen para reconocimiento visual y visión por computadora.
Concepto: [[concepts/red-neuronal-convolucional]]

**Red neuronal recurrente** (recurrent neural network (RNN)):
Tipo de red neuronal artificial diseñada para procesar datos secuenciales como texto y series temporales.
Concepto: [[concepts/red-neuronal-recurrente]]

## Visión por computadora

**Detección de objetos** (object detection):
Tarea de visión por computadora que identifica y localiza objetos dentro de una imagen o video.
Concepto: [[concepts/deteccion-de-objetos]]

**Segmentación de imágenes** (image segmentation):
Tarea de visión por computadora que divide una imagen en regiones significativas para comprender su estructura y los objetos presentes.
Concepto: [[concepts/segmentacion-de-imagenes]]

**Visión por computadora** (computer vision):
Rama de la inteligencia artificial que capacita a los sistemas informáticos para interpretar, comprender y tomar decisiones a partir de imágenes o videos del mundo real.
Concepto: [[concepts/vision-por-computadora]]
