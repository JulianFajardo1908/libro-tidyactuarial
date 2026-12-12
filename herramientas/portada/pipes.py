import math,random,re
src=open('/tmp/portada/gen/espiral.py').read()
exec(src.split("mode=sys.argv")[0].replace("import math,random,sys","import math,random,sys"))
random.seed(11)
W,Hb=642.5,630
FUN=[c for c in CODE if c not in('|&gt;','%&gt;%')]
def vis(t): return len(re.sub(r'<[^>]+>','',t).replace('&gt;','>'))
lanes=[]
sizes=[7,8,9,10,11,13,15,18]
y=14; li=0
hero_y=None
while y<Hb+10:
    if hero_y is None and y>Hb*0.40:
        hero_y=y; y+=104; continue
    s=random.choice(sizes)
    op=0.22+0.6*(s-7)/13+random.uniform(-.05,.05)
    x=-random.uniform(0,120)
    toks=[]; xs=x
    first=True
    while xs<W+40:
        if not first:
            toks.append(('pipe','|&gt;' if random.random()>.1 else '%&gt;%'))
            xs+= (3 if True else 0)*s*0.6*1.33+14
        first=False
        if random.random()<.3: t=random.choice(FUN); toks.append(('fun',t)); xs+=vis(t)*0.6*s*0.8*1.33+14
        else: t=random.choice(M); toks.append(('m',t)); xs+=max(1.5,vis(t)*0.5)*s*1.33+14
    lanes.append((y,s,op,x,toks)); y+=s*1.33*1.55+random.uniform(4,14); li+=1
html_l=[]
for (y,s,op,x,toks) in lanes:
    parts=[]
    for kind,t in toks:
        if kind=='pipe': parts.append(f'<span class="mono" style="color:{ORO};font-weight:500;opacity:{min(1,op+.25):.2f}">{t}</span>')
        elif kind=='fun': parts.append(f'<span class="mono" style="font-size:.8em;color:#9EC3E6">{t}</span>')
        else: parts.append(f'<span class="m" style="color:{PAPEL}">{t}</span>')
    html_l.append(f'<div class="lane" style="top:{y:.0f}px;left:{x:.0f}px;font-size:{s}pt;opacity:{op:.2f}">{"".join(parts)}</div>')
hero=f'''<div class="lane" style="top:{hero_y+14:.0f}px;left:0;right:0;justify-content:center;gap:16px">
<span class="m" style="color:#F3DC92;font-size:42pt">ä<sub>{ang("n")}</sub></span>
<span class="mono" style="color:{ORO};font-weight:500;font-size:30pt">|&gt;</span>
<span class="mono" style="color:{PAPEL};font-size:12.5pt">a_angle(n = 10, i = 0.05, timing = "due")</span></div>
<div class="mono" style="position:absolute;top:{hero_y+70:.0f}px;left:0;right:0;text-align:center;font-size:10pt;color:#7FB89A;padding-left:150px">#&gt; 8.107822</div>'''
html=base+f"""
.c{{background:{PAPEL};color:{TINTA}}}
.blk{{position:absolute;left:0;right:0;top:0;height:{Hb}px;background:linear-gradient(180deg,#1A4369 0,{AZUL} 50%,#183E62 100%);overflow:hidden}}
.lane{{position:absolute;display:flex;align-items:baseline;gap:14px;white-space:nowrap;line-height:1}}
.band{{position:absolute;left:0;right:0;height:98px;background:linear-gradient(90deg,rgba(23,60,94,.0),rgba(23,60,94,.92) 18%,rgba(23,60,94,.92) 82%,rgba(23,60,94,0));border-top:.6pt solid rgba(184,134,11,.55);border-bottom:.6pt solid rgba(184,134,11,.55)}}
</style></head><body><div class="page c">
<div class="blk">{''.join(html_l)}
<div class="band" style="top:{hero_y-6:.0f}px"></div>{hero}</div>
<div class="sans" style="position:absolute;top:177mm;left:16mm;font-size:9.5pt;letter-spacing:.3em;color:{ROJO};font-weight:500">TOMO I · TEORÍA DEL INTERÉS</div>
<div class="serif" style="position:absolute;top:184mm;left:16mm;right:14mm;font-size:29pt;line-height:1.06;font-weight:500">Matemática actuarial<br>con R y tidyactuarial</div>
<div style="position:absolute;top:213mm;left:16mm;width:138mm;border-top:.5pt solid #D9DFE5"></div>
<div class="sans" style="position:absolute;top:218mm;left:16mm;font-size:12.5pt;letter-spacing:.12em;font-weight:500">JULIÁN MAURICIO FAJARDO</div>
</div></body></html>"""
open(D+'E-flujo-pipes.html','w').write(html)
