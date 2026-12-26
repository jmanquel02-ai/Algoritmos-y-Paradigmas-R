# Ejemplo 5. Demanda eléctrica en Victoria, Australia.
# Ejecutar desde la raíz del proyecto. Fuente: vic_elec de tsibbledata.
library(ggplot2)
carpeta <- "ejemplos/ejemplo-5"
datos <- read.csv(file.path(carpeta, "victoria.csv"),
                  colClasses = c("Date", "numeric", "logical", "integer", "numeric"))
calendario <- seq(as.Date("2012-01-01"), as.Date("2014-12-31"), by = "day")
stopifnot(nrow(datos) == length(calendario), all(datos$fecha == calendario), !anyNA(datos),
          all(is.finite(datos$maxima_c)), all(is.finite(datos$demanda_media)),
          all(datos$demanda_media > 0), sum(datos$registros) == 52608,
          all(datos$registros %in% c(46, 48, 50)))

# 1. Separar por fecha. El lunes es 1 y el domingo es 7.
dia <- as.integer(format(datos$fecha, "%u"))
datos$laborable <- dia <= 5 & !datos$feriado
ajuste <- datos[datos$fecha < as.Date("2014-01-01"), ]
prueba <- datos[datos$fecha >= as.Date("2014-01-01"), ]

# El valor 100 representa la demanda media de los días de 2012 y 2013.
base <- mean(ajuste$demanda_media)
ajuste$indice <- 100 * ajuste$demanda_media / base
prueba$indice <- 100 * prueba$demanda_media / base
stopifnot(nrow(ajuste) == 731, nrow(prueba) == 365,
          max(ajuste$fecha) < min(prueba$fecha),
          isTRUE(all.equal(mean(ajuste$indice), 100)))

# 2. Comparar tres modelos. Todos distinguen los días laborables.
solo_dia <- lm(indice ~ laborable, data = ajuste)
recta <- lm(indice ~ maxima_c + laborable, data = ajuste)
curva <- lm(indice ~ maxima_c + I(maxima_c^2) + laborable, data = ajuste)

# 3. Estimar con la temperatura observada y medir el error en 2014.
entradas <- prueba[c("maxima_c", "laborable")]
mae <- function(real, estimado) mean(abs(real - estimado))
errores <- c(
  Calendario = mae(prueba$indice, predict(solo_dia, entradas)),
  Lineal = mae(prueba$indice, predict(recta, entradas)),
  Cuadratico = mae(prueba$indice, predict(curva, entradas))
)
reduccion <- 100 * (1 - errores["Cuadratico"] / errores["Lineal"])
fuera <- prueba$maxima_c < min(ajuste$maxima_c) |
         prueba$maxima_c > max(ajuste$maxima_c)

# 4. Probar tres escenarios hipotéticos de un día laborable.
escenarios <- data.frame(maxima_c = c(12, 23, 35), laborable = TRUE)
escenarios$estimacion <- predict(curva, escenarios)
stopifnot(isTRUE(all.equal(mae(c(2, 5), c(3, 3)), 1.5)),
          all(is.finite(errores)), sum(fuera) == 6,
          all(round(errores, 2) == c(7.17, 7.22, 3.90)),
          all(round(escenarios$estimacion, 2) == c(116.18, 99.09, 118.79)))

cat("Victoria, Australia | Demanda eléctrica\n")
cat("Ajuste 2012-2013:", nrow(ajuste), "días | Prueba 2014:", nrow(prueba), "días\n")
cat("Días de prueba fuera del rango de temperatura del ajuste:", sum(fuera), "\n")
cat("\nError absoluto medio en puntos del índice\n")
print(round(errores, 2))
cat(sprintf("Reducción del error frente a la recta: %.2f %%\n", reduccion))
cat("\nEstimaciones para un día laborable (base = 100)\n")
print(round(escenarios[c("maxima_c", "estimacion")], 2), row.names = FALSE)

# 5. Trazar cada curva en el intervalo de temperaturas de su grupo de ajuste.
crear_linea <- function(tipo) {
  temperaturas <- ajuste$maxima_c[ajuste$laborable == tipo]
  data.frame(maxima_c = seq(min(temperaturas), max(temperaturas), length.out = 150),
             laborable = tipo)
}
lineas <- rbind(crear_linea(TRUE), crear_linea(FALSE))
lineas$indice <- predict(curva, lineas)
grafico <- ggplot(prueba, aes(maxima_c, indice, colour = laborable)) +
  geom_hline(yintercept = 100, colour = "#82939F", linetype = "dashed") +
  geom_point(alpha = 0.50, size = 1.9) +
  geom_line(data = lineas, linewidth = 1.15) +
  scale_colour_manual(values = c("TRUE" = "#146284", "FALSE" = "#BA521F"),
                      breaks = c(TRUE, FALSE),
                      labels = c("Laborable", "Fin de semana o feriado")) +
  scale_x_continuous(breaks = seq(10, 45, 5)) +
  labs(title = "Demanda eléctrica en Victoria",
       subtitle = "Puntos de 2014 y curvas ajustadas con 2012 y 2013",
       x = "Temperatura máxima en Melbourne (°C)", y = "Índice de demanda",
       colour = NULL, caption = "100 = media de 2012 y 2013  |  Datos: AEMO, vic_elec") +
  theme_minimal(base_size = 12) +
  theme(legend.position = "top", legend.justification = "left",
        legend.margin = margin(2, 0, 3, 0), panel.grid.minor = element_blank(),
        plot.title = element_text(face = "bold", colour = "#17384A", size = 16),
        plot.subtitle = element_text(colour = "#385362", size = 11),
        plot.caption = element_text(colour = "#526978", margin = margin(t = 8)),
        plot.margin = margin(12, 15, 12, 12))
if (interactive()) print(grafico)
salida <- file.path(carpeta, "demanda.png")
ggsave(salida, plot = grafico, width = 9, height = 5.4, dpi = 180, bg = "white")
stopifnot(file.exists(salida), file.size(salida) > 0)
cat("\nGráfico guardado en", salida, "\n")
cat("Todas las comprobaciones fueron exitosas.\n")
