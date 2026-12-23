# Experimento: algoritmo elemento a elemento vs. vectorizado vs. función nativa en R
insertion_sort <- function(x) {          # estilo imperativo, O(n^2)
  for (i in seq_along(x)[-1]) {
    clave <- x[i]; j <- i - 1
    while (j >= 1 && x[j] > clave) { x[j + 1] <- x[j]; j <- j - 1 }
    x[j + 1] <- clave
  }
  x
}
quick_sort <- function(x) {              # partición vectorizada, O(n log n) promedio
  if (length(x) < 2) return(x)
  p <- x[sample.int(length(x), 1)]       # pivote al azar
  c(quick_sort(x[x < p]), x[x == p], quick_sort(x[x > p]))
}
set.seed(2026)
for (n in c(1000, 4000)) {
  x <- runif(n)
  t <- sapply(list(insercion = insertion_sort, quick_vectorizado = quick_sort, sort = sort),
              function(f) { stopifnot(identical(f(x), sort(x))); system.time(f(x))[["elapsed"]] })
  cat("n =", n, "\n"); print(round(t, 3))
}
# Monte Carlo para estimar pi: bucle vs. vectorizado
pi_bucle <- function(n) { d <- 0; for (i in seq_len(n)) { x <- runif(1); y <- runif(1); if (x^2 + y^2 <= 1) d <- d + 1 }; 4 * d / n }
pi_vec   <- function(n) { x <- runif(n); y <- runif(n); 4 * mean(x^2 + y^2 <= 1) }
tb <- system.time(eb <- pi_bucle(1e6))[["elapsed"]]
tv <- system.time(ev <- pi_vec(1e6))[["elapsed"]]
cat(sprintf("\nMonte Carlo n=1e6  bucle: pi~%.4f en %.2f s | vectorizado: pi~%.4f en %.3f s | %.0fx\n",
            eb, tb, ev, tv, tb / tv))
