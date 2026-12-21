# C02-17a-B-r01.R
# Ficha 21 · §2.17 Sensibilidad del valor presente a la tasa (ancla: sensibilidad-tasa-grafico)
# V(i) = 1000/(1+i)^2 + 2500/(1+i)^5 de 3 % a 8 %, pasos de un punto porcentual
# Estilo oficial: Estilo B (bandas suaves), paleta Capítulo 2

library(ggplot2)
library(tibble)

V_sens <- function(i) {
  1000 / (1 + i)^2 + 2500 / (1 + i)^5
}

datos_pts <- tibble(
  tasa_pct = 3:8,
  vp = V_sens(tasa_pct / 100)
)

datos_curva <- tibble(
  tasa_pct = seq(3, 8, length.out = 201),
  vp = V_sens(tasa_pct / 100)
)

ggplot() +
  # Bandas suaves alternadas por punto porcentual (Estilo B)
  annotate("rect", xmin = 3, xmax = 4, ymin = -Inf, ymax = Inf, fill = colores_libro[["azul"]], alpha = 0.045) +
  annotate("rect", xmin = 5, xmax = 6, ymin = -Inf, ymax = Inf, fill = colores_libro[["azul"]], alpha = 0.045) +
  annotate("rect", xmin = 7, xmax = 8, ymin = -Inf, ymax = Inf, fill = colores_libro[["azul"]], alpha = 0.045) +
  geom_line(data = datos_curva, aes(x = tasa_pct, y = vp), colour = colores_libro[["azul"]], linewidth = 1.2) +
  geom_point(data = datos_pts, aes(x = tasa_pct, y = vp), colour = colores_libro[["azul"]], size = 3.0) +
  geom_text(
    data = datos_pts,
    aes(x = tasa_pct, y = vp, label = format(round(vp, 2), big.mark = " ", nsmall = 2)),
    hjust = 1.15, vjust = 1.7, size = 2.9, fontface = "bold", colour = colores_libro[["gris"]]
  ) +
  scale_x_continuous(breaks = 3:8, labels = paste0(3:8, " %"),
                     expand = expansion(add = c(0.6, 0.2))) +
  scale_y_continuous(
    limits = c(2500, 3180),
    labels = function(x) format(x, big.mark = " ", scientific = FALSE)
  ) +
  labs(
    title = "Valor presente según la tasa de descuento",
    subtitle = "Curva decreciente y convexa: incrementos iguales en i reducen menos V(i)",
    x = "Tasa efectiva anual (%)",
    y = "Valor presente V(i)"
  ) +
  theme_minimal(base_family = "sans", base_size = 10.5) +
  theme(
    panel.grid.minor = element_blank(),
    panel.grid.major.x = element_blank(),
    plot.title = element_text(colour = colores_libro[["azul"]], face = "bold", size = 11),
    plot.subtitle = element_text(colour = colores_libro[["gris"]], size = 9.5)
  )
