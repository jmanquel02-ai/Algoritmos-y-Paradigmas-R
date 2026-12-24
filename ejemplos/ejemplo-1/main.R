# Ejemplo 1. Mínimas bajo cero en Maquehue, Temuco, durante 2024.
# Fuente: Dirección Meteorológica de Chile, estación 380013.
# Ejecutar desde la raíz del proyecto. Solo se utiliza R base.

archivo <- "ejemplos/ejemplo-1/maquehue_2024.csv"
datos <- read.csv(archivo, colClasses = c("Date", "numeric"))
minimas <- datos$minima_c

# Cada día del año bisiesto debe aparecer una vez, en orden.
calendario <- seq(as.Date("2024-01-01"), as.Date("2024-12-31"), by = "day")
stopifnot(nrow(datos) == length(calendario), all(datos$fecha == calendario), all(is.finite(minimas)))

# 1. Recorrer los datos y aumentar el contador solo bajo cero.
total_ciclo <- 0L
for (temperatura in minimas) {
  if (temperatura < 0) {
    total_ciclo <- total_ciclo + 1L
  }
}

# 2. Comparar todo el vector. TRUE aporta 1 y FALSE aporta 0.
bajo_cero <- minimas < 0
total_vector <- sum(bajo_cero)
porcentaje <- 100 * mean(bajo_cero)

# 3. Explorar el caso límite y localizar el día más frío.
fechas_cero <- datos$fecha[minimas == 0]
total_inclusivo <- sum(minimas <= 0)
posicion <- which.min(minimas)

cat("Maquehue, Temuco | 2024\n")
cat(sprintf("Días con registro: %d\n", length(minimas)))
cat(sprintf("Bajo cero con for e if: %d\n", total_ciclo))
cat(sprintf("Bajo cero con sum: %d\n", total_vector))
cat(sprintf("Porcentaje bajo cero: %.2f %%\n", porcentaje))
cat("Mínimas de 0 °C: ", paste(format(fechas_cero, "%d/%m"), collapse = ", "), "\n", sep = "")
cat(sprintf("Días con mínima de 0 °C o menos: %d\n", total_inclusivo))
cat(sprintf("Mínima del año: %.1f °C el %s\n",
            minimas[posicion], format(datos$fecha[posicion], "%d/%m/%Y")))

# 4. Comprobar la equivalencia y contrastar la mínima con el anuario.
stopifnot(
  total_ciclo == total_vector,
  total_inclusivo == total_vector + length(fechas_cero),
  minimas[posicion] == -5.2,
  datos$fecha[posicion] == as.Date("2024-07-29")
)
cat("Todas las comprobaciones fueron exitosas.\n")
