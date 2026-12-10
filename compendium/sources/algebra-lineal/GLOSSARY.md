# Álgebra Lineal

Vectores, matrices y tensores, sus operaciones, valores y vectores propios, descomposiciones matriciales, espacios vectoriales y transformaciones lineales, con su aplicación a la reducción de dimensionalidad en la IA.

## Álgebra lineal

**Base** (basis):
Conjunto de vectores linealmente independientes que genera un espacio vectorial, de modo que cada vector se expresa de forma única como combinación lineal de ellos.
Concepto: [[concepts/base]]

**Determinante** (determinant):
Escalar asociado a una matriz cuadrada que indica si es invertible y cómo escala áreas o volúmenes.
Concepto: [[concepts/determinante]]

**Diagonalización** (diagonalization):
Factorización de una matriz cuadrada con n vectores propios linealmente independientes como A = PDP⁻¹, con D diagonal de valores propios.
Concepto: [[concepts/diagonalizacion]]

**Escalar** (scalar):
Número real que representa una magnitud o cantidad sin dirección ni orientación; es un tensor de orden 0.
Concepto: [[concepts/escalar]]

**Espacio vectorial** (vector space):
Conjunto no vacío de vectores con una suma y un producto por escalares de un cuerpo K que cumplen cerradura, asociatividad, neutro, opuesto y distributividad.
_Avoid_: espacio lineal
Concepto: [[concepts/espacio-vectorial]]

**Matriz** (matrix):
Arreglo bidimensional de números organizados en filas y columnas, cuyos elementos se identifican con dos índices; es un tensor de orden 2.
Concepto: [[concepts/matriz]]

**Matriz de rotación** (rotation matrix):
Matriz que gira los puntos del plano un ángulo θ alrededor del origen al multiplicarlos.
Concepto: [[concepts/matriz-de-rotacion]]

**Matriz inversa** (inverse matrix):
Matriz que, multiplicada por la original, da la matriz identidad; existe solo para matrices cuadradas de determinante no nulo.
Concepto: [[concepts/matriz-inversa]]

**Matriz transpuesta** (transpose):
Matriz que se obtiene intercambiando las filas y las columnas de otra.
Concepto: [[concepts/matriz-transpuesta]]

**Multiplicación de matrices** (matrix multiplication):
Producto de dos matrices que multiplica filas de la primera por columnas de la segunda y suma los productos.
Concepto: [[concepts/multiplicacion-de-matrices]]

**Norma** (norm):
Medida de la magnitud de un vector o de una matriz; para un vector, su longitud euclidiana.
Concepto: [[concepts/norma]]

**Producto de Kronecker** (Kronecker product):
Operación entre dos matrices que multiplica cada elemento de la primera por la segunda completa y produce una matriz de mayor dimensión.
Concepto: [[concepts/producto-de-kronecker]]

**Producto escalar** (dot product):
Operación entre dos vectores de igual dimensión que suma los productos de sus componentes y produce un número real.
_Avoid_: producto punto, producto interno
Concepto: [[concepts/producto-escalar]]

**Producto vectorial** (cross product):
Operación entre dos vectores tridimensionales que produce un vector perpendicular al plano que ambos definen.
_Avoid_: producto cruz
Concepto: [[concepts/producto-vectorial]]

**Sistema de ecuaciones lineales** (system of linear equations):
Conjunto de ecuaciones lineales en varias incógnitas que se escribe en forma matricial AX = B.
Concepto: [[concepts/sistema-de-ecuaciones-lineales]]

**Subespacio vectorial** (vector subspace):
Subconjunto no vacío de un espacio vectorial que, con las mismas operaciones, es a su vez espacio vectorial.
Concepto: [[concepts/subespacio-vectorial]]

**Tensor** (tensor):
Generalización de escalares, vectores y matrices: un arreglo de números con más de dos ejes que representa datos multidimensionales.
Concepto: [[concepts/tensor]]

**Transformación lineal** (linear transformation):
Aplicación entre espacios vectoriales que preserva la suma de vectores y el producto por escalares; se representa mediante una matriz.
_Avoid_: aplicación lineal, homomorfismo
Concepto: [[concepts/transformacion-lineal]]

**Valor propio** (eigenvalue):
Escalar λ para el que existe un vector no nulo X con AX = λX; los valores propios son las raíces de det(A − λI) = 0.
_Avoid_: autovalor, eigenvalor
Concepto: [[concepts/valor-propio]]

**Vector** (vector):
Lista ordenada de números, sus componentes, que representa una magnitud con dirección o un punto en un espacio n-dimensional; es un tensor de orden 1.
Concepto: [[concepts/vector]]

## Aprendizaje no supervisado

**Varianza explicada** (explained variance ratio):
Fracción de la varianza total de los datos que recoge un componente principal: su valor propio dividido entre la suma de todos.
Concepto: [[concepts/varianza-explicada]]
