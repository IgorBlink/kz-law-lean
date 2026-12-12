'use strict';
const {chromium}=require('playwright'),assert=require('node:assert/strict');
const path=require('node:path'),{pathToFileURL}=require('node:url');
(async()=>{
 const browser=await chromium.launch({executablePath:process.env.CHROMIUM_PATH||undefined});
 try{
  const p=await browser.newPage({viewport:{width:1280,height:952}});
  const errors=[];
  p.on('request',r=>{if(!r.url().startsWith('file:'))errors.push(r.url())});
  p.on('pageerror',e=>errors.push(e.message));
  p.on('console',m=>{if(m.type()==='error')errors.push(m.text())});
  p.setDefaultTimeout(5000);
  const url=pathToFileURL(process.env.PAGE||'docs/ru.html').href;
  const go=async(frag,sel)=>{
   await p.goto(url+'#'+frag);await p.waitForSelector(sel);
   await p.waitForFunction(t=>location.hash==='#'+t,frag);
   assert.equal(await p.evaluate(()=>document.documentElement.scrollWidth<=innerWidth),true,frag);
  };
  const shot=async name=>{
   await p.evaluate(()=>document.querySelector('#constitutionTest').scrollIntoView());
   if(process.env.SHOTS)await p.screenshot({path:path.join(process.env.SHOTS,name+'.png')});
  };
  for(const width of [1280,375]){
   await p.setViewportSize({width,height:952});
   await go('constitution','#cutLines');
   assert.equal(await p.locator('#cutLines .lawLine').count(),10);
   assert.match(await p.innerText('#cutResult'),/День столицы исчез/);
   assert.equal(await p.locator('#cutLines .lost').count(),1);
   assert.equal(await p.locator('#cutLines .keep').count(),1);
   await shot(width===1280?'holiday':'holiday-mobile');
   await p.click('[data-order="1"]');
   assert.match(await p.innerText('#cutResult'),/Совпало/);
   assert.match(await p.innerText('#cutLines'),/6 июля/);
   assert.doesNotMatch(await p.innerText('#cutLines'),/30 авг/);
   assert.equal(await p.locator('.compareRights .bad a').count(),2);
   assert.equal(await p.locator('.compareRights a').count(),18);
   assert.equal(await p.evaluate(()=>{
     const inputs=Array.from(document.querySelectorAll('.rightsFacts input'));
     for(let i=0;i<256;i++){
      inputs.forEach((x,j)=>x.checked=!!(i&(1<<j)));
      inputs[0].dispatchEvent(new Event('change'));
      const expected=(i&64)!==0 || !!(i&1)&&((i&128)!==0||(i&6)===6||(i&56)!==56);
      if(document.querySelector('#barResult').textContent.startsWith('Сработал')!==expected)return i;
     } return 256;
   }),256);
   await go('page/K930001000_:1-2','.pageChoices');
   assert.match(await p.innerText('#panel h2'),/Статья 1$/);
   assert.match(await p.innerText('.pageChoices b'),/1-2/);
   await p.click('.pageChoices a[href="#page/K930001000_:1"]');
   await p.waitForFunction(()=>document.querySelector('.pageChoices b')?.innerText==='Файл 1');
   await go('page/T090000099_:11-2','.keyWarning a');
   assert.equal(await p.locator('.keyWarning a').count(),3);
   assert.match(await p.innerText('#panel h2'),/^Статья 11$/);
   await p.locator('.keyWarning a[href$=":11-2-2"]').click();
   await p.waitForFunction(()=>document.querySelector('#panel h2')?.innerText==='Статья 11-2');
   assert.equal(await p.locator('.pageChoices a').count(),2);
   await go('source/K950001000_','.statusNote');
   assert.match(await p.innerText('.statusNote'),/Прекратила действие/);
   await p.locator('#query').fill('039.md');
   assert.equal(await p.locator('#items a').count(),1);
   await p.locator('#items a').click();
   await p.waitForSelector('a[href$="039.md#L4"]');
   assert.equal(await p.locator('#items a').count(),3);
   await go('page/Z2600000290:90','a[href$="090.md#L4"]');
   assert.match(await p.innerText('#items'),/Номер повторяется/);
   await go('page/U950002655_:1','h2');
   await p.waitForFunction(()=>document.querySelector('#panel')?.innerText.includes('Күші жойылды'));
   await go('page/constructor:1','#panel a[href="#sources"]');
   await p.waitForFunction(()=>document.querySelector('#panel')?.innerText.includes('К списку актов'));
  }
  assert.deepEqual(errors,[]);
  console.log('Offline: both operations, 256 fact sets, duplicate headings, printed and file numbers, language and status OK at 1280 and 375.');
 }finally{await browser.close()}
})().catch(e=>{console.error(e);process.exitCode=1})
