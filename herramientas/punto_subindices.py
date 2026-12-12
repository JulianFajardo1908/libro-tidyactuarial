r"""Punto de multiplicación entre subíndices (regla del libro, 7 dic. 2026).

Lista los productos en que un símbolo con subíndice a la derecha va seguido
de uno con subíndice a la izquierda ({}_), como p_{x+t}\,{}_{t+1}V, y con
--aplicar los reemplaza por p_{x+t}\cdot{}_{t+1}V. Los casos con un
superíndice antes del subíndice izquierdo (v^k\,{}_kp_x) no se tocan.

Uso, desde trabajo/:  python3 -I ../herramientas/punto_subindices.py capitulo.qmd [--aplicar]
"""
import re, sys

def choques(texto):
    for m in re.finditer(r"\{\}_", texto):
        j = m.start()
        k = j
        while True:                          # salta \, y espacios hacia atrás
            if texto[max(0, k - 2):k] == "\\,": k -= 2
            elif k > 0 and texto[k - 1] == " ": k -= 1
            else: break
        if k == 0: continue
        c = texto[k - 1]
        if c == "}":                         # grupo {...} con llaves anidadas
            prof, a = 0, k - 1
            while a >= 0:
                if texto[a] == "}": prof += 1
                elif texto[a] == "{":
                    prof -= 1
                    if prof == 0: break
                a -= 1
            antes = texto[a - 1] if a > 0 else ""
        elif c.isalnum():
            antes = texto[k - 2] if k > 1 else ""
        else:
            continue
        if antes == "_":
            yield k, j                       # reemplazar texto[k:j] por \cdot

archivo = sys.argv[1]
texto = open(archivo, encoding="utf-8").read()
casos = list(choques(texto))
if "--aplicar" in sys.argv:
    for k, j in reversed(casos):
        texto = texto[:k] + "\\cdot" + texto[j:]
    open(archivo, "w", encoding="utf-8").write(texto)
    print(len(casos), "productos con \\cdot")
else:
    for k, j in casos:
        n = texto.count("\n", 0, k) + 1
        print(n, "|", texto[max(0, k - 28):j + 14].replace("\n", " "))
    print(len(casos), "casos")
