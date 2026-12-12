import sys, re, html
from html.parser import HTMLParser
src=open(sys.argv[1],encoding='utf-8').read()
# extract tables
tables=re.findall(r'<table.*?</table>', src, flags=re.S)
def cells(row): return [html.unescape(re.sub(r'<.*?>','',c)).strip() for c in re.findall(r'<t[hd][^>]*>(.*?)</t[hd]>', row, flags=re.S)]
bad=0; n=0
for t in tables:
    cap=re.search(r'<caption[^>]*>(.*?)</caption>', t, flags=re.S)
    cap=html.unescape(re.sub(r'<.*?>','',cap.group(1))).strip() if cap else ''
    rows=re.findall(r'<tr.*?</tr>', t, flags=re.S)
    hdr=cells(rows[0]) if rows else []
    if hdr and hdr[-1]=='Diferencia absoluta':
        n+=1
        for r in rows[1:]:
            c=cells(r)
            try: v=float(c[-1])
            except: print("??",cap,c); continue
            if abs(v)>1e-6: bad+=1; print("NONZERO", cap, c)
print("tablas de auditoría:", n, " filas no nulas:", bad)
