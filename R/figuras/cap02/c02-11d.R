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

x_grid <- seq(i1 - 1.5e-6, tir + 1.5e-6, length.out = 300)

datos_newton <- tibble(
  tasa_pct = x_grid * 100,
  vpn_cop = F_vpn(x_grid) * 1e6,
  tang_cop = (F_vpn(i0) + dF_vpn(i0) * (x_grid - i0)) * 1e6
)

ggplot(datos_newton, aes(x = tasa_pct)) +
  # Banda suave Estilo B entre la aproximación i_1 y la raíz numérica
  annotate("rect", xmin = i1 * 100, xmax = tir * 100, ymin = -Inf, ymax = Inf,
           fill = "#B8860B", alpha = 0.09) +
  geom_hline(yintercept = 0, colour = "#4A5563", linewidth = 0.7) +
  geom_line(aes(y = vpn_cop, linetype = "Curva VPN"),
            colour = "#1F4E79", linewidth = 1.2) +
  geom_line(aes(y = tang_cop, linetype = "Tangente en 6 %"),
            colour = "#2E6B4F", linewidth = 1.1) +
  annotate("point", x = i1 * 100, y = 0, shape = 21, fill = "#FFFFFF",
           colour = "#2E6B4F", size = 3.2, stroke = 1.3) +
  annotate("point", x = tir * 100, y = 0, shape = 16,
           colour = "#1F4E79", size = 3.2) +
  annotate("text", x = i1 * 100, y = -36,
           label = sprintf("Tangente: %.6f %%", i1 * 100),
           hjust = 0.5, colour = "#2E6B4F", fontface = "bold", size = 3.0) +
  annotate("text", x = tir * 100, y = 36,
           label = sprintf("Raíz: %.6f %%", tir * 100),
           hjust = 0.5, colour = "#1F4E79", fontface = "bold", size = 3.0) +
  scale_x_continuous(
    breaks = c(i1 * 100, tir * 100),
    labels = sprintf("%.6f %%", c(i1 * 100, tir * 100))
  ) +
  scale_linetype_manual(values = c("Curva VPN" = "solid", "Tangente en 6 %" = "longdash")) +
  coord_cartesian(ylim = c(-180, 180)) +
  labs(
    title = "Primer paso de Newton · Detalle del cruce",
    subtitle = "Banda dorada: brecha entre la primera aproximación (i_1) y la raíz numérica",
    x = "Tasa efectiva anual (%)",
    y = "VPN (COP)",
    linetype = NULL
  ) +
  theme_minimal(base_family = "sans", base_size = 10.5) +
  theme(
    panel.grid.minor = element_blank(),
    legend.position = "top",
    plot.title = element_text(colour = "#1F4E79", face = "bold", size = 11),
    plot.subtitle = element_text(colour = "#4A5563", size = 9.5)
  )
