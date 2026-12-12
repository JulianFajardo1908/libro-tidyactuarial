import math,random,sys
exec(open('/tmp/portada/gen/gen.py').read().split("# ---------------- A:")[0])
random.seed(7)
ang=lambda x:f'<span class="ang">{x}</span>'
U=lambda x:f'<span class="up">{x}</span>'
bar=lambda x:f'<span style="display:inline-block;border-top:.06em solid currentColor;line-height:.72;padding-top:.06em">{x}</span>'
M=[ 'i','d','δ','v',f'v<sup>n</sup>',f'v<sup>t</sup>',f'i<sup>({U("")}m)</sup>',f'd<sup>({U("")}m)</sup>','a(t)',f'{U("A")}(t)','δ(t)',f'e<sup>δt</sup>',
 f'({U("1+")}i)<sup>t</sup>',f'{U("∑")}C<sub>j</sub>v<sup>t<sub style="font-size:.8em">j</sub></sup>',
 f'a<sub>{ang("n")}</sub>',f's<sub>{ang("n")}</sub>',f's̈<sub>{ang("n")}</sub>',f'a<sub>{ang("n")}</sub><sup>({U("")}k)</sup>',f'a<sub>{ang("∞")}</sub>',
 f'({U("I")}a)<sub>{ang("n")}</sub>',f'({U("D")}a)<sub>{ang("n")}</sub>',f'{bar("a")}<sub>{ang("n")}</sub>',f'{bar("s")}<sub>{ang("n")}</sub>',
 'L','B<sub>r</sub>','A<sub>r</sub>','R','j',f'K{U("=")}Rv<sup>N</sup>','P','C',f'D<sub>{U("mac")}</sub>',f'D<sub>{U("mod")}</sub>',f'C<sub>{U("mod")}</sub>',
 f"S′(i<sub>{U('0')}</sub>)",'s<sub>t</sub>','f<sub>t,u</sub>','v(t)',f'a<sub>{ang("N")}</sub>',f'ä<sub>{ang("n")}</sub>']
CODE=['|&gt;','%&gt;%','a_angle()','pv_flow()','bond_price()','amort_schedule()','forward_curve()','duration_cash_flow()','interest_equivalents()','s_angle()','irr_flow()','bootstrap_spot_curve()','annuity_geom()','fv_flow()','bond_ytm()','immunize_duration()','|&gt;','|&gt;','|&gt;','%&gt;%']
mode=sys.argv[1] if len(sys.argv)>1 else 'rot'
W,Hb=642.5,630  # blue block height px (~167mm)
cx,cy=W*0.60,Hb*0.42
GA=math.pi*(3-math.sqrt(5))
items=[]
import re
placed=[]
def vis(t): return len(re.sub(r'<[^>]+>','',t).replace('&gt;','>'))
cx,cy=W*0.52,Hb*0.47
N=520
SHORT=['|&gt;','|&gt;','|&gt;','%&gt;%','a_angle()','pv_flow()','bond_price()','s_angle()','irr_flow()','fv_flow()','bond_ytm()']
for k in range(3,N):
    r=11*k**0.62
    th=k*GA
    x=cx+r*math.cos(th); y=cy+r*math.sin(th)
    if x<-60 or x>W+60 or y<-50 or y>Hb+30: continue
    sz=6.5+0.55*k**0.5
    code = (k%5==0)
    if code:
        t=random.choice(SHORT if r<170 else CODE); cls='mono'; col=ORO if t in('|&gt;','%&gt;%') else '#9EC3E6'
        s_=sz*(1.25 if col==ORO else .72); w=vis(t)*0.6*s_*1.33
    else:
        t=random.choice(M); cls='m'; col=PAPEL; s_=sz; w=max(1.4,vis(t)*0.48)*s_*1.33
    h=s_*1.33
    rad=max(w,h)*0.5
    if any((x-px)**2+(y-py)**2<(rad*0.62+pr*0.62)**2 for px,py,pr in placed): continue
    if r<72: continue
    placed.append((x,y,rad))
    rot=math.degrees(th)+90
    if col==ORO: rot=0.0
    rot=((rot+180)%360)-180 if rot else 0
    if abs(rot)>90: rot=rot+180 if rot<0 else rot-180
    op=max(0.28,min(0.92,0.95-0.55*(r/420)+0.12*random.random()))
    items.append(f'<div class="{cls} g" style="left:{x:.1f}px;top:{y:.1f}px;font-size:{s_:.1f}pt;color:{col};opacity:{op:.2f};transform:translate(-50%,-50%) rotate({rot:.0f}deg)">{t}</div>')
# discount spiral line r=e^{...}
arms=[]
for arm in range(5):
    pts=[]
    for j in range(0,700):
        th=j*0.02; r=40*math.exp(0.16*th)
        if r>700: break
        ph=-th+arm*2*math.pi/5
        pts.append(f"{cx+r*math.cos(ph):.1f},{cy+r*math.sin(ph):.1f}")
    arms.append(f'<polyline points="{" ".join(pts)}" fill="none" stroke="{ORO}" stroke-width=".6" opacity=".28"/>')
for rr in (64,68,120,240,360):
    arms.append(f'<circle cx="{cx}" cy="{cy}" r="{rr}" fill="none" stroke="{PAPEL}" stroke-width=".4" opacity="{.35 if rr<60 else .08}"/>')
sp_svg="".join(arms)
html=base+f"""
.c{{background:{PAPEL};color:{TINTA}}}
.blk{{position:absolute;left:0;right:0;top:0;height:{Hb}px;background:radial-gradient(circle at {cx}px {cy}px,#28609A 0,{AZUL} 45%,#173C5E 100%);overflow:hidden}}
.g{{position:absolute;white-space:nowrap;line-height:1}}
</style></head><body><div class="page c">
<div class="blk">
<svg style="position:absolute;left:0;top:0" width="{W}" height="{Hb}">{sp_svg}</svg>
{''.join(items)}
<div style="position:absolute;left:{cx}px;top:{cy}px;transform:translate(-50%,-50%);width:132px;height:132px;border-radius:50%;background:radial-gradient(circle,#173C5E 0,#1d4a74 60%,rgba(31,78,121,0) 72%)"></div>
<div class="m" style="position:absolute;left:{cx}px;top:{cy}px;transform:translate(-46%,-58%);font-size:50pt;color:#F3DC92;line-height:1">ä<sub>{ang("n")}</sub></div>
</div>
<div class="sans" style="position:absolute;top:177mm;left:16mm;font-size:9.5pt;letter-spacing:.3em;color:{ROJO};font-weight:500">TOMO I · TEORÍA DEL INTERÉS</div>
<div class="serif" style="position:absolute;top:184mm;left:16mm;right:14mm;font-size:29pt;line-height:1.06;font-weight:500">Matemática actuarial<br>con R y tidyactuarial</div>
<div style="position:absolute;top:213mm;left:16mm;width:138mm;border-top:.5pt solid #D9DFE5"></div>
<div class="sans" style="position:absolute;top:218mm;left:16mm;font-size:12.5pt;letter-spacing:.12em;font-weight:500">JULIÁN MAURICIO FAJARDO</div>
</div></body></html>"""
open(D+f'D-espiral-{mode}.html','w').write(html)
