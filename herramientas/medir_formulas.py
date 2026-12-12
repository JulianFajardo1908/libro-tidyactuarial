"""Mide en Chrome headless qué fórmulas se salen de su columna.

Uso: python3 -I medir_formulas.py capitulo.html [ancho_ventana]

Hace una copia del HTML en la que MathJax se carga desde mathjax-full
(node_modules) y las fuentes Alegreya y Alegreya Sans se incrustan desde
@fontsource, porque la red no deja cargarlas. Después de que MathJax
compone el capítulo, compara el ancho de cada fórmula con el ancho del
bloque que la contiene y lista las que lo pasan.
"""
import base64, html, json, os, re, subprocess, sys, tempfile

AQUI = os.path.dirname(os.path.abspath(__file__))
MODULOS = os.path.join(AQUI, "node_modules")
MATHJAX = os.path.join(MODULOS, "mathjax-full", "es5", "tex-chtml-full.js")

entrada = sys.argv[1]
ancho_ventana = int(sys.argv[2]) if len(sys.argv) > 2 else 1700
src = open(entrada, encoding="utf-8").read()

# MathJax local
src = src.replace("https://cdn.jsdelivr.net/npm/mathjax@3/es5/tex-chtml-full.js",
                  "file://" + MATHJAX)
src = src.replace('<script src="https://cdnjs.cloudflare.com/polyfill/v3/'
                  'polyfill.min.js?features=es6"></script>', "")

# Fuentes del libro, incrustadas
caras = []
for familia, carpeta in [("Alegreya", "alegreya"),
                         ("Alegreya Sans", "alegreya-sans")]:
    for peso in (400, 500, 700):
        for estilo in ("normal", "italic"):
            f = os.path.join(MODULOS, "@fontsource", carpeta, "files",
                             f"{carpeta}-latin-{peso}-{estilo}.woff2")
            if not os.path.exists(f):
                continue
            b64 = base64.b64encode(open(f, "rb").read()).decode()
            caras.append(
                f"@font-face{{font-family:'{familia}';font-style:{estilo};"
                f"font-weight:{peso};src:url(data:font/woff2;base64,{b64})"
                f" format('woff2');}}")
estilo = "<style>" + "".join(caras) + "</style>"

medidor = r"""
<script>
window.addEventListener('load', function () {
  function medir() {
    if (!(window.MathJax && MathJax.startup && MathJax.startup.promise)) {
      return setTimeout(medir, 200);
    }
    setTimeout(function () {
      try {
      var salida = [];
      var doc = MathJax.startup.document;
      var n = 0;
      for (var item of doc.math) {
        n++;
        var raiz = item.typesetRoot;
        if (!raiz) continue;
        var math = raiz.querySelector('mjx-math') || raiz;
        var ancho = math.getBoundingClientRect().width;
        var bloque = raiz.closest('p, li, td, div.callout-body-container,'
                                  + ' div.callout-body, main, section');
        var cs = getComputedStyle(bloque);
        var disponible = bloque.clientWidth
          - parseFloat(cs.paddingLeft) - parseFloat(cs.paddingRight);
        var enRecuadro = !!raiz.closest('div.callout');
        var enTabla = !!raiz.closest('td, th');
        if (ancho > disponible + 0.5) {
          var h = raiz.closest('section');
          var titulo = h ? (h.querySelector('h2, h3, h4') || {}).textContent
                         : '';
          salida.push({display: item.display, ancho: Math.round(ancho),
                       disponible: Math.round(disponible),
                       recuadro: enRecuadro, tabla: enTabla,
                       seccion: (titulo || '').trim(),
                       tex: item.math.slice(0, 160)});
        }
      }
      var pre = document.createElement('pre');
      pre.id = 'medidas-formulas';
      pre.textContent = JSON.stringify({total: n, fuera: salida});
      document.body.appendChild(pre);
      } catch (e) {
        var pe = document.createElement('pre');
        pe.id = 'medidas-formulas';
        pe.textContent = JSON.stringify({error: String(e)});
        document.body.appendChild(pe);
      }
    }, 30000);                         // espera a MathJax y a las fuentes
  }
  medir();
});
</script>
"""
src = src.replace("</head>", estilo + "</head>", 1)
src = src.replace("</body>", medidor + "</body>", 1)

tmp = tempfile.NamedTemporaryFile("w", suffix=".html", delete=False,
                                  encoding="utf-8", dir=AQUI)
tmp.write(src)
tmp.close()

res = subprocess.run(
    ["google-chrome", "--headless=new", "--no-sandbox", "--disable-gpu",
     "--allow-file-access-from-files", f"--window-size={ancho_ventana},1000",
     "--virtual-time-budget=120000", "--dump-dom", "file://" + tmp.name],
    capture_output=True, text=True, timeout=600)
os.unlink(tmp.name)
m = re.search(r'<pre[^>]*id="medidas-formulas"[^>]*>(.*?)</pre>',
              res.stdout, re.S)
if not m:
    print("No se obtuvo la medición.")
    print(res.stderr[-2000:])
    sys.exit(1)
datos = json.loads(html.unescape(m.group(1)))
if "error" in datos:
    print("Error en el medidor:", datos["error"])
    sys.exit(1)
print("fórmulas medidas:", datos["total"], " fuera del margen:",
      len(datos["fuera"]))
for f in datos["fuera"]:
    tipo = "display" if f["display"] else "inline"
    lugar = " (recuadro)" if f["recuadro"] else ""
    lugar += " (tabla)" if f["tabla"] else ""
    print(f"- {tipo}{lugar} {f['ancho']} px de {f['disponible']} px | "
          f"{f['seccion']}\n    {f['tex']}")
