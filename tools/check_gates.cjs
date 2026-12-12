// Optional browser regression. Run from the checkout with Playwright and Chromium installed.
'use strict';
const {chromium}=require('playwright');
const assert=require('node:assert/strict');
const {pathToFileURL}=require('node:url');
async function check(){
 const browser=await chromium.launch({executablePath:process.env.CHROMIUM_PATH||undefined,headless:true});
 try{
 const tab=await browser.newPage({viewport:{width:1360,height:880}});
 const errors=[];
 tab.on('pageerror',e=>errors.push(String(e)));
 tab.on('console',m=>{if(m.type()==='error')errors.push(m.text())});
 tab.on('request',r=>{if(!r.url().startsWith('file:')) errors.push(r.url())});
 const url=pathToFileURL(process.env.PAGE||'docs/ru.html').href;
 await tab.goto(url);await tab.waitForSelector('.row');
 const go=async frag=>{
  await tab.evaluate(value=>new Promise(resolve=>{
   if(location.hash==='#'+value){resolve();return}
   addEventListener('hashchange',()=>resolve(),{once:true});
   location.hash=value;
  }),frag);
 };
const examples=require('fs').readFileSync('results/gate_examples.csv','utf-8').trim().split('\n').slice(1).map(l=>l.split(','));
 assert.equal(examples.length,25232);
 await go('gates');
 assert.match((await tab.innerText('.count')).replace(/\s/g,''),/3736из3736/);
 await tab.selectOption('.bar select:nth-of-type(1)','treaty');
 assert.match((await tab.innerText('.count')).replace(/\s/g,''),/238из3736/);
 await tab.selectOption('.bar select:nth-of-type(2)','different');
 assert.match((await tab.innerText('.count')).replace(/\s/g,''),/5из3736/);
 await tab.selectOption('.bar select:nth-of-type(3)','yes');
 assert.match((await tab.innerText('.count')).replace(/\s/g,''),/5из3736/);
 await go('gate/1530');assert.equal(await tab.locator('#gOther').count(),1);
 for(const [selector,value] of [['#gScope','y'],['#gTest','n'],['#gOther','n']])await tab.selectOption(selector,value);
 assert.match(await tab.innerText('#gAnswer'),/выполнены/);
 await tab.selectOption('#gOther','?');assert.match(await tab.innerText('#gAnswer'),/Недостаточно/);
 await tab.selectOption('#gOther','!');assert.match(await tab.innerText('#gAnswer'),/обе стороны/);
 await tab.selectOption('#gTest','y');assert.match(await tab.innerText('#gAnswer'),/не сработала/);
 await go('contract');
 assert.match(await tab.innerText('#consentAnswer'),/не выполнено/);
 await tab.selectOption('#as3','n');assert.match(await tab.innerText('#consentAnswer'),/Препятствий/);
 await tab.selectOption('#as5','y');assert.match(await tab.innerText('#consentAnswer'),/не выполнено/);
 await tab.selectOption('#as6','y');assert.match(await tab.innerText('#consentAnswer'),/Препятствий/);
 await tab.selectOption('#as1','y');assert.match(await tab.innerText('#consentAnswer'),/не выполнено/);
 assert.match(await tab.innerText('#noticeAnswer'),/пока не исполнять/);
 await tab.selectOption('#nt1','n');await tab.selectOption('#nt2','y');await tab.selectOption('#nt3','y');
 assert.match(await tab.innerText('#noticeAnswer'),/Признаётся надлежащим/);
 await tab.selectOption('#de1','y');assert.match(await tab.innerText('#debtAnswer'),/Условие выполнено/);
 await go('treaties');
 assert.equal(await tab.locator('#treatyAnswer .ev1').count(),4);
 await tab.selectOption('#gLaw','n');assert.equal(await tab.locator('#treatyAnswer .ev1').count(),8);
 await tab.selectOption('#gDiff','n');assert.equal(await tab.locator('#treatyAnswer .ev1').count(),5);
 await go('gateEdits/1013');assert.match(await tab.innerText('#panel'),/15 дней/);
 for(const i of [1013,2171,2342,2345,2347,2690,2848,3367]){
  await go('gateEdits/'+i);
  const start=await tab.inputValue('#gateAsOf');
  await tab.click('#previousGate');assert.ok(await tab.inputValue('#gateAsOf')<start);
  assert.equal(await tab.locator('#oldWords.chosenText').count(),1);
  await tab.click('#openGate');assert.equal(await tab.locator('#newWords.chosenText').count(),1);
  await tab.click('#snapGate');assert.equal(await tab.locator('#newWords.chosenText').count(),i===1013?1:0);
 }
 await go('atlas/K940001000_');await tab.click('[data-view="10"]');
 assert.equal(await tab.locator('.bar select').first().inputValue(),'10');
 await tab.locator('#items a').first().click();await tab.waitForSelector('.gateDetail');
 await go('gates/K1500000414');await tab.fill('#query','договоры ратифицированные');
 assert.equal(await tab.locator('#items [href="#gate/608"]').count(),1);
 const metrics=await tab.evaluate(xs=>{
  for(const [op,key,expected] of xs){
   const value=eOp(op,key);
   if(value!==expected)throw Error([op,key,value,expected].join(' '));
  }
  let n=0;
  for(const [i,r] of report.gates.entries()){
   gateDetail(i);
   if(document.querySelector('.sourceGate').textContent!==r.body)throw Error('text '+i);
   if(!document.getElementById('gAnswer').textContent||panel.textContent.includes('undefined'))throw Error('output '+i);
   if(!panel.querySelector('a[href*="LawCodex/kz"]'))throw Error('citation '+i);
   if(r.match==='matched'&&!panel.querySelector('a[href*="lexifina/kazakhstan-law"]'))throw Error('missing second '+i);
   if(!gatePositions.get(gateKey(r)).includes(i))throw Error('address '+i);
   if(r.index>=0){
    const article=report.atlas[r.act][1].find(a=>a[0]===r.article);
    if(article[2][r.index]==='a')n++;
   }
  }
  return [xs.length,report.gates.length,n];
 },examples);
 console.log('checked',metrics);
 for(const width of [375,1360]){
  await tab.setViewportSize({width,height:812});
  for(const key of ['gate/2690','gate/1530','gate/1531','gate/608','contract','treaties','gateEdits/1013','gateEdits/3367','gates','gates/K940001000_','atlas','atlas/K1500000414']){
   await go(key);
   for(const detail of await tab.locator('#panel details').all())await detail.evaluate(el=>el.open=true);
   assert.ok(await tab.evaluate(()=>document.documentElement.scrollWidth<=innerWidth),key);
  }
 }
 assert.deepEqual(errors,[]);
 }finally{await browser.close()}
}
check().catch(e=>{console.error(e);process.exitCode=1});
