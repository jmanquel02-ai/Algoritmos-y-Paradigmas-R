# Ejercicio 5. ¿Por qué queda un cupo libre si hay personas en espera?

**Dificultad avanzada · R base · Datos ficticios**

## Enunciado

Seis personas quieren participar en tres talleres simultáneos de R, SQL
y Git. Hay cinco cupos entre los tres talleres. Cada persona indica dos
preferencias y puede asistir a un solo taller.

Al cerrar las inscripciones, dos personas quedan en espera y todavía
hay un cupo en Git. ¿Se cometió un error? Escribe un programa que
permita reconstruir cada decisión y comprobar el reparto.

## Conocimientos previos

- [Ejercicio 1](../ejercicio-1/README.md). Control de cupos disponibles.
- [Ejercicio 2](../ejercicio-2/README.md). Ciclos, acumuladores y vectores lógicos.
- [Ejercicio 3](../ejercicio-3/README.md). Funciones y tablas de participantes.
- [Ejercicio 4](../ejercicio-4/README.md). Ordenamiento estable por prioridad.
- [Capítulo 6](../../tutorial/README.md#6-estructuras-de-datos) y [capítulo 9](../../tutorial/README.md#9-manejo-de-errores) del tutorial. Listas y manejo de errores.

## Datos de entrada

Las filas de `solicitudes` están en orden de inscripción. El vector
`cupos` identifica cada taller por su nombre. Su posición puede cambiar.

```r
solicitudes <- data.frame(
  nombre   = c("Lara", "Zoe", "Ana", "Hugo", "Omar", "Inés"),
  esperas  = c(1, 2, 2, 2, 0, 1),
  talleres = c(2, 1, 1, 0, 0, 0),
  primera  = c("Git", "R", "SQL", "R", "R", "Git"),
  segunda  = c("SQL", "SQL", "R", "Git", "SQL", "R")
)
cupos <- c(R = 1, SQL = 1, Git = 3)
```

Supón que la tabla tiene entre 0 y 200 filas, nombres únicos, conteos
enteros no negativos y columnas de preferencias de tipo texto. El vector
de cupos tiene los tres nombres indicados, una vez cada uno. Las entradas
no contienen valores faltantes.

## Reglas de asignación

1. Reutiliza `priorizar(datos)` del ejercicio 4. Primero va quien acumula
   más esperas anteriores. Si hay empate, va quien completó menos talleres.
   Si ambos valores coinciden, conserva el orden de inscripción.
2. Atiende a una persona por vez. Si queda lugar en su primera opción,
   asígnala allí. Si está llena, prueba de inmediato su segunda opción.
3. Descuenta un cupo solo del taller asignado. Si las dos opciones están
   llenas, agrega a la persona a la lista de espera.
4. Respeta las decisiones tomadas. Nadie cambia de taller ni ocupa
   un lugar en una opción que no solicitó.

Esta estrategia es **voraz** porque en cada turno elige la mejor opción
disponible para esa persona y mantiene la decisión. Por ejemplo, si R
está lleno al llegar el turno de Zoe, se considera su segunda opción
antes de atender a Ana.

## Tarea

Implementa `asignar_talleres(datos, cupos)` en R base. Separa la validación,
el ordenamiento y la asignación en funciones. Conserva las entradas originales.

Antes de repartir los cupos, usa `stop()` para rechazar cualquiera de
estas situaciones con un mensaje que explique la causa.

- Un cupo negativo, fraccionario o no finito.
- Una preferencia que no figura entre los nombres de `cupos`.
- Dos preferencias iguales para la misma persona.

Devuelve una lista de R con estos tres elementos.

| Elemento | Resultado esperado |
|---|---|
| `detalle` | Tabla ordenada por prioridad con las cinco columnas originales y una columna de texto `asignado`. Usa `NA_character_` para quien quede en espera. |
| `disponibles` | Vector con los cupos restantes, en el mismo orden y con los mismos nombres que la entrada. |
| `espera` | Vector de nombres en orden de prioridad. Si todos reciben cupo, devuelve `character(0)`. |

Comprueba que nadie aparezca dos veces, que ningún taller exceda su
capacidad y que el número de asignaciones más el de personas en espera
coincida con el total de solicitudes. Explica el costo del algoritmo
incluyendo el ordenamiento.

## Casos de prueba

Cada caso parte de las entradas originales. Los cambios se aplican por separado.

### 1. Seis solicitudes y cinco cupos

| Orden | Nombre | Primera | Segunda | Asignado |
|---:|---|---|---|---|
| 1 | Hugo | R | Git | R |
| 2 | Zoe | R | SQL | SQL |
| 3 | Ana | SQL | R | NA |
| 4 | Inés | Git | R | Git |
| 5 | Lara | Git | SQL | Git |
| 6 | Omar | R | SQL | NA |

Quedan cuatro personas asignadas, Ana y Omar en espera y un cupo libre en Git.

### 2 a 6. Cambios de capacidad y de orden

| Caso | Cambio | Resultado esperado |
|---|---|---|
| 2 | `cupos <- c(R = 3, SQL = 1, Git = 2)` | Las seis personas reciben su primera opción. Se agotan los cupos. |
| 3 | `cupos <- c(R = 0, SQL = 0, Git = 0)` | Esperan Hugo, Zoe, Ana, Inés, Lara y Omar, en ese orden. |
| 4 | Intercambiar las filas de Ana y Zoe | Ana recibe SQL y Zoe queda en espera junto con Omar. |
| 5 | `solicitudes[0, , drop = FALSE]` | El detalle tiene cero filas, la espera está vacía y los cupos se conservan. |
| 6 | `cupos <- c(Git = 3, R = 1, SQL = 1)` | Se repite la asignación del caso 1. Los cupos restantes son Git = 1, R = 0 y SQL = 0. |

### 7. Entradas inválidas

Prueba por separado los cupos −1, 1,5 e `Inf`, dos preferencias iguales
y un taller inexistente en cada una de las dos columnas de preferencias.
Cada llamada debe detenerse con un mensaje que explique la causa.

Para probar la segunda columna, cambia solo la segunda opción de Hugo
por `"Otro"`. Aunque Hugo consiga un cupo en R, el programa debe detectar
la opción inválida antes de iniciar el reparto.

## Comprobación en R

Ejecuta los datos originales y define tus funciones antes de probar este
bloque. Las tres variables que empiezan con `msg_` reproducen los mensajes
del pseudocódigo. Si usaste otra redacción en `stop()`, ajusta sus valores
para que coincidan con tus mensajes y distingan las tres causas.

- `drop = FALSE` conserva la tabla al seleccionar filas. El índice 0
  permite probar el reparto sin solicitudes.
- `NA_character_` representa un dato de texto faltante. Usa `is.na()`
  para reconocer a quienes quedaron en espera.
- `try(..., silent = TRUE)` captura el error sin interrumpir la prueba.
  `conditionMessage()` permite comparar su mensaje con el esperado.

```r
original <- solicitudes
inicial <- cupos
a <- asignar_talleres(solicitudes, cupos)
b <- asignar_talleres(solicitudes, c(R = 3, SQL = 1, Git = 2))
cero <- asignar_talleres(solicitudes, cupos * 0)
cambio <- asignar_talleres(solicitudes[c(1, 3, 2, 4, 5, 6), ], cupos)
vacio <- asignar_talleres(solicitudes[0, , drop = FALSE], cupos)
otro <- asignar_talleres(solicitudes, cupos[c("Git", "R", "SQL")])

orden <- c("Hugo", "Zoe", "Ana", "Inés", "Lara", "Omar")
stopifnot(
  identical(solicitudes, original), identical(cupos, inicial),
  identical(a$detalle$nombre, orden),
  identical(a$detalle$asignado, c("R", "SQL", NA, "Git", "Git", NA)),
  identical(a$espera, c("Ana", "Omar")),
  isTRUE(all.equal(a$disponibles, c(R = 0, SQL = 0, Git = 1))),
  identical(b$detalle$asignado, b$detalle$primera),
  identical(b$espera, character(0)), all(b$disponibles == 0),
  identical(cero$espera, orden), all(is.na(cero$detalle$asignado)),
  identical(cambio$espera, c("Zoe", "Omar")),
  identical(cambio$detalle$asignado[cambio$detalle$nombre == "Ana"], "SQL"),
  nrow(vacio$detalle) == 0, identical(vacio$espera, character(0)),
  isTRUE(all.equal(vacio$disponibles, inicial)),
  identical(otro$detalle$asignado, a$detalle$asignado),
  isTRUE(all.equal(otro$disponibles, c(Git = 1, R = 0, SQL = 0)))
)

msg_cupos <- "Los cupos deben ser enteros finitos no negativos"
msg_taller <- "La solicitud contiene un taller desconocido"
msg_repetida <- "Las dos preferencias deben ser distintas"

falla_por <- function(datos, plazas, esperado) {
  intento <- try(asignar_talleres(datos, plazas), silent = TRUE)
  if (!inherits(intento, "try-error")) return(FALSE)
  error <- attr(intento, "condition")
  identical(conditionMessage(error), esperado)
}

primera_invalida <- solicitudes
primera_invalida$primera[1] <- "Otro"  # Lara
segunda_invalida <- solicitudes
segunda_invalida$segunda[4] <- "Otro"  # Hugo
repetida <- solicitudes
repetida$segunda[1] <- repetida$primera[1]

stopifnot(
  length(unique(c(msg_cupos, msg_taller, msg_repetida))) == 3,
  falla_por(solicitudes, c(R = -1, SQL = 1, Git = 3), msg_cupos),
  falla_por(solicitudes, c(R = 1.5, SQL = 1, Git = 3), msg_cupos),
  falla_por(solicitudes, c(R = Inf, SQL = 1, Git = 3), msg_cupos),
  falla_por(primera_invalida, cupos, msg_taller),
  falla_por(segunda_invalida, cupos, msg_taller),
  falla_por(repetida, cupos, msg_repetida)
)
```

<details>
<summary>Pistas</summary>

- Si `opcion` contiene el texto `"SQL"`, puedes consultar el saldo con
  `disponibles[[opcion]]`.
- Inicializa la columna de resultados con `rep(NA_character_, nrow(detalle))`.
  Esto también funciona cuando no hay solicitudes.
- Para recorrer las filas usa `seq_len(nrow(detalle))`. Al final,
  `is.na()` permite identificar a quienes quedaron sin asignación.

</details>

## Para reflexionar

¿Se podrían ocupar los cinco cupos si Hugo aceptara Git en vez de R?
Explica qué regla habría que cambiar y a quién beneficiaría ese cambio.

[Consultar la solución en pseudocódigo](../../soluciones/solucion-5/README.md)
