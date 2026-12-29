# Cada boleta cuenta una vez, aunque incluya varias líneas de productos.
resumir_hogar <- function(datos, id) {
  filas <- datos[datos$hogar == id, ]
  boletas <- unique(filas$boleta)

  data.frame(
    hogar = id,
    compras = length(boletas),
    ventas_usd = sum(filas$venta_usd)
  )
}
