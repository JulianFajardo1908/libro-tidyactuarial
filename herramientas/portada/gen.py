import math
D='/tmp/portada/'
fonts=open(D+'fonts/local.css').read().replace('src: url(f','src: url(fonts/f')
PAPEL='#FCFDFB';TINTA='#1C2430';AZUL='#1F4E79';ORO='#B8860B';VERDE='#2E6B4F';ROJO='#9B2335'
v=1/1.05
a10=sum(v**t for t in range(1,11))
base=f"""<!DOCTYPE html><html lang="es"><head><meta charset="utf-8"><style>
{fonts}
@page{{size:170mm 240mm;margin:0}}
html,body{{margin:0;padding:0}}
.page{{width:170mm;height:240mm;position:relative;overflow:hidden;box-sizing:border-box}}
.serif{{font-family:'Alegreya',serif}} .sans{{font-family:'Alegreya Sans',sans-serif}} .mono{{font-family:'IBM Plex Mono',monospace}}
.m{{font-family:'Alegreya',serif;font-style:italic;font-variant-numeric:lining-nums}} body{{font-variant-numeric:lining-nums}}
.ang{{font-style:italic;border-top:.075em solid currentColor;border-right:.075em solid currentColor;padding:.02em .1em 0 .06em;line-height:1;display:inline-block}}
sub{{font-size:.62em;vertical-align:-.28em}} sup{{font-size:.62em;vertical-align:.55em}}
.up{{font-style:normal}}
"""
def guilloche(cx,cy,R,r,d,n=1800,turns=None,scale=1.0):
    # hypotrochoid
    k=r/math.gcd(int(R),int(r))
    T=2*math.pi*(turns or k)
    pts=[]
    for j in range(n+1):
        t=T*j/n
        x=(R-r)*math.cos(t)+d*math.cos((R-r)/r*t)
        y=(R-r)*math.sin(t)-d*math.sin((R-r)/r*t)
        pts.append(f"{cx+x*scale:.2f},{cy+y*scale:.2f}")
    return "M"+" L".join(pts)+"Z"
def wave_band(y0,amp,period,w,phase,n=400):
    pts=[]
    for j in range(n+1):
        x=w*j/n
        y=y0+amp*math.sin(2*math.pi*x/period+phase)
        pts.append(f"{x:.2f},{y:.2f}")
    return "M"+" L".join(pts)

# ---------------- A: Título valor ----------------
W,H=642.5,907
ros=[]
for k,(R,r,d,c,op) in enumerate([(100,35,42,AZUL,.5),(100,25,30,AZUL,.4),(90,30,38,ORO,.65),(80,16,22,VERDE,.35),(64,8,12,AZUL,.3)]):
    ros.append(f'<path d="{guilloche(0,0,R,r,d,n=4000)}" fill="none" stroke="{c}" stroke-width="0.45" opacity="{op}"/>')
rosette="\n".join(ros)
bands=[]
for j in range(14):
    bands.append(f'<path d="{wave_band(18+j*1.6,6,58,W,j*.35)}" fill="none" stroke="{AZUL}" stroke-width=".35" opacity=".35"/>')
    bands.append(f'<path d="{wave_band(18+j*1.6,6,58,W,-j*.35+1.2)}" fill="none" stroke="{ORO}" stroke-width=".3" opacity=".35"/>')
bandsvg="\n".join(bands)
A=base+f"""
.a{{background:{PAPEL};color:{TINTA}}}
.frame{{position:absolute;inset:9mm;border:1.2pt solid {AZUL}}}
.frame2{{position:absolute;inset:10.6mm;border:.4pt solid {AZUL}}}
.micro{{position:absolute;left:10.6mm;right:10.6mm;font-family:'IBM Plex Mono';font-size:4.2pt;letter-spacing:.06em;color:{AZUL};opacity:.55;white-space:nowrap;overflow:hidden;text-align:center}}
</style></head><body><div class="page a">
<svg style="position:absolute;left:10.6mm;top:14mm" width="{W-80}" height="60">{bandsvg}</svg>
<svg style="position:absolute;left:10.6mm;bottom:22mm;transform:scaleY(-1)" width="{W-80}" height="60">{bandsvg}</svg>
<div class="frame"></div><div class="frame2"></div>
<div class="micro" style="top:11.6mm">{(' vⁿ · (1+i)ⁿ · δ = ln(1+i) · d = iv · ä = (1+i)a · '*12)}</div>
<div class="micro" style="bottom:11.6mm">{(' a_angle() · s_angle() · pv_flow() · bond_price() · amort_schedule() · duration_cash_flow() · '*8)}</div>
<div class="sans" style="position:absolute;top:36mm;left:0;right:0;text-align:center;font-size:9.5pt;letter-spacing:.32em;color:{ROJO};font-weight:500">TOMO I · TEORÍA DEL INTERÉS</div>
<div class="serif" style="position:absolute;top:47mm;left:18mm;right:18mm;text-align:center;font-size:31pt;line-height:1.08;font-weight:500;letter-spacing:-.005em">Matemática actuarial<br><span style="font-size:22pt;font-style:italic;font-weight:400">con</span> R <span style="font-size:22pt;font-style:italic;font-weight:400">y</span> tidyactuarial</div>
<div style="position:absolute;top:84mm;left:50%;width:44mm;margin-left:-22mm;border-top:.6pt solid {ORO}"></div>
<svg style="position:absolute;left:50%;top:92mm;margin-left:-110px" width="220" height="220" viewBox="-110 -110 220 220">
 {rosette}
 <circle r="47" fill="{PAPEL}" stroke="{ORO}" stroke-width="1.2"/><circle r="43.5" fill="none" stroke="{ORO}" stroke-width=".4"/>
</svg>
<div class="m" style="position:absolute;top:110.5mm;left:0;right:0;text-align:center;font-size:36pt;color:{AZUL};line-height:1">ä<sub><span class="ang" style="font-size:.9em">n</span></sub></div>
<div class="mono" style="position:absolute;top:160mm;left:0;right:0;text-align:center;font-size:8.6pt;color:{TINTA}">
<span style="color:{AZUL}">rep</span>(1, 10) <span style="color:{ORO};font-weight:500">|&gt;</span> <span style="color:{AZUL}">pv_flow</span>(i = 0.05, t = 1:10)<br>
<span style="color:{VERDE}">#&gt; {a10:.6f}</span></div>
<div class="m" style="position:absolute;top:174mm;left:0;right:0;text-align:center;font-size:12pt;color:{TINTA}">
a<sub><span class="ang">10</span></sub> <span class="up">=</span> <span class="up">∑</span> v<sup>t</sup> <span class="up">=</span> <span class="up">(1 − </span>v<sup class="up">10</sup><span class="up">)</span> / i</div>
<div class="sans" style="position:absolute;bottom:34mm;left:0;right:0;text-align:center;font-size:13pt;letter-spacing:.14em;font-weight:500">JULIÁN MAURICIO FAJARDO</div>
</div></body></html>"""
open(D+'A-titulo-valor.html','w').write(A)

# ---------------- B: Diagrama de tiempo (oscuro) ----------------
bars=[]; x0=40; dx=50; base_y=150; hgt=110
for t in range(0,11):
    x=x0+t*dx
    bars.append(f'<line x1="{x}" y1="{base_y}" x2="{x}" y2="{base_y+6}" stroke="{PAPEL}" stroke-width="1" opacity=".7"/>')
    bars.append(f'<text x="{x}" y="{base_y+20}" fill="{PAPEL}" opacity=".7" font-family="IBM Plex Mono" font-size="10" text-anchor="middle">{t}</text>')
    if t>=1:
        h=hgt*v**t
        bars.append(f'<rect x="{x-9}" y="{base_y-hgt}" width="18" height="{hgt}" fill="none" stroke="{PAPEL}" stroke-width=".6" opacity=".35" stroke-dasharray="2 2"/>')
        bars.append(f'<rect x="{x-9}" y="{base_y-h}" width="18" height="{h}" fill="{ORO}" opacity="{0.55+0.45*v**t:.2f}"/>')
bars.append(f'<line x1="{x0-15}" y1="{base_y}" x2="{x0+10*dx+20}" y2="{base_y}" stroke="{PAPEL}" stroke-width="1.2"/>')
# discount curve
pts=" ".join(f"{x0+s/10*dx:.1f},{base_y-hgt*v**(s/10):.1f}" for s in range(0,101))
bars.append(f'<polyline points="{pts}" fill="none" stroke="#E9D9A6" stroke-width="1.3"/>')
bsvg="\n".join(bars)
B=base+f"""
.b{{background:{TINTA};color:{PAPEL}}}
.code{{white-space:nowrap;background:#141A23;border-left:2.5pt solid {ORO};padding:4.5mm 6mm;font-family:'IBM Plex Mono';font-size:8.4pt;line-height:1.6;color:#D7DEE6}}
.fn{{color:#8FB8DE}} .op{{color:{ORO};font-weight:500}} .num{{color:#E9D9A6}} .out{{color:#7FB89A}} .cm{{color:#6B7787}}
</style></head><body><div class="page b">
<div style="position:absolute;top:0;left:0;right:0;height:3.2mm;background:{AZUL}"></div>
<div style="position:absolute;top:3.2mm;left:0;right:0;height:.8mm;background:{ORO}"></div>
<div class="sans" style="position:absolute;top:20mm;left:17mm;font-size:9.5pt;letter-spacing:.3em;color:{ORO};font-weight:500">TOMO I</div>
<div class="serif" style="position:absolute;top:27mm;left:17mm;right:17mm;font-size:33pt;line-height:1.05;font-weight:500">Matemática actuarial<br>con R y tidyactuarial</div>
<div class="sans" style="position:absolute;top:56mm;left:17mm;font-size:15pt;font-weight:300;letter-spacing:.02em;color:#C9D3DE">Teoría del interés</div>
<svg style="position:absolute;top:76mm;left:10mm" width="580" height="190">
<text x="{x0+5}" y="18" fill="#E9D9A6" font-family="Alegreya" font-style="italic" font-size="15">v<tspan font-size="10" dy="-6">t</tspan></text>
{bsvg}</svg>
<div class="m" style="position:absolute;top:131mm;left:17mm;right:17mm;font-size:19pt;color:{PAPEL}">
a<sub><span class="ang">10</span></sub><span class="up"> = </span>v<span class="up"> + </span>v<sup class="up">2</sup><span class="up"> + ⋯ + </span>v<sup class="up">10</sup><span class="up"> = </span><span style="display:inline-block;vertical-align:middle;text-align:center;font-size:.8em;line-height:1.15"><span style="display:block;border-bottom:.6pt solid {PAPEL};padding:0 .2em"><span class="up">1 − </span>v<sup class="up">10</sup></span><span style="display:block">i</span></span><span class="up"> = </span><span class="up" style="color:#E9D9A6">{a10:.4f}</span></div>
<div class="code" style="position:absolute;top:156mm;left:17mm;right:17mm">
<span class="cm"># con pipes y tidyactuarial: el mismo número</span><br>
<span class="fn">tibble</span>(t = <span class="num">1</span>:<span class="num">10</span>) <span class="op">|&gt;</span><br>
&nbsp;&nbsp;<span class="fn">mutate</span>(v_t = <span class="num">1.05</span>^-t) <span class="op">|&gt;</span><br>
&nbsp;&nbsp;<span class="fn">summarise</span>(a_n = <span class="fn">sum</span>(v_t))&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<span class="out">#&gt; {a10:.4f}</span><br>
<span class="fn">a_angle</span>(n = <span class="num">10</span>, i = <span class="num">0.05</span>)&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<span class="out">#&gt; {a10:.4f}</span></div>
<div class="sans" style="position:absolute;bottom:17mm;left:17mm;font-size:12.5pt;letter-spacing:.12em;font-weight:500">JULIÁN MAURICIO FAJARDO</div>
<div class="m" style="position:absolute;bottom:16mm;right:17mm;font-size:12pt;color:#8FB8DE">δ <span class="up">= ln(1 + </span>i<span class="up">)</span></div>
</div></body></html>"""
open(D+'B-diagrama-tiempo.html','w').write(B)

# ---------------- C: Tipográfica con el pipe ----------------
glyphs=[
 ('v<sup>n</sup>',14,12,44,.9),('δ',72,6,52,.6),('i<sup>(m)</sup>',122,14,36,.75),
 ('s<sub>t</sub>',12,54,40,.55),('s<sub><span class="ang">n</span></sub>',126,54,40,.8),
 ('(<span class="up">1+</span>i)<sup>t</sup>',8,90,30,.6),('<span class="up">D</span><sub class="up">mac</sub>',124,90,32,.5),
 ('f<sub>t,u</sub>',14,110,34,.6),('(<span class="up">I</span>a)<sub><span class="ang">n</span></sub>',122,112,28,.65),
]
gl="\n".join(f'<div class="m" style="position:absolute;left:{x}mm;top:{y}mm;font-size:{s}pt;opacity:{o};color:{PAPEL}">{g}</div>' for g,x,y,s,o in glyphs)
# spot/forward curves near bottom of blue block
def curve(f,y0,sc):
    return " ".join(f"{x:.1f},{y0-sc*f(x/W*30):.1f}" for x in [W*j/120 for j in range(121)])
spot=lambda t:0.03+0.025*(1-math.exp(-t/6))
fwd=lambda t:0.03+0.025*(1-math.exp(-t/6))+0.025*(t/6)*math.exp(-t/6)
def cpts(f):
    return " ".join(f"{W*j/120:.1f},{90-(f(30*j/120)-0.025)*2300:.1f}" for j in range(121))
cs=f'<polyline points="{cpts(spot)}" fill="none" stroke="{PAPEL}" stroke-width="1.4" opacity=".85"/><polyline points="{cpts(fwd)}" fill="none" stroke="{ORO}" stroke-width="1.6" stroke-dasharray="6 3"/>'
C=base+f"""
.c{{background:{PAPEL};color:{TINTA}}}
</style></head><body><div class="page c">
<div style="position:absolute;left:0;right:0;top:0;height:162mm;background:{AZUL}"></div>
{gl}
<div class="m" style="position:absolute;left:44mm;top:30mm;font-size:124pt;color:{PAPEL};line-height:1">ä<sub><span class="ang" style="border-width:.05em">n</span></sub></div>
<div class="mono" style="position:absolute;left:0;right:0;top:78mm;text-align:center;font-size:138pt;color:{ORO};font-weight:500;letter-spacing:-.08em;line-height:1;opacity:.95">|&gt;</div>
<svg style="position:absolute;left:0;top:136mm" width="{W}" height="100">{cs}</svg>
<div class="sans" style="position:absolute;top:153mm;left:16mm;font-size:7.5pt;letter-spacing:.12em;color:#C9D3DE">CURVA SPOT  ·  <span style="color:{ORO}">CURVA FORWARD</span></div>
<div class="sans" style="position:absolute;top:171mm;left:16mm;font-size:9.5pt;letter-spacing:.3em;color:{ROJO};font-weight:500">TOMO I · TEORÍA DEL INTERÉS</div>
<div class="serif" style="position:absolute;top:178mm;left:16mm;right:14mm;font-size:29pt;line-height:1.06;font-weight:500">Matemática actuarial<br>con R y tidyactuarial</div>
<div class="mono" style="position:absolute;top:205mm;left:16mm;font-size:8.2pt;color:{TINTA}">bonos <span style="color:{ORO};font-weight:500">|&gt;</span> <span style="color:{AZUL}">bootstrap_spot_curve</span>() <span style="color:{ORO};font-weight:500">|&gt;</span> <span style="color:{AZUL}">forward_curve</span>()</div>
<div style="position:absolute;top:214mm;left:16mm;width:136mm;border-top:.5pt solid #D9DFE5"></div>
<div class="sans" style="position:absolute;top:219mm;left:16mm;font-size:12.5pt;letter-spacing:.12em;font-weight:500">JULIÁN MAURICIO FAJARDO</div>
</div></body></html>"""
open(D+'C-tipografica-pipe.html','w').write(C)
print(a10, a10*1.05)

# ---------------- C2: Tabla de notación (fondo ordenado por capítulo) ----------------
ang=lambda x:f'<span class="ang">{x}</span>'
bar=lambda x:f'<span style="display:inline-block;border-top:.06em solid currentColor;line-height:.72;padding-top:.06em">{x}</span>'
U=lambda x:f'<span class="up">{x}</span>'
rows=[
 ('01','Tasas de interés',['i','d','δ',f'i<sup>({U("")}m)</sup>'],'interest_equivalents()'),
 ('02','Ecuaciones de valor',[f'a(t)',f'{U("∑")} C<sub>j</sub> v<sup>t<sub style="font-size:.8em">j</sub></sup>','v<sup>n</sup>'],'pv_flow()'),
 ('03','Anualidades ciertas',[f'a<sub>{ang("n")}</sub>',f'<span class="hero">ä<sub>{ang("n")}</sub></span>',f's<sub>{ang("n")}</sub>',f'a<sub>{ang("n")}</sub><sup>({U("")}k)</sup>'],'a_angle()'),
 ('04','Anualidades variables y continuas',[f'({U("I")}a)<sub>{ang("n")}</sub>',f'({U("D")}a)<sub>{ang("n")}</sub>',f'{bar("a")}<sub>{ang("n")}</sub>',f'{bar("s")}<sub>{ang("n")}</sub>'],'annuity_arith()'),
 ('05','Amortización de préstamos',[f'L {U("=")} R a<sub>{ang("N")}</sub>','B<sub>r</sub>','A<sub>r</sub>'],'amort_schedule()'),
 ('06','Bonos',[f'K {U("=")} Rv<sup>N</sup>',f'P {U("=")} R {U("+")} (C {U("−")} Rj)a<sub>{ang("N")}</sub>'],'bond_price()'),
 ('07','Duración, convexidad e inmunización',[f'D<sub>{U("mac")}</sub>',f'D<sub>{U("mod")}</sub>',f'C<sub>{U("mod")}</sub>',f"S′(i<sub>{U('0')}</sub>){U('=0')}"],'duration_cash_flow()'),
 ('08','Curvas spot y forward',['s<sub>t</sub>','f<sub>t,u</sub>',f'v(t) {U("=")} (1{U("+")}s<sub>t</sub>)<sup>{U("−")}t</sup>'],'forward_curve()'),
]
rh="".join(f'''<div class="row">
 <div class="lab"><div class="num">{n}</div><div class="cap">{c}</div></div>
 <div class="sym">{"".join(f'<span class="m s">{g}</span>' for g in gs)}</div>
 <div class="fn"><span class="pipe">|&gt;</span> {f}</div></div>''' for n,c,gs,f in rows)
C2=base+f"""
.c{{background:{PAPEL};color:{TINTA}}}
.blk{{position:absolute;left:0;right:0;top:0;height:166mm;background:{AZUL};padding:11mm 9mm 0 10mm;box-sizing:border-box}}
.row{{display:flex;align-items:center;height:17.6mm;border-top:.4pt solid rgba(252,253,251,.16)}}
.row:last-child{{border-bottom:.4pt solid rgba(252,253,251,.16)}}
.lab{{width:27mm;flex:none}}
.num{{font-family:'Alegreya Sans';font-weight:300;font-size:17pt;color:{ORO};line-height:1}}
.cap{{font-family:'Alegreya Sans';font-size:6.3pt;letter-spacing:.08em;text-transform:uppercase;color:#BFCBD8;line-height:1.2;margin-top:1mm;padding-right:2mm}}
.sym{{flex:1;display:flex;justify-content:space-around;align-items:center;color:{PAPEL}}}
.s{{font-size:18pt;opacity:.9;white-space:nowrap}}
.hero{{color:#F0D78A;font-size:1.45em}}
.fn{{width:45mm;flex:none;text-align:left;padding-left:2mm;font-family:'IBM Plex Mono';font-size:7.6pt;color:#CFE0F0;white-space:nowrap}}
.pipe{{color:{ORO};font-weight:500;font-size:1.25em}}
</style></head><body><div class="page c">
<div class="blk">{rh}</div>
<div class="sans" style="position:absolute;top:176mm;left:16mm;font-size:9.5pt;letter-spacing:.3em;color:{ROJO};font-weight:500">TOMO I · TEORÍA DEL INTERÉS</div>
<div class="serif" style="position:absolute;top:183mm;left:16mm;right:14mm;font-size:29pt;line-height:1.06;font-weight:500">Matemática actuarial<br>con R y tidyactuarial</div>
<div style="position:absolute;top:212mm;left:16mm;width:138mm;border-top:.5pt solid #D9DFE5"></div>
<div class="sans" style="position:absolute;top:217mm;left:16mm;font-size:12.5pt;letter-spacing:.12em;font-weight:500">JULIÁN MAURICIO FAJARDO</div>
</div></body></html>"""
open(D+'C2-tabla-notacion.html','w').write(C2)
