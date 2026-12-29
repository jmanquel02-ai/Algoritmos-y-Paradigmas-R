# Ejemplo 4. ¿Cómo influye el algoritmo al ordenar los vuelos por retraso?

Dos vuelos llegaron con 218 minutos de retraso. Si ambos empatan, ¿cuál
debería aparecer primero? En este ejemplo mantenemos el orden en que
aparecen en el archivo. Esta propiedad se conoce como **estabilidad**.

**Dificultad intermedia.** En el ejemplo 3 agrupamos registros y los
representamos en un gráfico. Ahora comparamos dos algoritmos que ordenan
las filas de una tabla, medimos cuánto tardan y comprobamos sus resultados
con una función de R.

## Uso de R y procedencia de los datos

La [guía del paquete de R data.table](https://rdatatable.gitlab.io/data.table/articles/datatable-intro.html)
usa datos de vuelos del Bureau of Transportation Statistics (BTS) de
Estados Unidos. En el apartado sobre ordenamiento, los autores utilizan
`flights[order(origin, -dest)]` para organizar los registros por origen
y destino [\[1\]](#ref-1). Aquí usamos la misma fuente para resolver otra pregunta.
La selección de un día, los dos algoritmos y la comparación de tiempos
son una adaptación didáctica propia.

De los 253.316 registros de [flights14.csv](https://github.com/Rdatatable/data.table/blob/eba8eeb7bad2d46007bcde8d640d0fae79b9939d/vignettes/flights14.csv)
seleccionamos las **739 salidas del 1 de enero de 2014** incluidas en
la tabla. Hay 269 desde Newark (EWR), 255 desde John F. Kennedy (JFK)
y 215 desde LaGuardia (LGA). El archivo [vuelos.csv](./vuelos.csv)
conserva el orden de la fuente [\[2\]](#ref-2).

| Columna local | Origen | Qué representa |
|---|---|---|
| `fila` | Posición en la tabla original | Identifica el registro, sin contar la cabecera. |
| `origen` | `origin` | Código del aeropuerto de salida. |
| `destino` | `dest` | Código del aeropuerto de llegada. |
| `aerolinea` | `carrier` | Código de la aerolínea. |
| `demora_min` | `arr_delay` | Diferencia en minutos entre la llegada real y la programada. |

Una demora negativa indica que el vuelo llegó antes de lo programado [\[3\]](#ref-3).
La fila 332 identifica una posición en el archivo y no equivale al
número comercial de un vuelo.

## Ejecución

Abre el proyecto en RStudio. Se utiliza R base para ordenar y medir, y
`ggplot2` para el gráfico. Si aún no lo tienes, ejecuta una sola vez
`install.packages("ggplot2")`. Con ese paquete, el ejemplo funciona sin
conexión. Ejecuta desde la raíz del repositorio el siguiente comando.

```r
source("ejemplos/ejemplo-4/main.R", encoding = "UTF-8")
```

La consola muestra los siete mayores retrasos y una tabla de tiempos.
Cada ejecución actualiza `retrasos.png`. La captura de RStudio se guarda
por separado como `ejecucion.png`.

## Cómo funciona

### 1. Conservar la información de cada vuelo

Si solo ordenamos los minutos, perdemos la relación con la ruta y la
aerolínea. Por eso las funciones devuelven **posiciones**. Prueba este
ejemplo pequeño después de ejecutar el programa.

```r
minutos <- c(15, -2, 30, 15)
posiciones <- por_insercion(minutos)
posiciones           # 3 1 4 2
minutos[posiciones]  # 30 15 15 -2
```

Las posiciones 1 y 4 empatan y quedan en ese orden. En la tabla real,
`vuelos[posiciones, ]` seleccionaría las filas indicadas con todas sus
columnas. Para ordenar los 739 registros usamos las posiciones calculadas
sobre el vector completo de demoras.

### 2. Ordenamiento por inserción

El algoritmo empieza con la primera posición. Para insertar la siguiente,
desplaza hacia la derecha las posiciones con una demora menor. El ciclo
se detiene al encontrar una demora mayor o igual, o al llegar al inicio.

```r
por_insercion <- function(x) {
  indices <- seq_along(x)
  if (length(x) < 2L) return(indices)
  for (i in 2:length(x)) {
    actual <- indices[i]
    j <- i - 1L
    while (j > 0L && x[indices[j]] < x[actual]) {
      indices[j + 1L] <- indices[j]
      j <- j - 1L
    }
    indices[j + 1L] <- actual
  }
  indices
}
```

La comparación estricta `<` evita que un vuelo adelante a otro con igual
demora. En una entrada ya ordenada se necesita un recorrido lineal,
O(n). En el peor caso, cada elemento se desplaza hasta el principio y
el trabajo crece de forma cuadrática, O(n²).

### 3. Quicksort con partición vectorizada

Elegimos como pivote el valor que ocupa la posición central del grupo.
R compara todo el vector con el pivote. Así obtenemos tres grupos de
posiciones y volvemos a llamar a la función para ordenar los dos extremos.

```r
por_quick <- function(x, indices = seq_along(x)) {
  if (length(indices) < 2L) return(indices)
  valores <- x[indices]
  pivote <- valores[ceiling(length(valores) / 2)]
  mayores <- indices[valores > pivote]
  iguales <- indices[valores == pivote]
  menores <- indices[valores < pivote]
  c(por_quick(x, mayores), iguales, por_quick(x, menores))
}
```

La recursión termina cuando el grupo tiene cero o un elemento.
Esta implementación conserva el orden de los empates porque extrae
los iguales en su orden original. Otras implementaciones de Quicksort
pueden alterar ese orden.

Con particiones equilibradas el trabajo crece como O(n log n). Con
particiones muy desiguales puede llegar a O(n²). Elegir la posición
central no garantiza que su valor sea la mediana. Además, crear los
grupos consume memoria adicional.

### 4. Comprobar el resultado con R

`order()` devuelve las posiciones que ordenan un vector. Utilizamos
el método estable `radix` de R como referencia para los dos algoritmos [\[4\]](#ref-4).

```r
referencia <- order(demoras, decreasing = TRUE, method = "radix")
stopifnot(
  identical(por_insercion(demoras), referencia),
  identical(por_quick(demoras), referencia)
)
ordenados <- vuelos[referencia, ]
```

Comparar las posiciones permite detectar si dos vuelos empatados
intercambiaron su lugar aunque la lista de minutos parezca correcta.
El programa comprueba también un vector vacío, un valor único y un caso
que combina empates con una llegada anticipada.

## Resultados

| Fila de origen | Ruta | Aerolínea | Retraso (min) |
|---:|---|---|---:|
| 332 | EWR – ATL | DL | 290 |
| 227 | JFK – BUF | B6 | 268 |
| 543 | LGA – MSP | MQ | 255 |
| 584 | EWR – SEA | UA | 244 |
| 219 | JFK – BTV | B6 | 221 |
| 387 | EWR – MEM | EV | 218 |
| 516 | LGA – MDW | WN | 218 |

El mayor retraso de llegada fue de 290 minutos, equivalentes a 4 horas
y 50 minutos. Los dos vuelos con 218 minutos quedaron en las posiciones
sexta y séptima. La fila 387 precede a la 516, tal como en el archivo
original. Los resultados describen únicamente los registros de ese día.

![Siete mayores retrasos de llegada. Las rutas EWR a MEM y LGA a MDW empatan en 218 minutos.](./retrasos.png)

*Figura 4a. Vuelos ordenados por retraso de llegada el 1 de enero de 2014.
Elaboración propia con datos del BTS distribuidos por data.table.*

### ¿Cuánto tarda cada método?

Para cada tamaño se toman las primeras 100, 300 o 739 filas en su orden
original. Los tres métodos reciben exactamente el mismo vector en cada
comparación. El programa verifica los resultados antes de medir.

La función `medir_ms()` ejecuta una llamada de calentamiento. Luego
mide con `proc.time()` tres lotes de al menos 50 milisegundos cada uno [\[5\]](#ref-5).
Divide la duración de cada lote por su número de llamadas y presenta
la mediana de los tres promedios, en milisegundos por ordenamiento.
La lectura del CSV, las comprobaciones y el gráfico quedan fuera de la
medición.

En una ejecución realizada en RStudio con R 4.6.2 se obtuvieron
los siguientes tiempos de procesamiento, expresados en milisegundos.

| Registros | Inserción | Quick Sort | order() |
|---:|---:|---:|---:|
| 100 | 0,625 | 0,2930 | 0,0269 |
| 300 | 5,000 | 0,4688 | 0,0488 |
| 739 | 32,500 | 0,9375 | 0,0293 |

En esta ejecución, `order()` registró el menor tiempo para los tres
tamaños. Con 739 vuelos, la inserción tardó más de mil veces lo que
tardó `order()` (32,500 ms frente a 0,0293 ms por ordenamiento).

¿Por qué `order()` tardó menos con 739 vuelos que con 300? La diferencia
entre 0,0488 ms y 0,0293 ms es de 0,0195 ms por ordenamiento. Cambian
tanto el tamaño como los datos de entrada y cada lote se mide en un
momento distinto. Estas mediciones por sí solas no permiten identificar
la causa de la diferencia ni concluir que agregar vuelos acelere el
ordenamiento.

Los tiempos pueden variar según el equipo, la carga del sistema y la
versión de R. Para reproducir la comparación, comprueba primero que los
tres métodos devuelvan los mismos índices, incluso cuando hay empates.
La tabla ilustra el rendimiento de estas implementaciones en una ejecución.
Determinar su complejidad requiere analizar los algoritmos.

## Análisis del lenguaje R

En R, un vector de índices permite reordenar todas las columnas de una
tabla a la vez. Esto conserva el vínculo entre la demora y el vuelo.
La inserción desplaza índices de uno en uno. Quicksort usa comparaciones
vectorizadas, pero crea vectores en cada partición. Al comparar ambos
con `order()` medimos también el costo de esas operaciones en R.

## Evidencia de ejecución

![Ejecución en RStudio con la tabla de tiempos, los siete vuelos y las comprobaciones](./ejecucion.png)

*Figura 4b. Comparación de tiempos y verificación del orden de las filas
en RStudio. Fuente: elaboración propia.*

## Código fuente

El [programa completo](./main.R) incluye los algoritmos, las pruebas,
la medición por lotes y la exportación del gráfico.

<details>
<summary>Cómo comprobar el CSV con la fuente original (opcional)</summary>

Después de ejecutar el programa, este bloque descarga la misma versión
del archivo original y compara todas las filas y columnas con el CSV
local. Necesita conexión a internet y no modifica el archivo del ejemplo.

```r
url <- paste0("https://raw.githubusercontent.com/Rdatatable/data.table/",
              "eba8eeb7bad2d46007bcde8d640d0fae79b9939d/vignettes/flights14.csv")
temporal <- tempfile(fileext = ".csv")
download.file(url, temporal, mode = "wb")
original <- read.csv(temporal, stringsAsFactors = FALSE)
filas <- which(original$year == 2014 & original$month == 1 & original$day == 1)
muestra <- data.frame(fila = filas, origen = original$origin[filas],
                      destino = original$dest[filas], aerolinea = original$carrier[filas],
                      demora_min = original$arr_delay[filas])
stopifnot(identical(muestra, vuelos))
```

</details>

**Procedencia y licencia.** El 26 de diciembre de 2026 se seleccionaron
las filas y columnas indicadas de `flights14.csv`, se adaptaron los
encabezados y se agregó la posición original. Se incluye la
[licencia GPL versión 2](./LICENCIA-DATOS.txt) conforme a la
[distribución de data.table (GPL 2 o posterior)](https://github.com/Rdatatable/data.table/blob/eba8eeb7bad2d46007bcde8d640d0fae79b9939d/DESCRIPTION) [\[6\]](#ref-6).

## Referencias

*La abreviatura «s. f.» indica que no se confirmó una fecha de publicación.
Cuando no se verificó un DOI, se indica la URL del recurso.*

<a id="ref-1"></a>
[1] Equipo de data.table, “Introduction to data.table,” *data.table*, guía de uso, 29 dic. 2026. [En línea]. Disponible en: <https://rdatatable.gitlab.io/data.table/articles/datatable-intro.html>. Consultado: 29 dic. 2026.

<a id="ref-2"></a>
[2] Equipo de data.table, “flights14.csv,” *data.table*, datos de vuelos del Bureau of Transportation Statistics, GitHub, rev. `eba8eeb`, s. f. [En línea]. Disponible en: <https://github.com/Rdatatable/data.table/blob/eba8eeb7bad2d46007bcde8d640d0fae79b9939d/vignettes/flights14.csv>. Consultado: 29 dic. 2026.

<a id="ref-3"></a>
[3] Bureau of Transportation Statistics, “Reporting Carrier On-Time Performance (1987-present),” *TranStats*, diccionario de campos, entrada `ArrDelay`, s. f. [En línea]. Disponible en: <https://www.transtats.bts.gov/Fields.asp?gnoyr_VQ=FGJ>. Consultado: 29 dic. 2026.

<a id="ref-4"></a>
[4] R Core Team, “Ordering Permutation,” *R Documentation*, paquete `base`, entrada `order`, s. f. [En línea]. Disponible en: <https://stat.ethz.ch/R-manual/R-devel/library/base/html/order.html>. Consultado: 29 dic. 2026.

<a id="ref-5"></a>
[5] R Core Team, “Running Time of R,” *R Documentation*, paquete `base`, entrada `proc.time`, s. f. [En línea]. Disponible en: <https://stat.ethz.ch/R-manual/R-devel/library/base/html/proc.time.html>. Consultado: 29 dic. 2026.

<a id="ref-6"></a>
[6] M. Dowle, A. Srinivasan, T. Short y S. Lianoglou, “Extension of Data.frame,” *data.table*, ver. 1.9.5, archivo DESCRIPTION, GitHub, rev. `eba8eeb`, s. f. [En línea]. Disponible en: <https://github.com/Rdatatable/data.table/blob/eba8eeb7bad2d46007bcde8d640d0fae79b9939d/DESCRIPTION>. Consultado: 29 dic. 2026.
