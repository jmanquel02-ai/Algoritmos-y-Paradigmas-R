# Ejemplo 2. ¿El hogar que compra más veces genera más ventas?

Una boleta de supermercado puede incluir muchos productos. Si se cuenta
cada fila como una compra, una sola visita con diez productos podría
parecer diez visitas. Para evitarlo, el programa cuenta los identificadores
de boleta distintos y suma los importes de todas sus líneas.

**Dificultad básica a intermedia.** En el ejemplo 1 recorrimos temperaturas
con un ciclo. Aquí usamos el mismo tipo de ciclo para recorrer hogares y
llamar a una función que devuelve una fila de resultados por hogar.

## Uso de R y procedencia de los datos

Brad Boehmke y Steven M. Mortimer publicaron el paquete de R
[completejourney](https://cran.r-project.org/package=completejourney) [\[1\]](#ref-1).
Su [guía de análisis en R](https://bradleyboehmke.github.io/completejourney/articles/completejourney.html)
describe las compras de 2.469 hogares durante un año a partir del estudio
*The Complete Journey* de 84.51° [\[2\]](#ref-2), [\[3\]](#ref-3). El programa de este ejemplo es una
adaptación didáctica propia.

El archivo [compras.csv](./compras.csv) conserva las 343 líneas de los
hogares con identificadores del 1 al 6 en las semanas 1 a 6 del estudio.
Se seleccionaron desde la tabla completa de 1.469.307 filas. Para esos
hogares, las primeras compras aparecen en la semana 2.

| Columna local | Columna original | Significado |
|---|---|---|
| `hogar` | `household_id` | Identificador del hogar |
| `boleta` | `basket_id` | Identificador de la ocasión de compra |
| `semana` | `week` | Semana del estudio |
| `venta_usd` | `sales_value` | Importe en dólares que recibe el comercio por esa línea |

Los identificadores se leen como texto. El importe ya corresponde a la
línea completa y puede diferir de lo que paga el cliente por efecto de
los cupones [\[4\]](#ref-4). Por eso lo sumamos directamente, sin multiplicarlo por la cantidad.

## Ejecución

Desde la raíz del proyecto en RStudio, ejecuta solo [main.R](./main.R).
El programa lee el CSV y carga [funciones.R](./funciones.R) automáticamente.
Solo necesitas R base.

```r
source("ejemplos/ejemplo-2/main.R", encoding = "UTF-8")
```

## Cómo funciona

### 1. Separar el cálculo de la lectura de datos

[funciones.R](./funciones.R) define `resumir_hogar(datos, id)`. La función
recibe la tabla y el identificador como argumentos. Así se puede usar con
otra tabla de compras sin cambiar la ruta del CSV ni ejecutar el programa
completo.

[main.R](./main.R) lee los datos, carga la función con la siguiente
instrucción y la usa en el ciclo del paso 2.

```r
source("ejemplos/ejemplo-2/funciones.R", local = TRUE, encoding = "UTF-8")
```

Con `local = TRUE`, la función queda disponible en el entorno donde se
ejecuta `main.R`. El cálculo de cada hogar se define una sola vez en
`funciones.R`.

```r
resumir_hogar <- function(datos, id) {
  filas <- datos[datos$hogar == id, ]
  boletas <- unique(filas$boleta)

  data.frame(
    hogar = id,
    compras = length(boletas),
    ventas_usd = sum(filas$venta_usd)
  )
}
```

En `datos[datos$hogar == id, ]` la condición selecciona las filas del hogar
y el espacio después de la coma conserva todas las columnas. La función
cuenta las boletas distintas con `length(unique(...))` y suma todas
las ventas. Devuelve una fila con el identificador y ambos resultados.

### 2. Reutilizar la función

El ciclo llama a la función una vez por hogar y `rbind()` agrega cada
resultado a la tabla.

```r
resumen <- data.frame()

for (id in sort(unique(compras$hogar))) {
  resumen <- rbind(resumen, resumir_hogar(compras, id))
}
```

La función `unique()` permite obtener los identificadores sin
repeticiones, mientras que `sort()` los ordena antes de iniciar
el recorrido.

### 3. Comparar frecuencia y ventas

El programa busca el máximo de cada columna por separado. Si hay un
empate, conserva todos los identificadores que alcanzan ese máximo.

```r
frecuentes <- resumen$hogar[resumen$compras == max(resumen$compras)]

mayores <- resumen$hogar[resumen$ventas_usd == max(resumen$ventas_usd)]
```

La función `max()` obtiene el valor máximo de cada columna.
Posteriormente, mediante indexación lógica, se identifican los
hogares que cumplen con dicha condición.

## Resultado de la ejecución

```text
Compras de supermercado | Semanas 1 a 6
Líneas de productos: 343
Boletas distintas: 26

 hogar compras ventas_usd
     1       4     212.46
     2       2      80.79
     3       3     321.65
     4       3     125.45
     5       3      45.69
     6      11     307.19

Ventas totales: 1093.23 USD
Más compras | Hogar: 6
Más ventas | Hogar: 3
Todas las comprobaciones fueron exitosas.
```

El hogar 6 realizó 11 compras. El hogar 3 realizó solo 3, pero generó
14,46 USD más en ventas. Una de sus boletas sumó 286,26 USD.

Esta diferencia demuestra que una mayor frecuencia de compra
no necesariamente implica un mayor importe total de ventas.

La conclusión se limita al grupo de hogares y al período analizado.

## Comprobación en la consola

Después de ejecutar `main.R`, llama a la función para un solo hogar.
El resultado debe ser una fila con 3 compras y 321,65 USD en ventas.

```r
resumir_hogar(compras, "3")
```

Para contrastar ese total, agrupa las líneas por boleta con `tapply()`
y suma los importes de cada grupo.

```r
hogar_3 <- compras[compras$hogar == "3", ]

tapply(hogar_3$venta_usd, hogar_3$boleta, sum)
```

Resultado esperado:

```text
31316983754 31502572815 31769269734
      16.72       18.67      286.26
```

Los importes son 16,72, 18,67 y 286,26 USD. Su suma es 321,65 USD.

El script comprueba mediante `stopifnot()` que la cantidad de
compras y el importe total del hogar 3 coincidan con los valores
esperados. Asimismo, verifica que el resumen conserve el total
de boletas y ventas de los datos originales.

## Análisis del lenguaje R

Un `data.frame` permite conservar los identificadores como texto y los
importes como números. El filtro por hogar selecciona las mismas filas en
todas las columnas. Así podemos contar boletas distintas y sumar todas
sus líneas sin perder ventas. Con muchos hogares, agregar cada fila con
`rbind()` puede copiar la tabla repetidamente. El ejemplo 3 muestra cómo
reunir los resultados en una sola llamada.

## Evidencia de ejecución

La siguiente figura muestra la ejecución del programa en RStudio,
donde se procesaron 343 registros de productos correspondientes
a 26 boletas de seis hogares diferentes.

Los resultados permiten observar que el hogar 6 presentó la mayor
frecuencia de compra, mientras que el hogar 3 generó el mayor
importe total de ventas.

Asimismo, se verificó mediante comprobaciones automáticas que
la agrupación de los registros conserva la cantidad de boletas
y el importe total de las ventas originales.

![Ejecución del análisis de consumidores en RStudio](./ejecucion.png)

*Figura 2. Análisis del comportamiento de consumidores mediante
funciones y estructuras de datos en R. Fuente: elaboración propia
con datos del estudio The Complete Journey de 84.51°.*

## Reproducibilidad de los datos

<details>
<summary>Cómo reproducir la selección de datos (opcional)</summary>

Se utilizó la [versión archivada en el repositorio del paquete](https://github.com/bradleyboehmke/completejourney/blob/5b5d06192b9856edd04e4d405787af2f2e4a1fef/data/transactions.rds) [\[5\]](#ref-5).

Este bloque requiere conexión a Internet y descarga la tabla
completa en un archivo temporal. La comparación se puede ejecutar
después de `main.R` sin modificar el archivo CSV incluido en el
repositorio.

```r
url <- paste0(
  "https://raw.githubusercontent.com/bradleyboehmke/completejourney/",
  "5b5d06192b9856edd04e4d405787af2f2e4a1fef/data/transactions.rds"
)

temporal <- tempfile(fileext = ".rds")

download.file(url, temporal, mode = "wb")

original <- as.data.frame(readRDS(temporal))

elegidas <- original$household_id %in% as.character(1:6) &
            original$week %in% 1:6

muestra <- original[elegidas, c(
  "household_id",
  "basket_id",
  "week",
  "sales_value"
)]

names(muestra) <- c(
  "hogar",
  "boleta",
  "semana",
  "venta_usd"
)

rownames(muestra) <- NULL

stopifnot(isTRUE(all.equal(muestra, compras)))
```

Si la comprobación finaliza sin errores, los registros seleccionados
coinciden con los datos utilizados en el ejemplo.

</details>

## Referencias

*La abreviatura «s. f.» indica que no se confirmó una fecha de publicación.
Cuando no se verificó un DOI, se indica la URL del recurso.*

<a id="ref-1"></a>
[1] B. Boehmke y S. M. Mortimer, “completejourney: Retail Shopping Data,” *CRAN*, ver. 1.1.1, 26 nov. 2025. doi: [10.32614/CRAN.package.completejourney](https://doi.org/10.32614/CRAN.package.completejourney). [En línea]. Disponible en: <https://cran.r-project.org/package=completejourney>. Consultado: 29 dic. 2026.

<a id="ref-2"></a>
[2] B. Boehmke, “The Complete Journey User Guide,” *completejourney*, 25 nov. 2025. [En línea]. Disponible en: <https://bradleyboehmke.github.io/completejourney/articles/completejourney.html>. Consultado: 29 dic. 2026.

<a id="ref-3"></a>
[3] B. Boehmke y S. M. Mortimer, “completejourney,” *CRAN*, archivo README del paquete, s. f. [En línea]. Disponible en: <https://cran.r-project.org/web/packages/completejourney/readme/README.html>. Consultado: 29 dic. 2026.

<a id="ref-4"></a>
[4] B. Boehmke y S. M. Mortimer, “Complete Journey transactions,” *completejourney*, diccionario de la tabla `transactions`, s. f. [En línea]. Disponible en: <https://bradleyboehmke.github.io/completejourney/reference/transactions.html>. Consultado: 29 dic. 2026.

<a id="ref-5"></a>
[5] B. Boehmke y S. M. Mortimer, “transactions.rds,” *completejourney*, conjunto de datos, GitHub, rev. `5b5d061`, s. f. [En línea]. Disponible en: <https://github.com/bradleyboehmke/completejourney/blob/5b5d06192b9856edd04e4d405787af2f2e4a1fef/data/transactions.rds>. Consultado: 29 dic. 2026.
