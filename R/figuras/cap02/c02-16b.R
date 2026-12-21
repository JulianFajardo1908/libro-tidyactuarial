# C02-16b-B-r01.R
# Ficha 20 · §2.16 Restricciones de ahorro (ancla: vivienda-interseccion-restricciones)
# Y2 = 15 - 1.07*X (Año 2) y Y3 = (16.2 - 1.1449*X) / 1.09 (Año 3)
# Cruce único: X = 750/107 ≈ 7.009346, Y = 7.5 (millones de COP)
# Estilo oficial: Estilo B (bandas suaves), paleta Capítulo 2

library(ggplot2)
library(tibble)
library(tidyr)
library(patchwork)

x_cruce <- 750 / 107                           # ≈ 7.009346 millones de COP
y_cruce <- 7.5                                 # 7.5 millones de COP

# Panel A: Vista general de ambas rectas (casi colineales)
d_gen <- tibble(
  X = seq(0, 14, length.out = 281),
  `Año 2 (65 M)` = 15 - 1.07 * X,
  `Año 3 (120 M)` = (16.2 - 1.1449 * X) / 1.09
) |>
  pivot_longer(-X, names_to = "Restriccion", values_to = "Y")

p_gen <- ggplot(d_gen, aes(x = X, y = Y, colour = Restriccion, linetype = Restriccion)) +
  annotate("rect", xmin = 6.8, xmax = 7.2, ymin = -Inf, ymax = Inf,
           fill = colores_libro[["oro"]], alpha = 0.12) +
  geom_line(linewidth = 1.1) +
  annotate("point", x = x_cruce, y = y_cruce, colour = colores_libro[["azul"]], size = 3.0) +
  scale_colour_manual(values = c("Año 2 (65 M)" = colores_libro[["azul"]], "Año 3 (120 M)" = colores_libro[["rojo"]])) +
  scale_linetype_manual(values = c("Año 2 (65 M)" = "solid", "Año 3 (120 M)" = "longdash")) +
  labs(
    title = "A. Restricciones de ahorro (millones de COP)",
    subtitle = "Las dos rectas casi coinciden; el panel B amplía la banda dorada",
    x = "Aporte X (millones de COP)",
    y = "Aporte Y (millones de COP)",
    colour = NULL, linetype = NULL
  ) +
  theme_minimal(base_family = "sans", base_size = 10.5) +
  theme(
    panel.grid.minor = element_blank(),
    legend.position = "top",
    plot.title = element_text(colour = colores_libro[["azul"]], face = "bold", size = 10.5),
    plot.subtitle = element_text(colour = colores_libro[["gris"]], size = 9)
  )

# Panel B: Diferencia respecto a la primera recta (Y3 - Y2) en [6.80, 7.20]
d_dif <- tibble(
  X = seq(6.80, 7.20, length.out = 201),
  dif = (16.2 - 1.1449 * X) / 1.09 - (15 - 1.07 * X)
)

p_dif <- ggplot(d_dif, aes(x = X, y = dif)) +
  annotate("rect", xmin = 6.80, xmax = x_cruce, ymin = -Inf, ymax = Inf,
           fill = colores_libro[["azul"]], alpha = 0.045) +
  annotate("rect", xmin = x_cruce, xmax = 7.20, ymin = -Inf, ymax = Inf,
           fill = colores_libro[["verde"]], alpha = 0.045) +
  geom_hline(yintercept = 0, colour = colores_libro[["azul"]], linetype = "longdash", linewidth = 0.85) +
  geom_vline(xintercept = x_cruce, colour = colores_libro[["oro"]], linetype = "dotted", linewidth = 0.85) +
  geom_line(colour = colores_libro[["rojo"]], linewidth = 1.2) +
  annotate("point", x = x_cruce, y = 0, colour = colores_libro[["azul"]], size = 3.0) +
  annotate("text", x = x_cruce - 0.015, y = 0.0014,
           label = "Cruce único: X = 750/107 ≈ 7.00935\n(Y = 7.5 millones)",
           hjust = 1, colour = colores_libro[["azul"]], fontface = "bold", size = 3.0) +
  labs(
    title = "B. Ampliación del cruce: diferencia Y₃ − Y₂",
    subtitle = "Al restar la recta del año 2 se distingue claramente el único punto de intersección",
    x = "Aporte X (millones de COP)",
    y = "Y₃ − Y₂ (millones)"
  ) +
  theme_minimal(base_family = "sans", base_size = 10.5) +
  theme(
    panel.grid.minor = element_blank(),
    plot.title = element_text(colour = colores_libro[["azul"]], face = "bold", size = 10.5),
    plot.subtitle = element_text(colour = colores_libro[["gris"]], size = 9)
  )

p_gen / p_dif
