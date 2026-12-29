# Ejercicio 3. ¿Quiénes aprobaron el taller de programación?

**Dificultad intermedia · R base · Datos ficticios**

## Enunciado

Bruno y Felipe obtuvieron las mismas notas en el taller. Bruno asistió
a tres sesiones y Felipe a cuatro. ¿Recibirán ambos el certificado?

En el [ejercicio 2](../ejercicio-2/README.md) resumiste las llegadas por día.
Ahora tienes una fila por participante. Escribe una función que evalúe
a todo el grupo y permita cambiar los requisitos de aprobación sin
reescribir el algoritmo.

## Conocimientos previos

- [Capítulo 4](../../tutorial/README.md#4-control-de-flujo). Condiciones y operaciones lógicas.
- [Capítulo 5](../../tutorial/README.md#5-modularización). Funciones, parámetros y valores de retorno.
- [Capítulo 6](../../tutorial/README.md#6-estructuras-de-datos). Columnas y filas de un `data.frame`.

## Reglas del taller

La práctica vale un 40 % y el proyecto final, un 60 %. Para aprobar
se deben cumplir **dos requisitos a la vez**. El promedio debe ser
al menos 4,00 y la asistencia debe alcanzar 4 de las 5 sesiones.
Estos son los valores predeterminados de la actividad.

| Cumple la nota | Cumple la asistencia | Estado que debe devolver la función |
|---|---|---|
| Sí | Sí | `Aprobado` |
| No | Sí | `Nota insuficiente` |
| Sí | No | `Asistencia insuficiente` |
| No | No | `Ambas insuficientes` |

## Datos de entrada

Copia este bloque en un script de RStudio.

```r
grupo <- data.frame(
  nombre   = c("Ana", "Bruno", "Camila", "Diego", "Elena", "Felipe"),
  practica = c(3.4, 6.0, 3.8, 5.5, 3.0, 6.0),
  proyecto = c(4.4, 6.5, 4.1, 6.0, 3.5, 6.5),
  sesiones = c(4, 3, 5, 5, 2, 4)
)
```

Supón que la tabla tiene al menos una fila y que los datos están
completos. Las notas van de 1,0 a 7,0 con un decimal. Las sesiones
son enteros de 0 a 5. El mínimo de nota admite hasta dos decimales
en la misma escala y el mínimo de sesiones es un entero de 0 a 5.

## Tarea

1. Define `evaluar_taller(datos, nota_minima = 4.0, sesiones_minimas = 4)`.
2. Calcula el promedio ponderado de cada participante. Usa `round(..., 2)`
   antes de comparar para conservar las centésimas. Por ejemplo, 3,98
   queda por debajo de 4,00.
3. Determina el estado de cada fila según las cuatro combinaciones de
   la tabla. Usa los parámetros recibidos en las comparaciones.
4. Devuelve un `data.frame` con las cuatro columnas originales y dos
   nuevas, `promedio` (numérica) y `estado` (texto). Conserva el orden
   de las filas y deja la tabla original intacta.
5. Fuera de la función, cuenta los aprobados y muestra sus nombres en
   el orden de entrada. Si nadie aprueba, el conteo debe ser cero y
   el vector de nombres debe estar vacío.

La función debe trabajar con cualquier tabla que cumpla esas condiciones.
Evita usar nombres de personas o números de fila para decidir el estado.

## Casos de prueba

### 1. Grupo completo con los requisitos predeterminados

Ejecuta `resultado <- evaluar_taller(grupo)`. Compara las dos columnas
nuevas con los valores esperados de cada participante.

| Nombre | Promedio | Estado |
|---|---:|---|
| Ana | 4,00 | Aprobado |
| Bruno | 6,30 | Asistencia insuficiente |
| Camila | 3,98 | Nota insuficiente |
| Diego | 5,80 | Aprobado |
| Elena | 3,30 | Ambas insuficientes |
| Felipe | 6,30 | Aprobado |

En orden de entrada, las tres personas aprobadas son Ana, Diego y Felipe.

### 2. Cambio de requisitos

Prueba `evaluar_taller(grupo, nota_minima = 6, sesiones_minimas = 3)`.
Ahora deben aprobar Bruno y Felipe. Los seis promedios se mantienen.
Diego cumple la asistencia, pero su promedio queda por debajo del nuevo mínimo.

### 3. Una sola participante

Prueba `evaluar_taller(grupo[3, ])`. La tabla debe conservar una fila.
Camila tiene promedio 3,98 y queda con estado `Nota insuficiente`.
El conteo de aprobados es cero.

### 4. Justo en el límite de aprobación

Prueba por separado a Luz, con un 1,0 en la práctica, un 6,0 en el proyecto
y cuatro sesiones de asistencia. Debe obtener 4,00 y el estado `Aprobado`.
Comprueba tanto el promedio guardado como la decisión de la función.
¿Qué diferencia hay entre redondear antes de comparar y redondear solo
al mostrar el resultado?

## Comprobación en R

Coloca este bloque después de tu función. Si alguna condición falla,
revisa el caso correspondiente.

```r
original <- grupo
resultado <- evaluar_taller(grupo)
cambio <- evaluar_taller(grupo, nota_minima = 6, sesiones_minimas = 3)
una <- evaluar_taller(grupo[3, ])
limite <- evaluar_taller(data.frame(
  nombre = "Luz", practica = 1.0, proyecto = 6.0, sesiones = 4
))

stopifnot(
  identical(grupo, original),
  is.data.frame(resultado),
  identical(names(resultado), c(names(grupo), "promedio", "estado")),
  identical(resultado[names(grupo)], original),
  isTRUE(all.equal(resultado$promedio, c(4, 6.3, 3.98, 5.8, 3.3, 6.3))),
  identical(resultado$estado, c(
    "Aprobado", "Asistencia insuficiente", "Nota insuficiente",
    "Aprobado", "Ambas insuficientes", "Aprobado"
  )),
  identical(cambio$promedio, resultado$promedio),
  identical(cambio$nombre[cambio$estado == "Aprobado"], c("Bruno", "Felipe")),
  nrow(una) == 1,
  identical(una$estado, "Nota insuficiente"),
  sum(una$estado == "Aprobado") == 0,
  nrow(limite) == 1,
  is.numeric(limite$promedio), limite$promedio == 4,
  identical(limite$estado, "Aprobado")
)
```

<details>
<summary>Pistas</summary>

- Dentro de la función, accede a las columnas del parámetro `datos`.
- Construye dos vectores lógicos, uno por requisito. El operador `&`
  compara los valores de cada posición.
- Para extraer los nombres, puedes usar como índice un vector lógico
  construido a partir de la columna `estado`.

</details>

## Para reflexionar

¿Qué ocurriría con Camila si redondearas su promedio a un decimal antes
de compararlo? ¿Qué prueba te permitiría detectar ese cambio?

[Consultar la solución en pseudocódigo](../../soluciones/solucion-3/README.md)
