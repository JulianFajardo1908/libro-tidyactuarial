# PDF del tomo 1

El PDF descargable del tomo 1 (17 × 24 cm, con la portada) se genera con el
perfil `pdf` de Quarto. No cambia el HTML ni `_quarto.yml`: el perfil
(`_quarto-pdf.yml`) solo agrega el formato PDF.

```bash
quarto render --profile pdf --to pdf
# salida: _book-pdf/matematica-actuarial-con-r-tomo1.pdf
```

## Qué hace cada archivo

- `_quarto-pdf.yml` (raíz): tamaño de página, márgenes, fuentes del libro
  (Merriweather en texto y títulos, Alegreya Sans, IBM Plex Mono; fórmulas en
  TeX Gyre Pagella Math escalada a la altura de las minúsculas de Merriweather),
  `scrbook` a dos caras, índice a dos niveles.
- `cabecera.tex`: ángulo actuarial con el paquete `actuarialangle` (en HTML lo
  dibuja MathJax con `\enclose{actuarial}`), arreglo del `\%` de babel en
  español, código en letra pequeña con cortes de línea automáticos, colores
  del libro y las macros `\libroajustar`/`\libroajustardos`.
- `ajustar-pdf.lua`: filtro solo para LaTeX. Si una fórmula en display no cabe
  en la caja de texto, prueba partirla en renglones (por `\qquad`, por cadenas
  de `\longrightarrow` o por cadenas de `=`); si aun así no cabe, la reduce lo
  justo. En el registro de LaTeX cada fórmula reducida deja una línea
  `libro-reducida: pagina N`. También permite cortar el código en línea largo
  después de `_ ( , =` y `::`. En las tablas con anchos relativos, si la cifra,
  palabra o fórmula larga de una columna no cabe, le da a esa columna el ancho
  que necesita y las demás ceden, sin cambiar el ancho de la tabla.
- `before-body.tex`: portada (`portada/portada-tomo1.pdf`), portadilla y
  página legal (licencias, versión, enlaces).

## Requisitos

LaTeX con LuaLaTeX y las fuentes. En Ubuntu:

```bash
sudo apt-get install texlive-latex-extra texlive-fonts-recommended \
  texlive-fonts-extra texlive-lang-spanish texlive-luatex lmodern
```

En Windows o Mac basta TinyTeX (`quarto install tinytex`); los paquetes que
falten se instalan solos en la primera compilación.

## Verificar márgenes

Para ver si algo se sale del margen, compilar con `-M keep-tex:true`, correr
`lualatex` dos veces sobre el `.tex` y buscar `Overfull \hbox` en el `.log`.
