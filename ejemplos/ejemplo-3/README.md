# Ejemplo 3. ¿Qué parcela de Rucamanque tiene más árboles por hectárea?

En la parcela 11 se registraron 119 árboles y en la parcela 9 se
registraron 68. Antes de elegir la más densa, fíjate en la superficie:
la parcela 11 mide el doble que la 9. ¿Qué pasa si comparamos ambas
en una misma unidad?

**Dificultad intermedia.** En el ejemplo 2 usamos un ciclo para resumir
las compras de cada hogar. Aquí dividimos una tabla en una lista de
parcelas, aplicamos una función a cada grupo con `lapply()` y comparamos
los resultados en un gráfico de `ggplot2`.

## Uso de R y procedencia de los datos

El [Parque Ecológico y Cultural Rucamanque](https://forestal.ufro.cl/index.php/parque-ecologico-y-cultural-rucamanque)
es un proyecto de conservación de la Universidad de La Frontera situado
al noroeste de Temuco, en la Región de La Araucanía [\[1\]](#ref-1).

Christian Salas-Eljatib publicó el conjunto de datos
[`treelistinve2`](https://cran.r-project.org/web/packages/biometrics/refman/biometrics.html#treelistinve2)
en el paquete de R [biometrics](https://cran.r-project.org/package=biometrics) [\[2\]](#ref-2), [\[3\]](#ref-3).
El inventario procede de un bosque secundario de Rucamanque dominado por
roble (*Nothofagus obliqua*). En la sección *Examples* del manual se
muestra cómo usar `table()` para examinar las superficies y `tapply()`
para resumir los diámetros en R. La comparación de densidades y el
gráfico de este ejemplo son una elaboración propia.

El archivo [rucamanque.csv](./rucamanque.csv) conserva las 343 filas
y las seis columnas del conjunto de datos de la versión 1.0.4 [\[4\]](#ref-4).
Cada fila describe un árbol. Los nombres de las columnas se adaptaron
para facilitar la lectura.

| Columna del CSV | Original | Contenido |
|---|---|---|
| `parcela` | `parce` | Identificador de la parcela |
| `area_m2` | `sup.parce` | Superficie de la parcela en metros cuadrados |
| `arbol` | `arbol` | Identificador del árbol dentro de su parcela |
| `grupo` | `spp` | Nombre común o categoría de especie |
| `dap_cm` | `dap` | Diámetro a la altura del pecho (DAP), en centímetros |
| `altura_m` | `atot` | Altura total en metros, disponible para 60 árboles |

**Nota sobre la fuente.** El manual menciona tres parcelas. Al consultar
la columna `parce` del archivo original aparecen cinco identificadores
(7, 9, 11, 13 y 16) y tres superficies distintas (250, 500 y 1.000 m²).
El análisis conserva los cinco grupos tal como aparecen en los datos.
Las alturas ausentes se mantienen como `NA`. Descartar esas filas
eliminaría del conteo árboles que sí fueron registrados.

## Ejecución

Abre el proyecto en RStudio. Si aún no tienes `ggplot2`, ejecuta
`install.packages("ggplot2")` una sola vez. Con el paquete disponible,
el [programa](./main.R) funciona sin conexión y utiliza el CSV incluido.

Desde la raíz del repositorio, ejecuta en la consola de R:

```r
source("ejemplos/ejemplo-3/main.R", encoding = "UTF-8")
```

El gráfico aparece en el panel *Plots* de RStudio. Cada ejecución
actualiza el archivo `densidad.png`. La captura de pantalla de RStudio
se guarda por separado como `ejecucion.png`.

## Cómo funciona

### 1. Calcular la densidad de una parcela

Una hectárea equivale a 10.000 m². Para expresar el conteo en árboles
por hectárea se multiplica la cantidad de árboles por 10.000 y se divide
por la superficie de la parcela en metros cuadrados [\[5\]](#ref-5).

La superficie se repite en cada fila de la misma parcela. Con
`unique()` obtenemos su valor una sola vez y con `stopifnot()`
verificamos que todas las filas del grupo indiquen la misma superficie.

```r
resumir_parcela <- function(datos) {
  superficie <- unique(datos$area_m2)
  stopifnot(length(superficie) == 1)
  cantidad <- nrow(datos)

  data.frame(
    parcela = datos$parcela[1],
    area_m2 = superficie,
    arboles = cantidad,
    dap_medio_cm = mean(datos$dap_cm),
    arboles_ha = cantidad * 10000 / superficie
  )
}
```

### 2. Aplicar la función a todas las parcelas

```r
parcelas <- split(arboles, arboles$parcela)
filas <- lapply(parcelas, resumir_parcela)
resumen <- do.call(rbind, filas)
```

- `split()` separa la tabla en cinco tablas más pequeñas, una por parcela.
- `lapply()` recibe la función como argumento y devuelve una lista con cinco resultados [\[6\]](#ref-6).
- `do.call(rbind, filas)` une las filas en una sola tabla.

Este es un ejemplo de programación funcional en R. Para inspeccionar
un grupo en la consola, ejecuta `resumir_parcela(parcelas[["9"]])`.

#### Diagrama de clases UML de las estructuras de datos

Usamos la notación de un diagrama de clases para representar las
estructuras de datos de R. El programa no define clases propias.
`DatosParcela` identifica la estructura de cada tabla creada con
`split()`. Los tipos corresponden a lo que devuelve `typeof()` para
cada columna al ejecutar el programa con el CSV incluido.

```mermaid
classDiagram
    direction BT
    class parcelas {
        <<list>>
        claves 7, 9, 11, 13, 16
    }
    class DatosParcela {
        <<data.frame>>
        parcela : integer
        area_m2 : integer
        arbol : integer
        grupo : character
        dap_cm : integer
        altura_m : double
    }
    class filas {
        <<list>>
        5 tablas de una fila
    }
    class resumen {
        <<data.frame>>
        parcela : integer
        area_m2 : integer
        arboles : integer
        dap_medio_cm : double
        arboles_ha : double
    }
    DatosParcela "5" --o parcelas : split()
    filas ..> parcelas : lapply(parcelas, resumir_parcela)
    resumen ..> filas : do.call(rbind, filas)
```

El rombo marca la lista que contiene las cinco tablas. Las flechas
punteadas se leen **«depende de»** y apuntan al objeto que se utiliza
en cada cálculo. Así, `resumen` depende de `filas` y `filas` depende
de `parcelas`.

Por ejemplo, `parcelas[["9"]]` contiene 68 árboles. Al aplicar
`resumir_parcela()` con `lapply()`, obtenemos en `filas[["9"]]` una
tabla de una fila con la densidad de 1.360 árboles por hectárea.
Finalmente, `do.call(rbind, filas)` reúne las cinco filas en `resumen`.

### 3. Comparar los máximos

```r
mas_arboles <- resumen$parcela[which.max(resumen$arboles)]
mas_densa <- resumen$parcela[which.max(resumen$arboles_ha)]
```

`which.max()` devuelve la posición del primer valor máximo. En estos
datos ambos máximos son únicos. La posición se usa para recuperar
el identificador de la parcela correspondiente.

### 4. Manipular una lista sin alterar el inventario

¿Cuántos de los 68 árboles de la parcela 9 tienen una altura registrada?
Para responder, trabajamos con una copia de la lista. `revision[["9"]]`
selecciona la tabla por **nombre**. Si usáramos `revision[[9]]`, R buscaría
una novena posición en una lista que solo tiene cinco elementos.

```r
local({
  revision <- parcelas
  parcela_9 <- revision[["9"]]
  con_altura <- !is.na(parcela_9$altura_m)
  revision[["alturas_9"]] <- parcela_9[con_altura, , drop = FALSE]

  stopifnot(
    length(revision) == 6,
    nrow(revision[["alturas_9"]]) == 12,
    nrow(revision[["9"]]) == 68
  )

  revision[["alturas_9"]] <- NULL
  stopifnot(identical(revision, parcelas))
})
```

1. **Consultar.** `!is.na()` identifica los árboles con altura registrada.
2. **Agregar.** Guardamos esas filas en `alturas_9`. El sexto elemento
   es una selección temporal de la parcela 9. Solo 12 árboles tienen
   altura registrada, pero los 68 cuentan para estimar la densidad.
3. **Eliminar.** Al asignar `NULL` a ese elemento, lo retiramos de la lista.
   `identical()` comprueba que vuelvan a coincidir los nombres, el orden
   y el contenido de las cinco tablas.

`local()` mantiene las variables de revisión dentro del bloque. Al terminar,
el inventario conserva sus 343 árboles. El diagrama UML muestra las
estructuras del análisis principal y omite la copia temporal.

## Resultado de la ejecución

```text
Rucamanque | Inventario forestal
Árboles registrados: 343 | Parcelas: 5

 parcela area_m2 arboles dap_medio_cm arboles_ha
       7     500      45        24.36        900
       9     500      68        22.96       1360
      11    1000     119        20.74       1190
      13    1000      87        25.90        870
      16     250      24        22.79        960

Más árboles registrados: parcela 11
Mayor densidad: parcela 9
Gráfico guardado en ejemplos/ejemplo-3/densidad.png
Todas las comprobaciones fueron exitosas.
```

![Conteos y densidades por parcela. La parcela 11 tiene más árboles registrados y la parcela 9 tiene la mayor densidad.](./densidad.png)

*Figura 3a. Conteo observado y densidad estimada en cinco parcelas de
Rucamanque. Cada panel tiene su propia escala. Elaboración propia
con datos de Salas-Eljatib.*

La parcela 9 tiene **170 árboles por hectárea más** que la parcela 11.
El diámetro medio más alto se observó en la parcela 13 (25,90 cm),
que también registró la menor densidad (870 árboles por hectárea).

En el gráfico, `geom_col()` representa los valores ya calculados de cada parcela [\[7\]](#ref-7).
Estos resultados describen las parcelas de la muestra. No permiten
estimar por sí solos la cantidad total de árboles del parque.

## Comprobación en la consola

```r
table(arboles$parcela, arboles$area_m2)
68 * 10000 / 500
119 * 10000 / 1000
```

La tabla permite comprobar los tamaños de parcela y los conteos.
Los cálculos dan 1.360 árboles por hectárea en la parcela 9 y
1.190 en la 11. El script también comprueba que cada combinación de
parcela y número de árbol sea única y que el resumen conserve los
343 árboles.

## Análisis del lenguaje R

En R se puede pasar una función como argumento. Aquí `split()` crea una
lista de tablas y `lapply()` aplica `resumir_parcela` a cada una, aunque
tengan distinta cantidad de árboles. Después, `do.call(rbind, filas)`
combina los resúmenes de una sola vez. Si cambia la fórmula de densidad,
solo hay que modificar la función que procesa una parcela.

## Evidencia de ejecución

![Consola de RStudio y gráfico del inventario de Rucamanque](./ejecucion.png)

*Figura 3b. Ejecución en RStudio y comprobación de los resultados.
Fuente: elaboración propia.*

<details>
<summary>Cómo verificar el CSV frente a la versión original (opcional)</summary>

El bloque descarga la copia del paquete 1.0.4 desde el espejo de CRAN
en GitHub y lee los datos en un entorno separado. Requiere internet.
Ejecútalo después de `main.R` para comparar las seis columnas, incluidas
las alturas ausentes. La única conversión de tipo para la comparación
es pasar los nombres de especies de factor a texto.

```r
url <- paste0("https://raw.githubusercontent.com/cran/biometrics/",
              "ba190f23b2f5829064bb7d75eef7c543eddff0b9/data/treelistinve2.rda")
temporal <- tempfile(fileext = ".rda")
download.file(url, temporal, mode = "wb")
fuente <- new.env()
load(temporal, envir = fuente)
original <- fuente$treelistinve2
print(sort(unique(original$parce)))
original$spp <- as.character(original$spp)
names(original) <- names(arboles)
stopifnot(isTRUE(all.equal(original, arboles, check.attributes = FALSE)))
```

</details>

**Licencia de los datos.** El CSV es una conversión de
[`treelistinve2.rda` de biometrics 1.0.4](https://github.com/cran/biometrics/blob/ba190f23b2f5829064bb7d75eef7c543eddff0b9/data/treelistinve2.rda),
de Christian Salas-Eljatib, realizada el 26 de diciembre de 2026.
Se cambiaron los encabezados y el formato de almacenamiento. Se conserva
la [licencia GPL, versión 3 o posterior](./LICENCIA-DATOS.txt) del paquete
para estos datos.

## Referencias

*La abreviatura «s. f.» indica que no se confirmó una fecha de publicación.
Cuando no se verificó un DOI, se indica la URL del recurso.*

<a id="ref-1"></a>
[1] Universidad de La Frontera, “Parque Ecológico y Cultural Rucamanque,” *Universidad de La Frontera*, s. f. [En línea]. Disponible en: <https://forestal.ufro.cl/index.php/parque-ecologico-y-cultural-rucamanque>. Consultado: 29 dic. 2026.

<a id="ref-2"></a>
[2] C. Salas-Eljatib, “Lista de árboles en un muestreo forestal,” *biometrics*, manual de referencia, entrada `treelistinve2`, CRAN, s. f. [En línea]. Disponible en: <https://cran.r-project.org/web/packages/biometrics/refman/biometrics.html#treelistinve2>. Consultado: 29 dic. 2026.

<a id="ref-3"></a>
[3] C. Salas-Eljatib, “biometrics: A Package for Biometrics and Modelling,” *CRAN*, ver. 1.0.4, 20 mar. 2026. doi: [10.32614/CRAN.package.biometrics](https://doi.org/10.32614/CRAN.package.biometrics). [En línea]. Disponible en: <https://cran.r-project.org/package=biometrics>. Consultado: 29 dic. 2026.

<a id="ref-4"></a>
[4] C. Salas-Eljatib, “treelistinve2.rda,” *biometrics*, ver. 1.0.4, conjunto de datos, GitHub, rev. `ba190f2`, 2026. [En línea]. Disponible en: <https://github.com/cran/biometrics/blob/ba190f23b2f5829064bb7d75eef7c543eddff0b9/data/treelistinve2.rda>. Consultado: 29 dic. 2026.

<a id="ref-5"></a>
[5] Organización de las Naciones Unidas para la Alimentación y la Agricultura, *Introducción al muestreo*, curso 3, versión no interactiva, p. 41, 2024. [En línea]. Disponible en: <https://elearning.fao.org/pluginfile.php/1067702/block_mtfaocourse/attachment3/1151/NFI3_TextVersion_ES.pdf#page=41>. Consultado: 29 dic. 2026.

<a id="ref-6"></a>
[6] R Core Team, “Apply a Function over a List or Vector,” *R Documentation*, paquete `base`, entrada `lapply`, s. f. [En línea]. Disponible en: <https://stat.ethz.ch/R-manual/R-devel/library/base/html/lapply.html>. Consultado: 29 dic. 2026.

<a id="ref-7"></a>
[7] H. Wickham *et al.*, “Bar charts,” *ggplot2*, documentación en línea, s. f. [En línea]. Disponible en: <https://ggplot2.tidyverse.org/reference/geom_bar.html>. Consultado: 29 dic. 2026.
