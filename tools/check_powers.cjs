'use strict';
const {chromium}=require('playwright'),assert=require('node:assert/strict');
const {pathToFileURL}=require('node:url');
(async()=>{
 const browser=await chromium.launch({executablePath:process.env.CHROMIUM_PATH||undefined});
 try{
  const page=await browser.newPage(),errors=[];
  page.on('pageerror',e=>errors.push(e.message));
  page.on('request',r=>{if(!r.url().startsWith('file:'))errors.push(r.url())});
  page.on('console',m=>{if(m.type()==='error')errors.push(m.text())});
  page.setDefaultTimeout(5000);
  const url=pathToFileURL(process.env.PAGE||'docs/ru.html').href;
  const go=async(frag,sel)=>{
    await page.goto(url+'#'+frag);await page.waitForSelector(sel);
    assert(await page.evaluate(()=>document.documentElement.scrollWidth<=innerWidth),frag);
  };
  for(const width of [1300,390]){
    await page.setViewportSize({width,height:894});
    await go('publications','.issueGrid');
    assert.equal(await page.locator('.issueGrid details').count(),8);
    await page.selectOption('.bar select','change');
    assert.match((await page.innerText('.count')).replace(/\s/g,''),/357из3771/);
    await page.click('.issueGrid [href="#imprint/Z1400000259"]');
    await page.waitForSelector('.paperDates .bad');assert.match(await page.innerText('#panel'),/25.11.2014/);
    await go('imprint/Z2500000152','text=110.01.2025');
    await go('teachers','#rate');
    await page.selectOption('#education','yes');assert.match(await page.innerText('#both'),/недостаточно/);
    await page.selectOption('#labour','yes');assert.match(await page.innerText('#both'),/Оба/);
    await page.selectOption('#duration','long');assert.match(await page.innerText('#method'),/с первого дня/);
    assert.match((await page.innerText('#rate')).replace(/\s/g,''),/270000/);
    await page.selectOption('#rolePicker','technical');assert.match(await page.innerText('#rate'),/нет формулы/);
    await page.locator('#panel a[href^="#power/"]').first().click();
    await page.waitForSelector('#evidence0');
    for(let i=0;i<4;i++)await page.selectOption('#evidence'+i,'yes');
    assert.match(await page.innerText('.powerResult'),/подтверждено/);
    await page.selectOption('#evidence2','missing');
    assert.match(await page.innerText('.powerResult'),/компетенцию/);
    await go('powers','#query');
    await page.fill('#query','Z1900000293 179');
    assert.match((await page.innerText('.count')).replace(/\s/g,''),/2из22621/);
    await go('atlas/K2500000214','[data-view="12"]');
    const category=page.locator('[data-view="12"]');
    if(await category.getAttribute('aria-pressed')!=='true')await category.click();
    assert.match((await page.innerText('.count')).replace(/\s/g,''),/1001из7386/);
    await page.locator('#items a').first().click();await page.waitForSelector('#evidence0');
    assert(await page.evaluate(()=>document.documentElement.scrollWidth<=innerWidth));
    console.log('Powers, dates and teacher scenarios',width,'OK');
  }
  assert.deepEqual(errors,[]);
 }finally{await browser.close()}
})().catch(e=>{console.error(e);process.exitCode=1});
