## 5. Modularización

En el capítulo 3 calculamos un promedio ponderado de 5,25. Ahora queremos usar la misma fórmula para otro estudiante y probar qué ocurre si cambia el mínimo de aprobación. ¿Qué parte del programa debería cambiar en cada caso?

Al terminar este capítulo podrás separar el cálculo, la decisión y la presentación de resultados en funciones reutilizables. Trabajaremos con dos archivos en `tutorial/scripts/`. El primero define las funciones y el segundo las utiliza.

### 5.1. Funciones y parámetros

Una función recibe argumentos y puede devolver un resultado. En R se define con `function()`. Si se llega al final de la función sin llamar a `return()`, R devuelve el valor de la última expresión evaluada [1].

Guarda los bloques de los apartados 5.1 y 5.2 en `funciones_notas.R`. Si ya descargaste el archivo, puedes leerlos directamente allí.

```r
determinar_estado <- function(promedio, minimo = 4.0) {
  if (promedio >= minimo) "Aprobado" else "Reprobado"
}
```

El parámetro `promedio` recibe una sola nota final. Si omitimos `minimo`, la función usa 4,0. Para probarla, ejecuta la definición anterior y luego escribe estas llamadas en la consola.

```r
determinar_estado(5.25)
determinar_estado(5.25, minimo = 5.5)
determinar_estado(4.0)
```

```text
[1] "Aprobado"
[1] "Reprobado"
[1] "Aprobado"
```

El último caso comprueba que una nota igual al mínimo permite aprobar. Los umbrales de este capítulo son reglas del ejemplo.

### 5.2. Cálculo y presentación de resultados

Para calcular el promedio reutilizaremos una función del paquete `stats`, incluido con R. La expresión `stats::weighted.mean` identifica el paquete y la función que queremos usar [2], [3].

```r
calcular_promedio <- function(notas, pesos) {
  stopifnot(
    is.numeric(notas), is.numeric(pesos),
    length(notas) > 0, length(notas) == length(pesos),
    all(is.finite(notas)), all(is.finite(pesos)),
    all(pesos >= 0), sum(pesos) > 0
  )
  stats::weighted.mean(notas, pesos)
}
```

Cada nota necesita un peso. Las comprobaciones detienen la ejecución si faltan datos, si las longitudes difieren o si los pesos son negativos o todos iguales a cero. La función divide la suma de los productos por la suma de los pesos. Por eso, con estas notas, ambas formas de escribir los pesos producen 5,25.

| Notas | Pesos | Cálculo |
|---|---|---|
| 5,0 · 4,5 · 6,0 | 0,30 · 0,30 · 0,40 | 5,25 ÷ 1 = 5,25 |
| 5,0 · 4,5 · 6,0 | 30 · 30 · 40 | 525 ÷ 100 = 5,25 |

En cambio, si usáramos directamente `sum(notas * pesos)` con los pesos 30, 30 y 40, obtendríamos 525. En el capítulo 3 la suma directa funcionaba porque los pesos sumaban uno.

Para imprimir el informe de cada estudiante, añadimos una función que cumple el papel de un **procedimiento**. Su tarea principal es escribir en la consola. R utiliza la misma sintaxis `function()` para esta tarea.

```r
mostrar_resultado <- function(nombre, promedio, minimo = 4.0) {
  estado <- determinar_estado(promedio, minimo)
  cat(sprintf("%s | Promedio %.2f | %s\n", nombre, promedio, estado))
}
```

`sprintf()` prepara el texto. Cada `%s` representa una cadena y `%.2f` muestra el promedio con dos decimales. `cat()` escribe el resultado. La decisión de aprobación usa el promedio antes de darle formato.

### 5.3. Organización en archivos y paquetes

Guardamos las tres funciones juntas en un archivo que usaremos como módulo. El programa principal, `04_modularizacion.R`, llama a `source()` para evaluar las definiciones en la sesión [4]. Así podemos reutilizarlas en otros programas del proyecto.

Un archivo cargado con `source()` comparte por defecto el entorno global de la sesión. Un paquete como `stats` organiza sus funciones en un espacio de nombres propio y permite acceder a las que exporta mediante `::`. En el capítulo 8 instalaremos una dependencia externa.

### 5.4. Actividad de comprobación

En `04_modularizacion.R`, carga las funciones y calcula los promedios de dos estudiantes. Ana es un caso ficticio. Antes de ejecutar el programa, predice qué ocurrirá con Jonathan si se exige un mínimo de 5,5.

```r
source("tutorial/scripts/funciones_notas.R", encoding = "UTF-8")

pesos <- c(30, 30, 40)
promedio_jonathan <- calcular_promedio(c(5.0, 4.5, 6.0), pesos)
promedio_ana <- calcular_promedio(c(3.0, 4.0, 3.5), pesos)

mostrar_resultado("Jonathan", promedio_jonathan)
mostrar_resultado("Ana", promedio_ana)

cat("Con un mínimo de 5.50\n")
mostrar_resultado("Jonathan", promedio_jonathan, minimo = 5.5)
```

El archivo completo incluye comprobaciones con `stopifnot()`. Para ejecutarlo, abre el proyecto de RStudio y escribe en la consola desde la raíz del repositorio.

```r
source("tutorial/scripts/04_modularizacion.R", encoding = "UTF-8")
```

**Salida esperada del archivo completo**

```text
Jonathan | Promedio 5.25 | Aprobado
Ana | Promedio 3.50 | Reprobado
Con un mínimo de 5.50
Jonathan | Promedio 5.25 | Reprobado
Todas las comprobaciones fueron exitosas.
```

**Prueba por tu cuenta.** Ejecuta `mostrar_resultado("Ana", promedio_ana, minimo = 3.5)` en la consola. Ana debe aparecer como aprobada. ¿Qué operador de la función `determinar_estado()` explica este resultado?

### 5.5. Código fuente

- [Funciones de cálculo, evaluación y presentación](./scripts/funciones_notas.R)
- [Programa principal y comprobaciones](./scripts/04_modularizacion.R)

### Referencias del capítulo

[1] R Core Team. [Function Definition](https://stat.ethz.ch/R-manual/R-devel/library/base/html/function.html).

[2] R Core Team. [Weighted Arithmetic Mean](https://stat.ethz.ch/R-manual/R-devel/library/stats/html/weighted.mean.html).

[3] R Core Team. [Double Colon and Triple Colon Operators](https://stat.ethz.ch/R-manual/R-devel/library/base/html/ns-dblcolon.html).

[4] R Core Team. [Read R Code from a File, a Connection or Expressions](https://stat.ethz.ch/R-manual/R-devel/library/base/html/source.html).

