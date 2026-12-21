# C02-15b-B-r01.R
# Ficha 18 · §2.15 Cronología y función de acumulación por tramos (ancla: fondo-curva-tramos)
# i = (sqrt(9.46) - 2.8) / 3.6 ≈ 7.658647 % | 1.8*i ≈ 13.785565 %
# Estilo oficial: Estilo B (bandas suaves), paleta Capítulo 2

library(ggplot2)
library(tibble)
library(patchwork)

i1 <- (sqrt(9.46) - 2.8) / 3.6                 # tasa efectiva del primer año
i2 <- 1.8 * i1                                 # tasa efectiva del segundo año

a_fondo <- function(t) {
  ifelse(t <= 1, (1 + i1)^t, (1 + i1) * (1 + i2)^(t - 1))
}

# Panel A: Cronología de aportes y tasas
p_cron <- ggplot() +
  annotate("rect", xmin = 0, xmax = 1, ymin = 0, ymax = 1, fill = colores_libro[["azul"]], alpha = 0.06) +
  annotate("rect", xmin = 1, xmax = 2, ymin = 0, ymax = 1, fill = colores_libro[["verde"]], alpha = 0.06) +
  geom_vline(xintercept = 1, colour = colores_libro[["oro"]], linetype = "dotted", linewidth = 0.85) +
  annotate("segment", x = 0, xend = 1, y = 0.48, yend = 0.48, colour = colores_libro[["azul"]], linewidth = 1.6) +
  annotate("segment", x = 1, xend = 2, y = 0.48, yend = 0.48, colour = colores_libro[["verde"]], linewidth = 1.6, linetype = "longdash") +
  annotate("point", x = c(0, 1, 2), y = c(0.48, 0.48, 0.48), colour = c(colores_libro[["azul"]], colores_libro[["oro"]], colores_libro[["verde"]]), size = 3.2) +
  annotate("text", x = 0.5, y = 0.74, label = sprintf("Tramo 1: %.4f %% E.A.", i1 * 100),
           colour = colores_libro[["azul"]], fontface = "bold", size = 3.2) +
  annotate("text", x = 1.5, y = 0.74, label = sprintf("Tramo 2: %.4f %% E.A.", i2 * 100),
           colour = colores_libro[["verde"]], fontface = "bold", size = 3.2) +
  annotate("text", x = c(0, 1, 2), y = 0.22, label = c("Aporte Q\n(Año 0)", "Aporte 1.5Q\n(Año 1)", "Saldo 29.4M\n(Año 2)"),
           colour = colores_libro[["gris"]], fontface = "bold", size = 2.9, lineheight = 0.95) +
  scale_x_continuous(limits = c(-0.15, 2.15), breaks = 0:2) +
  scale_y_continuous(limits = c(0, 1)) +
  labs(title = "A. Cronología del fondo y tasas por tramo (millones de COP)") +
  theme_void(base_family = "sans", base_size = 10.5) +
  theme(plot.title = element_text(colour = colores_libro[["azul"]], face = "bold", size = 10.5, margin = margin(b = 4)))

# Panel B: Función de acumulación continua por tramos
d_tramo1 <- tibble(t = seq(0, 1, length.out = 101), a_t = a_fondo(t))
d_tramo2 <- tibble(t = seq(1, 2, length.out = 101), a_t = a_fondo(t))

p_curva <- ggplot() +
  annotate("rect", xmin = 0, xmax = 1, ymin = -Inf, ymax = Inf, fill = colores_libro[["azul"]], alpha = 0.05) +
  annotate("rect", xmin = 1, xmax = 2, ymin = -Inf, ymax = Inf, fill = colores_libro[["verde"]], alpha = 0.05) +
  geom_vline(xintercept = 1, colour = colores_libro[["oro"]], linetype = "dotted", linewidth = 0.85) +
  geom_line(data = d_tramo1, aes(x = t, y = a_t), colour = colores_libro[["azul"]], linewidth = 1.2) +
  geom_line(data = d_tramo2, aes(x = t, y = a_t), colour = colores_libro[["verde"]], linewidth = 1.2, linetype = "longdash") +
  annotate("point", x = c(0, 1, 2), y = a_fondo(c(0, 1, 2)), colour = c(colores_libro[["azul"]], colores_libro[["oro"]], colores_libro[["verde"]]), size = 3.0) +
  annotate("text", x = 0.96, y = a_fondo(1) + 0.025, label = sprintf("a(1) = %.6f", a_fondo(1)),
           hjust = 1, colour = colores_libro[["azul"]], fontface = "bold", size = 3.1) +
  annotate("text", x = 2.00, y = a_fondo(2) - 0.045, label = "a(2) = 1.2250",
           hjust = 1, colour = colores_libro[["verde"]], fontface = "bold", size = 3.1) +
  scale_x_continuous(limits = c(-0.08, 2.08), breaks = c(0, 0.5, 1, 1.5, 2)) +
  labs(
    title = "B. Función de acumulación a(t)",
    subtitle = "Unión continua en t = 1 sin salto; aumenta la pendiente al iniciar el segundo tramo",
    x = "Tiempo t (años)",
    y = "Acumulación a(t)"
  ) +
  theme_minimal(base_family = "sans", base_size = 10.5) +
  theme(
    panel.grid.minor = element_blank(),
    plot.title = element_text(colour = colores_libro[["azul"]], face = "bold", size = 10.5),
    plot.subtitle = element_text(colour = colores_libro[["gris"]], size = 9)
  )

p_cron / p_curva + plot_layout(heights = c(1, 2.2))
