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
 const url=pathToFileURL('docs/ru.html').href;
 await tab.goto(url);await tab.waitForSelector('.row');
 const go=async frag=>{
  await tab.evaluate(value=>new Promise(resolve=>{
   if(location.hash==='#'+value){resolve();return}
   addEventListener('hashchange',()=>resolve(),{once:true});
   location.hash=value;
  }),frag);
 };
 await go('sanctions');assert.match((await tab.innerText('.count')).replace(/\s/g,''),/3041из3041/);
 await tab.selectOption('.bar select:nth-of-type(2)','unstated');
 assert.equal(await tab.locator('#items a').count(),1);await tab.locator('#items a').first().click();await tab.waitForSelector('#applies');await tab.selectOption('#applies','yes');
 assert.match(await tab.innerText('#sanAnswer'),/Проверьте/);
 await go('sanctions/K1400000235');await tab.fill('#query','571 проезд тяжеловесных');
 assert.ok(await tab.locator('#items a[href="#penalty/2719"]').count()>0);
 await go('tests/571');

 assert.match(await tab.innerText('#sanAnswer'),/40 или 80/);
 await tab.fill('#kg','10000');await tab.selectOption('#actor571','3');assert.match((await tab.innerText('#sanAnswer')).replace(/\s/g,''),/280или1000/);
 await tab.fill('#kg','-1');assert.match(await tab.innerText('#sanAnswer'),/Введите/);
 await go('tests/239');assert.match(await tab.innerText('#sanAnswer'),/Нет общей/);
 await tab.fill('#base239','2000');assert.doesNotMatch(await tab.innerText('#sanAnswer'),/Нет общей/);
 await tab.fill('#diff239','100');assert.match(await tab.innerText('#sanAnswer'),/не выполнено/);
 await go('tests/517');assert.match(await tab.innerText('#sanAnswer'),/Нет подходящего/);
 await tab.fill('#minute517','14401');await tab.selectOption('#evasion','yes');assert.match(await tab.innerText('#sanAnswer'),/25 МРП/);
 await go('tests/44');assert.match(await tab.innerText('#sanAnswer'),/выше предела/);
 await tab.fill('#age44','18');assert.match(await tab.innerText('#sanAnswer'),/в пределах/);
 await go('tests/402');assert.match(await tab.innerText('#panel'),/айыппұл/);
 await go('tests/179');assert.match(await tab.innerText('#panel'),/мың/);
 await go('removed');assert.match(await tab.innerText('.count'),/146/);
 await go('atlas/K1400000235');await tab.selectOption('.bar select:nth-of-type(2)','sanction');await tab.locator('#items a').first().click();await tab.waitForSelector('.sanctionCard');
 await go('penalty/2719');await tab.selectOption('#band','11');await tab.fill('#quantity','1000');assert.match(await tab.innerText('#sanAnswer'),/пройдена/);
 await tab.fill('#quantity','1001');assert.match(await tab.innerText('#sanAnswer'),/Вне указанной/);
 const examples=require('fs').readFileSync('results/sanction_examples.csv','utf-8').trim().split('\n').slice(1).map(l=>l.split(','));
 assert.equal(examples.length,495);
 console.log(await tab.evaluate(xs=>{
  for(const [k,args,u,v] of xs){
   const [a,b,c]=args.split('/');let x,y='';
   if(k==='weight'){x=mass(+c,+a,b==='true').join(' ');y=String(massSender(+c))}
   if(k==='age')x=ageCap(+a);
   if(k==='account'){const [ok,top,third]=acct(+a,+b,+c);x=String(ok);y=top+'/'+third}
   if(k==='late')x=tardy(+c,a==='true',b==='true');
   if(u!==x||v!==y)throw Error(k+' '+args+' '+[u,v,x,y]);
  }
  for(const [i,r] of report.sanctions.entries()){
   sanctionDetail(i);
   if(!panel.textContent.includes(r.body)||panel.textContent.includes('undefined')||!panel.querySelector('#sanAnswer').textContent)throw Error('bad card '+i);
   if((panel.querySelector('#band')?.options.length||0)!==r.bands.length)throw Error('bad options '+i);
   if(!panel.querySelector('a[href*="LawCodex/kz"]'))throw Error('bad link '+i);
  }
  return [xs.length,report.sanctions.length];
 },examples));
 for(const width of [375,1360]){
  await tab.setViewportSize({width,height:812});
  for(const key of ['tests/571','tests/402','tests/44','tests/239','tests/179','tests/517','tests/56','tests/623','sanctions','removed','penalty/2719','penalty/0']){
   await go(key);
   assert.ok(await tab.evaluate(()=>document.documentElement.scrollWidth<=innerWidth),key);
  }
 }
 assert.deepEqual(errors,[]);
 }finally{await browser.close()}
}
check().catch(e=>{console.error(e);process.exitCode=1});
