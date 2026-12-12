import sys, re, html
src=open(sys.argv[1],encoding='utf-8').read()
for t in re.findall(r'<table.*?</table>', src, flags=re.S):
    cap=re.search(r'<caption[^>]*>(.*?)</caption>', t, flags=re.S)
    print("##", html.unescape(re.sub(r'<.*?>','',cap.group(1))).strip() if cap else '')
    for r in re.findall(r'<tr.*?</tr>', t, flags=re.S):
        print("  | "+" | ".join(html.unescape(re.sub(r'<.*?>','',c)).strip() for c in re.findall(r'<t[hd][^>]*>(.*?)</t[hd]>', r, flags=re.S)))
