# Tutorial de programación en R
# Capítulo 10. Pruebas y depuración

# Comprobar disponibilidad del paquete
if (!requireNamespace("testthat", quietly = TRUE)) {
  stop("Instale testthat mediante install.packages('testthat')")
}

# Cargar biblioteca
library(testthat)

# Reutilizar funciones del capítulo 5
source("tutorial/scripts/funciones_notas.R", encoding = "UTF-8")

# Consultar versión
cat("Versión de testthat:\n")
print(packageVersion("testthat"))


# 1. Comprobaciones mediante stopifnot()

cat("\n1. COMPROBACIONES BÁSICAS\n\n")

notas <- c(5.0, 4.5, 6.0)
pesos <- c(30, 30, 40)

promedio <- calcular_promedio(notas, pesos)

stopifnot(
  is.numeric(promedio),
  isTRUE(all.equal(promedio, 5.25)),
  determinar_estado(promedio) == "Aprobado"
)

cat("Promedio obtenido:", promedio, "\n")
cat("Comprobaciones básicas superadas.\n")


# 2. Pruebas unitarias del promedio ponderado

cat("\n2. PRUEBAS DEL PROMEDIO PONDERADO\n\n")

test_that("El promedio ponderado se calcula correctamente", {
  
  expect_equal(
    calcular_promedio(c(5.0, 4.5, 6.0), c(30, 30, 40)),
    5.25
  )
  
  expect_equal(
    calcular_promedio(c(5.0, 4.5, 6.0), c(0.3, 0.3, 0.4)),
    5.25
  )
  
})


# 3. Pruebas de condiciones de aprobación

cat("\n3. PRUEBAS DE APROBACIÓN\n\n")

test_that("Se determina correctamente el estado académico", {
  
  expect_equal(determinar_estado(3.99), "Reprobado")
  
  expect_equal(determinar_estado(4.00), "Aprobado")
  
  expect_equal(determinar_estado(4.01), "Aprobado")
  
  expect_equal(
    determinar_estado(5.25, minimo = 5.5),
    "Reprobado"
  )
  
})


# 4. Pruebas de entradas incorrectas

cat("\n4. PRUEBAS DE ENTRADAS INCORRECTAS\n\n")

test_that("La función rechaza datos inválidos", {
  
  # Diferente cantidad de notas y ponderaciones
  expect_error(
    calcular_promedio(c(5, 4.5, 6), c(30, 70))
  )
  
  # Ponderaciones negativas
  expect_error(
    calcular_promedio(c(5, 6), c(-10, 110))
  )
  
  # Ponderaciones cuya suma es cero
  expect_error(
    calcular_promedio(c(5, 6), c(0, 0))
  )
  
  # Calificaciones ausentes
  expect_error(
    calcular_promedio(c(5, NA), c(50, 50))
  )
  
})


# 5. Resumen de resultados

cat("\nRESUMEN DE PRUEBAS\n\n")

cat("Comprobaciones básicas superadas: 3\n")
cat("Grupos de pruebas unitarias: 3\n")
cat("Comprobaciones con testthat: 10\n")

cat("\nEjecución finalizada correctamente.\n")


# 6. Herramientas de depuración
# Ejecuta cada instrucción por separado en la consola de RStudio.
# Copia solo el texto que sigue al signo # de cada instrucción.

# Activar el depurador para la siguiente llamada y provocar el error.
# debugonce(calcular_promedio)
# calcular_promedio(c(5, 4.5, 6), c(30, 70))

# En Browse[1]>, comparar las tres notas con los dos pesos.
# notas
# pesos
# length(notas)
# length(pesos)
# length(notas) == length(pesos)

# Continuar con la letra c para que se ejecute la validación.
# c

# Al volver al indicador > tras el error, consultar la pila de llamadas.
# traceback()

# Repetir con un peso por nota. El resultado esperado es 5.25.
# calcular_promedio(c(5, 4.5, 6), c(30, 30, 40))
