# C02-11d-B-r01.R
# Ficha 11 · §2.11 Primer paso de Newton (ancla: tangente-newton-aseguradora)
# Ampliación del cruce de F(i) con la tangente trazada en i_0 = 6 % (eje vertical en COP)
# Estilo oficial: Estilo B (bandas suaves), paleta Capítulo 2

library(ggplot2)
library(tibble)

F_vpn <- function(i) {
  -16 + 4 / (1 + i) + 6.5 / (1 + i)^3 + 9 / (1 + i)^5
}

dF_vpn <- function(i) {
  -4 / (1 + i)^2 - 19.5 / (1 + i)^4 - 45 / (1 + i)^6
}

i0 <- 0.06                                     # aproximación inicial (6 %)
i1 <- i0 - F_vpn(i0) / dF_vpn(i0)              # primer corte de la tangente ≈ 0.05914120
tir <- uniroot(F_vpn, interval = c(0.05, 0.06), tol = 1e-13)$root  # raíz numérica ≈ 0.05914297

nombres <- c(vpn = "Curva VPN", tangente = "Tangente en 6 %")

# Datos en formato largo: una sola capa de líneas para que la leyenda
# muestre el color y el trazo de cada serie.
datos_lineas <- function(x) {
  tibble(
    tasa_pct = x * 100,
    vpn = F_vpn(x) * 1e6,
    tangente = (F_vpn(i0) + dF_vpn(i0) * (x - i0)) * 1e6
  ) |>
    tidyr::pivot_longer(-tasa_pct, names_to = "serie", values_to = "cop") |>
    dplyr::mutate(serie = factor(serie, levels = c("vpn", "tangente")))
}

escalas <- list(
  scale_colour_manual(
    values = c(vpn = colores_libro[["azul"]],
               tangente = colores_libro[["verde"]]),
    labels = nombres
  ),
  scale_linetype_manual(
    values = c(vpn = "solid", tangente = "longdash"),
    labels = nombres
  ),
  theme_minimal(base_family = "sans", base_size = 10.5),
  theme(
    panel.grid.minor = element_blank(),
    legend.position = "top",
    plot.title = element_text(colour = colores_libro[["azul"]],
                              face = "bold", size = 11),
    plot.subtitle = element_text(colour = colores_libro[["gris"]], size = 9.5)
  )
)

# Panel A: la tangente toca la curva en el 6 % y corta el eje cerca de la raíz.
panel_a <- ggplot(datos_lineas(seq(0.0585, 0.0605, length.out = 300)),
                  aes(x = tasa_pct, y = cop / 1e3)) +
  geom_hline(yintercept = 0, colour = colores_libro[["gris"]],
             linewidth = 0.7) +
  geom_line(aes(colour = serie, linetype = serie), linewidth = 1.1) +
  annotate("point", x = i0 * 100, y = F_vpn(i0) * 1e3, shape = 21,
           fill = colores_libro[["oro"]], colour = colores_libro[["oro"]],
           size = 3) +
  annotate("text", x = i0 * 100, y = F_vpn(i0) * 1e3 - 14,
           label = "Punto de tangencia\ni = 6 %", hjust = 1,
           colour = colores_libro[["oro"]], fontface = "bold", size = 3) +
  scale_x_continuous(labels = function(x) sprintf("%.2f %%", x)) +
  labs(
    title = "A. Tangente en la aproximación inicial",
    subtitle = "Lejos del 6 % la recta y la curva casi no se separan",
    x = "Tasa efectiva anual (%)",
    y = "VPN (miles de COP)",
    colour = NULL, linetype = NULL
  ) +
  escalas

# Panel B: ampliación del corte con el eje horizontal.
panel_b <- ggplot(datos_lineas(seq(i1 - 1.5e-6, tir + 1.5e-6,
                                   length.out = 300)),
                  aes(x = tasa_pct, y = cop)) +
  annotate("rect", xmin = i1 * 100, xmax = tir * 100, ymin = -Inf,
           ymax = Inf, fill = colores_libro[["oro"]], alpha = 0.09) +
  geom_hline(yintercept = 0, colour = colores_libro[["gris"]],
             linewidth = 0.7) +
  geom_line(aes(colour = serie, linetype = serie), linewidth = 1.1) +
  annotate("point", x = i1 * 100, y = 0, shape = 21, fill = "white",
           colour = colores_libro[["verde"]], size = 3.2, stroke = 1.3) +
  annotate("point", x = tir * 100, y = 0, shape = 16,
           colour = colores_libro[["azul"]], size = 3.2) +
  annotate("text", x = i1 * 100, y = -36,
           label = sprintf("Tangente: %.6f %%", i1 * 100),
           colour = colores_libro[["verde"]], fontface = "bold", size = 3) +
  annotate("text", x = tir * 100, y = 36,
           label = sprintf("Raíz: %.6f %%", tir * 100),
           colour = colores_libro[["azul"]], fontface = "bold", size = 3) +
  scale_x_continuous(
    breaks = c(i1 * 100, tir * 100),
    labels = sprintf("%.6f %%", c(i1 * 100, tir * 100))
  ) +
  coord_cartesian(ylim = c(-180, 180)) +
  labs(
    title = "B. Ampliación del corte",
    subtitle = "Banda dorada: brecha entre la primera aproximación y la raíz",
    x = "Tasa efectiva anual (%)",
    y = "VPN (COP)",
    colour = NULL, linetype = NULL
  ) +
  escalas

patchwork::wrap_plots(panel_a, panel_b, ncol = 1, guides = "collect") &
  theme(legend.position = "top")
