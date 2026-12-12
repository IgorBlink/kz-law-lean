'use strict';
const {chromium}=require('playwright'),assert=require('node:assert/strict');
const path=require('node:path'),{pathToFileURL}=require('node:url');
(async()=>{
 const browser=await chromium.launch({executablePath:process.env.CHROMIUM_PATH||undefined});
 try{
  const tab=await browser.newPage({viewport:{width:1344,height:945}});
  const errors=[];
  tab.on('request',r=>{if(!r.url().startsWith('file:'))errors.push(r.url())});
  tab.on('pageerror',e=>errors.push(e.message));
  tab.on('console',m=>{if(m.type()==='error')errors.push(m.text())});
  tab.setDefaultTimeout(5000);
  const url=pathToFileURL(process.env.PAGE||'docs/ru.html').href;
  await tab.goto(url+'#grounds');
  const wait=async()=>{await tab.waitForSelector('#sum');await tab.evaluate(()=>document.querySelector('#grounds').scrollIntoView())};
  await wait();
  const shot=async name=>{if(process.env.SHOTS)await tab.screenshot({path:path.join(process.env.SHOTS,name+'.png')})};
  await shot('grounds');
  const check=async()=>assert.equal(await tab.evaluate(()=>document.documentElement.scrollWidth<=innerWidth),true);
  for(const width of [1344,375]){
   await tab.setViewportSize({width,height:945});
   await tab.goto(url+'#grounds');await wait();await check();
   for(const [n,a,b] of [[6919999,'Да','Да'],[6920000,'Да','Да'],[6920001,'Нет','Да'],[6920200,'Нет','Да'],[6920201,'Нет','Нет']]){
    await tab.click('[data-money="'+n+'"]');
    assert.deepEqual((await tab.locator('#byLaw,#byNotice').allTextContents()).map(x=>x.split('? ')[1]),[a,b]);
   }
   await tab.fill('#sum','-123');assert.equal(await tab.innerText('#decide'),'');
   await tab.click('[data-money="6920001"]');await tab.check('#past');
   assert.deepEqual(await tab.locator('#decide b').allTextContents(),['Да','Да','Нет']);
   assert.match(await tab.innerText('#months'),/6 месяцев/);
   await tab.click('[data-money="6920000"]');assert.match(await tab.innerText('#months'),/1 месяц/);
   await tab.selectOption('#spouse','1');assert.match(await tab.innerText('#step'),/Нет вывода/);
   assert.match(await tab.innerText('#ground'),/не сработали/);
   await tab.uncheck('#partnerData');assert.match(await tab.innerText('#ground'),/есть основание/);
   await tab.selectOption('#spouse','0');assert.match(await tab.innerText('#step'),/Разместить/);
   await tab.selectOption('#spouse','2');await tab.check('#partnerData');await tab.uncheck('#past');
   assert.match(await tab.innerText('#stopResult'),/Ни одно/);
   await tab.check('#stop11');assert.match(await tab.innerText('#stopResult'),/Сработало/);
   await tab.uncheck('#stop11');await tab.check('#other');await tab.uncheck('#otherQuiet');await check();
   await tab.check('#otherQuiet');await tab.uncheck('#other');
   await tab.click('[data-money="6920001"]');await wait();await check();
   if(width===375)await shot('grounds-small');
  }
  const result=await tab.evaluate(()=>{
   const count={oneChoice:0,oneOrMore:0};
   let paragraphs=0,seen=0;
   for(const [i,g] of allLists.entries()){
    const choice=g.kind in count;
    const multi=g.items.some(x=>x[3].includes('\n'));
    if(!choice&&!multi)continue;
    listDemo(i);
    const items=[...panel.querySelectorAll('.ruleItem')];
    if(items.length!==g.items.length)throw Error('missing rows '+i);
    for(const [k,x] of g.items.entries()){
      if(!x[3].split('\n').every(p=>items[k].textContent.includes(p)))throw Error('lost continuation '+i+' '+k);
      if(x[3].includes('\n'))paragraphs++;
    }
    if(choice){
      count[g.kind]++;
      const boxes=items.map(t=>t.querySelector('.guard'));
      for(const b of boxes)b.value='no';
      const invoke=()=>{boxes[0].dispatchEvent(new Event('change'));return document.querySelector('#listResult').textContent.split(' · ').at(-1)};
      if(invoke()!=='Нет')throw Error('empty '+i);
      boxes[0].value='yes';
      if(invoke()!=='Да')throw Error('single '+i);
      if(boxes.length>=2){
        boxes[1].value='missing';if(invoke()!==(g.kind==='oneChoice'?'Неизвестно':'Да'))throw Error('uncertain '+i);
        boxes[1].value='yes';if(invoke()!==(g.kind==='oneChoice'?'Нет':'Да'))throw Error('double '+i);
      }
    }
    seen++;
   }
   return {seen,paragraphs,count};
  });
  assert.equal(result.paragraphs,486);assert.deepEqual(result.count,{oneChoice:50,oneOrMore:6});
  assert.deepEqual(errors,[]);console.log('Grounds UI OK',result)
 }finally{await browser.close()}
})().catch(e=>{console.error(e);process.exitCode=1})
