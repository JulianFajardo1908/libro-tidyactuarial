# C01-12b-B-r01.R
# Figura §1.12: Tangente y = 1 + delta*t a la exponencial a(t) = exp(delta*t) en el origen
# Estilo oficial: Estilo B (bandas suaves), paleta TidyActuarial


delta <- log(1.08)                             # fuerza constante equivalente a 8 % E.A.

datos_tang <- tibble(
  t = seq(0, 10, by = 0.05),
  exponencial = exp(delta * t),                # a(t) = e^(delta * t)
  tangente = 1 + delta * t                     # aproximación lineal en t = 0
)

grafico <- ggplot(datos_tang, aes(x = t)) +
  # Banda suave Estilo B destacando el entorno cercano al origen [0, 2]
  annotate("rect", xmin = 0, xmax = 2, ymin = -Inf, ymax = Inf,
           fill = "#885A0C", alpha = 0.07) +
  geom_line(aes(y = exponencial, linetype = "Exponencial: a(t) = exp(δt)"),
            colour = "#1F4E79", linewidth = 1.2) +
  geom_line(aes(y = tangente, linetype = "Tangente en t = 0: y = 1 + δt"),
            colour = "#196653", linewidth = 1.05) +
  annotate("point", x = 0, y = 1, colour = "#885A0C", size = 2.8) +
  annotate("text", x = 1.4, y = 2.02, label = "Cerca de t = 0:\nexp(δt) ≈ 1 + δt",
           colour = "#885A0C", fontface = "bold", size = 3.0) +
  annotate("text", x = 2.4, y = 1.02, hjust = 0, label = "Pendiente en el origen: a'(0) = δ",
           colour = "#1F4E79", fontface = "bold", size = 3.2) +
  scale_linetype_manual(values = c(
    "Exponencial: a(t) = exp(δt)" = "solid",
    "Tangente en t = 0: y = 1 + δt" = "longdash"
  )) +
  labs(
    x = "Tiempo t (años)",
    y = "Valor acumulado",
    subtitle = "Interpretación geométrica de δ = a'(0) / a(0) para δ = ln(1.08)",
    linetype = NULL
  ) +
  theme_minimal(base_family = "sans", base_size = 10.5) +
  theme(
    panel.grid.minor = element_blank(),
    legend.position = "top",
    plot.subtitle = element_text(colour = "#43576A", size = 9.5)
  )

print(grafico)
