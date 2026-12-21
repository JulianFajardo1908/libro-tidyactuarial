# C02-12b-B-r01.R
# Ficha 13 · §2.12 Contrato con dos TIR (ancla: vpn-dos-tasas-paola)
# VPN(i) = -100 * (i - 0.10) * (i - 0.20) / (1 + i)^2 (millones de COP)
# Estilo oficial: Estilo B (bandas suaves), paleta Capítulo 2

library(ggplot2)
library(tibble)

vpn_dos <- function(i) {
  -100 * (i - 0.10) * (i - 0.20) / (1 + i)^2
}

datos_dos <- tibble(
  i = seq(0.06, 0.27, length.out = 421),
  vpn = vpn_dos(i)
)

puntos_clave <- tibble(
  i = c(0.08, 0.10, 0.15, 0.20, 0.25),
  vpn = vpn_dos(i),
  tipo = c("neg", "raiz", "pos", "raiz", "neg")
)

ggplot(datos_dos, aes(x = i * 100, y = vpn)) +
  # Bandas suaves Estilo B: rechazo (<10 %), aceptación (10 %-20 %), rechazo (>20 %)
  annotate("rect", xmin = 6, xmax = 10, ymin = -Inf, ymax = Inf, fill = "#9B2335", alpha = 0.05) +
  annotate("rect", xmin = 10, xmax = 20, ymin = -Inf, ymax = Inf, fill = "#2E6B4F", alpha = 0.06) +
  annotate("rect", xmin = 20, xmax = 27, ymin = -Inf, ymax = Inf, fill = "#9B2335", alpha = 0.05) +
  geom_hline(yintercept = 0, colour = "#4A5563", linewidth = 0.7) +
  geom_vline(xintercept = c(10, 20), colour = "#B8860B", linetype = "dotted", linewidth = 0.85) +
  geom_line(colour = "#1F4E79", linewidth = 1.2) +
  geom_point(data = puntos_clave, aes(colour = tipo, shape = tipo), size = 3.0, show.legend = FALSE) +
  annotate("text", x = 8.4, y = vpn_dos(0.08) - 0.08, label = sprintf("8 %% (%+.2f)", vpn_dos(8/100)),
           hjust = 0, colour = "#9B2335", fontface = "bold", size = 3.0) +
  annotate("text", x = 10.0, y = 0.09, label = "TIR 10 %",
           hjust = 1.12, colour = "#1F4E79", fontface = "bold", size = 3.0) +
  annotate("text", x = 15.0, y = vpn_dos(0.15) + 0.08, label = sprintf("15 %% (%+.2f)", vpn_dos(15/100)),
           hjust = 0.5, colour = "#2E6B4F", fontface = "bold", size = 3.1) +
  annotate("text", x = 20.0, y = 0.09, label = "TIR 20 %",
           hjust = -0.12, colour = "#1F4E79", fontface = "bold", size = 3.0) +
  annotate("text", x = 24.5, y = vpn_dos(0.25) - 0.08, label = sprintf("25 %% (%+.2f)", vpn_dos(25/100)),
           hjust = 1, colour = "#9B2335", fontface = "bold", size = 3.0) +
  annotate("text", x = 15.0, y = -0.58, label = "Región de aceptación\nVPN > 0 solo en (10 %, 20 %)",
           hjust = 0.5, colour = "#2E6B4F", fontface = "bold", size = 3.0) +
  scale_colour_manual(values = c("neg" = "#9B2335", "raiz" = "#1F4E79", "pos" = "#2E6B4F")) +
  scale_shape_manual(values = c("neg" = 16, "raiz" = 18, "pos" = 16)) +
  coord_cartesian(ylim = c(-0.80, 0.34)) +
  labs(
    title = "Contrato con garantías · Región de aceptación entre dos TIR",
    subtitle = "VPN positivo únicamente para tasas de oportunidad entre 10 % y 20 %",
    x = "Tasa de oportunidad (%)",
    y = "VPN (millones de COP)"
  ) +
  theme_minimal(base_family = "sans", base_size = 10.5) +
  theme(
    panel.grid.minor = element_blank(),
    plot.title = element_text(colour = "#1F4E79", face = "bold", size = 11),
    plot.subtitle = element_text(colour = "#4A5563", size = 9.5)
  )
