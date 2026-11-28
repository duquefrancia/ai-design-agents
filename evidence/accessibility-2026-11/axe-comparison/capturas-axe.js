// Capturas de S1.B: página con los nodos de axe marcados + panel con la regla. Uso: node capturas-axe.js <pantalla.html> <salida-axe.json> <carpeta-de-salida>; después se unen página y panel (ver LEEME.md).
const { chromium } = require('playwright');
const fs=require('fs');
const [page_, axeJson, out]=process.argv.slice(2);
const d=JSON.parse(fs.readFileSync(axeJson));
const SETS={
 '01-axe-violaciones':{title:'axe-core 4.14.1 · Violaciones (5 nodos)',color:'#C62828',
   items:d.violations.flatMap(v=>v.nodes.map(n=>({sel:n.target[0],rule:v.id,txt:(n.any[0]||n.all[0]||n.none[0]).message})))},
 '02-axe-superadas-y-pendientes':{title:'axe-core 4.14.1 · Reglas superadas y pendientes de revisar',color:'#1565C0',
   items:[
    ...['label','button-name','target-size','document-title'].map(id=>{const v=d.passes.find(p=>p.id===id);const n=v.nodes[0];const nota={label:'superada · no garantiza una etiqueta real',['document-title']:'superada · solo comprueba que exista',['button-name']:'superada · coincide con el agente',['target-size']:'superada · coincide con el agente'}[id];return {sel:n.target[0],rule:id+' · '+nota,txt:(n.any[0]||n.all[0]||{}).message||v.help}}),
    ...d.incomplete.flatMap(v=>v.nodes.map(n=>({sel:n.target[0],rule:v.id+' · revisar (incomplete)',txt:(n.any[0]||n.all[0]||n.none[0]).message})))]}
};
(async()=>{
 const b=await chromium.launch();const c=await b.newContext({viewport:{width:390,height:700},deviceScaleFactor:2});
 for(const [name,s] of Object.entries(SETS)){
  const p=await c.newPage();await p.goto('file://'+page_);
  await p.evaluate(({items,color})=>{const seen={};items.forEach((it,i)=>{if(it.sel==='html'||it.sel==='title')return;const el=document.querySelector(it.sel);if(!el)return;el.style.outline='3px solid '+color;el.style.outlineOffset='2px';const r=el.getBoundingClientRect();const k=seen[it.sel]=(seen[it.sel]||0)+1;const bd=document.createElement('div');bd.textContent=i+1;Object.assign(bd.style,{position:'absolute',left:(r.left+window.scrollX-12+(k-1)*24)+'px',top:(r.top+window.scrollY-12)+'px',background:color,color:'#fff',font:'bold 13px sans-serif',borderRadius:'12px',width:'22px',height:'22px',lineHeight:'22px',textAlign:'center',zIndex:99});document.body.appendChild(bd);});},{items:s.items,color:s.color});
  await p.screenshot({path:out+'/_'+name+'-pagina.png'});
  const rows=s.items.map((it,i)=>`<tr><td class=n style="background:${s.color}">${i+1}</td><td><b>${it.rule}</b><br><code>${it.sel}</code><br>${it.txt.replace(/</g,'&lt;')}</td></tr>`).join('');
  const q=await c.newPage();await q.setViewportSize({width:520,height:700});
  await q.setContent(`<html><body style="margin:0;font:14px -apple-system,Segoe UI,Roboto,sans-serif;color:#222;background:#fff;padding:16px"><h3 style="margin:0 0 4px">${s.title}</h3><div style="color:#555;font-size:12px;margin-bottom:10px">demo/pantalla-firma.html · etiquetas wcag2a, wcag2aa, wcag21a, wcag21aa, wcag22aa · vista 390 × 844 · 22 nov 2026</div><style>td{vertical-align:top;padding:6px;border-bottom:1px solid #ddd}.n{color:#fff;font-weight:bold;text-align:center;width:22px}code{font-size:12px;color:#444}</style><table style="border-collapse:collapse;width:100%">${rows}</table></body></html>`);
  await q.screenshot({path:out+'/_'+name+'-panel.png',fullPage:true});
 }
 await b.close();})();
