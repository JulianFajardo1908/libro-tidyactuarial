r"""Revisión estática de un capítulo del libro, con salida corta.

Uso:  python3 -I revisar.py capitulo.qmd [capitulo.html]

Sobre el .qmd: encabezado YAML, orden de las secciones fijas, etiquetas de
chunk repetidas, código de más de 78 caracteres, expresiones vetadas,
rótulos prohibidos, hexadecimales e índices de base en el código, y el
punto de multiplicación entre subíndices (cuenta los casos; se corrigen
con punto_subindices.py --aplicar). Con el HTML: auditorías en cero
(auditoria.py) y, si mathjax-full está instalado, checkmath.js.
Solo imprime lo que falla, con el número de línea.
"""
import os, re, subprocess, sys

AQUI = os.path.dirname(os.path.abspath(__file__))
HERR = os.environ.get("HERRAMIENTAS", AQUI)
qmd = sys.argv[1]
html = os.path.abspath(sys.argv[2]) if len(sys.argv) > 2 else None
lineas = open(qmd, encoding="utf-8").read().split("\n")
fallas = 0

def reporta(titulo, items, limite=12):
    global fallas
    if not items:
        return
    fallas += len(items)
    print(f"✗ {titulo}: {len(items)}")
    for it in items[:limite]:
        print("   ", it)
    if len(items) > limite:
        print(f"    … y {len(items) - limite} más")

# --- encabezado YAML: solo title
if lineas and lineas[0].strip() == "---":
    fin = lineas.index("---", 1)
    claves = [l.split(":")[0] for l in lineas[1:fin] if re.match(r"^\w", l)]
    reporta("YAML con claves distintas de title",
            [c for c in claves if c != "title"])

# --- zonas de código y de texto
en_r, en_cod, codigo, texto = False, False, [], []
for n, l in enumerate(lineas, 1):
    if re.match(r"^```\{r", l):
        en_r = True; continue
    if l.startswith("```"):
        if en_r: en_r = False
        else: en_cod = not en_cod
        continue
    (codigo if en_r else texto).append((n, l)) if not en_cod else None

# --- código
reporta("Líneas de código de más de 78 caracteres",
        [f"l. {n} ({len(l)})" for n, l in codigo if len(l) > 78])
reporta("Colores hexadecimales en el código (usar colores_libro)",
        [f"l. {n}" for n, l in codigo
         if re.search(r"[\"']#[0-9A-Fa-f]{6}[\"']", l)])
reporta("Índices de base tipo x[1] (usar pluck, first, filter…)",
        [f"l. {n}: {l.strip()[:60]}" for n, l in codigo
         if re.search(r"\w\[\s*-?\d+\s*\]|\w\[c\(", l)
         and not l.strip().startswith("#")])
etiquetas = {}
for n, l in enumerate(lineas, 1):
    m = re.match(r"^```\{r\s*([\w.-]+)?", l) or \
        re.match(r"^#\|\s*label:\s*([\w.-]+)", l)
    if m and m.group(1):
        etiquetas.setdefault(m.group(1), []).append(n)
reporta("Etiquetas de chunk repetidas",
        [f"{k}: l. {v}" for k, v in etiquetas.items() if len(v) > 1])

# --- texto
vetadas = [r"vale la pena", r"[Ee]n consecuencia", r"[Ll]a lectura",
           r"—", r"En resumen", r"Cabe destacar", r"[Ee]s crucial",
           r"juega un papel", r"en este contexto", r"no es solo",
           r"Esto concluye la demostración", r"Ejemplo desarrollado",
           r"SOA/FM", r"\*\*Paso \d+:", r"\bPaso \d+:",
           r"@(def|thm|eq)-", r"\b(sólo|éste|ésta|éstos|éstas)\b",
           r"\b[Cc]urtata\b", r"[Ee]speranza de vida",
           r"\?\.|!\.", r"\b[Ee]n conclusión\b"]
hall = []
for p in vetadas:
    for n, l in texto:
        if re.search(p, l):
            hall.append(f"l. {n} «{p}»: {l.strip()[:70]}")
reporta("Expresiones vetadas o rótulos prohibidos", hall)
# «Ojo» sin límite: es natural en la voz del autor (Julián, 9 dic. 2026)
sup = [n for n, l in texto if re.search(r"[Ss]upervivencia", l)]
if sup:
    print(f"! «supervivencia» {len(sup)} veces (en la parte II va "
          f"«sobrevida»; revisar si es cita o título): l. {sup[:8]}")
tit = [f"l. {n}: {l}" for n, l in texto
       if re.match(r"^#{2,4} (El|La|Los|Las|Un|Una) ", l)
       or re.match(r"^#{2,4} [Dd]e .+ a ", l)]
reporta("Títulos con artículo inicial o «de X a Y»", tit)

# --- estructura
fijas = ["Propósito del capítulo", "Perspectiva histórica",
         "Notación y convenciones", "Errores frecuentes",
         "Problemas tipo", "Ejercicios del capítulo",
         "Síntesis del capítulo", "Transición al capítulo siguiente"]
h2 = [(n, l[3:].strip()) for n, l in texto if l.startswith("## ")]
pos = []
for f in fijas:
    m = [i for i, (_, t) in enumerate(h2) if t.startswith(f)]
    pos.append(m[0] if m else None)
faltan = [f for f, p in zip(fijas, pos) if p is None]
reporta("Secciones fijas que faltan", faltan)
orden = [p for p in pos if p is not None]
if orden != sorted(orden):
    reporta("Secciones fijas fuera de orden", ["revisar con grep '^## '"])

# --- punto de multiplicación
ps = os.path.join(HERR, "punto_subindices.py")
if os.path.exists(ps):
    r = subprocess.run([sys.executable, "-I", ps, qmd],
                       capture_output=True, text=True)
    casos = [l for l in r.stdout.splitlines() if l.strip()
             and not re.match(r"^\d+ casos", l.strip())]
    if casos:
        print(f"✗ Punto de multiplicación entre subíndices: "
              f"{len(casos)} líneas de salida (corregir con "
              f"punto_subindices.py --aplicar)")
        for c in casos[:5]:
            print("   ", c[:90])
        fallas += 1

# --- HTML
if html:
    r = subprocess.run([sys.executable, "-I",
                        os.path.join(HERR, "auditoria.py"), html],
                       capture_output=True, text=True)
    sal = r.stdout.strip().splitlines()
    print("· Auditorías:", sal[-1] if sal else r.stderr.strip()[:200])
    for l in sal[:-1][:10]:
        print("   ", l[:110])
    if any("NONZERO" in l or "??" in l for l in sal):
        fallas += 1
    cm = os.path.join(HERR, "checkmath.js")
    try:
        env = dict(os.environ)
        env.setdefault("NODE_PATH", os.path.join(HERR, "node_modules"))
        r = subprocess.run(["node", cm, html], capture_output=True,
                           text=True, cwd=HERR, timeout=900, env=env)
        sal = r.stdout.strip().splitlines() or [r.stderr.strip()[:200]]
        print("· MathJax:", sal[-1])
        if r.returncode != 0:
            fallas += 1
        errs = [l for l in sal if l.startswith("ERROR")]
        for l in errs[:8]:
            print("   ", l[:110])
        fallas += len(errs)
    except Exception as e:
        print("· MathJax: no se pudo correr checkmath.js:", e)
    print("· Márgenes: correr aparte medir_formulas.py (necesita Chrome)")

print(f"\nResumen: {fallas} hallazgos" if fallas else "\nResumen: todo en cero")
