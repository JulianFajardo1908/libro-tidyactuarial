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
           fill = colores_libro[["oro"]], alpha = 0.07) +
  geom_line(
    data = tidyr::pivot_longer(datos_tang, -t, names_to = "serie",
                               values_to = "valor"),
    aes(y = valor, colour = serie, linetype = serie), linewidth = 1.1
  ) +
  annotate("point", x = 0, y = 1, colour = colores_libro[["oro"]], size = 2.8) +
  annotate("text", x = 1.4, y = 2.02, label = "Cerca de t = 0:\nexp(δt) ≈ 1 + δt",
           colour = colores_libro[["oro"]], fontface = "bold", size = 3.0) +
  annotate("text", x = 2.4, y = 1.02, hjust = 0, label = "Pendiente en el origen: a'(0) = δ",
           colour = colores_libro[["azul"]], fontface = "bold", size = 3.2) +
  scale_colour_manual(
    values = c(exponencial = colores_libro[["azul"]],
               tangente = colores_libro[["verde"]]),
    labels = c(exponencial = "Exponencial: a(t) = exp(δt)",
               tangente = "Tangente en t = 0: y = 1 + δt")
  ) +
  scale_linetype_manual(
    values = c(exponencial = "solid", tangente = "longdash"),
    labels = c(exponencial = "Exponencial: a(t) = exp(δt)",
               tangente = "Tangente en t = 0: y = 1 + δt")
  ) +
  labs(
    x = "Tiempo t (años)",
    y = "Valor acumulado",
    subtitle = "Interpretación geométrica de δ = a'(0) / a(0) para δ = ln(1.08)",
    colour = NULL,
    linetype = NULL
  ) +
  theme_minimal(base_family = "sans", base_size = 10.5) +
  theme(
    panel.grid.minor = element_blank(),
    legend.position = "top",
    plot.subtitle = element_text(colour = colores_libro[["gris"]], size = 9.5)
  )

print(grafico)
