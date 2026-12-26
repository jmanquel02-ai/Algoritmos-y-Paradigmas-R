# Ejemplo 4. Ordenar vuelos por demora de llegada, de mayor a menor.
# Ejecutar desde la raíz del proyecto. Datos de BTS vía data.table.
library(ggplot2)
carpeta <- "ejemplos/ejemplo-4"
vuelos <- read.csv(file.path(carpeta, "vuelos.csv"), stringsAsFactors = FALSE)
demoras <- vuelos$demora_min
stopifnot(nrow(vuelos) == 739L, all(is.finite(demoras)),
          all(diff(vuelos$fila) > 0), !anyNA(vuelos))

# 1. Inserción. Mover posiciones en vez de separar la demora de su vuelo.
por_insercion <- function(x) {
  indices <- seq_along(x)
  if (length(x) < 2L) return(indices)
  for (i in 2:length(x)) {
    actual <- indices[i]
    j <- i - 1L
    while (j > 0L && x[indices[j]] < x[actual]) {
      indices[j + 1L] <- indices[j]
      j <- j - 1L
    }
    indices[j + 1L] <- actual
  }
  indices
}

# 2. Quicksort. Elegir el elemento central y conservar juntos los empates.
por_quick <- function(x, indices = seq_along(x)) {
  if (length(indices) < 2L) return(indices)
  valores <- x[indices]
  pivote <- valores[ceiling(length(valores) / 2)]
  mayores <- indices[valores > pivote]
  iguales <- indices[valores == pivote]
  menores <- indices[valores < pivote]
  c(por_quick(x, mayores), iguales, por_quick(x, menores))
}

# 3. Usar la función de R como referencia para verificar ambos algoritmos.
por_r <- function(x) order(x, decreasing = TRUE, method = "radix")
verificar <- function(x) {
  esperado <- por_r(x)
  stopifnot(identical(por_insercion(x), esperado),
            identical(por_quick(x), esperado))
}
verificar(integer(0))
verificar(7L)
verificar(c(15, -2, 30, 15))

ordenados <- vuelos[por_quick(demoras), ]
primeros <- head(ordenados, 7)
stopifnot(identical(primeros$fila, c(332L, 227L, 543L, 584L, 219L, 387L, 516L)),
          all(diff(ordenados$demora_min) <= 0))

# 4. Medir por lotes para que la resolución del reloj afecte menos.
# Cada lote dura al menos 50 ms. Se informa la mediana de tres lotes.
medir_ms <- function(metodo, x) {
  metodo(x)  # Calentamiento fuera de la medición.
  repeticiones <- 1L
  tiempos <- numeric(3)
  for (k in seq_along(tiempos)) {
    repeat {
      inicio <- proc.time()[["elapsed"]]
      for (i in seq_len(repeticiones)) metodo(x)
      segundos <- proc.time()[["elapsed"]] - inicio
      if (segundos >= 0.05) break
      repeticiones <- repeticiones * 2L
    }
    tiempos[k] <- 1000 * segundos / repeticiones
  }
  median(tiempos)
}

comparar <- function(n) {
  x <- demoras[seq_len(n)]
  verificar(x)
  data.frame(vuelos = n, insercion = medir_ms(por_insercion, x),
             quicksort = medir_ms(por_quick, x), order_R = medir_ms(por_r, x))
}
tiempos <- do.call(rbind, lapply(c(100, 300, nrow(vuelos)), comparar))
stopifnot(all(is.finite(as.matrix(tiempos))), all(tiempos > 0))

cat("Vuelos del 01/01/2014 | Registros:", nrow(vuelos), "\n")
cat("Mayores demoras de llegada en minutos\n")
print(primeros, row.names = FALSE)
cat("\nTiempo por ordenamiento en milisegundos\n")
print(round(tiempos, 4), row.names = FALSE)
cat("\nLos tres métodos coinciden, incluso en los empates.\n")

# 5. Mostrar el orden obtenido y destacar el empate real.
rutas <- paste(primeros$origen, "-", primeros$destino)
primeros$ruta <- factor(rutas, levels = rev(rutas))
grafico <- ggplot(primeros, aes(x = demora_min, y = ruta)) +
  geom_col(aes(fill = demora_min == 218), width = 0.64) +
  geom_text(aes(label = demora_min), hjust = -0.24, fontface = "bold",
            colour = "#17384A", size = 4.2) +
  scale_fill_manual(values = c("FALSE" = "#206987", "TRUE" = "#B95724"),
                    guide = "none") +
  scale_x_continuous(limits = c(0, 340), breaks = seq(0, 300, 60),
                     expand = c(0, 0)) +
  labs(title = "Los siete mayores retrasos",
       subtitle = "01/01/2014  |  Empate en 218 minutos",
       x = "Retraso en la llegada (minutos)", y = NULL,
       caption = "Fuente de los datos: BTS, flights14 de data.table") +
  theme_minimal(base_size = 12) +
  theme(panel.grid.minor = element_blank(), panel.grid.major.y = element_blank(),
        axis.text.y = element_text(face = "bold", colour = "#17384A"),
        plot.title = element_text(face = "bold", colour = "#17384A", size = 17),
        plot.subtitle = element_text(colour = "#385362", margin = margin(b = 10)),
        plot.caption = element_text(colour = "#526978", margin = margin(t = 8)),
        plot.margin = margin(12, 15, 12, 12))
if (interactive()) print(grafico)
salida <- file.path(carpeta, "retrasos.png")
ggsave(salida, plot = grafico, width = 9, height = 5, dpi = 180, bg = "white")
stopifnot(file.exists(salida), file.size(salida) > 0)
cat("Gráfico guardado en", salida, "\n")
cat("Todas las comprobaciones fueron exitosas.\n")
