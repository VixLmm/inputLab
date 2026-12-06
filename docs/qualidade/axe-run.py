"""Auditoria axe-core das páginas do InputLab (relatório: docs/qualidade/axe-2026-12-05.md).
Uso, na raiz do repositório:
  npm install --no-save axe-core@4
  pip install playwright && playwright install chrome
  python3 -m http.server 8765 &      # serve o site
  python3 docs/qualidade/axe-run.py
"""
import json, sys
from playwright.sync_api import sync_playwright
axe=open("node_modules/axe-core/axe.min.js",encoding="utf-8").read()
pages=["index.html","lab.html","login.html","contato.html","glossario.html","overlay.html"]
views=[("desktop",{"width":1280,"height":900}),("celular",{"width":375,"height":812})]
themes=["light","dark"]
rows=[];detail=[]
with sync_playwright() as p:
    b=p.chromium.launch(channel="chrome",headless=True,args=["--no-sandbox"])
    for pg in pages:
        for vn,vs in views:
            for th in themes:
                ctx=b.new_context(viewport=vs,color_scheme=th)
                page=ctx.new_page()
                page.route("**/*",lambda r: r.continue_() if r.request.url.startswith("http://localhost:8765") else r.abort())
                page.goto("http://localhost:8765/"+pg,wait_until="load")
                page.evaluate("t=>document.documentElement.setAttribute('data-bs-theme',t)",th)
                page.wait_for_timeout(400)
                page.evaluate(axe)
                res=page.evaluate("""()=>axe.run(document,{runOnly:{type:'tag',values:['wcag2a','wcag2aa','wcag21a','wcag21aa','wcag22aa']}})""")
                v=res["violations"]
                rows.append((pg,vn,th,len(v),sum(len(x["nodes"]) for x in v),len(res["incomplete"]),res["testEngine"]["version"])); detail.extend(("INC",pg,vn,th,x["id"],len(x["nodes"])) for x in res["incomplete"])
                for x in v:
                    detail.append((pg,vn,th,x["id"],x["impact"],len(x["nodes"]),x["nodes"][0]["target"],x["help"]))
                ctx.close()
    b.close()
for r in rows: print(r)
print("--- violações")
for d in detail: print(d)
