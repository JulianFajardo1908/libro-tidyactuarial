# Portada del tomo 1

Diseño «Flujo de pipes»: cadenas de R (`símbolo |> símbolo |> función()`) con la
notación del tomo 1 y funciones reales de tidyactuarial 0.2.1. En la banda central,
`ä_n⌉ |> a_angle(n = 10, i = 0.05, timing = "due")`, que da `8.107822`.

- `portada/portada-tomo1.png`: versión web (900 × 1270 px), usada como `cover-image` en `_quarto.yml`.
- `portada/portada-tomo1.pdf`: versión para impresión, 17 × 24 cm, con las fuentes incrustadas.

## Cómo regenerarla

Los scripts escriben en `/tmp/portada/` y necesitan las fuentes del libro (Alegreya,
Alegreya Sans e IBM Plex Mono, de Google Fonts) en `/tmp/portada/fonts/` con un
`local.css` de `@font-face`.

```bash
mkdir -p /tmp/portada/gen && cp herramientas/portada/* /tmp/portada/gen/
python3 /tmp/portada/gen/gen.py        # base de estilos (y las propuestas A, B, C)
python3 /tmp/portada/gen/pipes.py      # portada elegida: E-flujo-pipes.html
node /tmp/portada/gen/render.js E-flujo-pipes   # PNG y PDF con Playwright
```

`pipes.py` toma la lista de símbolos de `espiral.py`; la semilla aleatoria es fija,
así que el resultado es siempre el mismo.
