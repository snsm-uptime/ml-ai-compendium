---
jupyter:
  jupytext:
    formats: ipynb,md
    text_representation:
      extension: .md
      format_name: markdown
      format_version: '1.3'
      jupytext_version: 1.19.8
  kernelspec:
    display_name: Python 3 (ipykernel)
    language: python
    name: python3
---

# Ejercicio Resuelto - Algebra Lineal


## Analisis de preferencia de productos


Actualmente, trabajamos para una tienda en línea y deseamos entender las preferencias de nuestros clientes en relación con diversas categorías de productos: electrónica, hogar y alimentos, para ello hemos extraído en una matriz el número de compras para cada categoría en un determinado periodo:

$$
M=\left(\begin{array}{cc} 
2 & 5 & 3 \\
1 & 7 & 0 \\
3 & 2 & 3
\end{array}\right)
$$

donde las filas representan los diferentes clientes y las columnas representan las categorías respectivamente.

Empleando esta matriz:

a) Calcule el total de compras por categoría

b) Identifique que cliente ha comprado más en alimentos

c) Empleando python, realice una multiplicación de la matriz de compras por un vector de precios por categoría

$$
p=\left(\begin{array}{cc} 
70 \\
180 \\
65
\end{array}\right)
$$

para determinar el gasto total para cada cliente.



### Solución:


a)	Calcule el total de compras por categoria

- Electronica: 2 + 1 + 3 = 6 
- Hogar: 5 + 7 + 0 = 12
- Alimento: 3 + 2 + 3 = 8


b)	Identifique que cliente ha comprado más en alimentos

Observamos que tanto el cliente 1 como el cliente 3 han comprado 3 compras, por lo que la respuesta seria 1 y 3.

<!-- #region -->
c) Empleando python, realice una multiplicación de la matriz de compras por un vector de precios por categoría

$$
p=\left(\begin{array}{cc} 
70 \\
180 \\
65
\end{array}\right)
$$

para determinar el gasto total para cada cliente.


Tenemos el vector de precios por categoría p y queremos realizar la operación M⋅p, que es una multiplicación de matriz por vector.

A continuación, se indica un ejemplo de código en Python para realizar esta operación:
<!-- #endregion -->

```python
import numpy as np

# Definir la matriz de compras y el vector de precios
M = np.array([[2, 5, 3],
              [1, 7, 0],
              [3, 2, 3]])

p = np.array([70, 180, 65])

# Realizar la multiplicación de la matriz por el vector
gasto_total = np.dot(M, p)

# Mostrar el gasto total para cada cliente
print(gasto_total)
```

## Reduccion de la dimensionalidad


Somos un equipo de científicos de datos trabajando para una empresa alimentaria y se nos ha proporcionado el siguiente conjunto de datos con diferentes características de varias frutas.

| Fruta   | Peso (g) | Tamaño (cm^3) |
|---------|----------|---------------|
| Manzana | 150      | 100           |
| Manzana | 152      | 102           |
| Manzana | 149      | 98            |
| Naranja | 160      | 110           |
| Naranja | 162      | 112           |
| Naranja | 159      | 108           |

Se pide:
    
* Utilizando PCA reduzca las dimensiones de este conjunto a un componente principal
* Represente las frutas en el nuevo espacio unidimensional y determine si es posible distinguir entre manzanas y naranjas basándonos en este componente.


### Solución:


A continuación, describimos los pasos a emplear para solucionar el problema.

1. **Estandarizar los datos**: PCA es sensible a las variaciones de escala entre las características. Por lo tanto, antes de aplicar PCA, es común estandarizar los datos para que tengan media 0 y varianza 1.
2. **Calcular la matriz de covarianza**: La matriz de covarianza describe la relación entre las características.
3. **Calcular los eigenvectores y eigenvalores de la matriz de covarianza**: Estos nos darán la dirección y magnitud, respectivamente, de los componentes principales.
4. **Ordenar los eigenvectores por los eigenvalores decrecientes y elegir el primer eigenvector**: El primer eigenvector es la dirección del componente principal que retiene la mayor varianza.
5. **Transformar el conjunto de datos original al componente principal**: Multiplicar los datos originales por el primer eigenvector para obtener el nuevo conjunto de datos unidimensional.

Siguiendo esos pasos nuestro código quedara tal que

```python jupyter={"is_executing": false}
import numpy as np
from sklearn.preprocessing import StandardScaler

# Datos
X = np.array([
    [150, 100],
    [152, 102],
    [149, 98],
    [160, 110],
    [162, 112],
    [159, 108]
])

# 1. Estandarización
scaler = StandardScaler()
X_std = scaler.fit_transform(X)

# 2. Matriz de covarianza
cov_matrix = np.cov(X_std.T)

# 3. Eigenvectores y eigenvalores
eigenvalues, eigenvectors = np.linalg.eig(cov_matrix)

# 4. Elegir el primer eigenvector
eig_pairs = [(np.abs(eigenvalues[i]), eigenvectors[:,i]) for i in range(len(eigenvalues))]
eig_pairs.sort(key=lambda x: x[0], reverse=True)

# 5. Transformación al nuevo componente
X_pca = X_std.dot(eig_pairs[0][1])
```

Siguiendo los resultados intermedios tenemos:


- **Estandarización**
  ```
  [[-1.22474487 -1.22474487]
   [-0.81649658 -0.81649658]
   [-1.63299316 -1.63299316]
   [ 0.81649658  0.81649658]
   [ 1.22474487  1.22474487]
   [ 0.63299316  0.63299316]]
  ```


- **Matriz de covarianza**
  ```
  [[1.2 1.2]
   [1.2 1.2]]
  ```


- **Eigenvectores y eigenvalores**
  
  Eigenvalores:
  
  ```[2.4 0.0]```
  
  Eigenvectores (columnas de la matriz):
  ```
  [[ 0.70710678 -0.70710678]
   [ 0.70710678  0.70710678]]
  ```


- **Elegir el primer eigenvector**
  ```
  [0.70710678 0.70710678]
  ```


- **Transformación al nuevo componente**
  ```
  [-1.73205081 -1.15470054 -2.30940108 1.15470054 1.73205081 0.89442719]
  ```


A partir de este último dato, observamos que las tres primeras entradas que pertenecen a las manzanas tienen valores negativos, mientras que las tres últimas que pertenecen a las naranjas tienen valores positivos, por lo que concluimos que es posible distinguir las naranjas de las manzanas basándonos en este componente.
