'use strict';
const assert=require('node:assert/strict'),{chromium}=require('playwright');
const path=require('node:path'),{pathToFileURL}=require('node:url');
(async()=>{
 const b=await chromium.launch({executablePath:process.env.CHROMIUM_PATH||undefined});
 try {
  const t=await b.newPage({viewport:{width:1320,height:940}});
  const errors=[];
  t.on('pageerror',e=>errors.push(String(e)));
  t.on('console',e=>{if(e.type()==='error')errors.push(e.text())});
  t.on('request',r=>{if(!r.url().startsWith('file:'))errors.push(r.url())});
  const u=pathToFileURL(process.env.PAGE||'docs/budget-ru.html').href;
  await t.goto(u);
  assert.deepEqual(errors,[]);
  assert.equal(await t.locator('#match option').count(),44);
  const snap=async (s)=>{if(process.env.SHOTS){await t.waitForTimeout(120);await t.screenshot({path:path.join(process.env.SHOTS,'budget-'+s+'.png')})}};
  await snap('start');
  await t.click('[data-lang=kk]');
  assert.ok((await t.locator('.result').innerText()).replace(/\s/g,'').includes('400000000000'));
  await t.click('#next');await t.waitForURL(u+'#pair/2359');await t.waitForFunction(()=>document.querySelector('#match')?.value==='2359');
  assert.equal(await t.locator('h1').innerText(),'Разница в 209 млрд ₸');
  await t.click('#calc summary');
  await snap('sport');
  await t.selectOption('#filter','kk');assert.equal(await t.locator('#grid tbody tr').count(),4);
  const test=async width=>{
    await t.setViewportSize({width,height:930});
    const counts=await t.evaluate(()=>{
      let choices=0,terms=0,figures=0;
      function valid(){
        if(document.documentElement.scrollWidth>innerWidth+1 || !document.querySelector('h1') || /undefined|NaN/.test(document.querySelector('#panel').innerText))throw Error('layout: '+document.querySelector('h1').innerText);
      }
      for(const r of cases){
        comparisons(r.id);
        if($('#match').value!=r.id)throw Error('wrong pair '+r.id);
        if(r.fit)for(const l of ['ru','kk']){
          document.querySelector('[data-lang='+l+']').click();
          const ok=!document.querySelector('.result .diff');
          if(ok!==(r.fit===l))throw Error('wrong fit '+r.id+' '+l);
          choices++;
        }
        if(+$('#match').value===7578&&$('#calc').querySelectorAll('table').length!==4)throw Error('need both totals');
        $('#calc').open=true;valid();
      }
      for(const r of B.top){
        years(r.year,r.part);valid();
        if(+$('#yr').value!==r.year||+$('#pt').value!==r.part)throw Error('year');
        const rows=[...document.querySelectorAll('#panel tbody:first-of-type')][0].rows;
        Object.entries(r.rows).forEach(([key,x],j)=>{
          for(const [i,l] of ['ru','kk'].entries()){
            const cell=rows[j].cells[i+1].querySelector('a');
            const got=Number(cell.textContent.replace(/[↗\s]/g,'').replace('−','-'));
            if(got!==x[l][0]||!cell.hash.startsWith('#L'+x[l][1]))throw Error('amount '+key+' '+cell.textContent+' vs '+x[l]);
            figures++;
          }
        });
      }
      for(const r of B.sums){
        sums(r.id);valid();
        if($('#panel tbody').rows.length!==r.eq.terms.length+2)throw Error('table '+r.id);
        terms+=r.eq.terms.length;
      }
      skips();valid();
      if($('#panel tbody').rows.length!==50)throw Error('missing incomplete blocks');
      return [choices,figures,terms]
    });
    assert.equal(counts[0],66);assert.equal(counts[1],1580);
    console.log(width,counts);
  };
  for(const w of [1350,375])await test(w);
  await t.goto(u+'#pair/7578');await t.waitForFunction(()=>document.querySelector('#match')?.value==='7578');
  await snap('mobile');
  assert.deepEqual(errors,[]);console.log('Budget UI OK');
 }finally{await b.close()}
})().catch(e=>{console.error(e);process.exitCode=1});
