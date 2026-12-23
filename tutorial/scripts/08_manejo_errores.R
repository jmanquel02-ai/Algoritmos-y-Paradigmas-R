# Tutorial de programación en R
# Capítulo 9. Manejo de errores

# Constantes
NOTA_MINIMA <- 1.0
NOTA_MAXIMA <- 7.0
NOTA_APROBACION <- 4.0

# 1. Validación y manejo de errores

procesar_nota <- function(nota) {
  
  tryCatch({
    
    # Comprobar cantidad de elementos
    if (length(nota) != 1L) {
      stop("Se requiere una sola calificación.")
    }
    
    # Detectar valores ausentes
    if (is.na(nota)) {
      warning("Calificación pendiente.")
    }
    
    # Validar el tipo de dato
    if (!is.numeric(nota)) {
      stop("La calificación debe ser numérica.")
    }
    
    # Comprobar valores finitos
    if (!is.finite(nota)) {
      stop("La calificación debe ser finita.")
    }
    
    # Validar rango permitido
    if (nota < NOTA_MINIMA || nota > NOTA_MAXIMA) {
      stop("La calificación debe estar entre 1.0 y 7.0.")
    }
    
    # Determinar condición académica
    if (nota >= NOTA_APROBACION) {
      return("Aprobado")
    } else {
      return("Reprobado")
    }
    
  },
  
  # Capturar advertencias
  warning = function(w) {
    paste("ADVERTENCIA -", conditionMessage(w))
  },
  
  # Capturar errores
  error = function(e) {
    paste("ERROR -", conditionMessage(e))
  })
  
}


# 2. Datos de entrada

estudiantes <- list(
  Jonathan = 5.25,
  Ana = 3.50,
  Pedro = 8.00,
  María = "cinco",
  Sofía = NA,
  Diego = 4.00
)


# 3. Procesamiento de registros

cat("\nPROCESAMIENTO DE CALIFICACIONES\n\n")

resultados <- vapply(
  estudiantes,
  procesar_nota,
  character(1)
)

# Mostrar resultados
for (nombre in names(resultados)) {
  
  cat(
    nombre, "|",
    estudiantes[[nombre]], "|",
    resultados[[nombre]], "\n"
  )
  
}


# 4. Resumen de resultados

cantidad_errores <- sum(startsWith(resultados, "ERROR"))

cantidad_advertencias <- sum(
  startsWith(resultados, "ADVERTENCIA")
)

cantidad_validos <- sum(
  resultados %in% c("Aprobado", "Reprobado")
)

cat("\nRESUMEN DEL PROCESAMIENTO\n\n")

cat("Registros procesados:", length(estudiantes), "\n")
cat("Registros válidos:", cantidad_validos, "\n")
cat("Errores detectados:", cantidad_errores, "\n")
cat("Advertencias:", cantidad_advertencias, "\n")


# 5. Verificación de resultados

stopifnot(
  procesar_nota(1.0) == "Reprobado",
  procesar_nota(4.0) == "Aprobado",
  procesar_nota(7.0) == "Aprobado",
  startsWith(procesar_nota(8.0), "ERROR"),
  startsWith(procesar_nota("cinco"), "ERROR"),
  startsWith(procesar_nota(NA), "ADVERTENCIA"),
  cantidad_validos == 3,
  cantidad_errores == 2,
  cantidad_advertencias == 1
)

cat("\nTodas las comprobaciones fueron exitosas.\n")