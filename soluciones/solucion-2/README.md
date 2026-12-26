# Solución 2. Asistencia semanal a los talleres

[Volver al enunciado y a los casos de prueba](../../ejercicios/ejercicio-2/README.md)

## Estrategia

Cada sesión tiene su propio límite. Con seis computadores hay doce
puestos diarios. El lunes sobran dos puestos, pero el martes vuelven
a estar disponibles solo doce. De las catorce personas que llegan el
martes, dos quedan en espera.

## Primera versión. Ciclo y acumuladores

El ciclo procesa un día en cada vuelta. Los acumuladores comienzan en
cero antes de recorrer la semana. El contador de días aumenta solo si
la cantidad de llegadas supera la capacidad.

```text
ALGORITMO AsistenciaConCiclo
    LEER llegadas, equipos
    capacidad ← 2 * equipos
    asistencias ← 0
    sin_cupo ← 0
    dias_con_espera ← 0

    PARA CADA cantidad EN llegadas HACER
        SI cantidad > capacidad ENTONCES
            asistencias ← asistencias + capacidad
            sin_cupo ← sin_cupo + (cantidad - capacidad)
            dias_con_espera ← dias_con_espera + 1
        SINO
            asistencias ← asistencias + cantidad
        FIN SI
    FIN PARA

    resultado_ciclo ← [asistencias, sin_cupo, dias_con_espera]
    ESCRIBIR resultado_ciclo
FIN ALGORITMO
```

## Segunda versión. Operaciones vectorizadas

La comparación produce un valor lógico por día. En este pseudocódigo,
`ELEGIR` representa una selección por posición, equivalente a `ifelse()`
en R. Si la condición es verdadera se toma el segundo argumento y, en
caso contrario, el tercero. Un valor escalar se aplica a las cinco
posiciones.

```text
ALGORITMO AsistenciaVectorizada
    LEER llegadas, equipos
    capacidad ← 2 * equipos
    hay_espera ← llegadas > capacidad
    admitidos ← ELEGIR(hay_espera, capacidad, llegadas)
    pendientes ← llegadas - admitidos

    asistencias ← SUMA(admitidos)
    sin_cupo ← SUMA(pendientes)
    dias_con_espera ← CONTAR_VERDADEROS(hay_espera)
    resultado_vector ← [asistencias, sin_cupo, dias_con_espera]
    ESCRIBIR resultado_vector
FIN ALGORITMO
```

## Seguimiento de la primera semana

| Día | Llegadas | Asistencias | Sin cupo | ¿Hubo espera? |
|---|---:|---:|---:|---|
| Lunes | 10 | 10 | 0 | No |
| Martes | 14 | 12 | 2 | Sí |
| Miércoles | 12 | 12 | 0 | No |
| Jueves | 16 | 12 | 4 | Sí |
| Viernes | 8 | 8 | 0 | No |
| **Total** | **60** | **54** | **6** | **2 días** |

Las dos versiones devuelven `[54, 6, 2]`. El miércoles se ocupan todos
los puestos y nadie queda en espera. Usar una comparación de mayor o
igual contaría ese día por error.

## Comprobación y casos límite

- Las asistencias y las llegadas sin cupo deben sumar el total de llegadas.
- Si hay cero computadores, solo cuentan como días con espera aquellos
  en los que llegó al menos una persona.
- Si no llega nadie en toda la semana, los tres resultados son cero.

El ciclo conserva tres acumuladores. La versión vectorizada crea vectores
intermedios que permiten inspeccionar qué ocurrió en cada día. Ambas
versiones procesan las mismas cinco sesiones.

## Respuesta a la pregunta de reflexión

El total semanal oculta cómo se distribuyeron las llegadas. En la primera
semana quedaron dos puestos vacíos el lunes y cuatro el viernes. Esos
seis puestos no se podían aprovechar el martes ni el jueves. En la segunda
semana llegaron exactamente doce personas cada día y se aprovecharon
los 60 cupos.
