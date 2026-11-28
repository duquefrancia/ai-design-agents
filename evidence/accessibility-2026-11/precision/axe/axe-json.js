// Requiere: npm install playwright @axe-core/playwright (o NODE_PATH apuntando a ellos).
const { chromium } = require('playwright');
const { AxeBuilder } = require('@axe-core/playwright');
const fs=require('fs');const dir=process.argv[2], out=process.argv[3];
const TAGS=['wcag2a','wcag2aa','wcag21a','wcag21aa','wcag22aa'];
(async()=>{const b=await chromium.launch(process.env.CHROME_PATH?{executablePath:process.env.CHROME_PATH}:{});const c=await b.newContext({viewport:{width:390,height:844}});const p=await c.newPage();
const resumen=[];
for(const f of fs.readdirSync(dir).filter(x=>x.endsWith('.html')).sort()){
 await p.goto('file://'+dir+'/'+f);
 const r=await new AxeBuilder({page:p}).withTags(TAGS).analyze();
 fs.writeFileSync(out+'/'+f.replace('.html','.axe.json'),JSON.stringify(r,null,1));
 for(const k of ['violations','incomplete']) for(const v of r[k]) for(const n of v.nodes) resumen.push([f,k,v.id,n.target.join(' ')].join(' | '));
}
fs.writeFileSync(out+'/resumen.txt',resumen.join('\n')+'\n');
console.log(resumen.join('\n'));
await b.close();})();
