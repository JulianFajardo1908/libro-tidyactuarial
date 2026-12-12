# Herramientas para renderizar y verificar capítulos

## Renderizar un capítulo suelto para revisión

Los capítulos del libro llevan en su encabezado solo el `title`; el formato está en el `_quarto.yml` del libro. Para entregar un capítulo como un solo HTML autocontenido:

1. Cree una carpeta de trabajo con el capítulo, `estilo-libro.scss`, `R/configuracion-libro.R` (de `capitulos-editados/`) y `_quarto-revision.yml` copiado como `_quarto.yml`.
2. Ejecute `LANG=C.UTF-8 quarto render capitulo.qmd`.

No use el `_quarto.yml` del libro para esto: es de tipo `book` y no incrusta los recursos.

## Verificar

Requisitos: R con `tidyactuarial` 0.2.0 y el tidyverse, Quarto, Python 3 y Node con `mathjax-full` 3 (`npm install mathjax-full@3` en la carpeta de `checkmath.js`).

```bash
python3 auditoria.py capitulo.html   # tablas cuya última columna es "Diferencia absoluta": todas deben dar 0
python3 tablas.py capitulo.html      # imprime todas las tablas del HTML, para cotejar cifras del texto
node checkmath.js capitulo.html      # compila cada fórmula con MathJax, con la macro \angl definida
```

Ancho del código (ninguna línea de un chunk de R puede pasar de 78 caracteres):

```bash
python3 -c "
import sys,re
inr=False
for n,l in enumerate(open(sys.argv[1],encoding='utf-8'),1):
    l=l.rstrip('\n')
    if re.match(r'^\`\`\`\{r',l): inr=True; continue
    if l.startswith('\`\`\`'): inr=False; continue
    if inr and len(l)>78: print(n,len(l))
" capitulo.qmd
```

Expresiones vetadas (cada una debe dar 0, salvo «Ojo», que admite 1):

```bash
for p in "Ojo" "vale la pena" "[Ee]n consecuencia" "[Ll]ectura" "—" "En resumen" "Cabe destacar" "[Ee]s crucial" "juega un papel" "en este contexto" "no es solo"; do
  echo "$p: $(grep -c -- "$p" capitulo.qmd)"; done
```

La raya solo se admite en el título oficial de un temario de la SOA citado en una nota al pie.

## Fórmulas fuera del margen

Ninguna fórmula puede salirse de la columna de texto (decisión del autor del 23 de noviembre de 2026). `medir_formulas.py` abre el HTML en Chrome sin pantalla, compone las fórmulas con MathJax y la fuente Alegreya del libro, y compara el ancho de cada fórmula con el del bloque que la contiene (662 px en el texto, unos 643 px dentro de un recuadro).

Requisitos: Google Chrome (viene instalado en el entorno) y, en la carpeta del script, `npm install mathjax-full@3 @fontsource/alegreya @fontsource/alegreya-sans`. La red no deja cargar MathJax ni las fuentes de Google, así que el script usa las copias locales de `node_modules`.

```bash
python3 -I medir_formulas.py capitulo.html   # debe decir "fuera del margen: 0"
```

Cada fórmula que se sale aparece con su ancho, el ancho disponible, la sección y el comienzo de su código. Se corrige partiéndola en renglones con `aligned` (o `gathered` si no hay un signo para alinear), o acortando una justificación al margen, sin cambiar las cifras.
