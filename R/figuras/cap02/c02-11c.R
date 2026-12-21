# C02-11c-B-r01.R
# Ficha 10 · §2.11 Perfil del VPN de la aseguradora (ancla: perfil-vpn-aseguradora)
# F(i) = -16 + 4/(1+i) + 6.5/(1+i)^3 + 9/(1+i)^5 (millones de COP)
# Estilo oficial: Estilo B (bandas suaves), paleta Capítulo 2

library(ggplot2)
library(tibble)

F_vpn <- function(i) {
  -16 + 4 / (1 + i) + 6.5 / (1 + i)^3 + 9 / (1 + i)^5
}

tir <- uniroot(F_vpn, interval = c(0.05, 0.06), tol = 1e-12)$root  # ≈ 0.05914297

datos_vpn <- tibble(
  i = seq(0.04, 0.08, length.out = 401),
  vpn = F_vpn(i)
)

puntos <- tibble(
  i = c(0.05, tir, 0.06),
  vpn = c(F_vpn(0.05), 0, F_vpn(0.06)),
  etiqueta = c(sprintf("5 %% (%+.2f)", F_vpn(0.05)), sprintf("TIR ≈ %.4f %%", tir * 100), sprintf("6 %% (%+.2f)", F_vpn(0.06))),
  tipo = c("positivo", "raiz", "negativo")
)

ggplot(datos_vpn, aes(x = i * 100, y = vpn)) +
  # Bandas suaves Estilo B: VPN > 0 (izquierda) y VPN < 0 (derecha)
  annotate("rect", xmin = 4, xmax = tir * 100, ymin = -Inf, ymax = Inf,
           fill = colores_libro[["verde"]], alpha = 0.055) +
  annotate("rect", xmin = tir * 100, xmax = 8, ymin = -Inf, ymax = Inf,
           fill = colores_libro[["rojo"]], alpha = 0.05) +
  geom_hline(yintercept = 0, colour = colores_libro[["gris"]], linewidth = 0.7) +
  geom_vline(xintercept = tir * 100, colour = colores_libro[["oro"]], linetype = "dotted", linewidth = 0.9) +
  geom_line(colour = colores_libro[["azul"]], linewidth = 1.2) +
  geom_point(data = puntos, aes(colour = tipo, shape = tipo), size = 3.0, show.legend = FALSE) +
  annotate("text", x = 5.0, y = F_vpn(0.05) + 0.14, label = sprintf("5 %% (%+.2f)", F_vpn(0.05)),
           hjust = 0, colour = colores_libro[["verde"]], fontface = "bold", size = 3.1) +
  annotate("text", x = tir * 100 + 0.08, y = 0.18, label = sprintf("TIR ≈ %.4f %%", tir * 100),
           hjust = 0, colour = colores_libro[["azul"]], fontface = "bold", size = 3.2) +
  annotate("text", x = 5.82, y = -0.32, label = sprintf("6 %% (%+.2f)", F_vpn(0.06)),
           hjust = 1, colour = colores_libro[["rojo"]], fontface = "bold", size = 3.1) +
  annotate("text", x = 4.25, y = -0.75, label = "VPN > 0\n(Aceptar)",
           hjust = 0, colour = colores_libro[["verde"]], fontface = "bold", size = 3.0) +
  annotate("text", x = 7.75, y = 0.75, label = "VPN < 0\n(Rechazar)",
           hjust = 1, colour = colores_libro[["rojo"]], fontface = "bold", size = 3.0) +
  scale_colour_manual(values = c("positivo" = colores_libro[["verde"]], "raiz" = colores_libro[["azul"]], "negativo" = colores_libro[["rojo"]])) +
  scale_shape_manual(values = c("positivo" = 16, "raiz" = 18, "negativo" = 16)) +
  labs(
    title = "Perfil del VPN del proyecto de consultoría",
    subtitle = "Cruce único con orden de signos +, 0, −",
    x = "Tasa efectiva anual (%)",
    y = "VPN (millones de COP)"
  ) +
  theme_minimal(base_family = "sans", base_size = 10.5) +
  theme(
    panel.grid.minor = element_blank(),
    plot.title = element_text(colour = colores_libro[["azul"]], face = "bold", size = 11),
    plot.subtitle = element_text(colour = colores_libro[["gris"]], size = 9.5)
  )
