# Ejemplo 6. ¿Qué pozos presentan comportamientos similares?
# Fuente: Ritchie y Pepin (USGS, 2020), tabla 5. Ejecutar desde la raíz.
library(ggplot2)
carpeta <- "ejemplos/ejemplo-6"
datos <- read.csv(file.path(carpeta, "pozos.csv"), fileEncoding = "UTF-8",
                  check.names = FALSE)
meses <- as.Date(datos$mes)
niveles <- as.matrix(datos[-1])
stopifnot(nrow(niveles) == 71, ncol(niveles) == 15, all(is.finite(niveles)),
          all(diff(meses) > 0), all(apply(niveles, 2, sd) > 0),
          !anyDuplicated(colnames(niveles)))

# 1. Cada columna es un pozo. Cada fila es un mes con datos comunes.
# Las cargas de los cuatro primeros componentes describen cada pozo.
pca <- prcomp(niveles, center = TRUE, scale. = TRUE)
varianza <- 100 * pca$sdev^2 / sum(pca$sdev^2)
cargas <- pca$rotation[, 1:4]
distancias <- as.matrix(dist(cargas))

# 2. Calcular la silueta de cada pozo con las distancias entre cargas.
# a mide la separación dentro del grupo y b la del grupo vecino más cercano.
siluetas <- function(grupos, d) {
  sapply(seq_along(grupos), function(i) {
    mismo <- grupos == grupos[i]
    mismo[i] <- FALSE
    if (!any(mismo)) return(0)
    a <- mean(d[i, mismo])
    otros <- grupos != grupos[i]
    b <- min(tapply(d[i, otros], grupos[otros], mean))
    if (max(a, b) == 0) return(0)
    (b - a) / max(a, b)
  })
}

# 3. Cada fila contiene las distancias de un pozo a los 15 sitios.
# K-means compara estos perfiles. Las etiquetas publicadas no entran al ajuste.
agrupar <- function(k) {
  modelo <- kmeans(distancias, centers = k, nstart = 100, iter.max = 100,
                   algorithm = "Hartigan-Wong")
  stopifnot(modelo$ifault == 0)
  list(grupo = modelo$cluster, silueta = siluetas(modelo$cluster, distancias))
}
set.seed(2026)
cuatro <- agrupar(4)
cinco <- agrupar(5)

# 4. Los números de K-means son arbitrarios. Solo después de agrupar,
# usar un sitio de cada grupo para seguir la numeración de la figura 21.
referentes <- c("Isleta", "Westgate Heights Park", "West Bluff Nest 1", "Montessa Park")
etiquetas <- cuatro$grupo[referentes]
stopifnot(!anyNA(etiquetas), length(unique(etiquetas)) == 4)
grupo <- match(cuatro$grupo, etiquetas)
resultado <- data.frame(pozo = colnames(niveles), grupo = grupo,
                        silueta = cuatro$silueta)
resumen <- data.frame(grupo = 1:4, pozos = tabulate(grupo, nbins = 4),
                      silueta_media = as.numeric(tapply(resultado$silueta, grupo, mean)))

# Contrastar la partición con los 15 sitios publicados, en el orden del CSV.
publicado <- c(1, 4, 2, 2, 2, 4, 4, 3, 4, 4, 4, 3, 2, 1, 2)
solitarios <- names(cinco$grupo)[!duplicated(cinco$grupo) &
                                  !duplicated(cinco$grupo, fromLast = TRUE)]
stopifnot(all(grupo == publicado), round(sum(varianza[1:4]), 1) == 96.2,
          round(mean(cuatro$silueta), 4) == 0.4790,
          round(mean(cinco$silueta), 4) == 0.4798,
          setequal(solitarios, c("Isleta", "Hunters Ridge Nest 1")))

cat("Río Grande, Nuevo México | 15 pozos y 71 meses comunes\n")
cat(sprintf("Varianza explicada por los 4 componentes: %.2f %%\n", sum(varianza[1:4])))
cat(sprintf("Silueta media con 4 grupos: %.4f | Con 5 grupos: %.4f\n",
            mean(cuatro$silueta), mean(cinco$silueta)))
cat("Grupos de un solo pozo con k = 5:", paste(solitarios, collapse = " y "), "\n\n")
print(round(resumen, 4), row.names = FALSE)
cat("\nGrupo con menor silueta media:", resumen$grupo[which.min(resumen$silueta_media)], "\n")
cat("Las agrupaciones de los 15 pozos coinciden con la figura 21 del USGS.\n")

# 5. Comparar las trayectorias en una escala común.
# La línea gruesa es la media mensual de los pozos de cada grupo.
series <- data.frame(mes = rep(meses, ncol(niveles)),
                     pozo = rep(resultado$pozo, each = nrow(niveles)),
                     grupo = factor(rep(grupo, each = nrow(niveles))),
                     nivel = as.vector(scale(niveles)))
medias <- aggregate(nivel ~ mes + grupo, data = series, FUN = mean)
paneles <- sprintf("Grupo %d  |  %d pozos", resumen$grupo, resumen$pozos)
grafico <- ggplot(series, aes(mes, nivel, colour = grupo)) +
  geom_hline(yintercept = 0, linetype = "dashed", colour = "#94A3AC") +
  geom_line(aes(group = pozo), linewidth = 0.5, alpha = 0.32) +
  geom_line(data = medias, linewidth = 1) +
  facet_wrap(~ grupo, ncol = 2, labeller = as_labeller(setNames(paneles, 1:4))) +
  scale_colour_manual(values = c("#B65322", "#126D93", "#7351A3", "#08765D"),
                      guide = "none") +
  scale_x_date(date_breaks = "2 years", date_labels = "%Y") +
  labs(title = "Agua subterránea en Nuevo México",
       subtitle = "Líneas finas por pozo y media del grupo en trazo grueso",
       x = NULL, y = "Nivel estandarizado",
       caption = "Fuente: USGS, tabla 5  |  Feb. 2008 a jul. 2014") +
  theme_minimal(base_size = 11) +
  theme(panel.grid.minor = element_blank(),
        strip.text = element_text(face = "bold", colour = "#17384A"),
        plot.title = element_text(face = "bold", colour = "#17384A", size = 15),
        plot.subtitle = element_text(colour = "#385362", size = 10, margin = margin(b = 6)),
        plot.caption = element_text(colour = "#526978", margin = margin(t = 6)),
        plot.margin = margin(12, 14, 9, 10))
if (interactive()) print(grafico)
salida <- file.path(carpeta, "grupos.png")
ggsave(salida, plot = grafico, width = 9, height = 5.8, dpi = 180, bg = "white")
stopifnot(file.exists(salida), file.size(salida) > 0)
cat("Gráfico guardado en", salida, "\n")
cat("Todas las comprobaciones fueron exitosas.\n")
