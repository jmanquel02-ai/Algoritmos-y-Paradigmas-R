# Ejercicio 4. ¿Quién tiene prioridad para inscribirse?

**Dificultad intermedia a avanzada · R base · Datos ficticios**

## Enunciado

Se abrió un nuevo taller de programación con dos cupos y llegaron seis
solicitudes. Zoe y Ana tienen los mismos antecedentes. Zoe se inscribió
primero, pero Ana aparece antes en una lista alfabética. ¿A quién le
corresponde el último cupo?

En el [ejercicio 3](../ejercicio-3/README.md) escribiste una función que
recibe un `data.frame` y devuelve otra tabla sin alterar la original.
Aquí aplicarás la misma idea al comparar solicitudes entre sí. Al cambiar
el orden, cada nombre debe seguir unido a sus esperas y talleres.

## Conocimientos previos

- [Control de flujo](../../tutorial/README.md#4-control-de-flujo). Ciclos `for` y `while`, condiciones y operadores lógicos.
- [Modularización](../../tutorial/README.md#5-modularización). Funciones con parámetros y valores de retorno.
- [Estructuras de datos](../../tutorial/README.md#6-estructuras-de-datos). Vectores de índices y selección de filas.
- [Ejemplo 4](../../ejemplos/ejemplo-4/README.md). Ordenamiento por inserción y conservación de empates.

## Reglas de prioridad

Aplica estos criterios en orden. Pasa al siguiente solo cuando haya empate.

1. Tiene prioridad quien quedó **más veces en lista de espera** en convocatorias anteriores.
2. Si hay empate, tiene prioridad quien completó **menos talleres**.
3. Si ambos valores coinciden, conserva el **orden de inscripción**.

La tabla ya viene en orden de inscripción. Conservar el orden relativo
de las filas empatadas se conoce como **estabilidad** del ordenamiento.

## Datos de entrada

Copia esta tabla en RStudio. Cada fila representa una solicitud.

```r
solicitudes <- data.frame(
  nombre = c("Lara", "Zoe", "Ana", "Hugo", "Omar", "Inés"),
  esperas = c(1, 2, 2, 2, 0, 1),
  talleres = c(2, 1, 1, 0, 0, 0)
)
```

Supón que los datos están completos. La tabla admite desde 0 hasta 200
filas. Los nombres son únicos y los dos conteos son enteros no negativos.
El nombre identifica a la persona y queda fuera de los criterios de prioridad.

## Tarea

1. Escribe una función `va_antes(datos, a, b)` que reciba dos índices de
   fila y devuelva `TRUE` solo si la fila `a` tiene prioridad estricta
   sobre la fila `b` según los dos primeros criterios. Si empatan,
   devuelve `FALSE`.
2. Implementa `priorizar(datos)` mediante **ordenamiento por inserción**.
   Ordena un vector de índices y úsalo al final para seleccionar las
   filas completas. Emplea la función anterior para decidir cada desplazamiento.
3. Devuelve un `data.frame` con las mismas columnas y todas las filas
   ordenadas. La tabla original debe quedar intacta. Si hay cero o una
   solicitud, devuelve la tabla recibida sin cambios.
4. Fuera de la función, muestra la lista completa y los nombres de las
   dos primeras personas del caso principal. Explica cómo se resolvió
   el empate por el último cupo.

Usa R base. Reserva `order()`, `sort()`, `rank()` y otras funciones de
ordenamiento para comprobar el resultado después de implementar tu algoritmo.

## Casos de prueba

Los índices de la segunda columna indican qué filas tomar de
`solicitudes` y en qué orden llegaron para ese caso.

| Caso | Filas de entrada | Nombres en el orden esperado |
|---|---|---|
| Grupo completo | 1, 2, 3, 4, 5, 6 | Hugo, Zoe, Ana, Inés, Lara, Omar |
| Empate en orden inverso | 3, 2 | Ana, Zoe |
| Desempate por talleres | 1, 6 | Inés, Lara |
| Prioridad por esperas | 5, 1 | Lara, Omar |
| Una solicitud | 4 | Hugo |
| Sin solicitudes | Ninguna | Tabla vacía con las tres columnas originales |

## Comprobación en R

Agrega este bloque después de definir tus funciones. La última parte
compara todas las columnas con una referencia de R. El signo negativo
invierte el orden de las esperas y el índice original resuelve los empates.

En `solicitudes[4, , drop = FALSE]`, el 4 elige una fila y el espacio
vacío conserva todas las columnas. `drop = FALSE` mantiene el resultado
como `data.frame`, incluso si seleccionas una sola columna.

```r
original <- solicitudes
lista <- priorizar(solicitudes)
una <- solicitudes[4, , drop = FALSE]
vacia <- solicitudes[0, , drop = FALSE]

stopifnot(
  identical(solicitudes, original),
  identical(lista$nombre, c("Hugo", "Zoe", "Ana", "Inés", "Lara", "Omar")),
  identical(priorizar(solicitudes[c(3, 2), ])$nombre, c("Ana", "Zoe")),
  identical(priorizar(solicitudes[c(1, 6), ])$nombre, c("Inés", "Lara")),
  identical(priorizar(solicitudes[c(5, 1), ])$nombre, c("Lara", "Omar")),
  identical(priorizar(una), una),
  identical(priorizar(vacia), vacia),
  identical(va_antes(solicitudes, 2, 3), FALSE),
  identical(va_antes(solicitudes, 3, 2), FALSE)
)

referencia <- order(-original$esperas, original$talleres, seq_len(nrow(original)))
stopifnot(identical(lista, original[referencia, , drop = FALSE]))
```

<details>
<summary>Pistas</summary>

- `seq_len(nrow(datos))` genera los índices de las filas incluso si la tabla está vacía.
- Resuelve los casos de cero y una fila antes de usar una secuencia como `2:n`.
- Guarda el índice que quieres insertar antes de desplazar los anteriores.
- En un `while`, usa `&&` para comprobar primero que la posición sea válida
  y después consultar la fila.

</details>

## Para reflexionar

Si al comparar dos solicitudes empatadas desplazaras a la que llegó
primero, ¿cambiaría quién obtiene el segundo cupo? ¿Qué caso de prueba
te ayudaría a detectar ese error?

[Consultar la solución en pseudocódigo](../../soluciones/solucion-4/README.md)
