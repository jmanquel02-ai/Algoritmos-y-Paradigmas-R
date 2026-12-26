# Ejercicio 1. ¿Alcanzan los computadores para el taller?

**Dificultad básica · R base · Datos ficticios**

## Enunciado

Al taller de programación llegaron 13 estudiantes. El laboratorio tiene
6 computadores disponibles y en cada uno pueden trabajar hasta 2 personas.
¿Podrán participar todos? Si llega una persona menos, ¿cambia la respuesta?

Escribe un programa en R que permita responder estas preguntas para
distintas cantidades de estudiantes y computadores. El objetivo es combinar
operaciones aritméticas con decisiones mediante `if` y `else`.

## Conocimientos previos

- Asignación de variables, división entera y resto de una división.
- Comparaciones y estructuras condicionales.

Puedes repasar los capítulos [3. Fundamentos del lenguaje R](../../tutorial/README.md#3-fundamentos-del-lenguaje-r)
y [4. Control de flujo](../../tutorial/README.md#4-control-de-flujo).

## Entradas y restricciones

| Variable | Significado | Valores admitidos |
|---|---|---|
| `estudiantes` | Personas que llegaron al taller | Entero de 0 a 200 |
| `equipos` | Computadores disponibles al comenzar | Entero de 0 a 100 |

Supón que las entradas son válidas. Cada estudiante ocupa un solo puesto.
Forma todas las parejas posibles antes de asignar un computador a una
persona sola. Las personas sin puesto quedan en espera.

## Tarea

1. Calcula cuántos estudiantes pueden participar y cuántos quedan en espera.
2. Determina la cantidad mínima de computadores que ocuparán los participantes.
3. Calcula cuántos computadores quedan completamente libres.
4. Muestra los tres resultados de la tabla siguiente. Usa al menos una
   condición y resuelve el problema sin recorrer a los estudiantes uno por uno.

Un computador con una persona ya está ocupado, aunque admita a otra.

## Casos de prueba

Las dos primeras columnas son las entradas y las tres últimas son las
salidas esperadas.

| Estudiantes | Equipos | Ocupados | Libres | En espera |
|---:|---:|---:|---:|---:|
| 13 | 6 | 6 | 0 | 1 |
| 12 | 6 | 6 | 0 | 0 |
| 9 | 6 | 5 | 1 | 0 |
| 1 | 1 | 1 | 0 | 0 |
| 0 | 6 | 0 | 6 | 0 |
| 5 | 0 | 0 | 0 | 5 |

En RStudio, crea un script y comienza con estas dos líneas.

```r
estudiantes <- 13
equipos <- 6
```

Guarda tus resultados en `ocupados`, `libres` y `en_espera`. Para comprobar
el primer caso, agrega estas instrucciones al final de tu programa.

```r
print(c(ocupados = ocupados, libres = libres, en_espera = en_espera))
stopifnot(ocupados == 6, libres == 0, en_espera == 1)
```

Si la comprobación se cumple, `stopifnot()` termina sin mostrar un error.
Repite el proceso con las demás filas, cambiando las dos entradas y los
tres valores esperados de la comprobación. Mantén el mismo algoritmo.

<details>
<summary>Pistas</summary>

- ¿Cuántos puestos hay si funcionan tres computadores?
- Antes de formar parejas, separa a quienes quedaron en espera.
- Prueba `9 %/% 2` y `9 %% 2` en la consola. ¿Qué indica cada resultado?
- La suma de equipos ocupados y libres debe coincidir con la cantidad inicial.

</details>

## Para reflexionar

Con 11 estudiantes y 6 computadores, ¿cómo puede quedar un puesto
disponible aunque todos los computadores estén ocupados?

[Consultar la solución de referencia en pseudocódigo](../../soluciones/solucion-1/README.md)
