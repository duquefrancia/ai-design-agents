const { chromium, webkit } = require('playwright');
// Uso: node comprobar-caso-a.js <ruta absoluta a pantalla-firma.html>  (requiere playwright)
const page_=process.argv[2];
async function run(bt,name){
 let b; try{ b=await bt.launch(); }catch(e){ console.log(name,'NO DISPONIBLE:',e.message.split('\n')[0]); return; }
 console.log('==',name,b.version());
 for (const w of [390,320]){
  const c=await b.newContext({viewport:{width:w,height:844}}); const p=await c.newPage(); await p.goto('file://'+page_);
  if(name==='chromium' && w===390){
   const s=await c.newCDPSession(p); await s.send('Accessibility.enable');
   const {nodes}=await s.send('Accessibility.getFullAXTree');
   for(const n of nodes){ const r=n.role&&n.role.value; if(['textbox','button','link','heading','RootWebArea','StaticText'].includes(r)&&r!=='StaticText'){
     const props=(n.properties||[]).filter(x=>['invalid','required','focusable','focused'].includes(x.name)).map(x=>x.name+'='+JSON.stringify(x.value.value));
     const src=(n.name&&n.name.sources||[]).filter(x=>x.value||x.attributeValue).map(x=>(x.type+':'+(x.attribute||x.nativeSource||'')+'='+JSON.stringify((x.value&&x.value.value)||(x.attributeValue&&x.attributeValue.value))+(x.superseded?'(superseded)':'')));
     console.log(r,'| name=',JSON.stringify(n.name&&n.name.value),'| desc=',JSON.stringify(n.description&&n.description.value),'|',props.join(' '),'| fuentes:',src.join(' ; '));
   }}
  }
  const g=await p.evaluate(()=>{const q=s=>{const e=document.querySelector(s);const r=e.getBoundingClientRect();return {s,x:+r.left.toFixed(1),y:+r.top.toFixed(1),w:+r.width.toFixed(1),h:+r.height.toFixed(1)}};
    return ['.icon-btn','.top span','input.code','.btn','a.link'].map(q)});
  console.log('viewport',w, JSON.stringify(g));
  if(name==='chromium'&&w===390){
    await p.keyboard.press('Tab'); await p.keyboard.press('Tab');
    const f=await p.evaluate(()=>{const a=document.activeElement;const cs=getComputedStyle(a);return {el:a.className,outline:cs.outlineStyle+' '+cs.outlineWidth,caret:cs.caretColor,color:cs.color,border:cs.borderColor,ph:getComputedStyle(a,'::placeholder').color,validity:a.validity.valid,ariaInvalid:a.getAttribute('aria-invalid')}});
    console.log('foco tras 2 Tab:',JSON.stringify(f));
    
  }
  await c.close();
 }
 await b.close();
}
(async()=>{await run(chromium,'chromium'); await run(webkit,'webkit');})();
