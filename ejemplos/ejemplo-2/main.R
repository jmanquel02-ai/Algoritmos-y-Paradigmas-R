# Ejemplo 2. ¿El hogar que compra más veces genera más ventas?
# Desde la raíz del proyecto. Basta con R base.
archivo <- "ejemplos/ejemplo-2/compras.csv"
compras <- read.csv(archivo, colClasses = c("character", "character", "integer", "numeric"))
stopifnot(nrow(compras) > 0, !anyNA(compras), all(is.finite(compras$venta_usd)))

# 1. Una boleta puede tener varias líneas de productos.
resumir_hogar <- function(datos, id) {
  filas <- datos[datos$hogar == id, ]
  boletas <- unique(filas$boleta)
  data.frame(hogar = id,
             compras = length(boletas),
             ventas_usd = sum(filas$venta_usd))
}

# 2. Reutilizar la misma función para cada hogar.
resumen <- data.frame()
for (id in sort(unique(compras$hogar))) {
  resumen <- rbind(resumen, resumir_hogar(compras, id))
}

# 3. Identificar los valores máximos, incluidos posibles empates.
frecuentes <- resumen$hogar[resumen$compras == max(resumen$compras)]
mayores <- resumen$hogar[resumen$ventas_usd == max(resumen$ventas_usd)]

cat("Compras de supermercado | Semanas 1 a 6\n")
cat("Líneas de productos:", nrow(compras), "\n")
cat("Boletas distintas:", length(unique(compras$boleta)), "\n\n")
print(resumen, row.names = FALSE)
cat(sprintf("\nVentas totales: %.2f USD\n", sum(resumen$ventas_usd)))
cat("Más compras | Hogar:", frecuentes, "\n")
cat("Más ventas | Hogar:", mayores, "\n")

# 4. Contrastar el resumen con los registros originales.
stopifnot(
  sum(resumen$compras) == length(unique(compras$boleta)),
  isTRUE(all.equal(sum(resumen$ventas_usd), sum(compras$venta_usd))),
  resumir_hogar(compras, "3")$compras == 3,
  isTRUE(all.equal(resumir_hogar(compras, "3")$ventas_usd, 321.65))
)
cat("Todas las comprobaciones fueron exitosas.\n")
