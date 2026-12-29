# Solución 3. Evaluación de participantes del taller

[Volver al enunciado y a los casos de prueba](../../ejercicios/ejercicio-3/README.md)

## Estrategia

La función recibe la tabla y los dos mínimos. Cada fila conserva sus
datos de entrada y recibe un promedio y un estado. Para distinguir
las cuatro situaciones, evaluamos por separado la nota y la asistencia.

El conteo y la presentación se hacen fuera de la función. Así se puede
volver a evaluar al grupo con otros requisitos sin cambiar el cálculo.

## Pseudocódigo de la función

En el pseudocódigo, `salida[i].promedio` representa el promedio de la
fila actual. Los valores predeterminados se usan cuando se omiten los
dos últimos argumentos o alguno de ellos.

```text
FUNCIÓN evaluar_taller(datos, nota_minima = 4.0, sesiones_minimas = 4)
    salida ← COPIAR(datos)
    AGREGAR_COLUMNA(salida, "promedio", NUMÉRICA)
    AGREGAR_COLUMNA(salida, "estado", TEXTO)

    PARA i DESDE 1 HASTA NÚMERO_DE_FILAS(datos) HACER
        nota ← 0.40 * datos[i].practica + 0.60 * datos[i].proyecto
        promedio ← REDONDEAR(nota, 2)
        cumple_nota ← promedio >= nota_minima
        cumple_asistencia ← datos[i].sesiones >= sesiones_minimas

        SI cumple_nota Y cumple_asistencia ENTONCES
            estado ← "Aprobado"
        SINO SI cumple_nota ENTONCES
            estado ← "Asistencia insuficiente"
        SINO SI cumple_asistencia ENTONCES
            estado ← "Nota insuficiente"
        SINO
            estado ← "Ambas insuficientes"
        FIN SI

        salida[i].promedio ← promedio
        salida[i].estado ← estado
    FIN PARA

    DEVOLVER salida
FIN FUNCIÓN
```

## Pseudocódigo del programa principal

```text
ALGORITMO ResumirTaller
    LEER grupo
    resultado ← evaluar_taller(grupo)
    aprobados ← VECTOR_DE_TEXTO_VACÍO

    PARA CADA fila EN resultado HACER
        SI fila.estado = "Aprobado" ENTONCES
            AGREGAR_AL_FINAL(aprobados, fila.nombre)
        FIN SI
    FIN PARA

    ESCRIBIR resultado
    ESCRIBIR LONGITUD(aprobados)
    ESCRIBIR aprobados
FIN ALGORITMO
```

## Seguimiento del primer caso

Para Ana, la práctica aporta 3,4 × 0,40 = 1,36 y el proyecto aporta
4,4 × 0,60 = 2,64. Su promedio es 4,00 y asistió a cuatro sesiones.
Alcanza exactamente ambos mínimos, por lo que aprueba.

| Participante | Cumple la nota | Cumple la asistencia | Estado |
|---|---|---|---|
| Ana | Sí | Sí | Aprobado |
| Bruno | Sí | No | Asistencia insuficiente |
| Camila | No | Sí | Nota insuficiente |
| Diego | Sí | Sí | Aprobado |
| Elena | No | No | Ambas insuficientes |
| Felipe | Sí | Sí | Aprobado |

El programa principal conserva los nombres de Ana, Diego y Felipe.
Bruno y Felipe tienen promedio 6,30. Solo Felipe alcanza las cuatro
sesiones exigidas.

## Comprobación de los demás casos

- **Cambio de requisitos.** Al exigir 6,00 y tres sesiones, Bruno alcanza
  el mínimo de asistencia y se suma a Felipe. Ana y Diego dejan de
  cumplir el mínimo de nota. Quedan dos aprobados.
- **Una sola participante.** La función devuelve una fila para Camila.
  El programa conserva el vector vacío de aprobados y su longitud es cero.
- **Límite de aprobación.** Luz obtiene 1,0 × 0,40 + 6,0 × 0,60 = 4,00.
  Al representar decimales en binario, el cálculo en R puede dar
  `3.9999999999999996`. Si se compara ese valor con 4, la función rechaza
  a Luz aunque la consola muestre un 4. Al aplicar `round(nota, 2)` antes
  de comparar, alcanza los dos mínimos y recibe el estado `Aprobado`.

## Relación con R

Cada columna de un `data.frame` es un vector. También se puede implementar
la función calculando todos los promedios a la vez y combinando las dos
condiciones con `&` e `ifelse()`. Ambas estrategias deben mantener el
vínculo entre cada participante y sus resultados.

## Respuesta a la pregunta de reflexión

Camila obtiene 3,8 × 0,40 + 4,1 × 0,60 = 3,98. Si se redondea a un decimal,
el resultado es 4,0. Como asistió a las cinco sesiones, ese cambio le
otorgaría el certificado por error. El tercer caso de prueba lo detecta
al exigir el estado `Nota insuficiente` y cero aprobados.
