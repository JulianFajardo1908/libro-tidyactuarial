const {chromium}=require('playwright');
(async()=>{const b=await chromium.launch();const D='/tmp/portada/';
for(const f of process.argv.slice(2)){const p=await b.newPage({viewport:{width:643,height:907},deviceScaleFactor:2});
await p.goto('file://'+D+f+'.html');await p.evaluate(()=>document.fonts.ready);await p.waitForTimeout(300);
await p.screenshot({path:D+f+'.png'});await p.pdf({path:D+f+'.pdf',width:'170mm',height:'240mm',printBackground:true});await p.close();}
await b.close();})();
