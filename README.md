# Matemática actuarial con R y tidyactuarial

Libro de Julián Mauricio Fajardo, escrito en [Quarto](https://quarto.org) y acompañado del paquete de R [tidyactuarial](https://julianfajardo1908.github.io/tidyactuarial/) ([CRAN](https://cran.r-project.org/package=tidyactuarial)).

Este repositorio publica el **tomo 1, «Teoría del interés»** (capítulos 1 a 8). Los tomos siguientes se agregarán cuando estén revisados.

## Contenido

| Archivo | Contenido |
|---|---|
| `index.qmd`, `prefacio.qmd` | Dedicatoria y prefacio |
| `01-tasas-interes.qmd` | Tasas de interés |
| `02-ecuaciones-valor.qmd` | Ecuaciones de valor |
| `03-anualidades-ciertas.qmd` | Anualidades ciertas |
| `04-anualidades-variables-continuas.qmd` | Anualidades variables y continuas |
| `05-amortizacion-prestamos.qmd` | Amortización de préstamos |
| `06-bonos.qmd` | Bonos |
| `07-duracion-convexidad-inmunizacion.qmd` | Duración, convexidad e inmunización |
| `08-curvas-spot-forward.qmd` | Curvas spot y forward |
| `_quarto.yml`, `estilo-libro.scss`, `R/configuracion-libro.R` | Configuración del libro |
| `herramientas/` | Scripts de verificación de capítulos (ver `herramientas/LEEME.md`) |

## Renderizar

Requisitos: R con el tidyverse y `tidyactuarial` 0.2.1 o posterior, y Quarto.

```r
install.packages(c("tidyactuarial", "tidyverse", "knitr", "lubridate"))
```

```bash
quarto render --to html    # el libro queda en _book/
```

Cada vez que cambia `main`, GitHub Actions compila el libro (`.github/workflows/publicar-libro.yml`) y deja el HTML en la rama `gh-pages`.

## Licencia

© 2026 Julián Mauricio Fajardo. El texto del libro se distribuye bajo [CC BY-NC-ND 4.0](https://creativecommons.org/licenses/by-nc-nd/4.0/deed.es) y el código bajo la licencia MIT. Detalles en [`LICENSE.md`](LICENSE.md).
