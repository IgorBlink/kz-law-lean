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
  const url=pathToFileURL(process.env.PAGE||'docs/index.html').href;
  const go=async frag=>{
   await page.evaluate(f=>{location.hash=f||'home'},frag);
   await page.waitForFunction(t=>location.hash==='#'+t,frag||'home');
   await page.waitForTimeout(65);
   assert.deepEqual(errors,[],frag+' '+errors.join(', '));
   assert(await page.evaluate(()=>document.documentElement.scrollWidth<=innerWidth),frag);
   assert(await page.locator('h1').count()===1,frag);
  };
  const match=async (sel,re)=>assert.match(await page.innerText(sel),re);
  await page.goto(url);await page.waitForSelector('h1');
  for(const width of [1360,390]){
    await page.setViewportSize({width,height:975});
    await go('home');await match('h1',/Kazakhstan/);
    assert.equal(await page.getAttribute('html','lang'),'en');
    assert(!/[А-Яа-яЁё]/.test(await page.innerText('body')));
    if(process.env.SHOTS)await page.screenshot({path:process.env.SHOTS+'/english-'+width+'.png'});
    await go('citationGroups');await page.selectOption('#filter','review');await match('#count',/^8 of 10,072/);
    await page.selectOption('#filter','eligible');await match('#count',/^3,028 of 10,072/);
    await go('citationGroup/6641');await match('#cgAnswer',/Withheld/);
    assert.equal(await page.locator('tbody tr').count(),15);
    assert.equal(await page.locator('td').filter({hasText:'Article removed'}).count(),3);
    if(process.env.SHOTS)await page.screenshot({path:process.env.SHOTS+'/insurance-links-'+width+'.png'});
    await go('citationGroup/8100');await match('#cgAnswer',/Withheld/);
    assert.equal(await page.locator('tbody tr').count(),13);
    await go('citationGroup/17');await match('#cgAnswer',/Withheld/);
    await page.selectOption('#cgMode','any');await page.selectOption('#cgScope','yes');
    for(let i=1;i<4;i++)await page.selectOption('#cg'+i,'no');
    await match('#cgAnswer',/^Unknown/);await page.selectOption('#cg0','both');
    await match('#cgAnswer',/^Conflicting evidence/);await page.selectOption('#cg0','yes');
    await match('#cgAnswer',/^Ruled out/);await page.selectOption('#cgMode','all');
    await match('#cgAnswer',/^Established/);
    if(process.env.SHOTS)await page.screenshot({path:process.env.SHOTS+'/land-'+width+'.png'});
    await go('trainees');await match('#trResult',/Does not apply/);
    assert.equal(await page.locator('#trRef option').count(),14);
    if(process.env.SHOTS)await page.screenshot({path:process.env.SHOTS+'/trainees-'+width+'.png'});
    await page.selectOption('#trRef','16/1/2');await match('#trResult',/absent from the list/);
    await page.selectOption('#trRef','17/3');await match('#trResult',/Does not apply/);
    await page.selectOption('#trEdition','unknown');await match('#trResult',/No inference/);
    await go('verbLimits');await match('#vlOut',/At the boundary/);
    if(process.env.SHOTS)await page.screenshot({path:process.env.SHOTS+'/limits-'+width+'.png'});
    await page.fill('#vlN','13');await match('#vlOut',/Outside the limit/);
    await page.selectOption('#vlCase','3104');await page.fill('#vlN','41');await page.fill('#vlD','10');
    await match('#vlOut',/Outside the limit/);
    await page.fill('#vlD','0');await match('#vlOut',/positive denominator/);
    await page.selectOption('#vlCase','11248');await page.fill('#vlN','2');await match('#vlOut',/Outside the limit/);
    await page.selectOption('#vlPeriod','12');await match('#vlOut',/Different period/);
    await go('verbLimits/14926');await match('#vlOut',/Passes the limit/);
    await go('procedures');await page.selectOption('#filter','opposite');await match('#count',/^8 of 15,302/);
    await go('procedureCase/11486');await match('#prResult',/Withheld/);
    await page.selectOption('#prConfirmed','yes');await page.selectOption('#prScope','yes');await match('#prResult',/Applies/);
    await page.selectOption('#prScope','both');await match('#prResult',/Withheld/);
    await go('procedureCase/23');await page.selectOption('#prConfirmed','yes');await page.selectOption('#prScope','yes');
    await match('#prResult',/waived/);
    await go('procedureCase/168');await page.selectOption('#prConfirmed','yes');await page.selectOption('#prScope','yes');
    await match('#prResult',/Withheld/);await page.selectOption('#prTest','no');await match('#prResult',/Prohibited/);
    await go('recount');await match('#rcOut',/20:00.*08:00 the next day/);
    assert.equal(await page.locator('#main a[href*="/archive/docs/"]').count(),6);
    if(process.env.SHOTS)await page.screenshot({path:process.env.SHOTS+'/recount-'+width+'.png'});
    await page.selectOption('#rcSchedule','changed');await match('#rcOut',/18:30.*06:30/);
    await page.fill('#rcTime','10:10');await match('#rcOut',/22:10 the same day/);
    await page.selectOption('#rcPaper','no');await match('#rcReq',/written request/);
    await page.selectOption('#rcUsed','yes');await match('#rcReq',/one recount only/);
    await go('ballotCheck');await match('#bcOut',/Listed ground/);await match('#bcVote',/Falls short.*5/);
    await match('#bcBox',/Outside this election/);
    if(process.env.SHOTS)await page.screenshot({path:process.env.SHOTS+'/ballot-'+width+'.png'});
    await page.selectOption('#bcRace','other');await match('#bcOut',/No listed ground/);
    await page.selectOption('#bcDefect','pencil');await match('#bcOut',/separate defect/);
    await page.selectOption('#bcDefect','correction');await match('#bcOut',/Review required/);
    await page.fill('#bcN','-1');await match('#bcOut',/nonnegative/);
    await page.fill('#bcSupport','5');await match('#bcVote',/Passes/);
    await page.fill('#bcMembers','3');await match('#bcVote',/Check membership/);
    await page.fill('#bcPapers','10');await match('#bcBox',/No excess/);
    await go('carveouts');await page.selectOption('#filter','nested');await match('#count',/^1 of 3,281/);
    await go('exceptionCase/1544');await match('#ceOut',/Withheld/);
    await page.selectOption('#ceScope','yes');await match('#ceOut',/ruled out/);
    await page.selectOption('#ceInner','yes');await match('#ceOut',/ground applies/);
    await page.selectOption('#ceInner','unknown');await match('#ceOut',/Insufficient/);
    await page.selectOption('#ceInner','both');await match('#ceOut',/Conflicting/);
    await go('exceptionCase/0');await match('#ceOut',/Withheld/);
    assert.equal(await page.locator('#ceInner').count(),0);
    await go('signedVAT');await match('#svOut',/-90\s+-30/);await match('#svOut',/fail/);
    assert.equal(await page.locator('#main table:last-of-type').count(),2);
    if(process.env.SHOTS)await page.screenshot({path:process.env.SHOTS+'/signed-'+width+'.png'});
    await page.fill('#svT','2');await page.fill('#svX','1');await match('#svOut',/2\/3\s+1\/3/);
    await page.fill('#svX','-1');await match('#svOut',/-2\/3\s+-1\/3/);
    await page.fill('#svE','0');await page.fill('#svT','0');await match('#svOut',/No ratio/);
    await page.selectOption('#svNone','absent');await match('#svOut',/-1\s+0/);
    await page.fill('#svE','1');await match('#svOut',/requires both/);
    await page.fill('#svX','+9');await match('#svOut',/signed whole/);
    await go('rotation');await match('h1',/first election/);
    const cells=async()=>page.locator('#streakResult tbody tr td:nth-child(2)').allTextContents();
    assert.deepEqual((await cells()).map(x=>x.split('Qualification')[0]),['Blocked','Blocked','Blocked','Passes limit']);
    if(process.env.SHOTS)await page.screenshot({path:process.env.SHOTS+'/rotation-'+width+'.png'});
    await page.selectOption('#streak','unknown');assert((await cells()).every(x=>x.includes('Unknown history')));
    await page.selectOption('#streak','1');assert.equal((await cells())[2],'Passes limit');
    await page.selectOption('#streak','3');assert((await cells()).every(x=>x.startsWith('Blocked')));
    await page.selectOption('#appraiser','no');await match('#streakResult',/Qualification failed/);
    await go('mutual');await match('#mbResult',/Adopted on/);
    await page.selectOption('#mbChair','no');await match('#mbResult',/Rejected on/);
    await page.selectOption('#mbChair','unknown');await match('#mbResult',/Unresolved/);
    await page.fill('#mbTotal','8');await match('#mbResult',/No quorum/);
    await page.fill('#mbPresent','9');await match('#mbResult',/Invalid/);
    await page.fill('#mbPresent','5');await match('#mbResult',/every attendee/);
    await page.fill('#mbYes','3');await match('#mbResult',/Adopted by majority/);
    await go('modalities');await match('#count',/^4,413 of 4,413/);
    await page.selectOption('#filter','mayOmit');await match('#count',/^13 of/);
    await page.fill('#search','Z060000163_');await match('#rows',/3266/);
    await page.fill('#search','');await page.selectOption('#filter','paired');await match('#count',/^3,185 of/);
    await page.selectOption('#filter','');
    for(const id of [3266,3268]){
      await go('modalCase/'+id);await match('#mResult',/Withheld/);
      await page.selectOption('#scopeM','yes');await match('#mResult',/Withheld/);
      await page.selectOption('#norm','fact');await match('#mResult',/Withheld/);
      await page.selectOption('#norm','legal');await match('#mResult',id===3266?/Undetermined\s+Permitted/:/Barred\s+Permitted/);
      await page.selectOption('#secondM','mayAct');await match('#mResult',id===3266?/Permitted\s+Permitted/:/Inconsistent/);
    }
    await go('numbering');await match('h1',/Which number/);
    assert.equal(await page.locator('#main table').count(),6);
    assert.equal(await page.locator('#main a[href*="/blob/"]').count(),24);
    await match('#main',/19-2/);await match('#main',/items 17, 20 and 21/);
    if(process.env.SHOTS)await page.screenshot({path:process.env.SHOTS+'/numbering-'+width+'.png'});
    await go('changes');await match('#count',/^21,460 of 21,460/);
    await page.selectOption('#filter','same');await match('#count',/^11,326 of/);
    await page.selectOption('#filter','later');await match('#count',/^1,667 of/);
    await page.selectOption('#filter','cross');await match('#count',/^1 of/);
    assert.equal(await page.getAttribute('#rows a','href'),'#edit/19744');
    await page.selectOption('#filter','');await page.fill('#search','Z2500000205 Z030000440_');
    await match('#rows',/19744/);await page.fill('#search','');
    await go('edit/19744');await match('#main',/Edit 19745/);await match('#editAnswer',/Withheld/);
    await page.selectOption('#editReview','live');await match('#editAnswer',/earlier text/);
    await page.selectOption('#editPrior','existing');await match('#editAnswer',/Blocked/);
    await page.selectOption('#editPrior','absent');await match('#editAnswer',/Applies/);
    await page.selectOption('#editReview','ended');await match('#editAnswer',/ended/);
    await go('edit/0');await page.selectOption('#editPrior','absent');
    await page.selectOption('#editReview','live');await match('#editAnswer',/replacement needs/);
    await page.selectOption('#editPrior','existing');await match('#editAnswer',/Applies/);
    await go('cargo');await match('#saleAnswer',/₸0\s+₸0\s+₸5,000/);
    await page.fill('#saleGross','90000');await match('#saleAnswer',/₸0\s+₸10,000\s+₸10,000/);
    await page.fill('#saleGross','-1');await match('#saleAnswer',/nonnegative/);
    await page.fill('#saleGross','9007199254740993');await match('#saleAnswer',/₸9,007,199,254,630,993/);
    await go('insurance');await match('h1',/passengers/);
    await match('#aimResult',/Auditors\s+Outside this description\s+Included/);
    assert.equal(await page.locator('.tag.alert').count(),1);
    if(process.env.SHOTS)await page.screenshot({path:process.env.SHOTS+'/insurance-'+width+'.png'});
    await page.selectOption('#lossExample','life');
    await match('#aimResult',/Auditors\s+Included\s+Outside this description/);
    await page.selectOption('#lossExample','both');
    assert.equal((await page.innerText('#aimResult')).match(/Included/g).length,4);
    await go('sharedText');await match('#count',/483 of 483/);
    await page.fill('#search','Z030000440_ Z030000444_ 4');
    assert(await page.locator('#rows a[href*="Z030000440_.md#L98-L102"]').count());
    await page.fill('#search','');
    await go('conjunction');await match('#adAnswer',/Both required\s+Not satisfied/);
    await page.selectOption('#adAction','y');await match('#adAnswer',/Both required\s+Satisfied/);
    await match('#adAnswer',/without interpretation\s+Unresolved/);
    await go('paired');await match('#count',/1,321 of 1,321/);
    await page.selectOption('#filter','31');await match('#count',/^1 of 1,321/);
    await page.selectOption('#filter','');
    await go('pairTest/630');await match('#paResult',/Confirm/);
    await page.selectOption('#paScope','y');await match('#paResult',/Satisfied.*Unresolved/);
    await page.selectOption('#paExtra','n');await match('#paResult',/Satisfied.*Not satisfied/);
    await go('pairTest/1101');await match('#paResult',/Confirm/);
    await page.selectOption('#paScope','y');await page.selectOption('#paExtra','y');
    await page.selectOption('#paRight','y');await match('#paResult',/Satisfied.*Satisfied/);
    await go('pairTest/0');assert.equal(await page.locator('#paExtra').count(),0);
    for(const a of ['u','y','n'])for(const b of ['u','y','n']){
      await page.selectOption('#paLeft',a);await page.selectOption('#paRight',b);await page.selectOption('#paScope','y');
      assert.equal(await page.innerText('#paResult'),'Local alternative — '+([a,b].includes('y')?'Satisfied':a==='n'&&b==='n'?'Not satisfied':'Unresolved')+'.');
    }
    await go('pairTest/9001');await match('#count',/1,321 of 1,321/);
    await go('ends');assert.equal(await page.locator('tbody tr').count(),9);await match('main',/Article 197/);
    await go('openings');await match('#count',/280 of 280/);
    await page.selectOption('#filter','sentence');await match('#count',/118 of 280/);
    await page.selectOption('#filter','review');await match('#count',/7 of 280/);
    await page.selectOption('#filter','');await match('#count',/280 of 280/);
    await go('reporting');await match('#parBank',/Criteria met/);await match('#parBank',/Criteria missed/);
    if(process.env.SHOTS)await page.screenshot({path:process.env.SHOTS+'/reporting-'+width+'.png'});
    await page.fill('#paT','1557000');await match('#parBank',/Exactly at/);
    await page.fill('#paT','1557001');assert(!/Criteria missed/.test(await page.innerText('#parBank')));
    await page.fill('#pa2','99');await match('#parBank',/Month 2 has fewer/);
    await page.fill('#pa2','');await match('#parBank',/nonnegative/);
    await go('parents');await page.selectOption('#filter','');await match('#count',/4,650 of 4,650/);
    await page.selectOption('#filter','repaired');await match('#count',/28 of 4,650/);
    await go('starts');await page.selectOption('#filter','');await match('#count',/^458 of 458/);
    await page.selectOption('#filter','specific');await match('#count',/^239 of 458/);
    await go('start/281');await match('main',/Chapter 10 ends at Article 65/);
    assert.equal(await page.locator('#stAddress option').count(),56);
    await page.fill('#stDay','2022-11-17');await page.selectOption('#stReview','y');
    await match('#stAnswer',/Before the start · 2022-11-18/);
    await page.fill('#stDay','2022-11-18');await match('#stAnswer',/Start reached/);
    await page.selectOption('#stAddress','335');await match('h1',/Constitutional Court/);
    await page.waitForFunction(()=>location.hash==='#start/335'&&document.querySelector('#stReview').value==='n');
    await page.selectOption('#stReview','y');await match('#stAnswer',/Before the start · 2024-01-01/);
    await match('#stHistorical',/Historical provision/);
    await page.fill('#stDay','2026-06-30');await match('#stAnswer',/Within the modeled dates/);
    await page.fill('#stDay','2026-07-01');await match('#stAnswer',/Excluded from 2026-07-01/);
    for(const k of [304,314,336]){
      await go('start/'+k);await page.selectOption('#stReview','y');
      await page.fill('#stDay','2026-07-01');await match('#stAnswer',/Excluded from 2026-07-01/);
    }
    await go('start/305');await page.selectOption('#stReview','y');await match('#stAnswer',/Start reached · 2023-01-01/);
    await go('start/39');assert.equal(await page.locator('#stAddress option').count(),11);
    await go('start/40');await page.selectOption('#stReview','y');await match('#stAnswer',/Start reached · 2026-07-01/);
    await go('start/41');await page.selectOption('#stReview','y');await match('#stAnswer',/Before the start · 2027-01-01/);
    await go('start/111');await page.selectOption('#stReview','y');await match('#stAnswer',/Supply a publication date/);
    await page.click('[data-print="2009-07-15"]');await match('#stAnswer',/Start reached · 2009-07-26/);
    await page.click('[data-print="2009-07-16"]');await match('#stAnswer',/Before the start · 2009-07-27/);
    if(process.env.SHOTS){await page.evaluate(()=>window.scrollTo(0,0));await page.screenshot({path:process.env.SHOTS+'/starts-'+width+'.png'})}
    await go('start/110');await page.fill('#stDay','2009-11-08');await page.click('[data-print="2009-05-07"]');
    await page.selectOption('#stReview','y');await match('#stAnswer',/confirmed last day/);
    await page.fill('#stEnd','2009-11-07');await match('#stAnswer',/Start reached · 2009-11-08/);
    await page.click('[data-print="2009-05-08"]');await match('#stAnswer',/confirmed last day/);
    await go('petition');await match('#ccResult',/Evidence incomplete/);
    await page.selectOption('#ccPending','y');await page.selectOption('#ccAligned','n');await match('#ccResult',/Alignment still required/);
    await page.selectOption('#ccAligned','y');await match('#ccResult',/Sequence satisfied/);
    await page.fill('#ccDate','2026-06-30');await match('#ccResult',/Before the addition/);
    await go('editions');await match('#edResult',/Item removed/);
    await match('#edResult',/10\/7/);await match('#edTraining',/Threshold missed/);
    assert.equal(await page.locator('main table').last().locator('tbody tr').count(),16);
    await page.fill('#edWhen','2026-10-20');await match('#edResult',/Copy required/);
    await match('#edResult',/3 of 3/);await page.selectOption('#edGateway','u');
    await match('#edResult',/unresolved/);await page.selectOption('#edManager','y');
    await match('#edResult',/Copy excused/);
    await page.fill('#edWhen','2026-09-08');await match('#edResult',/Choose a date/);
    await page.fill('#edWhen','2026-10-21');await match('#edResult',/0 of 3/);
    await page.selectOption('#edDoc2','y');await match('#edTraining',/Threshold met/);
    await page.fill('#edCount2','12');await match('#edTraining',/Enter a positive/);
    await page.fill('#edCount2','5');await match('#edTraining',/Threshold missed/);
    await page.fill('#edTotal','10');await match('#edTraining',/Threshold met/);
    if(process.env.SHOTS)await page.screenshot({path:process.env.SHOTS+'/editions-'+width+'.png'});
    for(const id of [2383,2483,2605,2606,2805,4441]){
      await go('bound/'+id);await match('#editionNote',/Archive only/);
      assert.equal(await page.locator('#parScope option[value=yes]').count(),0);
      await match('#parOut',/historical/);await page.selectOption('#parScope','archive');
      await match('#parOut',/^Archive only/);
    }
    await go('bound/1799');await match('#editionNote',/editorial notes/);
    await go('bound/1360');await match('main',/after 1 of 25/);
    assert.equal(await page.locator('[id^=parItem]').count(),25);
    await page.selectOption('#parScope','yes');await match('#parOut',/incomplete/);
    await page.selectOption('#parAll','e');await match('#parOut',/No applicable/);
    await page.selectOption('#parItem25','a');await match('#parOut',/failed/);
    await page.selectOption('#parItem25','p');await match('#parOut',/test met/);
    await go('bound/1154');assert.equal(await page.locator('[id^=parItem]').count(),4);
    assert.equal(await page.locator('#parItem7').count(),0);await match('main',/Excluded in this snapshot/);
    await go('plates');await match('#plateOut',/1,232,625/);
    if(process.env.SHOTS)await page.screenshot({path:process.env.SHOTS+'/plates-'+width+'.png'});
    await page.fill('#mcDigits','077');await match('#plateOut',/493,050/);
    await page.selectOption('#mcLetters','0');await match('#plateOut',/246,525/);
    await page.fill('#mcDigits','787');await match('#plateOut',/64,875/);
    await page.fill('#mcDigits','936');await match('#plateOut',/43,250/);
    await page.selectOption('#mcMode','ordinary');await match('#plateOut',/12,110/);
    await page.fill('#mcDigits','000');await match('#plateOut',/Use three/);
    await page.selectOption('#mcMode','one');await match('#plateOut',/6,055/);
    await go('zones');await match('#zoneOut',/27,161/);
    await page.fill('#mcStart','1967');await match('#zoneOut',/ordered/);
    await page.fill('#mcStart','1949');await page.fill('#mcEnd','1990');
    await page.selectOption('#mcArea','5');await match('#zoneOut',/10\.92 MCI/);
    await go('mcis');await page.selectOption('#filter','');await match('#count',/3,128 of 3,128/);
    await page.selectOption('#filter','ge');await match('#count',/61 of 3,128/);
    await go('indices/2022');await match('#idxOut',/3,063/);await match('#idxOut',/3,180/);
    await page.selectOption('#idxM','3');assert(!/3,180/.test(await page.innerText('#idxOut')));
    await go('indices/2009');await match('#idxOut',/1,296/);
    await go('mci/0/2022');await match('#mcOut',/6,126,000,000/);await match('#mcOut',/Threshold met/);
    await page.selectOption('#mcS','1');await match('#mcOut',/6,360,000,000/);await match('#mcOut',/Threshold missed/);
    if(process.env.SHOTS)await page.screenshot({path:process.env.SHOTS+'/mci-'+width+'.png'});
    await page.selectOption('#mcM','3');await match('#mcOut',/6,126,000,000/);
    await page.fill('#mcN','-1');await match('#mcOut',/Enter a whole/);
    await go('transfers/2028');await match('main',/Unlisted/);await match('main',/1,248,369/);
    assert.equal(await page.locator('tbody tr').count(),20);
    await page.selectOption('#trYear','2011');await page.waitForSelector('#trYear option[value="2011"][selected]',{state:'attached'});
    await match('main',/switch row positions/);
    await go('spending/2027/0');await match('#trOverlap',/140\.104 billion/);
    await match('main',/297,800,531,000/);
    if(process.env.SHOTS)await page.screenshot({path:process.env.SHOTS+'/spending-'+width+'.png'});
    await page.selectOption('#spendArea','13');await page.waitForSelector('#trConfirm');
    await match('#trDifference',/Confirm/);await page.selectOption('#trConfirm','yes');
    await match('#trDifference',/295,498 thousand/);await page.fill('#trRevision','4100000');
    await match('#trDifference',/100,000 thousand/);await page.fill('#trRevision','0');
    await match('#trDifference',/· 0 thousand/);
    await page.fill('#trPlan','-1');await match('#trDifference',/nonnegative/);
    await go('spending/2028/13');await match('main',/21,392,029/);
    await page.selectOption('#trKind','4/0');await match('#trDifference',/No minimum/);
    await go('identity');await match('#docResult',/5 explicit exceptions/);
    assert.equal(await page.locator('#docResult tbody tr').count(),11);
    assert(!/[А-Яа-яЁё]/.test(await page.innerText('body')));
    if(process.env.SHOTS)await page.screenshot({path:process.env.SHOTS+'/filing-'+width+'.png'});
    await page.selectOption('#docChoice','1');await match('#docResult',/Russian/);
    await page.selectOption('#docType','5');await match('#docResult',/Kazakh \+ English/);
    await page.selectOption('#docType','1');await match('#docResult',/Russian \+ English/);
    await match('#docResult',/1 unresolved/);
    await page.selectOption('#docGate','2');await page.selectOption('#docRequest','1');
    await match('#docResult',/11 required/);
    await go('filings');await match('#count',/114 of 114/);
    await page.selectOption('#filter','basis');await match('#count',/5 of 114/);
    await page.selectOption('#filter','');await match('#count',/114 of 114/);
    await go('filing/83');await match('#fileResult',/Confirm scope/);
    await page.selectOption('#fileScope','yes');await match('#fileResult',/incomplete/);
    await page.selectOption('#fileItem4','present');await match('#fileResult',/alternative is supported/);
    await page.selectOption('#fileItem1','disputed');await match('#fileResult',/disputed/);
    await go('filing/82/4');await page.selectOption('#fileScope','yes');
    await page.selectOption('#fileItem2','absent');await match('#fileResult',/item is missing/);
    await go('priority/newBank');await match('#alloc',/Difference · ₸8,000/);
    assert.equal(await page.locator('#alloc tbody tr').count(),7);
    if(process.env.SHOTS)await page.screenshot({path:process.env.SHOTS+'/payments-'+width+'.png',fullPage:true});
    await page.fill('#cash','40000');await match('#alloc',/Difference · ₸0/);
    await page.fill('#cash','40001');await match('#alloc',/Difference · ₸1\./);
    await page.fill('#cash','72999');await match('#alloc',/Difference · ₸1\./);
    await page.fill('#cash','73000');await match('#alloc',/covers all/);
    await page.fill('#cash','-9');await match('#alloc',/non-negative/);
    await page.selectOption('#priorityRule','micro');await page.waitForSelector('#pawnbroker');
    await page.selectOption('#pawnbroker','yes');await match('#alloc',/excludes pawnshop/);
    for(const [rule,n] of Object.entries({oldBank:7,oldLate:7,oldMortgage:8,newBank:7,micro:6,taxDebt:3,customsDebt:2})){
      await go('priority/'+rule);assert.equal(await page.locator('#alloc tbody tr').count(),n);
    }
    await go('bank');await match('#bankOut',/Several dates/);
    await page.selectOption('#bankPath','33');await match('#bankOut',/2026-07-01[\s\S]*has been reached/);
    await page.selectOption('#bankPath','61');await match('#bankOut',/2027-01-01[\s\S]*has not been reached/);
    if(process.env.SHOTS)await page.screenshot({path:process.env.SHOTS+'/bank-'+width+'.png',fullPage:true});
    await match('#regime',/2026 law/);
    await page.fill('#relationDay','2026-03-19');await match('#regime',/Timing unresolved/);
    await page.fill('#relationDay','2026-03-18');await match('#regime',/Earlier law/);
    await page.fill('#relationDay','2026-01-01');await match('#regime',/chronological/);
    assert.equal(await page.evaluate(()=>{
      const a=document.querySelector('#bankArticle'),p=document.querySelector('#bankPath'),o=document.querySelector('#bankOut');
      let seen=0;
      for(const x of a.options){
        a.value=x.value;a.dispatchEvent(new Event('input',{bubbles:true}));
        for(const v of p.options){
          p.value=v.value;p.dispatchEvent(new Event('input',{bubbles:true}));
          const day=v.textContent.split(' · ')[1];
          if(!o.textContent.includes(day))throw new Error('Wrong date '+a.value+' '+v.value);
          seen++;
        }
      }
      return seen;
    }),1836);
    await go('act/Z950002444_');await match('main',/Historical text/);
    await go('refs');await match('#count',/75 of 75/);
    await page.selectOption('#filter','Changed by amendment');await match('#count',/^4 of 75/);
    await page.selectOption('#filter','One alternative level');await match('#count',/^31 of 75/);
    await page.selectOption('#filter','Two possible parents');await match('#count',/^2 of 75/);
    await page.selectOption('#filter','');
    await go('ref/71');await match('#reviewResult',/20 May 2026/);
    await go('revision');await match('#edResult',/Paragraph 8/);
    await page.click('#earlier');await match('#edResult',/Paragraph 9/);
    await page.click('#later');await match('#edResult',/Paragraph 8/);
    if(process.env.SHOTS)await page.screenshot({path:process.env.SHOTS+'/revision-'+width+'.png'});
    await page.fill('#editionDay','2026-05-11');await match('#edResult',/Choose a date/);
    await go('ref/34');await match('#reviewResult',/5\/9 · 14\/9/);
    await go('housing');await match('#houseResult',/Fail[\s\S]+Pass[\s\S]+missing items/);
    if(process.env.SHOTS)await page.screenshot({path:process.env.SHOTS+'/housing-'+width+'.png',fullPage:true});
    await page.fill('#parkY','6');await match('#houseResult',/cannot exceed/);
    await page.fill('#parkY','4');
    for(let n=1;n<=22;n++){
      await page.selectOption('#agenda',''+n);
      assert.equal(await page.isVisible('#garage'),[9,11].includes(n));
      await match('#houseResult .box:first-child',n===21||n>=6&&n<=16?/Fail/:/Pass/);
    }
    await page.fill('#flatP','5');await match('#houseResult',/No quorum/);
    await page.fill('#flatY','-1');await match('#houseResult',/Enter whole/);
    await go('scientist');await match('#scienceOut .box:first-child',/Fail/);await match('#scienceOut .box:last-child',/Pass/);
    if(process.env.SHOTS)await page.screenshot({path:process.env.SHOTS+'/science-'+width+'.png'});
    await page.fill('#sYears','40');await page.fill('#sService','121');await match('#scienceOut .box:last-child',/Fail/);
    await page.fill('#sCare','1');await match('#scienceOut .box:last-child',/Pass/);
    await page.fill('#sCare','122');await match('#scienceOut',/cannot exceed/);
    await go('pensions');await match('#pAge',/Fail/);await match('#pRate',/120%/);
    if(process.env.SHOTS)await page.screenshot({path:process.env.SHOTS+'/pension-'+width+'.png'});
    await page.fill('#pDate','2028-07-01');await match('#pAge',/Pass/);
    await page.fill('#pDate','2028-06-30');await match('#pAge',/Fail/);
    await page.fill('#pDate','2026-12-31');await match('#pRate',/118%/);
    await page.fill('#pYears','33');await match('#pRate',/116%/);
    await page.fill('#pDate','');await match('#pAge',/Choose/);
    await go('ages');await page.selectOption('#filter','range');await match('#count',/^106 of 740/);
    await page.selectOption('#filter','');await match('#count',/^740 of 740/);
    await go('age/697');await page.fill('#ageN','491');await match('#ageOut',/Pass/);
    await page.fill('#ageN','492');await match('#ageOut',/Fail/);
    await go('affiliates');await match('h1',/Which paragraph 2/);await match('#affResult',/Yes.*participant/is);
    assert.equal(await page.locator('tbody a').count(),5);
    if(process.env.SHOTS)await page.screenshot({path:process.env.SHOTS+'/occ-'+width+'.png'});
    await page.selectOption('#affCase','stake');await match('#affResult .box:first-child',/Yes/);
    await page.fill('#affUnits','99');await match('#affResult .box:first-child',/No/);
    await page.fill('#affUnits','100');await match('#affResult .box:first-child',/Yes/);
    await page.fill('#affUnits','1001');await match('#affResult',/Enter whole units/);
    await page.selectOption('#affCase','control');await match('#affResult .box:last-child',/Yes/);
    await go('duplicates');await page.selectOption('#filter','points');await match('#count',/^1 of 571/);
    await page.selectOption('#filter','');await match('#count',/^571 of 571/);
    await go('duplicate/291');await match('main',/Unresolved/);
    await go('duplicate/224');await match('main',/suggests index 1/);
    await go('duplicate/259');await match('main',/suggests index 2/);
    await go('vat');await match('#vatOut',/44,000,000/);
    await match('#vatOut',/Five working days after crossing/);await match('#vatOut',/Before the planned deal/);
    await match('#vatDates',/1 Sept?/);await match('#vatDates',/31 Aug/);
    if(process.env.SHOTS)await page.screenshot({path:process.env.SHOTS+'/vat-'+width+'.png'});
    await page.fill('#dealVat','250000');await match('#vatOut',/Exactly at the threshold/);
    await page.fill('#dealVat','249999');await match('#vatOut',/voluntary/);
    await page.fill('#dealVat','250001');await match('#vatOut',/Five working days/);
    await page.fill('#vatDay','2026-12-30');await match('#vatDates',/Outside the 2026 calendar/);
    await page.fill('#dealVat','43250001');await match('#vatOut',/Before turnover/);
    await page.fill('#priorVat','43250001');await match('#vatOut',/already above/);
    await page.fill('#priorVat','-10');await match('#vatOut',/nonnegative/);
    await page.selectOption('#vatScope','excluded');await match('#vatOut',/exclusion/);
    await page.selectOption('#vatScope','trustee');await match('#vatDates',/trust agreement/);
    await page.selectOption('#vatScope','platform');await match('#vatDates',/10 working days/);
    await page.selectOption('#vatScope','check');await match('#vatOut',/Confirm/);
    await go('scopes');await page.selectOption('#filter','');await match('#count',/^312 of 312/);
    await page.selectOption('#filter','negative');await match('#count',/^103 of 312/);
    await go('scope/80/3');await match('#listOut',/No result/);
    await page.selectOption('#listConfirmed','yes');await match('#listOut',/missing/);
    await page.selectOption('#listEvidence','yes');await match('#listOut',/opposes/);
    await page.selectOption('#listScope','both');await match('#listOut',/disputed/);
    await page.selectOption('#listScope','no');await match('#listOut',/no basis/);
    await page.selectOption('#scopeItem','2');await page.waitForFunction(()=>location.hash==='#scope/80/2');
    await page.waitForFunction(()=>document.querySelector('#listConfirmed')?.value==='no');
    await go('scope/0');await page.selectOption('#listConfirmed','yes');
    await page.selectOption('#listEvidence','yes');await match('#listOut',/supports/);
    await go('care');await match('#identityOut',/definition is unmet.*exclusion does not apply/);
    await match('#editionOut',/Amended list · 4, 5, 6, 10, 12\./);
    if(process.env.SHOTS)await page.screenshot({path:process.env.SHOTS+'/care-'+width+'.png'});
    await page.fill('#careDate','2026-02-03');await match('#editionOut',/Earlier list · 4, 5, 6, 10, 12, 13\./);
    await page.fill('#careDate','2026-02-04');await page.selectOption('#careList','individual');
    await match('#editionOut',/11, 12, 14\./);
    await page.selectOption('#citizen','yes');await match('#identityOut',/Both attributes/);
    await page.selectOption('#adult','no');await match('#identityOut',/misses a requirement/);
    await page.selectOption('#citizen','no');await match('#identityOut',/exclusion also applies/);
    await go('restrictions');await page.selectOption('#filter','');await match('#count',/1,249 of 1,249/);
    await page.selectOption('#filter','two');await match('#count',/^19 of 1,249/);
    await page.selectOption('#filter','exception');await match('#count',/^4 of 1,249/);
    await go('restriction/2458');await match('#conditionOut',/No result/);
    await page.selectOption('#scopeOk','yes');await match('#conditionOut',/Both alternatives · Rejected.*only · Established/);
    await page.selectOption('#testEv','both');await match('#conditionOut',/Both alternatives · Disputed/);
    await page.selectOption('#testEv','missing');await match('#conditionOut',/Both alternatives · Unknown/);
    await go('restriction/384');await page.selectOption('#scopeOk','yes');await match('#conditionOut',/Unknown/);
    await page.selectOption('#testEv','no');await match('#conditionOut',/Established/);
    await page.selectOption('#testEv','yes');await match('#conditionOut',/Rejected/);
    for(const id of [164,2332]){
      await go('restriction/'+id);await match('main',/Read the local definition/);
      await go('entry/termsView/'+id);await match('main',/Test the condition/);
    }
    await go('percent');await match('#pctOut',/Russian · ₸80.*Kazakh · ₸160/);
    if(process.env.SHOTS)await page.screenshot({path:process.env.SHOTS+'/pct-'+width+'.png'});
    await page.fill('#assets','2000000');await match('#pctOut',/Russian · ₸160.*Kazakh · ₸160/);
    await page.fill('#assets','100000');await match('#pctOut',/Russian · ₸8 .*Kazakh · ₸80/);
    await page.fill('#assets','-1');await match('#pctOut',/nonnegative/);
    await page.selectOption('#casePct','r707');await page.waitForSelector('#part');await match('#pctOut',/Russian · no.*Kazakh · yes/);
    await page.fill('#part','74');await match('#pctOut',/Russian · yes.*Kazakh · no/);
    await go('percent/1033');await match('#pctOut',/Russian · no.*Kazakh · yes/);
    await page.fill('#base','1001');await match('#pctOut',/Russian · yes.*Kazakh · no/);
    await page.fill('#base','0');await match('#pctOut',/positive total/);
    for(const i of [9,217,251,253]){await go('percent/'+i);await match('h1',/agree/)}
    await go('percentage/306');await match('#pctOut',/amount · 80$/);
    await go('percentage/1033');await match('#pctOut',/not satisfied/);
    await page.fill('#base','1001');await match('#pctOut',/Comparison satisfied/);
    await go('percentages');await page.selectOption('#filter','');await match('#count',/1,330 of 1,330/);
    await page.selectOption('#filter','rate');await match('#count',/245 of 1,330/);
    await go('percentages/Z1200000532/14');await match('#rows',/0.1%/);
    await go('ombudsman');await match('#dateResult',/Article 15-30/);
    await match('#dateResult',/Both July and January/);
    if(process.env.SHOTS)await page.screenshot({path:process.env.SHOTS+'/omb-'+width+'.png'});
    await page.click('#prevCase');await match('#dateResult',/15-29/);
    await page.fill('#ordinal','223');await match('#dateResult',/whole number/);
    await page.fill('#ordinal','221');await match('#dateResult',/19 Mar/);
    await page.click('#nextCase');await match('#dateResult',/15-30/);
    await match('#intakeResult',/· 4$/);await page.check('#in6');await match('#intakeResult',/No paragraph 5/);
    await page.check('#in1');await page.uncheck('#in4');await match('#intakeResult',/· 2, 3$/);
    await match('#reviewResult',/may refile/);await page.selectOption('#basis','6');await match('#reviewResult',/may recommend/);
    await page.uncheck('#stop5');await match('#reviewResult',/unsupported/);
    await go('amnesty');await match('#comparison',/No match/);
    await page.fill('#reviewed','7');await match('#comparison',/Article 5 threshold/);
    if(process.env.SHOTS)await page.screenshot({path:process.env.SHOTS+'/amnesty-'+width+'.png'});
    await page.fill('#opening','6');await match('#comparison',/Article 2 threshold/);
    await page.check('#listed');await match('#comparison',/Article 11/);
    await page.check('#papers');await match('#comparison',/Article 1 group/);
    await page.selectOption('#category','serious');await match('#comparison',/Article 3 threshold/);
    await page.check('#object');await match('#comparison',/Blocked/);
    await page.uncheck('#object');await page.uncheck('#listed');await page.check('#first');
    await page.fill('#reviewed','10');await page.fill('#opening','9');await match('#comparison',/Article 4 threshold/);
    await page.fill('#opening','11');await match('#comparison',/positive term/);
    await go('tax');await match('main',/5,137/);
    await go('excise');await match('#comparison',/₸4,500/);
    if(process.env.SHOTS)await page.screenshot({path:process.env.SHOTS+'/excise-'+width+'.png'});
    await page.selectOption('#product','10');await match('#comparison',/₸700/);
    await page.fill('#litres','-1');await match('#comparison',/whole numbers/);
    await page.fill('#litres','0');await match('#comparison',/Difference of ₸0/);
    await go('oil');await match('#comparison',/67%/);await match('#comparison',/No matching band/);
    if(process.env.SHOTS)await page.screenshot({path:process.env.SHOTS+'/oil-'+width+'.png'});
    await page.fill('#tonnes','10000000');await match('#comparison',/64%/);
    await page.fill('#usd','195');await match('#comparison',/Price not listed/);
    await page.fill('#usd','200');await match('#comparison',/63%/);
    await go('profit');await match('#comparison',/20\.5/);
    await page.fill('#income','25');await match('#comparison .pair > :last-child h2',/^0$/);
    await page.fill('#income','1');await page.fill('#deductions','3');
    await match('#comparison .pair > :last-child h2',/^0\.035$/);
    await page.fill('#deductions','0');await match('#comparison .pair > :last-child h2',/^0\.6$/);
    await go('calendar');await match('#dates',/1 Sep/);await match('#dates',/31 Aug/);
    if(process.env.SHOTS)await page.screenshot({path:process.env.SHOTS+'/calendar-'+width+'.png'});
    await page.selectOption('#week','six');assert.equal((await page.locator('.due').allTextContents()).filter(t=>t.includes('29 Aug')).length,2);
    await page.fill('#event','2026-12-31');await match('#dates',/Outside/);
    await go('commission');await match('#comparison',/readings diverge/);
    if(process.env.SHOTS)await page.screenshot({path:process.env.SHOTS+'/commission-'+width+'.png'});
    await page.fill('#yes','5');await match('#comparison',/readings agree/);
    await page.fill('#listedHere','2');await match('#comparison',/Attendance fails/);
    await page.fill('#listedHere','7');await match('#comparison',/cannot occur/);
    await go('deal');await match('#comparison',/Only paragraph 2/);
    if(process.env.SHOTS)await page.screenshot({path:process.env.SHOTS+'/deal-'+width+'.png'});
    await page.click('#secondPoll');await match('#comparison',/Only paragraph 3/);
    await page.fill('#a','41');await match('#comparison',/Check the vote counts/);
    await page.fill('#a','0');await page.fill('#d','0');await match('#comparison',/empty/);
    await go('company');await match('#comparison',/46 short/);
    await page.fill('#here','49');await page.fill('#cast','49');await match('#comparison',/Quorum falls short/);
    await go('votes');await page.selectOption('#filter','mapped');await match('#count',/227 of 300/);
    await go('ballot/0');await match('#test0',/7 needed/);await page.fill('#base0','14');
    await match('#test0',/8 needed/);await match('#test1',/7 needed/);
    await go('lab/329');await match('#answer',/Incompatible outputs/);
    await page.fill('#fact1','14');await match('#answer',/Matching rules/);
    await go('lab/330');await match('#answer',/Incompatible outputs/);
    await go('lab/251');await match('#answer',/No matching/);await page.fill('#fact1','51');await match('#answer',/Matching/);
    for(const t of ['refs','ref/24','coverage','act/K1500000414','labour','years','sums','skips','budgets','budget/7578','budget/1999','budget/2006','publications','pub/Z1400000259','catalogue','source/K1500000414','browse/intervals','calendar/546','method'])await go(t);
    await go('land');await match('#rates',/39.57/);
    await go('debt');await match('#debtResult',/Yes/);await match('#debtResult',/No/);
    await go('teachers');await match('#teacherPay',/270,000/);
    await page.selectOption('#school','additional');await match('#teacherPay',/240,000/);
    for(const t of ['dependencies','intervals','termsView','sanctions','ruleGroups','relations','clauses','gates','edges']){
      await go('browse/'+t);await page.locator('#rows a').first().click();await page.waitForSelector('blockquote');
      assert(!/undefined/.test(await page.innerText('main')),t);
    }
    await go('coverage');await page.fill('#search','Labour Code');await match('#count',/1 of 313/);await page.fill('#search','');
    console.log('English page checks passed at',width);
  }
  const totals=await page.evaluate(()=>{
    function visit(name){
      history.replaceState(null,'','#'+name);
      dispatchEvent(new Event('hashchange'));
      const body=document.querySelector('main');
      if(!body.querySelector('h1')||/\b(undefined|NaN)\b/.test(body.textContent))
        throw Error('Invalid page '+name);
      return body;
    }
    window.english.questions.forEach(([label,fields],i)=>{
      const el=visit('lab/'+i);
      if(el.querySelector('h1').textContent!==label||el.querySelectorAll('input').length!==fields.length||
         !el.querySelector('#answer h2'))throw Error('Question '+i);
    });
    const ids=[...window.budgets.flags.map(f=>f.id),1999,2006];
    for(const id of ids){
      if(visit('budget/'+id).querySelectorAll('.pair h2').length!==2)throw Error('Comparison '+id);
    }
    for(const [id,label] of Object.entries(window.english.titles)){
      if(visit('act/'+id).querySelector('h1').textContent!==label)throw Error('Act '+id);
    }
    for(let year=2005;year<=2028;year++){
      const el=visit('transfers/'+year);
      if(el.querySelector('#trYear').value!==String(year)||el.textContent.includes('Review'))throw Error('Transfer comparison '+year);
    }
    for(let year=2026;year<=2028;year++)for(let n=0;n<=20;n++){
      const el=visit('spending/'+year+'/'+n);
      if(el.querySelectorAll('tbody tr').length!==7||el.querySelector('#spendArea').value!==String(n))
        throw Error('Expenditure '+year+'/'+n);
    }
    let totalItems=0;
    window.english.filings.forEach((g,i)=>{
      const page=visit('filing/'+i+'/0');
      if(page.querySelector('h1').textContent!==g.title||page.querySelectorAll('select').length!==g.items.length+1||
        page.querySelector('#fileScope').value!=='no')throw Error('Filing '+i);
      const words=page.querySelectorAll('details p[lang=ru]');
      g.items.forEach((r,j)=>{
        if(words[j].textContent!==r[3])throw Error('Filing body '+i+'/'+j);
        totalItems++;
      });
    });
    if(totalItems!==623)throw Error('Filing total');
    let signed=0;
    window.english.scopeLists.forEach((group,index)=>{
      group.items.forEach((item,k)=>{
        const dom=visit('scope/'+index+'/'+k);
        if(dom.querySelector('#scopeItem').value!==String(k)||
          dom.querySelectorAll('blockquote')[1].textContent!==item[3]||
          dom.querySelector('#listConfirmed').value!=='no')throw Error('Signed item '+index+'/'+k);
        ++signed;
      });
    });
    if(signed!==2094)throw Error('Signed list total');
    const dom=visit('vat'),prior=dom.querySelector('#priorVat'),deal=dom.querySelector('#dealVat');
    const values=[0,1,249999,250000,250001,1000000,43000000,43249999,43250000,43250001,90000000];
    for(const p of values)for(const d of values){
      prior.value=String(p);deal.value=String(d);deal.dispatchEvent(new Event('input',{bubbles:true}));
      const out=dom.querySelector('#vatOut').textContent;
      const expected=p>43250000?['already above']:p+d<43250000?['voluntary numerical']:
        p+d===43250000?['Exactly at the threshold']:d>43250000?['Before turnover','Before the planned deal']:
        ['Five working days after crossing','Before the planned deal'];
      if(!expected.every(x=>out.includes(x)))throw Error('VAT inputs '+p+' '+d);
    }
    for(const r of window.english.ages){
      const el=visit('age/'+r.id);
      if(el.querySelector('blockquote').textContent!==r.phrase)throw Error('Age text '+r.id);
      const out=el.querySelector('#ageOut').textContent;
      if(out.includes('Pass')!==!['below','older'].includes(r.op)||
        out.includes('Fail')!==['below','range','older'].includes(r.op))throw Error('Age test '+r.id);
    }
    let totalPlaces=0;
    for(const g of window.english.duplicates){
      const page=visit('duplicate/'+g.group);
      totalPlaces+=page.querySelectorAll('[data-occurrence]').length;
    }
    if(totalPlaces!==1233)throw Error('Missing positions '+totalPlaces);
    let votes=0;
    for(const r of window.english.ballots){
      const el=visit('ballot/'+r.id);
      if(el.querySelectorAll('output').length!==r.tests.length||!el.querySelector('blockquote'))throw Error('Ballot '+r.id);
      for(const [i,[purpose,base,cut]] of r.tests.entries()){
        const [n,d,strict]=window.english.ratios[cut];
        const k=strict?Math.floor(12*n/d)+1:Math.ceil(12*n/d);
        if(!el.querySelector('#test'+i+' output').textContent.includes(k+' needed'))throw Error('Threshold '+r.id);
        votes++;
      }
    }
    if(votes!==247)throw Error('Incomplete ballot registry');
    return [window.english.questions.length,new Set(ids.map(String)).size,Object.keys(window.english.titles).length];
  });
  assert.deepEqual(totals,[340,44,313]);
  console.log('All 340 questions, 44 comparisons and 313 acts rendered. Checked 300 ballot pages, 247 threshold controls, 2,094 signed items and 121 VAT amount pairs, 1,233 repeated occurrences and 740 age expressions.');
  assert.deepEqual(errors,[]);
  await page.close();
 }finally{await browser.close()}
 console.log('Temporary browser closed.');
})().then(()=>process.exit(0),e=>{console.error(e);process.exit(1)});
