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
 const all=require('fs').readFileSync('results/subject_examples.csv','utf-8').trim().split('\n').slice(1).map(x=>x.split(','));
 assert.equal(all.length,99866);
 await go('subjects');
 assert.match((await tab.innerText('.count')).replace(/\s/g,''),/2598из2598/);
 await tab.selectOption('.bar select:nth-of-type(2)','three');
 assert.match((await tab.innerText('.count')).replace(/\s/g,''),/7из2598/);
 await tab.fill('#query','ветеран');
 assert.equal(await tab.locator('#items a[href="#role/5123"]').count(),1);
 await go('pairs');
 assert.equal(await tab.locator('#whichPair option').count(),15);
 for(let i=0;i<15;i++){
   await go('pairs/'+i);
   assert.match(await tab.innerText('#pairVerdict'),/Только одно/);
   const typed=await tab.inputValue('#pairActor');
   await tab.selectOption('#pairActor',typed==='yn'?'ny':'yn');
   assert.match(await tab.innerText('#pairVerdict'),/совпали/);
 }
 await go('role/5123');
 assert.equal(await tab.locator('.sText').count(),3);
 await tab.selectOption('#identity','yn');
 for(const name of ['sc0','sc1','sc2','st0','st1','st2'])await tab.selectOption('#'+name,'y');
 assert.equal(await tab.locator('#rolesAnswer .ev1').count(),3);
 await tab.selectOption('#st1','n');
 assert.equal(await tab.locator('#rolesAnswer .ev2').count(),2);
 await tab.selectOption('#st1','!');
 assert.equal(await tab.locator('#rolesAnswer .ev3').count(),2);
 await go('sport');
 assert.equal(await tab.locator('#sportResult .ev1').count(),1);
 await tab.selectOption('#now1','y');await tab.selectOption('#now2','y');
 assert.equal(await tab.locator('#sportResult .ev1').count(),2);
 await go('gas');
 assert.match(await tab.innerText('#gasSummary'),/совместном/);
 await tab.selectOption('#pow0','n');
 assert.match(await tab.innerText('#gasSummary'),/Все выбранные/);
 await tab.click('#gasLess');assert.match(await tab.innerText('#gasSummary'),/Не выполнено/);
 await tab.click('#gasAt');assert.match(await tab.innerText('#gasSummary'),/Все выбранные/);
 await tab.fill('#annual','10 000 000.0001');assert.match(await tab.innerText('#gasSummary'),/Введите/);
 await tab.click('#gasMore');await tab.selectOption('#inv3','y');
 assert.match(await tab.innerText('#gasSummary'),/совместном/);
 await go('taxi');
 assert.equal(await tab.locator('#taxiResult .ev1').count(),4);
 await tab.fill('#vehicleSeats','10');assert.equal(await tab.locator('#taxiResult .ev2').count(),4);
 await tab.fill('#vehicleSeats','');assert.match(await tab.innerText('#taxiResult'),/Введите/);
 await go('buyer');
 assert.equal(await tab.locator('#customer .ev1').count(),1);
 await tab.selectOption('#identity','yn');await tab.selectOption('#buy3','y');
 assert.equal(await tab.locator('#returnCustomer .ev1').count(),1);
 await tab.selectOption('#buy0','n');await tab.selectOption('#buy1','y');
 assert.equal(await tab.locator('#customer .ev1').count(),1);
 assert.equal(await tab.locator('#returnCustomer .ev2').count(),1);
 await go('service');
 assert.equal(await tab.locator('#loanResults .ev1').count(),1);
 await tab.selectOption('#loan0','y');
 assert.equal(await tab.locator('#loanResults .ev1').count(),1);
 await tab.selectOption('#identity','ny');
 assert.equal(await tab.locator('#loanResults .ev1').count(),2);
 await go('moves');assert.match(await tab.innerText('#moveSecond'),/допользоваться/);
 await go('atlas/Z030000476_');await tab.click('[data-view="11"]');
 await tab.locator('#items a').first().click();await tab.waitForSelector('#rolesAnswer');
 const metrics=await tab.evaluate(xs=>{
   for(const [k,key,y] of xs)if(sCalc(k,key)!==y)throw Error([k,key,sCalc(k,key),y].join(' '));
   for(const [i,k,b,t,p,m] of report.subjects){
     sRole(i);
     if(panel.querySelector('.sText').textContent!==report.termsView[i][6])throw Error('source '+i);
     if(m==='matched'&&!panel.querySelector('a[href*="lexifina/kazakhstan-law"]'))throw Error('second '+i);
     if(!panel.querySelector('#rolesAnswer').textContent||panel.textContent.includes('undefined'))throw Error('bad '+i);
     if(p!==-1&&report.termsView[p][0]!==report.termsView[i][0])throw Error('link '+i);
   }
   for(const r of report.moves){
     moveDemo(r.parsed);
     if(document.getElementById('moveFirst').textContent!==r.before||
        document.getElementById('moveSecond').textContent!==r.after)throw Error('move '+r.parsed);
   }
   return [xs.length,report.subjects.length,report.moves.length];
 },all);
 assert.deepEqual(metrics,[99866,2598,30]);
 console.log('verified',metrics);
 for(const width of [375,1360]){
   await tab.setViewportSize({width,height:870});
   for(const key of ['subjects','pairs','pairs/5','role/5123','role/4171','sense/4171','role/3092','sport','gas','taxi','service','buyer','moves','moves/46848','atlas/Z030000476_']){
     await go(key);
     for(const detail of await tab.locator('#panel details').all())await detail.evaluate(el=>el.open=true);
     assert.ok(await tab.evaluate(()=>document.documentElement.scrollWidth<=innerWidth),key);
   }
 }
 assert.deepEqual(errors,[]);
 }finally{await browser.close()}
}
check().catch(e=>{console.error(e);process.exitCode=1});
