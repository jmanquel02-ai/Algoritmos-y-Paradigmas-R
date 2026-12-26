# Ejercicio 2. ¿Por qué hubo espera si alcanzaban los cupos semanales?

**Dificultad básica a intermedia · R base · Datos ficticios**

## Enunciado

El laboratorio del [ejercicio 1](../ejercicio-1/README.md) ofrece un taller
cada día de lunes a viernes. Tiene seis computadores y admite hasta dos
personas por equipo. En una semana puede ofrecer 60 cupos.

Esta semana se registraron 60 llegadas. Aun así, el martes y el jueves
hubo personas en espera. ¿Cuántas asistencias se concretaron y cuántas
quedaron sin cupo?

| Día | Lunes | Martes | Miércoles | Jueves | Viernes |
|---|---:|---:|---:|---:|---:|
| Llegadas | 10 | 14 | 12 | 16 | 8 |

El objetivo es procesar los cinco días de dos formas. Primero recorrerás
un vector con un ciclo y luego usarás operaciones vectorizadas de R.

## Conocimientos previos

- [Capítulo 3](../../tutorial/README.md#3-fundamentos-del-lenguaje-r). Vectores, comparaciones y operaciones aritméticas.
- [Capítulo 4](../../tutorial/README.md#4-control-de-flujo). Ciclo `for`, condicionales y `ifelse()`.

## Entradas y restricciones

| Variable | Contenido |
|---|---|
| `llegadas` | Vector de cinco enteros entre 0 y 200, de lunes a viernes |
| `equipos` | Entero entre 0 y 100, constante durante la semana |

Supón que las entradas son válidas. Cada día comienza con todos los
equipos disponibles. Los puestos vacíos de un día se pierden y la lista
de espera se cierra al terminar la sesión. Una persona que asiste dos
días cuenta como dos asistencias.

## Tarea

1. Calcula la capacidad diaria a partir de `equipos`.
2. Recorre `llegadas` con un ciclo `for`. Usa acumuladores para obtener
   las asistencias efectivas, el total de llegadas sin cupo y la cantidad
   de días con al menos una persona en espera. En esta versión evita
   `sum()` y `mean()`.
3. Repite el cálculo con operaciones sobre el vector completo, sin
   escribir un ciclo explícito.
4. Guarda las tres salidas, en ese orden, en dos vectores llamados
   `resultado_ciclo` y `resultado_vector`. Comprueba que coincidan.

## Casos de prueba

Cada fila corresponde a una semana independiente. Las tres últimas
columnas son las salidas esperadas de ambas versiones.

| Llegadas de lunes a viernes | Equipos | Asistencias | Sin cupo | Días con espera |
|---|---:|---:|---:|---:|
| 10, 14, 12, 16, 8 | 6 | 54 | 6 | 2 |
| 12, 12, 12, 12, 12 | 6 | 60 | 0 | 0 |
| 0, 0, 0, 0, 0 | 6 | 0 | 0 | 0 |
| 3, 0, 2, 0, 1 | 0 | 0 | 6 | 3 |
| 5, 5, 5, 5, 5 | 2 | 20 | 5 | 5 |
| 1, 2, 3, 2, 1 | 1 | 8 | 1 | 1 |

En RStudio, comienza el primer caso con estas entradas.

```r
llegadas <- c(10, 14, 12, 16, 8)
equipos <- 6
```

Agrega estas comprobaciones después de implementar las dos versiones.

```r
esperado <- c(54, 6, 2)
stopifnot(
  length(resultado_ciclo) == 3,
  length(resultado_vector) == 3,
  all(resultado_ciclo == esperado),
  all(resultado_vector == resultado_ciclo),
  resultado_ciclo[1] + resultado_ciclo[2] == sum(llegadas)
)
print(resultado_ciclo)
```

Para probar otra fila, cambia `llegadas`, `equipos` y `esperado`. Ejecuta
el script completo para reiniciar los acumuladores.

<details>
<summary>Pistas</summary>

- Si llegaron exactamente tantas personas como puestos, ¿hubo espera?
- Un día con cuatro personas en espera aporta cuatro al total sin cupo,
  pero solo uno al contador de días.
- `ifelse()` permite decidir qué valor conservar en cada posición.
  Al sumar un vector lógico, cada `TRUE` aporta uno y cada `FALSE` aporta cero.

</details>

## Para reflexionar

Las dos primeras semanas de la tabla tienen las mismas 60 llegadas y
la misma capacidad. ¿Qué información se pierde al sumar las llegadas
antes de compararlas con los cupos?

[Consultar la solución en pseudocódigo](../../soluciones/solucion-2/README.md)
