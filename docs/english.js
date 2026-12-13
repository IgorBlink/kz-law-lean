'use strict';
(()=>{
const R=window.report,B=window.budgets,E=window.english,C=E.calendar,S=R.summary;
const $=s=>document.querySelector(s),main=$('#main'),num=n=>Number(n).toLocaleString('en-US');
const h=s=>String(s??'').replace(/[&<>"']/g,c=>'&#'+c.charCodeAt(0)+';');
const fold=s=>String(s).toLowerCase().replaceAll('ё','е');
const has=(o,k)=>Object.hasOwn(o,k),at=(arr,k)=>/^(0|[1-9]\d*)$/.test(k)?arr[Number(k)]:null;
const link=(href,text)=>`<a target="_blank" rel="noreferrer" href="${h(href)}">${h(text)} ↗</a>`;
const local=(id,text)=>`<a href="#${h(id)}">${h(text)}</a>`;
const file=(s,label)=>link('https://github.com/LawCodex/kz/blob/'+B.rev+'/'+s,label);
const official=(a,text='Adilet',lang='rus',end='')=>link('https://adilet.zan.kz/'+lang+'/docs/'+encodeURIComponent(a)+end,text);
const title=a=>has(E.titles,a)?E.titles[a]:(R.catalog[a]?.[0]||R.sources[a]?.[1]||a);
const place=(n,p)=>'Art. '+n+(p?' · '+p:'');
const head=(tag,heading,sub='')=>`<div class="label">${h(tag)}</div><h1>${h(heading)}</h1><p class="intro">${h(sub)}</p>`;
const field=(id,label,options,value)=>`<label>${h(label)}<select id="${id}">${Object.entries(options).map(([k,t])=>`<option value="${h(k)}" ${String(value)===k?'selected':''}>${h(t)}</option>`).join('')}</select></label>`;
const row=(where,id,t,sub,badge,flag=false)=>`<a class="row" href="#${h(where)}"><code>${h(id)}</code><div><b>${h(t)}</b><small>${h(sub)}</small></div><span class="tag ${flag?'alert':''}">${h(badge)} ↗</span></a>`;
const metrics=arr=>`<div class="metrics">${arr.map(([n,t,k])=>`<a href="#${h(k)}"><b>${num(n)}</b>${h(t)} ↗</a>`).join('')}</div>`;
const table=(hs,rows)=>`<div class="table"><table><thead><tr>${hs.map(t=>`<th>${h(t)}</th>`).join('')}</tr></thead><tbody>${rows.map(r=>`<tr>${r.map(c=>`<td>${c}</td>`).join('')}</tr>`).join('')}</tbody></table></div>`;
const nav={home:'Findings',coverage:'Coverage',refs:'Citations',votes:'Voting',tax:'Tax tables',calendar:'Working days',labour:'Labour',budgets:'Budgets',publications:'Publication dates',browse:'Rule index',catalogue:'All sources'};
const memory=new Map();
function list(top,entries,draw,placeholder,filters={},key=location.hash,focus=''){
  const m=memory.get(key)||{text:focus,page:0,filter:''};memory.set(key,m);
  main.innerHTML=top+`<div class="line"><label>Search<input type="search" id="search" placeholder="${h(placeholder)}" value="${h(m.text)}"></label>${Object.keys(filters).length?field('filter','Filter',{'':'All',...filters},m.filter):''}</div><div class="note" role="status" id="count"></div><div class="rows" id="rows"></div><div class="pager"><button id="prev">Previous</button><span id="page"></span><button id="next">Next</button></div>`;
  const render=reset=>{
    if(reset)m.page=0;
    m.text=$('#search').value;m.filter=$('#filter')?.value||'';
    const terms=fold(m.text.trim()).split(/\s+/),v=entries.filter(e=>(!m.filter||e.filters.includes(m.filter))&&terms.every(t=>e.find.includes(t)));
    const pages=Math.max(1,Math.ceil(v.length/20));
    m.page=Math.max(0,Math.min(m.page,pages-1));
    $('#count').textContent=`${num(v.length)} of ${num(entries.length)}`;
    $('#page').textContent=`Page ${m.page+1} of ${pages}`;
    $('#prev').disabled=m.page===0;$('#next').disabled=m.page===pages-1;
    $('#rows').innerHTML=v.slice(m.page*20,m.page*20+20).map(draw).join('')||'<p>No results. Try a shorter search or clear the filter.</p>';
  };
  $('#search').oninput=()=>render(true);if($('#filter'))$('#filter').onchange=()=>render(true);
  for(const [id,j] of [['#prev',-1],['#next',1]])$(id).onclick=()=>{m.page+=j;render(false);$('#count').scrollIntoView()};
  render(false);
}
const entries=(items,describe)=>items.map((item,i)=>{
 const [s,...filters]=describe(item,i);return {item,i,find:fold(s),filters};
});
function home(){
 const cards=[
 ['oilClause','17 or 18? · Two editions','The eighteenth exception','Follow an amendment in two languages and test exactly when the extra item changes the result.'],
 ['enumerations','277 acts · 18,522 items','Read the opening clause','Compare definitions, duties, permissions and exceptions in their original context.'],
 ['vatAgreement','Kazakhstan and Kyrgyzstan · VAT','Eight days in February','One date in the ratification clause, another in the agreement. Test what changes under each reading.'],
 ['treaties','1,164 records · Two languages','Which treaty dates differ?','Review the six date differences and see why a different word order can be harmless.'],
 ['headingRules','Four acts · 35 articles','When the heading contains the rule','Explore historical budget figures, rehabilitation, state awards and independence.'],
 ['clemency','Three historical laws · 1996–2000','Where did Article 15 go?','The 1996 timing rule skips a sentence reduction in both languages.'],
 ['jointDebt','Civil Code · Articles 286–289','Can one debtor owe the whole balance?','Change the payment and compare what the creditor can claim with what co-debtors owe each other.'],
 ['obligations','4,182 readings · 294 acts','Who pays, and on what terms?','Explore liability, reimbursement, costs and conditions in the text of an article.'],
 ['microfinance','Two laws · One amendment','Did changing 9 to 7 fix the reference?','Compare the two destinations and test the experience requirement.'],
 ['consent','Labour Code · Five examples','When does a transfer require consent?','Keep the facts fixed and compare an ordinary transfer with a transfer during downtime.'],
 ['triggers','17,513 conditions · 288 acts','Which facts does a clause depend on?','Check what evidence of consent, approval or an earlier event can establish.'],
 ['citationGroup/6641','Insurance · Article 48(7-1)','Why do three references lead to removed articles?','Follow all 15 destinations and see the amendment that inserted the list.'],
 ['citationGroups','10,072 groups · 268 acts','Where do the references lead?','Trace the numbers in each list and try a conditional reading.'],
 ['trainees','Two languages · Article 11(9)','Do 13 provisions apply to trainees?','The two texts list the same 13 provisions. Follow the opposite answers back to the 2019 amendment.'],
 ['verbLimits','Seven comparisons','Where does the negative belong?','Try the earliest meeting date or the maximum number of checks in a year.'],
 ['procedures','15,302 readings · 281 acts','What does the procedure say?','Explore filing, approval, notice, payment and other actions with their conditions.'],
 ['recount','Election law · Article 43','Where did paragraph 2 go?','Compare the June and July recount clauses. Both cite paragraph 2, which disappeared in July.'],
 ['ballotCheck','Ballot rules · Articles 42–43','What if a voter marks two names?','Change the contest and see when the exception applies. Test a commission vote or a portable ballot box.'],
 ['carveouts','3,281 readings · 237 acts','Which cases are left out?','Check one exception at a time and see what follows when the evidence is missing or disputed.'],
 ['signedVAT','Tax Code · 17 amounts','Can the amount be negative?','Compare an adjusted advance payment with a VAT credit and test what happens when there are no sales.'],
 ['rotation','Three limits · Four offices','Does the first election count?','Compare a ban on consecutive elections, a cap of two elections and a cap of two reelections.'],
 ['mutual','Mutual insurance · Articles 17–20','Can a nonmember chair the society?','Compare the two membership tests and see how the chair decides a tied board vote.'],
 ['modalities','4,413 readings · 252 acts','What does “may” allow?','Test whether a provision allows an action, allows omission or bars an action.'],
 ['numbering','Six bilingual checks','Did the amendment add item 1 or 1-1?','Compare the requested number with the printed quotation and follow the two gaps explained by later changes.'],
 ['changes','21,460 amendments · 243 acts','Where did the new wording land?','Find full matches, later texts and one passage that exactly matches another act’s amendment.'],
 ['cargo','Merchant Shipping · Article 95','Who gets the sale proceeds?','Change the sale price and see which costs remain uncovered.'],
 ['insurance','Article 4(3) · Insurance','Why are passengers in the auditors’ law?','Compare three lines against two neighboring amendments in Russian and Kazakh.'],
 ['conjunction','Article 11(2) · Administrative procedure','One act, one action, or both?','Compare “and/or” with a repeated “and” and test when the readings differ.'],
 ['paired','1,321 pairs · 148 acts','Does one alternative suffice?','Change the facts behind a crew appointment or a filmed stage performance.'],
 ['sharedText','483 shared passages','Where do laws share text?','Open two matching passages side by side in the source archives.'],
 ['starts','220 acts · 239 special targets','When does a law actually start?','Check different start dates in the same act and see how the choice of publication changes the calculation.'],
 ['editions','Financial Market Act · Article 9-5','Which item 7 disappeared?','Three references to one document were removed. See which item 7 stayed and check the effective date.'],
 ['reporting','Tax Code · Article 55','One reporting rule, two thresholds','Compare the 2026 bank reporting criteria and see why the same commencement rule is numbered 4 in Russian and 3 in Kazakh.'],
 ['parents','4,650 lists · 274 acts','What happens after an exception?','A heading inside one item interrupted 28 lists. Follow the restored numbering and test which conditions apply.'],
 ['plates','Tax Code · Article 667','What makes 777 so expensive?','Try any three digits. The same 118 numbers appear on two exclusion lists, and matching letters add exactly 57 index units to every listed price.'],
 ['indices/2022','Monthly calculation index · 2005–2026','One month, two index values','Compare the two April 2022 rates, then try a threshold from 90 acts.'],
 ['zones','Semipalatinsk · Articles 12 and 13','Which year sets the amount?','Compare whole years of residence with the index on the day of payment.'],
 ['spending/2027/0','Budget transfers · 2026–2028','Which amounts appear twice?','Trace ₸297.8 billion in two funding minimums already included in the capital expenditure table.'],
 ['transfers/2028','Eight transfer acts · 24 years','Which way does the money go?','See when Mangystau switches from receiving funds to paying in and why Pavlodar needs a separate check.'],
 ['identity','Identity Documents Act · Article 7','Why does a birth certificate need no photo?','Compare twelve document types, five exceptions and a separate identification number rule.'],
 ['filings','Document lists · 57 acts','All items or one alternative?','Test a set of attachments or a choice of documents. Check what happens when a numbered item is removed.'],
 ['priority/newBank','Seven payment schedules','Where does the next tenge go?','Move a penalty in the payment order and see why the result changes by ₸8,000.'],
 ['bank','Banking law · Article 135','One law, three repeal dates','Look up 1,686 positions and check how earlier agreements affect the choice of law.'],
 ['housing','Housing Act · Article 42','Which owners count?','Two lists have items 9 and 11. The cited paragraph has neither. Compare the results of two votes.'],
 ['revision','Act 291-VIII · May 20, 2026','Four flags, one amendment','Replay a change from paragraph 9 to paragraph 8 and check its effective date.'],
 ['budget/7578','Budget arithmetic','A 400 billion tenge difference','Two language versions disagree on a 2012 allocation. Add up nine programmes and check the parent total.'],
 ['percent','Social Code · Article 58','A decimal place worth checking','The Russian text reads 0.008% and the Kazakh text reads 0.08%. See how the common cap changes the result.'],
 ['percent/707','Railway Transport Act · Article 5-2','Below 75% or at least 75%?','Test the shareholding after a disposal against both published versions of the prohibition.'],
 ['percent/1033','Gas Supply Act · Article 14','A threshold that flips direction','At 0.1%, the two printed conditions for an exception give opposite answers.'],
 ['scientist','Science Act · August 2026','When did 40 become 44?','Compare the old and amended conditions for young scientists, including childcare and time in research.'],
 ['pensions','Social Code · Articles 199–207','One birthday, two thresholds','Test a birth date against the ordinary pension age, then calculate the basic pension percentage.'],
 ['ages','Age conditions · 105 acts','What happens on a birthday?','Check 740 age expressions, including ranges with different possible endpoints.'],
 ['affiliates','Partnerships Act · Article 12-1','Which paragraph 2?','Five passages cite the same number. One paragraph lists affiliates and the other defines control.'],
 ['vat','Tax Code · Articles 99–102','One deal or annual turnover?','Try a ₸1 million deal that crosses the VAT threshold and compare two filing triggers.'],
 ['scopes','List interpretation · 118 acts','What does this list establish?','Check how explicit negation and uncertain evidence affect a listed condition.'],
 ['care','Children’s Rights Act · Article 28-2','Who counts as a mentor?','Compare a definition with the first exclusion and trace an amendment across two archive copies.'],
 ['restrictions','Definitions · 197 acts','Which alternative does the condition modify?','Test a qualifier against two possible readings. Keep missing evidence and conflicting evidence separate.'],
 ['excise','Tax Code · Article 537','Two texts, two excise rates','The printed rates differ for two products. Compare the amounts for any volume.'],
 ['oil','Tax Code · Article 778','Where does the last band start?','All 190 percentages match, yet one volume limit appears twice.'],
 ['profit','Tax Code · Article 808','A reference that leads to gas reserves','Trace seven bands of excess profit and check the final citation.'],
 ['commission','Land Code · Article 43','Four yes votes, two answers','Six members of a nine-member commission attend. Does a majority of those present carry the decision?'],
 ['deal','Company votes · Article 73','Whose votes count?','Try two ways to count the same votes on a transaction involving an interested party.'],
 ['company','Company votes · Article 36','Enough to meet, enough to pass?','Keep the votes fixed and change the motion. See which threshold moves.'],
 ['ref/24','Tax Code · Article 510','Where is subpoint 3?','The target has paragraphs, but no numbered subpoint 3 in the snapshot. Inspect both ends of the citation.'],
 ['land','Tax Code · Article 578','A higher score, a lower rate','Change the land quality score from 46 to 47. The listed rate drops by ₸39.57 per hectare.'],
 ['publications','Publication records','Two dates for one newspaper issue','The same issue is dated eight days apart. One date even precedes the law itself.'],
 ['lab/329','Labour Code','When two rules disagree','Toggle a seasonal work stoppage and sick leave. See which conditions produce two incompatible answers.'],
 ['debt','Personal bankruptcy','A 200 tenge difference','Compare the statutory threshold with a figure in a public guidance note.'],
 ['teachers','Delegated rules','What changes after two months?','Trace teacher pay from the law to a ministerial order and check when the calculation starts over.'],
 ['ends','Source review','Nine end dates the parser missed','Compare both source notes, including an article whose historical text is still printed.'],
 ['openings','Text coverage','When the heading contains a rule','Read 118 sentences without a separate article body.'],
 ['ombudsman','Financial ombudsman','One paragraph, two dates','Trace two exceptions across three editions and test when a repeat complaint can be reviewed.'],
 ['amnesty','Historical case · 2006','Two dates, two tests','Compare the time served when a law took effect with the remaining term at review.'],
 ['coverage','Research limits','What is still missing?','Inspect every numbered position in the core model. A tagged fragment can leave most of a rule open.'],
 ['browse','Evidence','Follow a clause to its source','Search definitions, conditions, sanctions, time limits and powers by act or article.']];
 main.innerHTML=`<div class="hero"><div><div class="label">Open legal research · Kazakhstan</div>
 <h1>Kazakhstan’s<br>laws in Lean 4</h1><p>What happens when you turn legal text into rules a computer can check? Explore the evidence, change the facts and see where the model stops.</p>
 ${local('method','How to read a finding →')}</div>
 <aside class="highlight"><div class="label">Case study · Labour Code 113(4)</div><h2>Is the deadline Monday or Tuesday?</h2><p>A contract ends on 26 August 2026. Count three working days on a Monday–Friday schedule using two holiday calendars.</p>
 <div class="pair"><div>Published plan<b class="number">1 Sep</b></div><div>July amendment<b class="number">31 Aug</b></div></div>
 <p><a href="#calendar">Change the dates and schedule →</a></p></aside></div>`+
 metrics([[S.acts_in_force,'Structured acts','coverage'],[S.articles,'Articles indexed','coverage'],[R.hits.length,'Citations to review','refs'],[S.coverage.unmodelled,'Positions without a direct model','coverage']])+
 `<div class="between"><h2>Explore the findings</h2>${local('catalogue','All '+num(Object.keys(R.sources).length)+' archive IDs →')}</div>
 <div class="cards">${cards.map(([path,label,t,d],i)=>`<a href="#${path}"><div class="index">0${i+1} · ${label}</div><h3>${t} ↗</h3><p>${d}</p></a>`).join('')}</div>
 <p>Lean checks statements about the encoded data and assumptions. The model is incomplete. A discrepancy between editions or two incompatible model outputs needs a separate legal review.</p>`;
}
const tags=['Excluded in snapshot','Repeated address','Manually modelled in part','List rule','List relationship','Isolated phrase','No direct model','Sentence rule','Time limit or start','Sanction','Condition or exception','Definition with a condition','Source or authority','Percentage expression','Age condition'];
const tagName=Object.fromEntries(R.tags.map((t,i)=>[t,tags[i]]));
function bars(c){
 const total=R.tags.slice(1).reduce((s,k)=>s+(c[k]||0),0);
 return `<div class="bars">${R.tags.slice(1).sort((a,b)=>(c[b]||0)-(c[a]||0)).map(k=>`<div class="bar ${k==='unmodelled'?'empty':''}"><span>${tagName[k]}</span><svg viewBox="0 0 ${total||1} 10" preserveAspectRatio="none" aria-hidden="true"><rect width="${c[k]||0}" height="10"/></svg><b>${num(c[k]||0)}</b></div>`).join('')}</div>`;
}
function coverage(){
 const data=Object.keys(R.atlas).sort((a,b)=>(R.direct[b]?.unmodelled||0)-(R.direct[a]?.unmodelled||0));
 list(head('Core model','What has been formalised?',`Of ${num(S.units)} numbered positions, ${num(S.units_excluded)} are marked as excluded. Each of the remaining ${num(S.units-S.units_excluded)} appears in exactly one category below.`)+
 `<div class="columns"><div><h2>${num(S.coverage.unmodelled)} without a direct model</h2><p>Each position gets the first matching label. Even a manual model may cover only part of a provision. Article headings and unnumbered paragraphs are outside this count.</p><p>${local('enumerations','18,522 new list items')+' · '+local('method','How the checks work →')}</p></div>${bars(S.coverage)}</div><p>${local('bank','Banking repeal dates')} · ${local('ends','Nine end dates')} · ${local('openings','280 opening passages')} · ${local('amnesty','A historical example')}</p><h2 class="split">Browse all 313 acts</h2>`,
 entries(data,a=>[[a,title(a),R.catalog[a][0]].join(' '),R.catalog[a][4]]),
 ({item:a})=>row('act/'+a,a,title(a),R.atlas[a][1].length+' articles · RU '+R.catalog[a][2],num(R.direct[a]?.unmodelled||0)+' open'),
 'Act name or ID',{code:'Codes',law:'Laws','constitutional-law':'Constitutional laws',constitution:'Constitution'});
}
const scopeLinks=new Map();
E.scopeLists.forEach((g,j)=>g.items.forEach((r,k)=>scopeLinks.set([g.act,g.article,r[1]].join(':'),'scope/'+j+'/'+k)));
E.filings.forEach((g,j)=>g.items.forEach((r,k)=>scopeLinks.set([g.act,g.article,r[1]].join(':'),'filing/'+j+'/'+k)));
function act(a){
 if(!has(R.atlas,a))return catalogue();
 const [mod,arts]=R.atlas[a],labels=new Map((window.articles[a]||[]).map(([n,s])=>[n,s]));
 const data=[];
 for(const [n,paths,kinds] of arts){
   const words=paths.split(' ');
   for(let i=0;i<kinds.length;i++)data.push([n,words[i],R.tags[parseInt(kinds[i],16)],i,labels.get(n)||'']);
 }
 const intro=local('coverage','← Coverage')+head(a,title(a))+startLink(a)+
 (a==='Z950002444_'?'<p class="callout">Historical text. Repeal dates vary by provision. '+local('bank','Check individual dates →')+'</p>':'')+
 `<p>${official(a)} · ${official(a,'Kazakh source','kaz')} · ${local('source/'+a,'Archive record')} · ${local('browse/intervals/'+a,'Time limits')}</p><details><summary>Source title and coverage by category</summary><p lang="ru">${h(R.catalog[a][0])}</p>${bars(R.direct[a]||{})}<p><code>KzLaw.Coverage.${mod}.ok_${a}</code></p></details><p class="note">The search below covers numbered positions. Article headings are quoted in their source language. The index distinguishes repeated numbers within an article.</p>`;
 list(intro,entries(data,([n,p,t,i,s])=>[[n,p,t,tagName[t],s].join(' '),t]),({item:[n,p,t,i,s]})=>
 `<details><summary>${h(place(n,p))} · ${tagName[t]} · index ${i}</summary>${priorNote(a,n,i)}${pairedLink(a,n,i)}<p lang="ru">${h(s)}</p><p>${official(a)} · ${local(scopeLinks.get([a,n,i].join(':'))||(t==='age'?'ages/'+a+'/'+n:t==='percentage'?'percentages/'+a+'/'+n:'browse/'+({dependency:'dependencies','time-window':'intervals',gate:'gates',sanction:'sanctions',subject:'termsView',clause:'clauses','list-rule':'ruleGroups',relation:'relations'}[t]||'clauses')+'/'+a+'/'+n),'Look for rules in this article')}</p></details>`,'Article, path or original heading',tagName);
}
const priNames={oldBank:'Former bank loan · First 90 days',oldLate:'Former bank loan · After 90 days',oldMortgage:'Former personal mortgage',newBank:'2026 bank loan',micro:'Microcredit',taxDebt:'Tax arrears',customsDebt:'Customs arrears'};
const priLabels={overduePrincipal:'Overdue principal',overdueInterest:'Overdue interest',penalty:'Penalty',principal:'Current principal',interest:'Current interest',overdueFees:'Overdue fees',fees:'Fees',costs:'Recovery costs',tax:'Tax shortfall',lateCharge:'Late charges',fine:'Fines',customs:'Duties, taxes and interest'};
const priDates={march:'2026-03-19',july:'2026-07-01',january:'2027-01-01'};
const priTag=k=>priDates[k]||({excluded:'Excluded in snapshot',mixed:'Several dates'})[k];
const bankRows=new Map(E.priority.bank.map(([n,p,i,k])=>[n+'/'+i,k]));
const mcLinks=new Map();
E.mci.forEach(r=>{const key=[r.act,r.article,r.index].join(':');if(!mcLinks.has(key))mcLinks.set(key,r.id)});
function priorNote(a,n,i){
 const dateId=startPaths.get([a,n,i].join(':'));if(dateId!==undefined)return '<p>'+local('start/'+dateId,'Check the start rule')+'</p>';
 if(edBySite.has([a,n,i].join(':'))||a===edMarket&&n==='9-5'&&[20,23,31,43].includes(+i)||a===edFund&&n==='4-1'&&+i===0)return '<p>'+local('editions','Compare editions and references')+'</p>';
 const parentId=parMap.get([a,n,i].join(':'));
 if(parentId!==undefined)return '<p>'+local('bound/'+parentId,'Check the entire numbered list')+'</p>';
 if(a==='K2500000214'&&n==='667'&&[38,45].includes(+i))return '<p>'+local('plates','Compare the car registration fees')+'</p>';
 if(a==='Z920003600_'&&['12','13'].includes(n))return '<p>'+local('zones','Check the residence schedule')+'</p>';
 const id=mcLinks.get([a,n,i].join(':'));
 if(id!==undefined)return '<p>'+local('mci/'+id,'Check a monthly index amount')+'</p>';
 const plan=Object.keys(TR.years).find(y=>TR.years[y].plan.act===a);
 if(plan&&['1','2'].includes(n))return '<p>'+local('transfers/'+(+plan+i),'Check the regional amounts')+'</p>';
 if(a===trCode&&['79','80'].includes(n))return '<p>'+local('spending/2027/13','Check a funding minimum')+'</p>';
 if(a===identityAct&&['6','7','19'].includes(n))return '<p>'+local(n==='19'?'filing/83':'identity','Check the identity document rules')+'</p>';
 if(a!=='Z950002444_')return '';
 const tag=bankRows.get(n+'/'+i);
 return tag?'<p>Article 135(6) · '+(priDates[tag]?'Repeal date ':'')+local('bank/'+n,priTag(tag))+'</p>':'';
}
const priInput=(id,name,v)=>'<label>'+h(name)+'<input inputmode="numeric" id="'+h(id)+'" maxlength="13" value="'+h(v)+'"></label>';
const priMoney=v=>'₸'+num(v);

const TR=E.transfer,trName=r=>TR.regions[r],trAct='Z2500000238',trCode='K2500000171';
const trYears=Object.fromEntries(Object.keys(TR.years).map(y=>[y,y]));
const trUnit=n=>n==null?'Blank':num(n);
const trBillions=n=>(n%1000?'≈ ₸':'₸')+(n/1e6).toLocaleString('en-US',{maximumFractionDigits:3})+' billion';
const trYear=(id,name,v)=>field(id,name,{2026:2026,2027:2027,2028:2028},v);
const trRegions=Object.fromEntries(TR.regions.slice(1,21).map((s,i)=>[i+1,s]));
function transfers(y='2028'){
 if(!has(TR.years,y))y='2028';
 const {plan,annual}=TR.years[y],labels=['','To national budget','From national budget'];
 const [up,down]=[1,2].map(d=>plan.lines[d][0][1]);
 const display=(kind,d)=>kind.lines[d].slice(1).map(x=>x[0]);
 const all=[...new Set([...(y>=2026?Object.keys(trRegions).map(Number):[]),...display(plan,1),...display(plan,2)])].sort((a,b)=>trName(a).localeCompare(trName(b),'en'));
 const withOrder=annual&&[1,2].some(d=>String(display(plan,d))!==String(display(annual,d)));
 const rows=all.map(r=>{
   const d=display(plan,1).includes(r)?1:display(plan,2).includes(r)?2:0;
   const place=(kind,r)=>d?kind.lines[d].findIndex(v=>v[0]===r):-1;
   const a=place(plan,r),b=annual?place(annual,r):-1;
   const match=annual&&d&&a>0&&b>0&&plan.lines[d][a][1]===annual.lines[d][b][1];
   const note=!d?'Neither list':!annual?'No annual check':!match?'Review':a===b?'Matches':'Matches · row '+a+' → '+b;
   return [y>=2026?local('spending/'+y+'/'+r,trName(r)):h(trName(r)),d?labels[d]:'—',d?num(plan.lines[d][a][1]):'Unlisted',note];
 });
 main.innerHTML=local('spending/2027/0','Compare overlapping expenditure tables →')+
 head('Eight transfer acts · 2005–2028','Which way does the money go?',
 'Article 1 lists withdrawals paid into the national budget. Article 2 lists subventions paid out to regions and cities. These figures describe plans. Actual payments can differ.')+
 '<div class="line">'+field('trYear','Budget year',trYears,y)+'</div>'+
 '<div class="pair">'+ageBox('Withdrawals',trBillions(up),display(plan,1).length+' budgets pay in')+
 ageBox('Subventions',trBillions(down),display(plan,2).length+' budgets receive funds')+'</div>'+
 '<p class="callout">Net planned outflow to local budgets in '+y+' · <b>₸'+num((down-up)*1000)+'</b></p>'+
 (y>=2026?'<p>Mangystau switches from receiving funds in 2027 to paying in under the 2028 plan. Pavlodar appears in neither 2028 list. It still has an entry in '+local('spending/2028/13','Annex 1')+'.</p>':'')+
 (withOrder?'<p class="note">Kostanay and Kyzylorda switch row positions. Match the jurisdiction first, then compare its amount.</p>':'')+
 '<p>Figures in thousands of tenge. '+(annual?'Both editions were also checked against the annual budget.':'There is no comparison with an annual appropriation for this year.')+'</p>'+
 table(['Region or city','Flow','Thousands of ₸','Annual budget'],rows)+
 '<p>'+official(plan.act,'Transfer law in Russian')+' · '+official(plan.act,'Kazakh','kaz')+
 (annual?' · '+official(annual.act,'Annual budget · Articles '+annual.articles[1]+' and '+annual.articles[2]):'')+
 ' · <code>KzLaw.TransferData.y'+y+'</code></p>'+
 '<p>Historical place names follow the printed schedules. The 2023–2025 act comes from the secondary archive. It is outside the count of 313 indexed acts.</p>';
 $('#trYear').onchange=e=>location.hash='transfers/'+e.target.value;
}
function spending(y='2027',id='0'){
 if(!['2026','2027','2028'].includes(y))y='2027';
 if(id!=='0'&&!has(trRegions,id))id='0';
 const data=key=>TR.tables[key][id],val=key=>data(key)[+y-2026],v=val('4/0'),r=val('5/0');
 const extra=(v??0)+(r??0),cap=val('2/0');
 const name=id==='0'?'All regions and cities':trName(id);
 const src=key=>file('ru/zakony/2025/'+trAct+'.md#L'+data(key)[3],'Line '+data(key)[3]);
 const items=[['1/0','Earmarked general transfers'],['2/0','Capital expenditure'],['3/0','Development expenditure'],
  ['4/0','Minimum · veterinary facilities'],['5/0','Minimum · rural infrastructure']];
 const source=key=>items.find(x=>x[0]===key)[1];
 main.innerHTML=local('transfers/'+y,'← Main transfer schedules')+
 head('Act 238-VIII · Article 3','Which amounts appear twice?',
 'The capital expenditure table already includes two categories that reappear as funding minimums. Compare the same region and year across all five annexes.')+
 '<div class="line transfer">'+trYear('spendYear','Year',y)+field('spendArea','Regional budget',{0:'All areas',...trRegions},id)+'</div>'+
 '<div class="pair" id="trOverlap">'+ageBox('Annex 2 · '+name,cap==null?'Blank':trBillions(cap),'Capital expenditure in '+y)+
 ageBox('Counted twice if added again',extra?trBillions(extra):'No printed minimum','Amounts repeated in Annexes 4 and 5')+'</div>'+
 '<p class="note">Figures in thousands of tenge. A blank means that no figure was printed for this cell.</p>'+
 table(['No.','Annex','Thousands of ₸','Source'],items.map(([key,label])=>[key[0],h(label),trUnit(val(key)),src(key)]))+
 '<h2>Trace the repeated figures</h2>'+
 table(['Category','In Annex 2','Minimum','Two source rows'],[['2/1','4/0'],['2/8','5/0']].map(([a,b])=>[
   h(source(b).split(' · ')[1]),trUnit(val(a)),trUnit(val(b)),src(a)+' · '+src(b)]))+
 '<p>Lean checked all 126 cells in the two comparisons, including the totals and blanks. The figures agree. Adding both minimums to capital expenditure again would overstate the three-year total by <b>₸297,800,531,000</b>.</p>'+
 (id==='0'?'<p>'+local('spending/2027/13','Test the year-end calculation for Pavlodar →')+'</p>':
 '<h2>What falls below the minimum?</h2><p>Assume the rules in Budget Code Article 79(3) apply. Compare the adjusted minimum with the year-end consolidated payment plan. Use thousands of tenge.</p>'+
 '<div class="line">'+field('trKind','Minimum',{'4/0':'Veterinary facilities','5/0':'Rural infrastructure'},r!=null?'5/0':'4/0')+
 field('trConfirm','Applicable rules and revisions',{no:'Unconfirmed',yes:'Assume confirmed'},'no')+'</div>'+
 '<div class="line">'+priInput('trRevision','Approved revised minimum, if any','')+priInput('trPlan','Year-end payment plan',4000000)+'</div>'+
 '<output id="trDifference" class="callout" aria-live="polite"></output>'+
 '<p>The positive difference is taken into account for the next three-year period. Its effect on the next allocation is a separate question. This example does not validate the authority to revise a minimum.</p>')+
 '<p>'+sourceAt(trAct,'rus','z75','Article 3')+' · '+sourceAt(trAct,'kaz','z69','Kazakh')+' · '+
 sourceAt(trCode,'rus','z2054','Budget Code 79(3)')+' · '+sourceAt(trCode,'kaz','z2054','Kazakh')+' · <code>KzLaw.TransferCases</code></p>';
 $('#spendYear').onchange=e=>location.hash='spending/'+e.target.value+'/'+id;
 $('#spendArea').onchange=e=>location.hash='spending/'+y+'/'+e.target.value;
 if(id==='0')return;
 function refresh(){
   const out=$('#trDifference'),amount=val($('#trKind').value);
   const revised=$('#trRevision').value.trim(),plan=$('#trPlan').value.trim(),integer=x=>/^(0|[1-9]\d{0,12})$/.test(x);
   if(amount==null){out.textContent='No minimum is printed here. No calculation.';return}
   if($('#trConfirm').value!=='yes'){out.textContent='Confirm the scope to calculate a difference.';return}
   if(!integer(plan)||(revised&&!integer(revised))){out.textContent='Use whole nonnegative numbers of up to 13 digits.';return}
   const minimum=revised?+revised:amount;
   out.textContent=num(minimum)+' minimum · '+num(plan)+' payment plan · '+num(Math.max(0,minimum-Number(plan)))+' thousand tenge below the minimum.';
 }
 main.oninput=refresh;refresh();
}

function priority(which){
 if(!has(priNames,which))which='newBank';
 const amounts={overduePrincipal:30000,overdueInterest:10000,penalty:8000,principal:20000,interest:5000,overdueFees:0,fees:0,costs:0,tax:30000,lateCharge:10000,fine:15000,customs:45000};
 const fields=E.priority.orders[which],compare=['oldBank','newBank','oldLate'].includes(which);
 const loan=!['customsDebt','taxDebt'].includes(which);
 const variant=which==='oldLate'?'newBank':'oldLate';
 const keys=[...new Set([...fields,...(compare?E.priority.orders[variant]:[])])];
 const src=E.priority.evidence.find(x=>x.rule===which);
 const note=which==='oldMortgage'?'This is the earlier separate rule for individual non-business mortgages.':
  which==='micro'?'This schedule for individual borrowers excludes contracts with a pawnshop.':
  loan?'Assume an individual borrower and an insufficient payment. Each balance must already be payable under the selected edition.':
  'Supply the established balances. Claims within a category are grouped together.';
 main.innerHTML=local('bank','Banking law dates →')+head('Payment priorities · Seven schedules','Where does the next tenge go?',note)+
 '<div class="line">'+field('priorityRule','Schedule · changing it resets the example',priNames,which)+priInput('cash','Payment in tenge',50000)+
 (which==='micro'?field('pawnbroker','Contract with a pawnshop',{no:'No',yes:'Yes'},'no'):'')+'</div>'+
 '<div class="pairs">'+keys.map(k=>priInput('claim_'+k,priLabels[k],amounts[k])).join('')+'</div>'+
 '<output id="alloc" aria-live="polite"></output>'+
 (compare?'<p>The former law moved the penalty behind the current instalment after 90 consecutive days. Article 58(20) of the 2026 law lists the penalty third. Overdue fees and fees have separate inputs because the two lists use different terms.</p><p>These figures only allocate established balances. Articles 58(19) and 60(3) separately restrict demands for certain charges accrued after specified periods. An amount accrued earlier and a new charge are different inputs.</p>':'')+
 '<p>Source · '+h(place(src.article,src.path))+' · '+sourceAt(src.act,'rus',src.anchor||'z867','Russian')+' · '+sourceAt(src.act,'kaz',src.kazAnchor,'Kazakh')+' · '+local('act/'+src.act,'Coverage')+'</p>'+
 '<p class="note">The examples isolate payment order. Check the applicable date, contract, eligibility, balances and other exceptions before drawing a legal conclusion.</p>';
 function update(){
  const out=$('#alloc'),read=id=>$('#'+id).value.trim();
  if(which==='micro'&&$('#pawnbroker').value==='yes'){out.textContent='Article 6(1-1) excludes pawnshop contracts. No schedule applied.';return}
  if(['cash',...keys.map(k=>'claim_'+k)].some(id=>!/^\d{1,13}$/.test(read(id)))){out.textContent='Enter non-negative whole tenge amounts.';return}
  const cash=+read('cash');
  for(const k of keys)amounts[k]=+read('claim_'+k);
  function distribution(rule){
   let left=cash,paid={},total=0;
   for(const k of E.priority.orders[rule]){total+=amounts[k];paid[k]=Math.min(left,amounts[k]);left-=paid[k]}
   return {paid,total,left};
  }
  const focus=distribution(which),other=compare&&distribution(variant);
  if(loan&&cash>=focus.total){out.textContent='Payment covers all listed balances. The insufficient-payment rule does not apply.';return}
  let top='<p>Allocated '+priMoney(cash-focus.left)+' of '+priMoney(cash)+'. Unallocated '+priMoney(focus.left)+'.</p>';
  if(compare){
   const less=amounts.overduePrincipal+amounts.overdueInterest,upper=less+amounts.penalty+amounts.principal+amounts.interest;
   const shift=Math.abs(other.paid.penalty-focus.paid.penalty);
   top+='<div class="pair">'+ageBox('Penalty · Selected',priMoney(focus.paid.penalty),priNames[which])+
    ageBox('Penalty · Comparison',priMoney(other.paid.penalty),priNames[variant]+(cash>=other.total?' · Balances paid in full.':''))+'</div>'+
    '<p class="callout">Difference · <b>'+priMoney(shift)+'</b>. '+(amounts.penalty&&amounts.principal+amounts.interest?
     'The penalty allocations differ strictly above '+priMoney(less)+' and below '+priMoney(upper)+'.':
     'The penalty or current instalment is zero, so moving it has no effect.')+'</p>';
  }
  out.innerHTML=top+table(['Priority','Owed','Paid','Left'],fields.map((k,i)=>[(i+1)+' · '+priLabels[k],priMoney(amounts[k]),priMoney(focus.paid[k]),priMoney(amounts[k]-focus.paid[k])]));
 }
 $('#priorityRule').onchange=e=>{location.hash='priority/'+e.target.value};
 main.oninput=e=>{if(e.target.id!=='priorityRule')update()};update();
}
function bank(article){
 const all=E.priority.bank,choices=Object.fromEntries(all.filter(x=>x[2]==='-1').map(([n])=>[n,'Article '+n]));
 if(!has(choices,article))article='50';
 main.innerHTML=local('coverage','← Coverage')+head('Banking Act · Article 135','When did the old law end?','The 1995 law has three repeal dates. The 2026 law was first published on January 17. Its general start was March 19, after 60 full calendar days.')+
 table(['Old law','Entire articles','Numbered positions'],['march','july','january','mixed','excluded'].map(k=>[priTag(k),num(E.priority.articles[k]),num(E.priority.positions[k])]))+
 '<p>Four articles contain several dates. In Article 50, compare items 4/1, 4/6 and 7-2. An exclusion already present in the snapshot takes precedence in this index.</p>'+
 '<div class="line">'+field('bankArticle','Former provision',choices,article)+'<label>Look up repeal on<input type="date" id="bankDay" value="2026-07-01"></label></div>'+
 '<div class="line">'+field('bankPath','Article or numbered position',{},'')+'</div><output id="bankOut" aria-live="polite"></output>'+
 '<h2 class="split">An earlier loan agreement</h2><p>Compare the agreement date with the date the particular legal relationship arose. The payment date alone cannot establish this second fact.</p>'+
 '<div class="line"><label>Contract signed<input type="date" id="contract" value="2026-02-10"></label><label>Relationship arose<input type="date" id="relationDay" value="2026-03-20"></label></div>'+
 '<output id="regime" aria-live="polite"></output>'+
 '<p>'+local('priority/newBank','Try seven payment schedules →')+'</p><p class="note">These two checks are independent. An earlier relationship may retain its earlier rules even after repeal. This comparison isolates Article 135(5), items 1 and 2. Specific overrides, earlier amendments and individual contract terms remain outside it.</p>'+
 '<p>'+sourceAt('Z2600000258','rus','z2919','Commencement')+' · '+sourceAt('Z2600000258','rus','z2949','Earlier contracts')+' · '+
 sourceAt('Z2600000258','rus','z2961','Repeal')+' · '+sourceAt('Z2600000258','kaz','z3022','Kazakh')+' · '+link('https://old.adilet.zan.kz/rus/docs/Z2600000258/info','Publication record')+'</p>';
 function paths(){
   const a=$('#bankArticle').value;
   const entries=all.filter(x=>x[0]===a);
   $('#bankPath').innerHTML=entries.map(([n,p,i,k])=>'<option value="'+i+'">'+h(p?p+' · '+priTag(k)+' · #'+i:'Article level · '+priTag(k))+'</option>').join('');
 }
 function update(){
   const a=$('#bankArticle').value,idx=$('#bankPath').value;
   const k=bankRows.get(a+'/'+idx),d=$('#bankDay').value;
   const date=id=>/^[0-9]{4}-[0-9]{2}-[0-9]{2}$/.test($('#'+id).value);
   $('#bankOut').innerHTML=!date('bankDay')?'Choose a valid date.':ageBox('Former Article '+a,priTag(k),
     k==='mixed'?'Choose a more specific numbered position.':k==='excluded'?'No repeal date inferred from this snapshot.':
     d>=priDates[k]?'The repeal date has been reached.':'The repeal date has not been reached. Earlier status needs a separate check.');
   const c=$('#contract').value,e=$('#relationDay').value,start=priDates.march;
   $('#regime').innerHTML=!date('contract')||!date('relationDay')||c>e?'Choose valid dates in chronological order.':
    e<start?ageBox('General comparison','Earlier law','Check the edition at the relevant earlier date.'):
    e===start&&c<start?ageBox('Earlier contract','Timing unresolved','The relationship began on the changeover day. Verify its time and treatment.'):
    ageBox('General comparison','2026 law',c<start?'The relationship arose after the changeover under an older agreement.':'The agreement was made on or after March 19.');
 }
 main.oninput=e=>{if(e.target.id==='bankArticle')paths();update()};paths();update();
}
const reviewRow=i=>E.citationReview[Number(i)-1];
const sourceAt=(act,lang,anchor,label)=>link('https://old.adilet.zan.kz/'+lang+'/docs/'+act+'#'+anchor,label);
function refs(){
 const cats=Object.fromEntries(E.citationReview.map(r=>[r.category,r.category]));
 list(head('Cross-references','75 flags in the archived text','31 have a single alternative level, 31 refer to inactive text and four were changed by a later amendment. The remaining nine need a closer look at the structure or edition.')+
 '<div class="callout">'+local('revision','Four references corrected in May')+' · '+local('housing','Two possible lists in the Housing Act')+' · '+local('ref/24','Tax Code Article 510')+' · '+local('duplicates','13 other citations with multiple targets')+'</div>',
 entries(R.hits,r=>{const v=reviewRow(r.index);return [[r.index,r.citing_act,title(r.citing_act),r.citing_article,r.cited_act,title(r.cited_act),r.cited_article,r.words,v.category,v.note].join(' '),v.category]}),
 ({item:r})=>row('ref/'+r.index,'#'+r.index,title(r.citing_act),place(r.citing_article,r.citing_unit)+' → '+title(r.cited_act)+' · '+place(r.cited_article,r.cited_unit),reviewRow(r.index).category,!reviewRow(r.index).effective),'Act, article or quote',cats);
}
function citationNote(id){
 const r=reviewRow(id);
 return '<div class="callout" id="reviewResult"><b>'+h(r.category)+'</b><p>'+h(r.note)+'</p>'+
 (r.alternatives?'<p>Live subitems ending in the same number · '+h(r.alternatives.split(' ').join(' · '))+'</p><small>Repeated paths represent separate occurrences. Numbers alone cannot identify the intended provision.</small>':'')+
 (r.effective?'<p>'+local('revision','Compare the editions of Article 66(5) →')+'</p>':
 ['34','35'].includes(id)?'<p>'+local('housing','Explore the two lists and compare vote counts →')+'</p>':'')+'</div>';
}
function revision(){
 const a='Z2500000245',b='Z2600000291';
 main.innerHTML=local('refs','← Citation review')+head('Prevention of Offences Act · Article 66(5)','Four flags, one amendment','The May 12 snapshot points to paragraph 9 of Article 59. That paragraph has no numbered list. Two other paragraphs contain every requested number.')+
 '<div class="line edition"><label>Edition date<input type="date" id="editionDay" min="2026-05-12" max="2026-12-31" value="2026-05-20"></label><button id="earlier">May 19</button><button id="later">May 20</button></div>'+
 '<output aria-live="polite" id="edResult"></output>'+
 '<h2>What identifies paragraph 8?</h2><p>Act 291-VIII directly replaces 9 with 8 in three passages. Its general start date is July 1. Article 2(1) brings this edit into force on first official publication, May 20, 2026. Both newspapers give that date. The electronic publication followed two days later.</p>'+
 table(['Passage','May 12 snapshot','After the edit','Flags'],[
 ['First','59(9)','59(8) · Whole list','No missing item'],
 ['Second','59(9) · 2, 3, 5','59(8) · 2, 3, 5',[71,72,73].map(i=>local('ref/'+i,'#'+i)).join(' · ')],
 ['Third','59(9) · 1','59(8) · 1',local('ref/74','#74')]])+
 '<p>The fourth ground is covered by the general reference. Neither of the next two passages names it individually. Other provisions may still supply a procedure.</p>'+
 '<p>'+file('ru/zakony/2025/Z2500000245.md#L1517','Original snapshot')+' · '+sourceAt(b,'rus','z276','Amendment')+' · '+sourceAt(b,'rus','z281','Effective date')+' · '+link('https://old.adilet.zan.kz/rus/docs/'+b+'/info','Publication record')+'</p>'+
 '<p>'+sourceAt(a,'rus','z655','Article 59')+' · '+sourceAt(a,'rus','z750','Consolidated Russian')+' · '+sourceAt(a,'kaz','z750','Consolidated Kazakh')+'</p>'+
 '<p class="note">This is a comparison of two texts. Later changes, other legal requirements and individual cases are outside this date test.</p>';
 const input=$('#editionDay');
 function update(){
   const revised=input.value>='2026-05-20';
   $('#edResult').innerHTML=!input.value||!input.validity.valid?'<p>Choose a date from May 12 through December 31, 2026.</p>':
    ageBox(revised?'Edited wording':'Earlier wording',revised?'Paragraph 8':'Paragraph 9',revised?'All four cited numbers exist under this paragraph.':'None of the four cited numbers exists under this paragraph.');
 }
 $('#earlier').onclick=()=>{input.value='2026-05-19';update()};
 $('#later').onclick=()=>{input.value='2026-05-20';update()};
 main.oninput=update;update();
}
const topics=['Management form','Management entity','Election of officers','Registration initiative group','Hiring a building manager','Annual expense estimate','Current contributions','Additional savings contributions','Parking and storage fees','Targeted contributions','Targeted parking and storage fees','Major repairs','Spending savings','Lifts','Annual report','Common property','Use of shared space','Digital system','Remuneration','Chair’s pay','Repair contractor','Other management matters'];
function housing(){
 const a='Z970000094_',b='Z2500000207';
 const input=(id,label,n)=>'<label>'+label+'<input inputmode="numeric" maxlength="7" id="'+id+'" value="'+n+'"></label>';
 const group=(k,n,p,v)=>'<div class="line ownerCounts">'+input(k+'N','All owners',n)+input(k+'P','Voting',p)+input(k+'Y','In favour',v)+'</div>';
 main.innerHTML=local('refs','← Citation review')+head('Housing Act · Article 42','Which owners count?','Paragraph 9 names items 9 and 11 of paragraph 6. Paragraph 6 covers notice and has no such list. Both language versions contain the same reference.')+
 table(['Para.','Item 9','Item 11'],[['5 · Agenda','Current parking and storage fees','Targeted parking and storage fees'],['6 · Notice','No item','No item'],['14 · Minutes','Results of the vote','Annex to the minutes']])+
 '<p>Paragraph 5 matches the subject. Try it as a hypothesis. The literal reference remains unresolved.</p>'+
 '<div class="line">'+field('agenda','Agenda item in paragraph 5',Object.fromEntries(topics.map((t,i)=>[i+1,(i+1)+' · '+t])),9)+'</div>'+
 '<h3>Apartment and non-residential owners</h3>'+group('flat',10,6,4)+
 '<div id="garage"><h3>Parking and storage owners</h3>'+group('park',7,5,4)+'</div>'+
 '<output id="houseResult" aria-live="polite"></output>'+
 '<p class="note">Assume one vote per owner and that everyone present votes. Article 42(7) also covers owners with multiple properties and joint ownership. The calculator leaves these cases out. It compares the thresholds independently and cannot establish which meeting is legally valid.</p>'+
 '<h2>Why the count changes</h2><p>Paragraph 8 requires more than half of all apartment and non-residential owners to participate. Items 6 through 16 and item 21 use a majority of all owners. Other items use a majority of participants. Paragraph 9 separately uses a majority of all parking and storage owners for the issues it references.</p>'+
 '<p>'+local('ref/34','Flag 34')+' · '+local('ref/35','Flag 35')+' · '+sourceAt(a,'rus','z1914','Agenda')+' · '+sourceAt(a,'rus','z1928','Notice')+' · '+sourceAt(a,'rus','z1945','Minutes')+'</p>'+
 '<p>Article 42(9) · '+sourceAt(a,'rus','z1931','Russian')+' · '+sourceAt(a,'kaz','z1924','Kazakh')+'<br>Act 207-VIII · '+sourceAt(b,'rus','z306','Russian')+' · '+sourceAt(b,'kaz','z303','Kazakh')+'</p>';
 function read(k){
  const values=['N','P','Y'].map(z=>$('#'+k+z).value.trim());
  const [n,p,v]=values.map(Number);
  return values.every(x=>/^\d{1,7}$/.test(x))&&n>0&&n>=p&&p>=v?{n,p,v}:null;
 }
 function update(){
  const i=Number($('#agenda').value),a=read('flat'),b=read('park'),double=i===9||i===11;
  const out=$('#houseResult');$('#garage').hidden=!double;
  if(!a||double&&!b){out.textContent='Enter whole counts. Total must be positive and at least as large as turnout. Votes in favour cannot exceed turnout.';return}
  const all=i>=6&&i<=16||i===21;
  const q=a.p*2>a.n,den=all?a.n:a.p;
  const show=(label,v,n,ok=true)=>ageBox(label,!ok?'No quorum':2*v>n?'Pass':'Fail',v+' in favour. '+(Math.floor(n/2)+1)+' required out of '+n+'.');
  out.innerHTML='<p>Participation · '+a.p+' of '+a.n+' owners. '+(q?'Quorum met.':'Quorum fails.')+'</p><div class="pair">'+
    show('Paragraph 8 · '+(all?'All owners':'Participants'),a.v,den,q)+
    (double?show('If paragraph 5 was intended · Parking and storage',b.v,b.n):'')+'</div>'+
    (double?'<p class="callout">Literal paragraph 9 · The missing items prevent a result for this agenda item.</p>':'');
 }
 main.oninput=update;update();
}
function reference(id){
 const f=R.hits.find(v=>v.index===id);if(!f)return refs();
 const boxes=['citing','cited'].map((k,i)=>{
  const a=f[k+'_act'];
  return `<div class="box"><div class="label">${i?'Target':'Source'} · ${h(a)}</div><h2>${h(title(a))}</h2><p>${h(place(f[k+'_article'],f[k+'_unit']))}</p><small>Snapshot · ${h(f[k+'_captured'])}</small><p>${official(a)} · ${local('act/'+a,'Coverage')}</p></div>`;
 });
 main.innerHTML=local('refs','← Citation review')+head('Reference '+id,E.labels[f.verdict],E.tips[f.verdict])+citationNote(id)+
 `<div class="pair">${boxes.join('')}</div>${id==='24'?'<p class="callout alert">Article 510(3) points to subpoint 3 of Article 439(1). In this edition the target has unnumbered paragraphs. The formal structure contains no numbered subpoint 3 at that address.</p>':''}
 <h3>Original excerpt</h3><blockquote lang="ru">${h(f.words)}</blockquote><p>Second archive match · source ${h(f.source)} · target ${h(f.target)}</p><p class="note">A matching string in two archives does not settle how a court would read it. The printed numbering and the applicable version still need checking.</p>`;
}
const iso=i=>C.days[i];
const pretty=i=>iso(i)?new Date(iso(i)+'T00:00Z').toLocaleDateString('en-GB',{weekday:'short',month:'short',day:'numeric',timeZone:'UTC'}):'Outside the 2026 calendar';
const dateField=(id,label,value)=>`<label>${label}<input required type="date" min="2026-01-01" max="2026-12-31" id="${id}" value="${value}"></label>`;
const weekLabels={five:'Monday to Friday',six:'Monday to Saturday'};
function dueDay(start,n,days){
 if(start<0||start>=days.length||!Number.isInteger(n)||n<1)return -1;
 for(let i=start+1;i<days.length;i++)if(days[i]==='work'&&--n===0)return i;
 return -1;
}
function monthGrid(s,day,end){
 const base=iso(day).slice(0,7);
 const from=C.days.indexOf(base+'-01'),empty=(new Date(iso(from)+'T00:00Z').getUTCDay()+6)%7;
 const order=['Mo','Tu','We','Th','Fr','Sa','Su',...Array(empty).fill('')];
 return `<div class="cal">${order.map(t=>`<b>${t}</b>`).join('')}${C.days.map((d,i)=>d.startsWith(base)?
 `<span title="${d} · ${s[i]}" class="${s[i]==='work'?'work':s[i]==='weekend'?'off':'off special'} ${i===day?'active':''} ${i===end?'end':''}">${Number(d.slice(8))}</span>`:'').join('')}</div>`;
}
function calendar(id){
 const span=at(R.intervals,id),linked=span&&span[8]==='work'&&span[10]==='upper';
 const limit=linked?span[9]:3,lab=!linked||id==='546';
 main.innerHTML=head('2026 · calendar comparison',lab?'Three working days after termination':'Count working days','The published calendar moves the holiday from Sunday 30 August to Monday 31 August. The July amendment removes the August holiday. The new March date had already passed when the change took effect.')+
 (linked?`<p>${local('entry/intervals/'+id,'Source · '+title(span[0])+' · '+place(span[1],span[2]))} · ${limit} working days. This scenario starts on the next day. Check the specific trigger and schedule before using it.</p>`:'<p>Article 113(4) of the Labour Code sets a three-working-day limit for final payment. Article 61(3) separately dates delivery or dispatch of the copy of the termination act from its issue.</p>')+
 `<div class="line">${dateField('event',lab?'Contract end date':'Event date','2026-08-26')}${field('week','Standard work schedule',weekLabels,'five')}${lab?dateField('issued','Act issue date','2026-08-27'):''}</div>
 <output id="dates" aria-live="polite"></output>
 <details><summary>Why the calendars differ</summary><p>Under the July change, 15 March is the new Constitution Day. The model uses the rule in force on each date. It does not backdate that change. Both calendars include 6 July.</p>
 <p>${link(C.plan,'Published production calendar')} · ${official('Z2600000306','Act 306, Article 1(26) and Article 2')} · ${official('Z010000267_','Holidays Act')} · ${official('K1500000414','Labour Code')}</p><p>For each holiday on a weekend, the next available working day is taken off. The model also accounts for 7 January and 27 May 2026. It assumes no individual shift schedule or special closures.</p></details>
 <section><h2>How far does the difference reach?</h2><p>The comparison covers ${num(C.upper)} working-day upper bounds across ${C.acts} acts. Starting each one on the day after each possible event date gives ${num(C.comparisons)} scenarios over the two work schedules. Changing calendars changes ${num(C.changed.five)} five-day results and ${num(C.changed.six)} six-day results within 2026. Many clauses share the same lengths. These are simulated outcomes.</p>
 <p>${local('browse/intervals','Browse all time limits →')}</p></section>`;
 function update(){
  const w=$('#week').value,a=C.days.indexOf($('#event').value),b=lab?C.days.indexOf($('#issued').value):a;
  if(a<0||b<0){$('#dates').textContent='Choose dates within 2026.';return}
  $('#dates').innerHTML='<div class="pair">'+['published','july'].map(v=>{
    const k=v+'-'+w,s=C.states[k],d=dueDay(a,limit,s),copy=dueDay(b,3,s);
    const counted=s.map((t,i)=>t==='work'&&i>a&&i<=d?pretty(i):null).filter(Boolean);
    return `<div class="box"><div class="label">${v==='published'?'Published plan':'July amendment'} · ${C.totals[k]} working days</div>
      <h2 class="due">${pretty(d)}</h2>
      <p>${lab?'Payment deadline':'End of the example period'} · ${limit} working days</p>
      ${lab?`<p>Act copy due · <b>${pretty(copy)}</b></p>`:''}
      <b>${new Date(iso(a)+'T00:00Z').toLocaleDateString('en-GB',{month:'long',year:'numeric',timeZone:'UTC'})}</b>${monthGrid(s,a,d)}
      <small>Outline · event. Green · working day. Dark green · due day if in this month.</small>
      ${d>=0?`<details><summary>Counted working days</summary><p>${counted.join(' · ')}</p></details>`:''}</div>`;
  }).join('')+'</div><p class="note">The weekly schedules are assumptions. If a calculation needs dates beyond this year, the model leaves the answer open. No weekends-only fallback is used.</p>';
 }
 main.querySelectorAll('input,select').forEach(e=>e.onchange=update);update();
}
function publications(){
 const groups=new Map();
 for(const r of R.printConflicts){const k=r.outlet+'-'+r.serial+'-'+r.issue;if(!groups.has(k))groups.set(k,[]);groups.get(k).push(r)}
 const papers={ru:'Kazakhstanskaya Pravda',kk:'Egemen Qazaqstan'};
 const detail=Array.from(groups.values()).sort((a,b)=>Number(b[0].serial==='28460')-Number(a[0].serial==='28460')).map(g=>{
   const r=g[0];return `<details ${r.serial==='28460'?'open':''}><summary>${papers[r.outlet]} · no. ${h(r.issue)} (${h(r.serial)}) · ${r.spread} days apart</summary>`+
     table(['Publication','Act ID','Dated','Official record'],g.map(x=>[x.day,local('pub/'+x.act,x.act),x.header||'Unknown',official(x.act,'Record','rus','/info')]))+'</details>';
 }).join('');
 const intro=head('Metadata review','Two dates for one issue','The record for Act 257 gives 3 December 2014. Act 259 gives 25 November for the very same issue, three days before the date of that law. The original newspaper would help establish which entry is correct.')+
 detail+'<p>'+local('starts','Test 459 start rules')+'</p><h2 class="split">Publication records</h2><p>For 802 acts the general rule allows a hypothetical date. In 357 cases the choice of publication changes the result. A newspaper date alone does not establish first official publication.</p>';
 const filters={before:'Predates the act',change:'Different hypothetical results',different:'Newspaper dates differ',equal:'Newspaper dates match',partial:'Incomplete pair',absent:'No imprint line'};
 list(intro,entries(R.publication,p=>[p.slice(0,6).join(' ')+' '+title(p[0]),p[6],p[7]?'before':'',new Set(p.slice(11).filter(Boolean)).size>1?'change':'']),
 ({item:p})=>row('pub/'+p[0],p[0],title(p[0]),'Newspapers · '+(p[3]||'—')+' / '+(p[4]||'—'),filters[p[7]?'before':p[6]],!!p[7]),'Search by act ID, title or date',filters);
}
function imprint(a){
 const p=R.publication.find(v=>v[0]===a);if(!p)return publications();
 main.innerHTML=local('publications','← All publications')+head(a,title(a),'Act date in the archive heading · '+(p[2]||'unknown'))+
 table(['Source','Publication','Hypothetical start'],['Kazakhstanskaya Pravda','Egemen Qazaqstan','Electronic register'].map((t,i)=>[t,p[3+i]||'Unknown',p[11+i]||(p[7].split(',').includes(['ru','kk','bank'][i])?'Predates the act':'Open')]))+
 `<p>${p[10]!==''?'General offset · '+p[10]+' calendar days. ':'No suitable general start rule. '}${p[9]==='1'?'Specific exceptions are present. ':''}Verify the edition, exceptions and first official publication.</p>${a==='Z2500000152'?'<p class="callout alert">The archive gives 110.01.2025. Day 110 is invalid and was left unresolved.</p>':''}<p>${official(a,'Official metadata','rus','/info')} · ${local('source/'+a,'Archive record')}</p>`;
}
const fiscalCases=[...B.flags,...[[1999,'income','National revenue'],[2006,'operating','Operating balance']].map(([year,k,label])=>{
 const r=B.top.find(s=>s.year===year&&s.part===0).rows[k];
 return {id:year,year,label,other:label,part:0,path:'Article 1',diff:r.ru[0]-r.kk[0],a:r.ru[0],b:r.kk[0],ru:{line:r.ru[1]},kk:{line:r.kk[1]},section:k,proof:'KzLaw.BudgetCases',top:true};
})];
function budgets(){
 const years=Object.keys(B.meta);
 const top=head('Bilingual comparison','National budgets','The 2012 plan lists one ministry with two amounts, ₸400 billion apart. Both the surrounding expenditure group and the nine programmes below the line can be checked.')+
 metrics([[years.length,'Budget acts','years'],[B.count.rows,'Detailed rows','years'],[fiscalCases.length,'Language differences','budgets'],[B.sums.length,'Subtotal flags','sums']])+
 `<p>${local('budget/7578','View the ₸400 billion difference →')} · ${local('years','Browse by year')} · ${local('sums','Subtotal checks')} · ${local('skips','Skipped checks')}</p>`;
 list(top,entries(fiscalCases,x=>[[x.id,x.year,x.path,x.label,x.other,x.diff,x.section].join(' '),String(x.year)]),({item:x})=>
 row('budget/'+x.id,x.year+' · '+x.path,'₸'+num(Math.abs(x.diff)*(x.top?1:1000))+' difference',x.label,'Compare'), 'Year, code or original label',Object.fromEntries([...new Set(fiscalCases.map(x=>x.year))].map(y=>[y,y])));
}
function budget(i){
 const r=fiscalCases.find(f=>String(f.id)===i);if(!r)return budgets();
 const meta=B.meta[r.year];
 main.innerHTML=local('budgets','← All differences')+head('Budget '+r.year+(r.top?' · Article 1':' · annex '+r.part+' · '+r.path),'₸'+num(Math.abs(r.diff)*(r.top?1:1000))+' difference',
  i==='7578'?'The 2011–2013 budget includes a plan for 2012. Both versions list nine programmes for the Ministry of Emergency Situations. Their sum agrees with the Russian figure.':'Compare the corresponding printed amounts and recorded checks in both snapshots.')+
 '<div class="pair">'+['ru','kk'].map((k,j)=>{
  const t=r[k],eq=t.own;
  return `<div class="box"><div class="label">${j?'Kazakh':'Russian'} · ${meta[k]}</div><h2>₸${num((r.top?1:1000)*(j?r.b:r.a))}</h2>
  <p lang="${k}">${h(j?r.other:r.label)}</p>
  <p>${file(meta[k+'File']+'#L'+t.line,'Line '+t.line)} · ${official(meta.act,'Adilet',j?'kaz':'rus')}</p>
  ${eq?`<h3>Child rows</h3>${table(['Code','Tenge'],eq.terms.map(x=>[h(x[1]),num(x[2]*1000)]))}<p>Total · <b>₸${num(eq.terms.reduce((a,x)=>a+x[2],0)*1000)}</b></p>`:'<p>No direct child test for this row.</p>'}
  ${t.parent?`<p>Parent total less children · ₸${num(t.parent.delta*1000)}</p>`:''}</div>`;
 }).join('')+`</div><p><code>${h(r.proof)}</code></p><p>Amounts use the units recorded in each source. The 2006 operating balance is especially sensitive to a missing thousands multiplier. This is a difference in the published plan. It does not establish how much was spent.</p>`;
}
function fiscal(mode){
 const titles={years:'Budget totals',sums:'Subtotal flags',skips:'Checks left open'};
 const view=mode==='years'?B.top:mode==='sums'?B.sums:B.skipped;
 const labels={capitalSale:'Sales of fixed assets',operating:'Operating balance',bank:'Bank operations',debt:'Debt',loans:'Loans',nonTax:'Non-tax revenue',outlays:'Outlays',purchase:'Purchases',receipts:'Receipts',recovery:'Recovery',sale:'Sales',special:'Special revenue',tax:'Tax revenue',transfers:'Transfers',income:'Revenue',costs:'Cost',net:'Net lending',assets:'Financial asset balance',balance:'Budget balance',nonOil:'Non-oil balance',funding:'Financing'};
 main.innerHTML=local('budgets','← Budget comparison')+head('Fiscal checks',titles[mode],'Amounts are shown in tenge. A blank means the check is unavailable.')+view.map(r=>{
  const m=B.meta[r.year];
  let body;
  if(r.rows)body=table(['Item','Russian','Kazakh'],Object.entries(r.rows).map(([name,v])=>[h(labels[name]||name),...['ru','kk'].map(k=>v[k]?file(m[k+'File']+'#L'+v[k][1],num(v[k][0])):'—')]));
  else body=`<p>${h(r.why||r.label)} · ${file(m[r.lang+'File']+'#L'+(r.line||r.eq.line),'Archive')} · ${h(r.proof||'')}</p>`+(r.eq?table(['Code','Amount'],r.eq.terms.map(x=>[h(x[1]),num(1000*x[2])])):'');
  return `<details><summary>${r.year} · ${r.part?'Annex '+r.part:'Article 1'} ${h(r.lang||'')} ${r.diff!==undefined?' · ₸'+num(1000*r.diff):''}</summary>${body}</details>`;
 }).join('');
}
const status={contradiction:'Model conflict',gap:'Model gap',special:'Special rule',dominated:'Stricter general rule','ordered-by-text':'Express ordering',consistent:'Compatible in model'};
const examples={79:[13],109:[0,0,1,1],251:[1,50],329:[1,15,1,0],330:[1,25,8,1,0,1,0]};
const notices={
 79:'The two reduced-hours bands begin at age 14. Employment of a younger child can depend on a separate provision. This model does not infer a weekly limit from that provision.',
 109:'Test precisely seven days of survival in the preterm birth branch. An uncovered combination in this model does not establish an absence of maternity rights.',
 251:'Compare 49, 50 and 51 workers. The two encoded thresholds leave the exact value 50 uncovered.',
 329:'A production stoppage lasting at least 15 days can activate the seasonal dismissal rule. A worker on leave or sick leave can also fall within the general ban. Check the statutory exceptions separately.',
 330:'For an eligible rotational worker, one clause requires aggregated time accounting. Another bars it for a pregnant worker on a shift exceeding eight hours. This example tests the overlap before week 12.'};
function labour(){
 const order=R.questions.map((q,i)=>i).sort((a,b)=>Object.keys(status).indexOf(R.questions[a].status)-Object.keys(status).indexOf(R.questions[b].status));
 list(head('Labour Code','340 questions, 770 rules','Two model conflicts and three uncovered cases warrant a closer look. Choose a question and change its inputs to test how the encoded rules interact.')+
 `<p>${local('lab/251','Exactly 50 employees')} · ${local('lab/329','Seasonal dismissal')} · ${local('lab/330','Rotational shifts')} · ${local('calendar','Final pay')}</p>`,
 entries(order,i=>[[E.questions[i][0],R.questions[i].id,R.questions[i].about,R.questions[i].provs.map(p=>p[0])].join(' '),R.questions[i].status]),
 ({item:i})=>row('lab/'+i,R.questions[i].id,E.questions[i][0],R.questions[i].provs.length+' rules · '+[...new Set(R.questions[i].provs.map(p=>place(p[0],p[1])))].join(', '),status[R.questions[i].status],['contradiction','gap'].includes(R.questions[i].status)),
 'Topic, question ID or article number',status);
}
function predicate(code,x){
 let i=0;
 function read(){
   const op=code[i++];
   if(op===0)return true;
   if(op===1||op===2){const v=x[code[i++]],k=code[i++];return op===1?v<k:v>=k}
   if(op===5)return !read();
   if(op!==3&&op!==4)throw Error('Unknown operator');
   const left=read(),right=read();return op===3?left&&right:left||right;
 }
 const answer=read();if(i!==code.length)throw Error('Incomplete condition');return answer;
}
function lab(id){
 const q=at(R.questions,id);if(!q)return labour();
 const [name,labels]=E.questions[id],init=examples[id]||labels.map(()=>0);
 const ops={must:'Required',mustNot:'Prohibited',may:'Permitted',mayNot:'May refrain',value:'Value',min:'Minimum',max:'Maximum',floor:'Lower bound',ceiling:'Upper bound'};
 const show=p=>`<div class="box"><b>${h(ops[p[4]]||p[4])}${['value','min','max'].includes(p[4])?' · '+p[5]:''}</b> · ${h(place(p[0],p[1]))}<p lang="ru">${h(p[2])}</p></div>`;
 main.innerHTML=local('labour','← Labour Code')+head(q.id+' · '+status[q.status],name,notices[id]||'')+
 `<p>${labels.length?'For yes or no conditions enter 1 or 0. Other fields accept non-negative integers. The model does not check whether every combination is possible in a real case.':'There are no input facts for this question.'}</p><div class="line">${labels.map((t,i)=>`<label>${h(t)}<input id="fact${i}" type="number" required min="0" max="999999999" step="1" value="${init[i]}"></label>`).join('')}</div>
 <output id="answer" aria-live="polite"></output><details><summary>Original model wording and all ${q.provs.length} rules</summary><p lang="ru">${h(q.about)}</p>${q.provs.map(show).join('')}</details><p>${official('K1500000414','Labour Code')} · ${local('method','Proof limits')}</p>`;
 const inputs=[...main.querySelectorAll('input')];
 const update=()=>{
  if(inputs.some(x=>!x.validity.valid)){$('#answer').textContent='Check each input.';return}
  const f=inputs.map(x=>x.valueAsNumber),matches=q.provs.filter(r=>predicate(r[3],f)),op=s=>matches.some(p=>p[4]===s);
  const lower=Math.max(0,...matches.filter(r=>['min','value'].includes(r[4])).map(r=>r[5]));
  const upper=Math.min(Infinity,...matches.filter(r=>['max','value'].includes(r[4])).map(r=>r[5]));
  const clash=lower>upper||op('mustNot')&&(op('may')||op('must'))||op('must')&&op('mayNot');
  $('#answer').innerHTML=`<h2>${clash?'Incompatible outputs':matches.length?'Matching rules':'No matching rule'}</h2>${matches.map(show).join('')}<p class="note">These results apply to the encoded predicates only. A missing answer implies neither permission nor prohibition.</p>`;
 };
 inputs.forEach(x=>x.oninput=update);update();
}
function land(){
 const rates=R.schedules.industry;
 main.innerHTML=head('Tax Code · Article 578','A higher score, a lower rate','The industrial land table outside populated areas shows a drop between adjacent quality scores. Test the original rates in tenge per hectare.')+
 `<label>First quality score<input type="range" min="0" max="${rates.length-2}" value="46" id="score"></label>
 <output id="rates"></output><p>${official('K2500000214','Tax Code')} · ${official('K2500000214','Kazakh version','kaz')}</p>
 <p>The comparison only tests the listed rates. The reason for the decrease is unknown. Classification, exemptions and other adjustments require additional evidence.</p>`;
 const update=()=>{
  const i=+$('#score').value,fmt=x=>(x/100).toLocaleString('en-US',{minimumFractionDigits:2,maximumFractionDigits:2});
  $('#rates').innerHTML=`<div class="pair split">${[i,i+1].map(n=>`<div class="box">Score ${n}<b class="number">₸${fmt(rates[n])}</b></div>`).join('')}</div><div class="callout">Change per hectare · ₸${fmt(rates[i+1]-rates[i])}</div>`;
 };
 $('#score').oninput=update;update();
}
function debt(){
 main.innerHTML=head('Personal bankruptcy · 2026','Which amounts fall between the thresholds?','Article 5 sets the ordinary ceiling at 1,600 monthly calculation indices. The 2026 budget fixes the index at ₸4,325. The product is ₸6,920,000. A public guidance note gives ₸6,920,200.')+
 `<label>Debt in whole tenge<input id="debt" type="number" min="0" max="9999999999999" required step="1" value="6920001"></label>
 <output id="debtResult"></output><p>${official('Z2200000178','Personal bankruptcy law')} · ${official('Z2500000239','Budget, Article 7')} · ${link('https://www.gov.kz/org/kgd/press/article/details/236736?lang=ru','Revenue Committee guidance')}</p>
 <p>The answers differ for every whole-tenge amount from 6,920,001 through 6,920,200 inclusive. This checks only the ordinary amount condition. Other grounds, exceptions and eligibility criteria are separate.</p>`;
 const update=()=>{
  const x=$('#debt');
  $('#debtResult').innerHTML=x.validity.valid?table(['Source','Upper bound','Within amount limit'],[6920000,6920200].map((k,i)=>[i?'Guidance':'Statute','₸'+num(k),x.valueAsNumber<=k?'Yes':'No'])):'Enter a whole amount.';
 };
 $('#debt').oninput=update;update();
}
function teachers(){
 const yes={missing:'Unknown',yes:'Yes',no:'No'};
 main.innerHTML=head('Teachers · Article 8 and Order 191','When does substitution pay change?','For a temporary replacement in the main job, the two-month boundary changes which hours are recalculated.')+
 `<div class="line">${field('duration','Consecutive months',{short:'Two months or less',long:'Over two months',unknown:'Unknown'},'long')}
 ${field('school','Separate monthly example',{secondary:'Ordinary secondary school teacher',additional:'Eligible supplementary education teacher',technical:'Technical education teacher'},'secondary')}</div>
 <output id="teacherPay"></output><h2>Who adopts the rules?</h2><div class="line">${field('education','Education authority approval',yes,'yes')}${field('consent','Labour authority consent',yes,'missing')}</div><output id="teacherGates"></output>
 <p>${official('Z1900000293','Status of teachers')} · ${official('V2000020622','Order 191, paragraphs 9, 13 and 35')}</p>`;
 const update=()=>{
  const [norm,pay]=R.powerCases.role[$('#school').value];
  $('#teacherPay').innerHTML=`<div class="callout">${{short:'Pay by actual teaching hours. Divide the qualification-adjusted amount for the standard load by the average monthly hours for the position. A holiday period without classes has no teaching hours.',long:'Apply the general rule in paragraph 13 from the first day of replacement, covering the full actual load.',unknown:'The duration in consecutive calendar months is required. No fixed 60-day threshold is assumed.'}[$('#duration').value]}</div>
  <p>Separate example with a monthly rate of ₸240,000 and 18 teaching hours per week. Standard load · ${norm} hours.</p>
  <p>${pay==='-'?'The model leaves the formula open for this role.':`₸240,000 × 18 / ${norm} = <b>₸${num(pay)}</b> before other adjustments. Eligibility is assumed.`}</p>`;
  $('#teacherGates').innerHTML='<p class="callout">'+{yes:'Both actions confirmed by the inputs.',no:'A required action is absent.',missing:'The evidence supplied does not establish both actions.'}[R.powerCases.teachers[$('#education').value+','+$('#consent').value]]+'</p>';
 };
 main.querySelectorAll('select').forEach(x=>x.onchange=update);update();
}
const views={intervals:'Time limits',dependencies:'Sources and powers',termsView:'Defined terms',clauses:'Sentence rules',gates:'Conditions',sanctions:'Sanctions',ruleGroups:'List rules',relations:'List relationships',edges:'Cross-act references'};
const rel={upper:'At most',lower:'At least',length:'Duration',noticeMin:'Minimum notice',noticeMax:'Maximum notice'};
const scale={work:'working days',calendar:'calendar days',days:'days',daily:'days (24-hour units)',hours:'hours',months:'months',years:'years',weeks:'weeks'};
const mode={accord:'Conformity',basis:'Legal basis',procedure:'Procedure',terms:'Conditions',agree:'Consent',joint:'Joint action',request:'Proposal',approve:'Approval',setBy:'Determination'};
function record(t,x){
 if(t==='intervals')return [x[0],x[1],x[2],x[12],R.windowFiles[x[0]],x[4],rel[x[10]]+' · '+x[9]+' '+scale[x[8]],x[13]+'['+x[14]+']'];
 if(t==='dependencies')return [x[0],x[1],x[2],x[7],R.depPaths[x[0]],x[4],mode[x[5]],x[8]+'['+x[9]+']'];
 if(t==='termsView')return [x[0],x[1],x[2],x[5]+' — '+x[6],x[7],x[8],x[4],''];
 if(t==='clauses')return [x[0],x[1],x[2],x[13],R.clauseFiles[x[0]],x[4],x[5],x[14]+'['+x[15]+']'];
 if(t==='edges')return [x[0],x[1],x[2],title(x[4])+' · '+place(x[5],x[6]),'',0,x[7],x[8]];
 return [x.act,x.article,x.path??x.parent,x.body||x.lead,x.file||R.depPaths[x.act],x.line,x.kind||x.primary,x.module+'['+x.offset+']'];
}
function browse(v,a,n){
 const t=has(views,v)?v:'intervals';
 const data=[];
 R[t].forEach((x,i)=>{
   const r=record(t,x);
   if(a&&r[0]!==a||n&&r[1]!==n)return;
   data.push({r,i,find:fold([r[0],title(r[0]),r[1],r[2],r[3],r[6]].join(' ')),filters:[r[0],t==='intervals'&&x[8]==='work'&&x[10]==='upper'?'work':'']});
 });
 const intro=head('Source material','Rule index','Search by English act label, article, ID or original text. The quoted text preserves the language of the source snapshot.')+
 `<div class="line">${field('which','Collection',Object.fromEntries(Object.entries(views).map(([k,name])=>[k,name+' · '+num(R[k].length)])),t)}</div>`+
 (a?`<p>${h(title(a))} ${n?'· Article '+h(n):''} · ${local('browse/'+t,'Clear act and article')}</p>`:'');
 list(intro,data,({r,i})=>row('entry/'+t+'/'+i,place(r[1],r[2]),title(r[0]),String(r[3]).slice(0,128),r[6]),'Search this collection',t==='intervals'?{work:'Working-day upper bounds'}:{});
 $('#which').onchange=e=>location.hash='browse/'+e.target.value+(a?'/'+a+(n?'/'+n:''):'');
}
function entry(t,id){
 if(!has(views,t)||!at(R[t],id))return browse();
 const x=R[t][id],[a,n,p,text,path,line,type,proof]=record(t,x);
 let extra='';
 if(t==='termsView'&&E.restrictions.some(r=>r.termId===id))extra='<p>'+local('restriction/'+id,'Test the condition →')+'</p>';
 if(t==='intervals'&&x[8]==='work'&&x[10]==='upper')extra=`<p><a class="button" href="#calendar/${id}">Count working days →</a></p>`;
 if(t==='intervals')extra+=`<p>Trigger in the model · ${h(x[11])}. Check the event, unit, exceptions and governing edition before using this limit.</p>`;
 if(t==='dependencies')extra=`<p>The quotation stops at the recognised head of the reference. Confirm each premise separately.</p>
 <div class="line">${['In scope','Correct target identified','Valid source or competent authority','Requested action supported'].map((label,i)=>field('premise'+i,label,{missing:'Unknown',yes:'Yes',no:'No'},'missing')).join('')}</div><output id="result" class="callout"></output>`;
 if(t==='edges')extra=official(x[4],'Target on Adilet');
 if(x.items&&Array.isArray(x.items))extra+=x.items.map(y=>`<p lang="ru">${h(y[3])}</p>`).join('');
 main.innerHTML=local('browse/'+t,'← '+views[t])+head(place(n,p)+' · '+type,title(a))+
 `<blockquote>${h(text)}</blockquote><p>${official(a)} · ${local('act/'+a,'Coverage')} ${path&&line?'· '+file(path+'#L'+line,'Source line '+line):''}</p>
 <code>${h(proof)}</code>${extra}`;
 if(t==='dependencies'){
  const labels={outside:'Outside the scope provided.',checkScope:'Applicability is unknown.',checkTarget:'Confirm the authority or source.',checkSource:'Check the edition or authority’s competence.',needEvidence:'More evidence is needed.',unmet:'One requirement is unmet.',supported:'This condition is supported. Check the other requirements separately.'};
  const update=()=>{$('#result').textContent=labels[R.powerCases.ask[[x[5],...[0,1,2,3].map(i=>$('#premise'+i).value)].join(',')]]};
  main.querySelectorAll('select').forEach(s=>s.onchange=update);update();
 }
}
const scopes={shared:'In both archives',primaryOnly:'Primary only',secondaryOnly:'Secondary only',checkStatus:'Review status'};
function catalogue(){
 const acts=Object.keys(R.sources).sort((a,b)=>Number(has(R.atlas,b))-Number(has(R.atlas,a))||title(a).localeCompare(title(b),'en'));
 list(head('Two pinned archives','3,778 source identifiers','313 acts have article structures in Lean. For additional instruments the index records available metadata or selected provisions. Source titles outside the core are shown in their original form.'),
 entries(acts,a=>[[a,title(a),R.sources[a][1],R.catalog[a]?.[0]].join(' '),R.sources[a][0],has(R.atlas,a)?'core':'']),
 ({item:a})=>row('source/'+a,a,title(a),scopes[R.sources[a][0]],has(R.atlas,a)?'Lean structure':'Archive record'),
 'Act name or identifier',{core:'Lean core',...scopes});
}
function source(a){
 if(!has(R.sources,a))return catalogue();
 const [state,second,,path]=R.sources[a],c=R.catalog[a]||[];
 main.innerHTML=local('catalogue','← All records')+head(a,title(a),scopes[state])+
 (byTreaty.has(a)?'<p>'+local('treaty/'+byTreaty.get(a).id,'Inspect the domestic treaty direction and dates')+'</p>':'')+
 `<p>${official(a)} · ${official(a,'Kazakh source','kaz')} ${has(R.atlas,a)?'· '+local('act/'+a,'Coverage'):''}</p>
 <h3>Primary archive</h3><p lang="ru">${h(c[0]||'No matching record')}</p><p>RU · ${h(c[2]||'—')} &nbsp; KK · ${h(c[3]||'—')}</p>
 <h3>Second archive</h3><p lang="ru">${h(second||'No matching record')}</p>
 ${path?link('https://github.com/lexifina/kazakhstan-law/blob/2c50249bf73b75efd94902e7e641f8d0b2831c7b/'+path,'Source file')+' · '+local('pub/'+a,'Publication dates'):''}
 <p class="note">A shared identifier does not establish that the archives show the same edition or that this text applies today.</p>`;
}
function method(){
 main.innerHTML=head('Research notes','What Lean verifies','Lean checks proofs about definitions, numbers and propositions entered into the model. Matching those definitions to the correct legal text is a separate task.')+
 `<h2>What the counts mean</h2><p>The core contains 313 structured acts, including ${num(S.articles)} articles. The archive index is broader. It includes amendments, other versions and secondary-only entries. The snapshots span different dates.</p>
 <p>For citations the checker tests the target article, the numbering path and the status assigned by the parser. For budgets it checks sums and differences. For the Labour Code it compares the outputs of rules with explicit input conditions. No result automatically decides a legal case.</p>
 <h2>How to verify a result</h2><ol><li>Identify the act and the version relevant to the event.</li><li>Read the linked Russian and Kazakh source passages, including exceptions and transitional provisions.</li><li>Check the Lean definition and its inputs. Report the identifier, provision, edition and a small example if something is wrong.</li></ol>
 <p>English short titles and input labels are editorial aids. The model retains source-language passages for verification.</p>
 <h2>Data and code</h2><p>${file('','LawCodex archive')} · ${link('https://github.com/lexifina/kazakhstan-law/tree/2c50249bf73b75efd94902e7e641f8d0b2831c7b','Lexifina archive')} · ${link('https://github.com/IgorBlink/kz-law-lean','Project')}</p>
 <p>To check a matching checkout, run <code>lake build</code>, <code>bash tools/audit.sh</code> and <code>python3 tools/test.py</code>. The browser reproduces selected calculations from exported data. It does not run the Lean kernel.</p>`;
}
const V=E.ballots, voteBase={
 activeJudges:'Serving judges',adjustedShares:'Voting shares after exclusions',allVotes:'All votes',
 appointed:'Appointed representatives and elected delegates',attendees:'Attending shareholders or representatives',
 attendingCreditors:'Participating creditor votes',attendingShares:'Shares represented',chamber:'Deputies of the chamber',
 deputies:'All deputies',disinterestedDirectors:'Disinterested directors',disinterestedShares:'Disinterested votes',
 disinterestedTrustees:'Disinterested trustees',eachCompany:'Voting shares of each company',elected:'Elected members',
 eligible:'Eligible group',experts:'Experts at the meeting',founders:'Founders',members:'Members',owners:'All relevant owners',
 panel:'Relevant panel',participating:'Votes of participants',participatingOwners:'Participating owners',
 perChamber:'Deputies in each chamber',perClass:'Votes in each creditor class',present:'Those present',
 remaining:'Remaining participants',represented:'Votes represented',votingOnItem:'Shares voting on this item',
 votingShares:'All voting shares',workerBody:'Workers or delegates'
};
const voteStatus={mapped:'Threshold mapped',context:'Context only',baseOpen:'Voting base unresolved',crossReference:'Other rule needed',process:'Procedure only'};
const voteMin=(n,c)=>{const [a,b,strict]=E.ratios[c];return strict?Math.floor(n*a/b)+1:Math.ceil(n*a/b)};
const voteLabel=c=>{
 const [a,b,strict]=E.ratios[c];return c==='unanimous'?'All':(strict?'Over ':'At least ')+a+'/'+b;
};
const casesNav=()=>`<p>${local('commission','Land commission')} · ${local('company','Quorum and voting')} · ${local('deal','Interested parties')} · ${local('votes','All passages')}</p>`;
function votes(){
 const top=head('Voting and attendance','Whose votes count?','A majority of those in the room can fall short of a majority of the whole body. Try the three cases, or find a passage by act or article.')+
 `<div class="cards">
 <a href="#commission"><div class="label">Land Code · 43</div><h3>Four votes out of six</h3><p>Two readings of the same sentence in a nine-member commission.</p></a>
 <a href="#company"><div class="label">Companies · 36, 43, 45</div><h3>Enough to meet?</h3><p>Compare the shares represented with those voting on an item.</p></a>
 <a href="#deal"><div class="label">Companies · 73</div><h3>Count interested votes?</h3><p>Try both directions of a split when the board lacks votes.</p></a></div>
 <h2>300 source passages</h2><p>Three Russian word stems for majority, quorum and unanimity matched 300 passages in 69 acts. The review assigned 247 count tests to 227 passages in 57 acts. A paragraph can contain other conditions. Rules expressed entirely in numbers can fall outside this search.</p>`;
 list(top,entries(V,x=>[[title(x.act),x.act,x.article,x.path,x.excerpt,...x.tests.map(t=>voteBase[t[1]]+' '+voteLabel(t[2]))].join(' '),x.status]),
   ({item:x})=>row('ballot/'+x.id,place(x.article,x.path),title(x.act),x.tests.map(t=>voteBase[t[1]]+' · '+voteLabel(t[2])).join(' / ')||'Review the source in context',voteStatus[x.status]),
   'Act, article, eligible group or original words',voteStatus);
}
const voteInputs=(fields,idx='')=>`<div class="line">${fields.map(([id,label,value])=>`<label>${h(label)}<input id="${id}${idx}" type="number" min="0" max="1000000000000" step="1" required value="${value}"></label>`).join('')}</div>`;
function listenVotes(where,run,box=main){
 const inputs=[...box.querySelectorAll('input')];
 const change=()=>{box.querySelector(where).innerHTML=inputs.some(x=>!x.validity.valid||!Number.isSafeInteger(x.valueAsNumber))?
   '<p>Enter whole numbers from 0 to 1 trillion.</p>':run(...inputs.map(x=>x.valueAsNumber))};
 box.oninput=change;change();
}
function resultCard(label,y,n,c){
 const k=voteMin(n,c),ok=y>=k;
 return `<div class="box"><div class="label">${h(label)}</div><h2>${num(y)} of ${num(n)}</h2><p>${num(k)} needed · <b>${ok?'Threshold met':num(k-y)+' short'}</b></p><div class="progress"><svg viewBox="0 0 1000 20" preserveAspectRatio="none" aria-hidden="true"><rect width="${1000*y/n}" height="20"/><path d="M${Math.min(998,1000*k/n)} 0v20" stroke="#142f27" stroke-width="5"/></svg></div></div>`;
}
function ballot(id){
 const x=at(V,id);if(!x)return votes();
 main.innerHTML=local('votes','← Voting rules')+head(place(x.article,x.path),title(x.act),voteStatus[x.status]+'. Check the source to identify the eligible voters, exceptions and any tie breaker.')+
 x.tests.map(([purpose,b,c,note],i)=>`<section id="test${i}"><h3>${h(({assent:'Support',attendance:'Attendance',initiative:'Initiative'})[purpose])} · ${voteLabel(c)}</h3>
 ${note?'<p>'+h(note)+'</p>':''}${voteInputs([['base',voteBase[b],12],['votesFor',purpose==='attendance'?'Counted as present':'In favour',7]],i)}
 <output aria-live="polite"></output></section>`).join('')+
 `<h3>Source excerpt</h3><blockquote lang="ru">${h(x.excerpt)}</blockquote><p>${file(x.file+'#L'+x.line,'Full source at line '+x.line)} · ${official(x.act)} · ${local('act/'+x.act,'Act coverage')}</p>`+casesNav();
 x.tests.forEach(([,b,c],i)=>listenVotes('output',(n,y)=>!n||y>n?'<p>Use a positive base and a count no larger than the base.</p>':resultCard(voteBase[b],y,n,c),$('#test'+i)));
}
function commission(){
 main.innerHTML=local('votes','← Voting rules')+head('Land Code · Article 43(2)','Can four votes carry a decision?','The first clause expressly counts members present. The next says a majority of commission members. Does that qualification carry over?')+
 voteInputs([['total','Commission size',9],['listed','Listed representatives',5],['here','Members present',6],['listedHere','Listed reps present',3],['yes','Yes votes',4]])+
 `<output id="comparison" aria-live="polite"></output>
 <h3>Assumptions</h3><p>Open vote, no substitutes and no vote by the secretary. Count each member once. Listed representatives are those from the councils, organisations, chamber and local self-government bodies named in the provision.</p>
 <p>${file('ru/kodeksy/K030000442_.md#L1795','Russian text')} · ${file('kk/kodekster/K030000442_.md#L1774','Kazakh text')} · ${local('ballot/0','Compare the two tests')}</p>`+casesNav();
 listenVotes('#comparison',(n,l,a,b,y)=>{
   if(l>n||a>n||b>a||b>l||y>a||a-b>n-l)return '<p>These attendance or vote totals cannot occur together.</p>';
   if(n<9||n%2===0||2*l<n)return '<p>Check composition. Membership must be odd and at least nine. At least half must represent the listed groups.</p>';
   if(3*a<2*n||2*b<a)return `<p>Attendance fails. At least ${num(voteMin(n,'twoThirds'))} members must attend, and at least half of those present must represent the listed groups.</p>`;
   const split=2*y>a&&2*y<=n;
   return `<div class="pair">${resultCard('Members present',y,a,'majority')}${resultCard('Whole commission',y,n,'majority')}</div><div class="callout ${split?'alert':''}"><b>${split?'The readings diverge.':'The readings agree.'}</b> The numerical composition and attendance checks pass. The model leaves the interpretation open.</div>`;
 });
}
function company(){
 main.innerHTML=local('votes','← Voting rules')+head('Joint-stock companies · Articles 36, 43 and 45','Enough to meet, enough to pass?','Compare the same number of yes votes across four motions at an ordinary first meeting. A share can be represented without voting on a particular motion.')+
 voteInputs([['total','All voting shares',100],['here','Represented',60],['cast','Voting on this item',55],['yes','Yes votes',29]])+
 `<output id="comparison" aria-live="polite"></output><h3>Assumptions</h3>
 <p>Multiple holders, one vote per eligible share, valid registration and no special charter rule. The comparison leaves out preference rights, vetoes, converted funds and cumulative voting. The Lean model treats those cases separately.</p>
 <p>${file('ru/zakony/2003/Z030000415_.md#L1077','Article 36')} · ${file('ru/zakony/2003/Z030000415_.md#L1239','Article 43')} · ${file('ru/zakony/2003/Z030000415_.md#L1299','Article 45')}</p>`+casesNav();
 listenVotes('#comparison',(n,a,v,y)=>{
    if(n<2||a>n||v>a||y>v)return '<p>Use at least two shares. Each count must be no larger than the preceding count.</p>';
    if(2*a<n)return `<p>Quorum falls short. At least ${num(voteMin(n,'half'))} voting shares must be represented.</p>`;
    if(!v)return '<p>Quorum met. No shares voted on the item.</p>';
    return `<p><b>Quorum met.</b> ${num(a)} of ${num(n)} voting shares are represented.</p><div class="pair">${resultCard('Ordinary charter amendment',y,v,'majority')}${resultCard('Agenda approval',y,a,'majority')}${resultCard('Perpetual bonds',y,n,'majority')}${resultCard('Voluntary reorganisation',y,n,'threeQuarters')}</div>`;
 });
}
function deal(){
 main.innerHTML=local('votes','← Voting rules')+head('Joint-stock companies · Article 73','Whose votes count on a transaction?','Assume the board cannot reach the required vote count. Paragraph 2 refers to shareholders without an interest in the deal. Paragraph 3 also mentions insufficient board votes and counts all voting shares.')+
 `<div class="line"><button id="firstPoll">Only paragraph 2 passes</button><button id="secondPoll">Only paragraph 3 passes</button></div>`+
 voteInputs([['d','Disinterested shares',40],['o','Other shares',60],['a','Yes from first group',25],['b','Yes from second group',0]])+
 `<output id="comparison" aria-live="polite"></output>
 <h3>When the comparison applies</h3><p>Assume full attendance, ordinary shares, multiple holders and one vote per share. Both voting groups are measured on the same poll. The transaction has an interested party, falls below the major transaction threshold and has no applicable standard terms or group exception. No separate charter rule is assumed.</p>
 <p>For any two nonempty groups, Lean proves there is at least one allocation of yes votes that separates these tests. The proof cannot decide which paragraph has priority.</p>
 <p>${file('ru/zakony/2003/Z030000415_.md#L2095','Russian text')} · ${file('kk/zandar/2003/Z030000415_.md#L2102','Kazakh text')} · ${official('Z030000415_')}</p>`+casesNav();
 listenVotes('#comparison',(d,o,a,b)=>{
   if(d+o<2||a>d||b>o)return '<p>Check the vote counts. Each group can only cast its own shares and this case requires multiple holders.</p>';
   if(!d)return '<p>No disinterested shares. The first denominator is empty. Check the applicable special rule.</p>';
   if(!o)return '<p>Both tests use the same group. No split is possible.</p>'+resultCard('Both readings',a,d,'majority');
   const pass2=2*a>d,pass3=2*(a+b)>d+o;
   return `<div class="pair">${resultCard('Paragraph 2 · Disinterested only',a,d,'majority')}${resultCard('Paragraph 3 · All voting shares',a+b,d+o,'majority')}</div>
   <div class="callout ${pass2!==pass3?'alert':''}"><b>${pass2!==pass3?'Only paragraph '+(pass2?'2':'3')+' clears its threshold.':pass2?'Both thresholds are met.':'Neither threshold is met.'}</b> This comparison leaves priority open.</div>`;
 });
 function preset(a,b){$('#d').value=40;$('#o').value=60;$('#a').value=a;$('#b').value=b;main.dispatchEvent(new Event('input'))}
 $('#firstPoll').onclick=()=>preset(25,0);$('#secondPoll').onclick=()=>preset(19,35);
}
const T=E.tax;
const lawTax=(lang,anchor)=>official('K2500000214',lang==='rus'?'Adilet in Russian':'Adilet in Kazakh',lang,'#z'+anchor);
function sourceTax(ru,kk,rid,kid){
 return '<h3>Compare the sources</h3><p>'+file('ru/kodeksy/K2500000214.md#L'+ru,'Russian snapshot · Sep 10, 2026')+' · '+file('kk/kodekster/K2500000214.md#L'+kk,'Kazakh snapshot · Aug 27, 2026')+'</p><p>'+lawTax('rus',rid)+' · '+lawTax('kaz',kid)+'</p>';
}
const kindsOfRepeat={distinctLeads:'Different introductions',points:'Repeated paragraph number',sharedLead:'Shared introduction',incomplete:'Missing context'};
function duplicates(){
 const d=E.duplicateStats;
 list(local('refs','← Citation review')+head('Source structure · '+d.acts+' acts','When a number points to several places',
  num(d.positions)+' positions share '+d.groups+' addresses. Separate lists often restart at 1. An index counts from zero within each article.')+
  `<div class="callout">${local('affiliates','Explore the two paragraphs numbered 2')} · ${local('duplicate/224','Try a table reference')}</div>
  <p>Thirteen citation records target these addresses. Three have extra wording that narrows the choice. Ten remain open. This review is separate from the 75 flagged citations.</p>`,
  entries(E.duplicates,g=>[[title(g.act),g.act,g.article,g.path,...g.places.map(p=>p.text+' '+p.lead)].join(' '),g.kind,g.links.length?'cited':'uncited']),
  ({item:g,i})=>row('duplicate/'+i,place(g.article,g.path),title(g.act),kindsOfRepeat[g.kind]+(g.links.length?' · '+g.links.length+' citation records':''),g.count+' positions',g.kind==='points'),
  'Act, article, number or source words',{cited:'Cited addresses',uncited:'No indexed citation',...kindsOfRepeat});
}
function duplicate(id){
 const g=at(E.duplicates,id);if(!g)return duplicates();
 const matchText={same:'One exact match',noArticle:'No matched article',different:'No exact match',several:'Multiple exact matches'};
 const anchor=(g,k,t)=>file(g.file+'#L'+k,t+' '+k);
 const places=g.places.map((p,i)=>`<section class="box" data-occurrence="${i}">
  <div class="label">Occurrence ${i+1} · index ${p.index}</div>
  ${p.lead?`<p>${anchor(g,p.leadLine,'Introduction on line')}</p><p lang="ru">${h(p.lead)}</p>`:''}
  <blockquote lang="ru">${h(p.text)}</blockquote>
  ${anchor(g,p.line,'Source line')} ${p.tableRow?' · '+anchor(g,p.tableRow,'Table row 13 on line'):''}
  <p class="note">Second archive · ${matchText[p.comparison]}</p></section>`).join('');
 const citations=g.links.map(r=>{
  const why=r.mode==='open'?'Unresolved. No unique destination under the tested cues.':
    (r.mode==='table13'?'The citation names row 13 of the adjoining table.':'The citation explicitly names the first part.')+
    ' This suggests index '+r.suggestion+' if that structural reading holds.';
  return `<div class="box"><b>${h(title(r.act))} · ${h(place(r.article,r.path))}</b>
   <p>${h(why)}</p><blockquote lang="ru">${h(r.quote)}</blockquote>
   <p>${r.lines.map(k=>anchor(r,k,'Line')).join(' · ')}</p></div>`;
 }).join('');
 main.innerHTML=local('duplicates','← All repeated addresses')+head(place(g.article,g.path)+' · '+g.act,title(g.act),kindsOfRepeat[g.kind])+
  (id==='291'?`<p>${local('affiliates','Compare affiliation and control →')}</p>`:'')+
  `<div class="pair split">${places}</div><h2>Citation records · ${g.links.length}</h2>
  ${citations||'<p>No citation to this group in the ambiguous-target register.</p>'}
  <p class="note">These are possible matches. Each source line opens the pinned file. Matching words alone cannot establish which edition applies.</p>`;
}
const monthName=n=>Math.floor(n/12)+' y'+(n%12?' '+(n%12)+' mo':'');
const ageKinds={atLeast:'At least',below:'Below',older:'Older than',inclusive:'Through',range:'From / to',through:'From / through'};
function ageLabel(x){
 const m=monthName(+x.months);
 return +x.low?monthName(+x.low)+(x.op==='range'?' to ':' through ')+m:ageKinds[x.op]+' '+m;
}
function ages(a,n){
 const rows=E.ages.filter(r=>!a||r.act===a&&(!n||r.article===n));
 list(head('Numerical conditions · '+E.ageStats.acts+' acts','Age tests',
  'Search '+E.ageStats.tests+' expressions in the Russian archive. Each test covers the age phrase alone. A provision may refer to more than one person or date.')+
  `<p>${local('scientist','When did 40 become 44?')} · ${local('pensions','Pension age calendar')} ${a?' · '+local('ages','Clear article filter'):''}</p>`,
  entries(rows,r=>[[r.act,r.article,r.path,title(r.act),r.phrase,ageLabel(r)].join(' '),r.op]),
  ({item:r})=>row('age/'+r.id,place(r.article,r.path),title(r.act),ageLabel(r),r.op==='range'?'Check endpoint':'Test age'),
  'Act, article, years or original phrase',ageKinds);
}
const monthField=(id,label,value)=>`<label>${h(label)}<input type="text" inputmode="numeric" maxlength="4" id="${id}" value="${value}"></label>`;
const readMonth=id=>{const v=$('#'+id).value.trim();return /^\d{1,4}$/.test(v)&&+v<=1500?+v:null};
const ageBox=(label,value,note)=>`<div class="box"><div class="label">${h(label)}</div><h2>${h(value)}</h2><p>${h(note)}</p></div>`;
function age(id){
 const r=at(E.ages,id);if(!r)return ages();
 const status={same:'One exact line match',several:'Multiple matching lines',noArticle:'No matched article',different:'Different wording'};
 const cutoff=+r.months;
 main.innerHTML=local('ages','← Age tests')+head(place(r.article,r.path)+' · '+r.act,ageLabel(r),title(r.act))+
  `<blockquote lang="ru">${h(r.phrase)}</blockquote>
  <div class="line">${monthField('ageN','Age in completed months',cutoff)}</div>
  <output id="ageOut" aria-live="polite"></output>
  <p>For an unspecified range, the two tests either stop at the stated birthday or include the entire upper age year. “Older than” uses completed years. Each remaining condition, time and person must be checked separately.</p>
  <p>${file(r.file+'#L'+r.line,'Archive line '+r.line)} · ${official(r.act)} · ${local('act/'+r.act,'Act coverage')}</p>
  <p class="note">Second archive · ${h(status[r.comparison])}. Lean module AgeData.${h(r.module)}, entry ${h(r.offset)}.</p>
  ${r.act==='Z2400000103'?'<div class="callout">'+local('scientist','This expression changed in 2026. See the amendment →')+'</div>':''}
  ${r.act==='K2300000224'&&r.article==='207'?local('pensions','See the effective years for this schedule →'):''}`;
 function calc(){
  const n=readMonth('ageN'),out=$('#ageOut');if(n===null){out.textContent='Enter whole months from 0 through 1,500.';return}
  const test=inclusive=>({below:n<cutoff,atLeast:n>=cutoff,older:n>=cutoff+12,inclusive:n<cutoff+12,
    through:n>=+r.low&&n<cutoff+12,range:n>=+r.low&&n<cutoff+(inclusive?12:0)})[r.op];
  const result=ok=>ok?'Pass':'Fail';
  out.innerHTML=r.op==='range'?'<div class="pair split">'+ageBox('Upper age excluded',result(test(false)),monthName(n))+ageBox('Upper age included',result(test(true)),monthName(n))+'</div>':
   ageBox('Age test only',result(test(false)),monthName(n));
 }
 main.oninput=calc;calc();
}
function scientist(){
 const a='Z2400000103',b='Z2600000321';
 main.innerHTML=local('ages','← Age tests')+head('Science Act · Articles 1, 30 and 31','When did 40 become 44?',
  'The August 25, 2026 amendment removed three age limits and added one definition. The new test also limits qualifying experience to ten years.')+
  `<div class="line">${monthField('sYears','Completed age in years',44)}${monthField('sService','Qualifying service in months',120)}${monthField('sCare','Eligible childcare overlap in months',0)}</div>
  <div class="line">${field('sActs','Active in qualifying work, obtaining and implementing results',{yes:'All established',no:'At least one absent'},'yes')}</div>
  <output id="scienceOut" aria-live="polite"></output>
  <p class="note">Assume earlier young-scientist status and compare the same person under each text. Enter exact whole months. Exclude only verified overlap with qualifying care before a child turns three. Other conditions and award decisions are separate.</p>
  <div class="callout">Try age 40 and 121 months of service. Add one qualifying month of care and compare again.</div>
  <h2>What changed?</h2>
  <p>${official(b,'Act 321-VIII','rus','#z165')} appeared in two newspapers on ${link('https://old.adilet.zan.kz/rus/docs/'+b+'/info','June 25')}. The default 60-day waiting period ended on August 24. The new definition appears in ${official(a,'Article 1(27-1)','rus','#z665')} · ${official(a,'Kazakh text','kaz','#z670')}.</p>
  ${table(['Provision','Earlier test','Amendment','Consolidated text'],E.ageEdits.filter(x=>x.language==='rus').map((x,i)=>[
    ['30(2) · Housing','31(1) · State scholarships','31(3) · Endowment funding'][i],local('age/'+(697+i),'Through age 40'),official(b,'Deletion','rus','#'+x.editAnchor),official(a,'Russian','rus','#'+x.anchor)+' · '+official(a,'Kazakh','kaz','#'+E.ageEdits[i+3].anchor)]))}
  <p>Housing has its own accredited primary employer and three-year work conditions. Scholarship routes have additional criteria and may also be available to other groups.</p>`;
 function update(){
  const n=readMonth('sYears'),s=readMonth('sService'),c=readMonth('sCare'),out=$('#scienceOut');
  if(n===null||s===null||c===null||n>125||c>s||s>n*12+11){out.textContent='Enter valid whole numbers. Overlap cannot exceed service and service cannot exceed age.';return}
  const ok=$('#sActs').value==='yes',now=n<=44&&s-c<=120&&ok;
  out.innerHTML='<div class="pair split">'+ageBox('Earlier age condition',n<=40?'Pass':'Fail','Through age 40, assuming earlier status.')+
    ageBox('Amended definition',now?'Pass':'Fail',(s-c)+' counted months. '+(!ok?'Activity or results missing.':n>44?'Above age 44.':s-c>120?'Above 120 months.':'Within both limits.'))+'</div>';
 }
 main.oninput=update;update();
}
function pensions(){
 const a='K2300000224';
 const date=(id,label,v)=>`<label>${label}<input id="${id}" type="date" required min="1800-01-01" max="9999-12-31" value="${v}"></label>`;
 main.innerHTML=local('ages','← Age tests')+head('Social Code · Articles 199–207','One birthday, two thresholds',
 'The ordinary threshold for women increases by six months on January 1, 2028. Compare December 31, 1966 with January 1, 1967 as birth dates.')+
 `<div class="line">${field('pGroup','Schedule',{w:'Women',m:'Men'},'w')}${date('pBirth','Date of birth','1967-01-01')}${date('pDate','Date to test','2028-01-01')}</div>
 <output id="pAge" aria-live="polite"></output>
 <p class="note">This is the ordinary age test on one date. An earlier positive result may change when the threshold rises. The model cannot cancel or determine an existing right. It counts anniversary months and uses the last day of shorter months.</p>
 <div class="callout">Try July 1, 2028. A person born January 1, 1967 reaches 61 years and six months that day.</div>
 <h2>Basic pension percentage</h2>
 <p>Article 206 uses full credited years of participation. This is a separate calculation. Enter established years independently of age.</p>
 <div class="line">${monthField('pYears','Full credited years',35)}</div>
 <output id="pRate" aria-live="polite"></output>
 <p>Article 205(2) refers to the ordinary age requirement and has its own exclusions. Special conditions in Article 207 include residence in specified areas during a historical period, raising five qualifying children and exclusions for certain judges. Additional application and registration conditions apply.</p>
 <p>${official(a,'Registration','rus','#z2566')} · ${official(a,'Basic percentage','rus','#z2625')} · ${official(a,'Age schedule','rus','#z2650')} · ${official(a,'Kazakh schedule','kaz','#z2653')}</p>
 ${table(['From January','Ordinary age for women','Ordinary age for men'],[[2023,732],[2028,738],[2029,744],[2030,750],[2031,756]].map(([year,m])=>[year,monthName(m),'63 y']))}`;
 function update(){
  const d=$('#pDate').value,b=$('#pBirth').value,y=+d.slice(0,4),w=$('#pGroup').value==='w',out=$('#pAge'),rate=$('#pRate'),yrs=readMonth('pYears');
  const good=id=>$('#'+id).checkValidity();
  if(!good('pDate')||d<'2023-07-01'){out.textContent='Choose a test date from July 1, 2023.';rate.textContent='';return}
  if(!good('pBirth')||b>d)out.textContent='Choose a valid birth date on or before the test date.';
  else{
   const [by,bm,bd]=b.split('-').map(Number),[,m,day]=d.split('-').map(Number);
   const n=(y-by)*12+(m-bm)-(day<Math.min(bd,new Date(Date.UTC(y,m,0)).getUTCDate())?1:0);
   const limit=w?Math.min(756,732+6*Math.max(y-2027,0)):756;
   out.innerHTML='<div class="pair split">'+ageBox('Age on test date',monthName(n),n+' completed months')+
    ageBox('Ordinary age test',n>=limit?'Pass':'Fail','Threshold · '+monthName(limit))+'</div>';
  }
  if(yrs===null||yrs>125){rate.textContent='Enter 0 to 125 full years.';return}
  const base=y===2023?60:y===2024?65:70,cap=y===2023?100:y===2024?105:y===2025?110:y===2026?118:120;
  const raw=base+2*Math.max(yrs-10,0);
  rate.innerHTML=ageBox('Percentage of subsistence minimum',Math.min(cap,raw)+'%',base+'% plus two points per full year beyond ten. Cap for this date · '+cap+'%.');
 }
 main.oninput=update;update();
}
function affiliates(){
 const a='Z980000220_',g=E.duplicates[291];
 const scenarios={member:'Participant only',control:'Can determine decisions only',influence:'Can influence decisions only',official:'Public supervisor acting within its powers, with influence',stake:'Holding in an item 6 entity',excluded:'Holding in an item 10 entity only'};
 main.innerHTML=local('duplicates','← All repeated addresses')+head('Partnerships Act · Article 12-1','Which paragraph 2?',
  'The first paragraph numbered 2 lists eleven grounds for affiliation. The second defines control. Five passages in two other acts refer to paragraph 2.')+
  `<div class="line">${field('affCase','Assume these facts',scenarios,'member')}
  <label id="affAmount" hidden>Qualifying units out of 1,000<input id="affUnits" type="text" inputmode="numeric" maxlength="4" value="100"></label></div>
  <output id="affResult" aria-live="polite"></output>
  <p class="note">Each example tests only the stated facts. A negative result means the example supplied no matching ground. A real assessment may involve other parties, rights or laws.</p>
  <div class="callout">${local('duplicate/291','See both paragraphs and all five source lines →')}</div>
  <h2>Where the references appear</h2>
  ${table(['Source','Article and path','Archive lines'],g.links.map(r=>[h(title(r.act)),h(place(r.article,r.path)),r.lines.map(k=>file(r.file+'#L'+k,k)).join(' · ')]))}
  <p>Two references come from the microfinance law. Three more occur under the same paragraph of the debt collection law, so the reference index groups those three together.</p>
  <h2>Check each language</h2>
  <p>${official(a,'Russian list','rus','#z149')} · ${official(a,'Control','rus','#z161')} · ${official(a,'Kazakh list','kaz','#z79')} · ${official(a,'Control','kaz','#z91')}</p>
  <p>The original amendment also used the number twice. ${official('Z1100000524','First occurrence','rus','#z1265')} · ${official('Z1100000524','Second occurrence','rus','#z1277')}</p>`;
 function update(){
  const k=$('#affCase').value,val=$('#affUnits').value.trim(),hold=['stake','excluded'].includes(k),out=$('#affResult');
  $('#affAmount').hidden=!hold;$('#affAmount').style.display=hold?'':'none';
  if(hold&&(!/^\d+$/.test(val)||+val>1000)){out.textContent='Enter whole units from 0 through 1,000.';return}
  const listed=k==='member'||(k==='stake'&&+val>=100),control=k==='control';
  const card=(label,yes,txt)=>`<div class="box"><div class="label">${label}</div><h2>${yes?'Yes':'No'}</h2>${txt}</div>`;
  out.innerHTML='<div class="pair split">'+card('First 2 · Listed affiliate',listed,
    k==='member'?'A participant is listed in item 1.':k==='excluded'?'Item 10 omits entities in its own category.':k==='stake'?'Item 10 requires at least 100 of 1,000 qualifying units.':'No listed role was supplied.')+
    card('Second 2 · Control',control,control?'This person can determine decisions.':'The example supplies no power to determine decisions.')+'</div>'+
    '<p>Point 1 · General definition under these assumptions · <b>'+(['influence','control'].includes(k)?'Yes':'No')+'</b></p>';
 }
 main.oninput=update;update();
}
function vat(){
 const code='K2500000214',cap=43250000n;
 const money=v=>'₸'+v.toLocaleString('en-US');
 const amount=(id,label,v)=>`<label>${label}<input id="${id}" type="text" inputmode="numeric" maxlength="24" value="${v}"></label>`;
 main.innerHTML=local('tax','← Tax comparisons')+head('VAT registration · Tax Code 99–102','One deal or annual turnover?',
 'The 2026 threshold is ₸43,250,000. Compare a transaction that exceeds it on its own with a smaller one that pushes the running total over it.')+
 `<div class="line">${amount('priorVat','Prior qualifying turnover · ₸',43000000)}${amount('dealVat','New transaction · ₸',1000000)}</div>
 <div class="line">${field('vatScope','Registration scenario',{ordinary:'Ordinary taxpayer',excluded:'Article 99(3) exclusion applies',platform:'Covered foreign platform',trustee:'Trustee with a VAT payer as settlor or beneficiary',check:'Scope unresolved'},'ordinary')}</div>
 <output id="vatOut" aria-live="polite"></output>
 <details><summary>What counts towards the threshold?</summary>
 <p>The example assumes all sales and services entered here qualify under Article 99(4). It includes the first two categories in Article 449(1) and excludes the third, stock on deregistration. Confirm the start date under Article 101(2) and the applicable status under Article 447 separately. The inputs are whole tenge.</p>
 <p>${local('scope/80','Review the five Article 99(3) exclusions')} · ${official(code,'Turnover','rus','#z1667')} · ${official(code,'Payers','rus','#z7519')}</p></details>
 <h2>How the two readings differ</h2>
 <p>Article 101(4) refers to a transaction exceeding the threshold. Two revenue departments describe a planned deal that would cause turnover to exceed it. The first refers to filing before turnover under the deal. The guidance refers to filing before the deal itself. Those events need not coincide.</p>
 <p>${official(code,'Russian text','rus','#z1685')} · ${official(code,'Kazakh text','kaz','#z1685')} · ${link(E.vatNotes.ulytau,'Ulytau guidance')} · ${link(E.vatNotes.kostanay,'Kostanay guidance')}</p>
 <p>Article 100 describes voluntary registration before reaching the threshold. Article 101(1) uses a strict excess. At equality neither of these numerical tests fires. Other grounds may apply.</p>
 <p>${official(code,'Article 100','rus','#z1676')} · ${official(code,'Article 101','rus','#z1678')} · ${official('Z2500000239','2026 budget, Article 7')}</p>
 <h2>Calendar illustration</h2>
 <p>Count from the following day under Article 64. Select the date when the relevant event takes place. The earlier filing comparison stays separate.</p>
 <div class="line">${dateField('vatDay','Event date','2026-08-24')}${field('vatWeek','Work schedule',weekLabels,'five')}</div>
 <output id="vatDates" aria-live="polite"></output>
 <p>${local('calendar','Calendar assumptions')} · ${official(code,'Article 64','rus','#z1019')}</p>
 <p class="note">This comparison tests selected premises. It cannot establish anyone’s filing obligation or resolve a contested interpretation.</p>`;
 function update(){
  const p=$('#priorVat').value.trim(),d=$('#dealVat').value.trim(),route=$('#vatScope').value;
  const out=$('#vatOut'),dates=$('#vatDates'),i=C.days.indexOf($('#vatDay').value),w=$('#vatWeek').value;
  dates.innerHTML='';
  function message(t){out.innerHTML='<div class="callout">'+h(t)+'</div>'}
  function calendarDays(event,k){
   if(i===-1){dates.textContent='Choose a date in 2026.';return}
   dates.innerHTML='<div class="callout"><b>'+h(event)+'</b><p>'+k+' working days after the event</p>'+
    ['published','july'].map(v=>'<p>'+(v==='published'?'Published calendar':'With the July amendment')+' · '+h(pretty(dueDay(i,k,C.states[v+'-'+w])))+'</p>').join('')+'</div>';
  }
  if(route==='excluded'){message('The supplied exclusion takes this case out of the ordinary registration test.');dates.textContent='No ordinary filing window calculated.';return}
  if(route==='check'){message('Confirm eligibility and any exclusions before comparing these readings.');dates.textContent='The relevant event is unresolved.';return}
  if(route==='platform'){
   message('The first buyer payment starts a separate clock under Article 102. The confirmation letter has a one-month period. A later change to register data has its own ten-working-day period.');
   calendarDays('Event · change to register data',10);return
  }
  if(route==='trustee'){message('This scenario uses the special five-working-day period after the trust agreement or equivalent document under Article 101(5)(1).');calendarDays('Event · trust agreement or equivalent document',5);return}
  if(![p,d].every(x=>/^[0-9]{1,24}$/.test(x))){message('Enter two nonnegative whole amounts without separators.');dates.textContent='The amounts need review.';return}
  const prior=BigInt(p),deal=BigInt(d),total=prior+deal;
  if(prior>cap){message('Prior turnover was already above the threshold. Identify the earlier crossing before calculating a date.');dates.textContent='An earlier event is needed.';return}
  const gap=total===cap,over=total>cap,alone=deal>cap;
  const common=gap?'Exactly at the threshold. Neither numerical condition is met.':'Below the threshold. The voluntary numerical condition is met.';
  const stat=over?(alone?'Before turnover under this deal':'Five working days after crossing'):common;
  const note=over?'Before the planned deal':common;
  out.innerHTML=`<div class="callout ${gap||(over&&!alone)?'alert':''}"><div class="label">Running total · ${money(total)}</div>
    <p><b>Article 101 · transaction alone</b><br>${stat}</p><p><b>Regional guidance · cumulative crossing</b><br>${note}</p></div>`;
  if(over&&!alone)calendarDays('Event · crossing the threshold under the first reading',5);
  else dates.textContent=over?'Both readings point to advance filing. No later deadline is calculated.':'There is no crossing event in this example.';
 }
 main.oninput=update;update();
}

const filingKinds={contents:'Document fields',state:'Recorded facts',attach:'Attachments',submit:'Submissions',basis:'Alternative grounds',publish:'Disclosures'};
const identityAct='Z1300000073';
const idTypes=['Citizen passport','National ID card','Foreign resident permit','Stateless person’s certificate','Diplomatic passport','Service passport','Refugee certificate','Seafarer identity document','Foreign passport','Certificate of return','Birth certificate','Travel document'];
const idFields=['Name and patronymic if any','Date and place of birth','Sex','Ethnic affiliation','Citizenship','Photograph','Issuing authority','Issue date, number and validity','Holder’s signature','Individual identification number','Fingerprints'];
const idGrounds=['Birth register entry','Birth certificate','Citizen passport','National ID card',null,'Certificate of return','Stateless person’s certificate','Foreign passport','Citizenship status certificate under item 9','Refugee status request approved by the authority','Refugee certificate'];
function identity(){
 const types=Object.fromEntries(idTypes.map((v,i)=>[i+1,(i+1)+'. '+v]));
 main.innerHTML=local('filings','← Document lists')+head('Identity Documents Act · Articles 6 and 7','Which fields belong on the document?',
 'A birth certificate is one of twelve listed documents. Five fields have an explicit exception for it. The personal identification number follows a separate rule.')+
 '<div class="line">'+field('docType','Article 6(1) · document type',types,'11')+
 field('docChoice','Requested language',{0:'Kazakh',1:'Russian'},'0')+'</div>'+
 '<div class="line">'+field('docRequest','Ethnic affiliation requested',{0:'No',1:'Yes'},'0')+
 field('docGate','Does the separate registration law require fingerprints here?',{0:'Unknown',1:'No',2:'Yes'},'0')+
 '</div><div id="docResult" aria-live="polite"></div>'+
 '<p>“Unlisted” means this clause gives no positive requirement. Other rules can still apply. The language test gives the specific clauses priority and lists only the languages they call for. Special criminal procedure cases are outside this example.</p>'+
 '<p>'+local('filing/82','Inspect the nine fields in Article 7(1)')+' · '+local('filing/83','Try the grounds for issuance in Article 19')+'</p>'+
 '<p>'+sourceAt(identityAct,'rus','z38','Article 6')+' · '+sourceAt(identityAct,'rus','z54','Article 7 in Russian')+' · '+sourceAt(identityAct,'kaz','z54','Article 7 in Kazakh')+' · <code>KzLaw.FilingCases</code></p>';
 function update(){
   const [marks,lang]=E.profiles[['docType','docRequest','docChoice','docGate'].map(x=>$('#'+x).value).join('/')];
   const count=code=>[...marks].filter(c=>c===code).length;
   const names={K:'Kazakh',R:'Russian',E:'English'},key={R:'Required',E:'Excepted',O:'On request','?':'Conditional','-':'Unlisted'};
   $('#docResult').innerHTML='<div class="pair">'+ageBox(idTypes[+$('#docType').value-1],count('R')+' required',count('E')+' explicit exceptions · '+count('?')+' unresolved conditions')+
     ageBox('Article 7(3)',[...lang].map(c=>names[c]).join(' + '),'The document type can limit the holder’s choice.')+'</div>'+
     table(['Article 7','Field','Reading'],idFields.map((label,i)=>[i<9?'1/'+(i+1):i===9?'2':'2-1',h(label),'<b>'+key[marks[i]]+'</b>']));
 }
 main.oninput=update;update();
}
function filings(){
 const s=E.filingStats;
 const top=local('identity','Try identity documents →')+head('Document lists · '+s.acts+' acts','All items or one alternative?',
  num(s.items)+' items appear in '+s.groups+' lists. A check can cover attachments, fields or evidence. Each item still needs a reading of its own conditions.')+
  '<p>'+local('filing/83','Article 19 · One listed basis')+' · '+local('filing/19','Labour Code · Employment contract')+' · '+num(s.skipped)+' other lists await review.</p>';
 list(top,entries(E.filings,g=>[[g.title,g.act,title(g.act),g.article,g.parent,g.lead,...g.items.map(x=>x[3])].join(' '),g.kind]),
  ({item:g,i})=>row('filing/'+i,place(g.article,g.parent),g.title,title(g.act),filingKinds[g.kind]+' · '+g.items.length),
  'Document, act, article or original wording',filingKinds);
}
function filing(id,focus){
 const g=at(E.filings,id);
 if(!g)return filings();
 const any=g.mode==='any',isID=g.act===identityAct,basis=isID&&g.article==='19';
 const options={unknown:'Unknown',present:'Satisfied',absent:'Missing',excused:'Does not apply',disputed:'Disputed'};
 main.innerHTML=local('filings','← Document lists')+head(place(g.article,g.parent)+' · '+title(g.act),g.title,
  any?'Check whether at least one listed alternative is supported. This test cannot decide whether several may be submitted together.':
      'Check each applicable item. Confirm its conditions and exceptions before treating it as satisfied or missing.')+
  (isID?'<p>'+local('identity','Compare the twelve document types →')+'</p>':'')+
  (basis?'<p class="note">Item 5 was removed. The next alternative is item 6, the certificate of return.</p>':'')+
  '<details><summary>Introductory clause in Russian</summary><blockquote lang="ru">'+h(g.lead)+'</blockquote></details>'+
  '<div class="line">'+field('fileScope','Edition, scope and reading of the whole list',{no:'Unconfirmed',yes:'Assume confirmed'},'no')+'</div>'+
  '<output class="callout" id="fileResult" aria-live="polite"></output>'+
  '<p>This is a test of the selected list only. It cannot establish a right to a document or an official decision.</p>'+
  g.items.map(([p,ix,line,body],k)=>{
    const label=Number(p.split('/').pop()),name=isID?(basis?idGrounds:idFields)[label-1]:'';
    return '<div class="line"><div><b>'+h(p+(name?' · '+name:''))+'</b><details'+(String(k)===focus?' open':'')+'><summary>Source wording</summary><p lang="ru">'+h(body)+'</p></details></div>'+
    field('fileItem'+k,'Evidence for '+p,options,'unknown')+'</div>';
  }).join('')+
  '<p>'+file(g.file+'#L'+g.line+'-L'+g.items.at(-1)[2],'Archive')+' · '+official(g.act)+' · '+official(g.act,'Kazakh source','kaz')+' · <code>KzLaw.FilingData.'+h(g.module)+' · '+h(g.offset)+'</code></p>';
 function update(){
   const set=new Set(g.items.map((_,k)=>$('#fileItem'+k).value));
   set.delete('excused');
   $('#fileResult').textContent=$('#fileScope').value!=='yes'?'Confirm scope to run this example.':
     set.has('disputed')?'Review disputed evidence first.':!set.size?'No applicable items.':
     !any&&set.has('absent')?'At least one applicable item is missing.':
     any&&set.has('present')?'At least one alternative is supported.':
     set.has('unknown')?'Evidence remains incomplete.':
     any?'No alternative is supported.':'Every applicable item is satisfied.';
 }
 main.oninput=update;update();
}

function scopeIndex(){
 const s=E.scopeStats;
 const top=local('vat','← VAT example')+head('Listed conditions · '+num(s.acts)+' acts','What does this list establish?',
  num(s.items)+' items share '+num(s.groups)+' introductory clauses. '+num(s.negative)+' clauses explicitly negate a predicate. Read the full item before selecting a result.')+
  `<p>${local('scope/80','Article 99(3) · VAT registration exclusions')} · ${local('filings','Review the next '+E.filingStats.groups+' document lists')}.</p>`;
 list(top,entries(E.scopeLists,g=>[[g.act,title(g.act),g.article,g.parent,g.lead,...g.items.map(x=>x[3])].join(' '),g.kind,+g.negative?'negative':'positive']),
  ({item:g,i})=>row('scope/'+i,place(g.article,g.parent),title(g.act),g.lead,(+g.negative?'Negative':'Positive')+' · '+g.items.length),
  'Act, article or source words',{negative:'Negative clauses',positive:'Positive clauses',subject:'Subject to a rule',application:'Application',member:'Inclusion',status:'Status',charged:'Charges',accounted:'Taken into account',relief:'Exemption or release'});
}
function scope(id,which='0'){
 const g=at(E.scopeLists,id);if(!g)return scopeIndex();
 const item=at(g.items,which);if(!item)return scopeIndex();
 const states={missing:'Unknown',yes:'Established',no:'Rejected',both:'Disputed'};
 main.innerHTML=local('scopes','← Listed conditions')+head(place(g.article,g.parent)+' · '+(+g.negative?'Negative predicate':'Positive predicate'),title(g.act))+
 `<blockquote lang="ru">${h(g.lead)}</blockquote>
 <div class="line">${field('scopeItem','Item',Object.fromEntries(g.items.map((r,i)=>[i,place(g.article,r[0])])),which)}</div>
 <blockquote lang="ru">${h(item[3])}</blockquote>
 <p>${file(g.file+'#L'+g.line+'-L'+item[2],'Source')} · ${official(g.act)} · <code>KzLaw.ScopeData.${h(g.module)} · ${h(g.offset)}</code></p>
 <p>Test the predicate “${h(g.verb)}” against this item. An exemption is itself a positive statement about relief. The result concerns this one clause.</p>
 <div class="line">${field('listConfirmed','Edition, meaning and independent use of this item',{no:'Unconfirmed',yes:'Assume confirmed'},'no')}</div>
 <div class="line">${field('listScope','Remaining scope',states,'yes')}${field('listEvidence','Item and all its qualifications',states,'missing')}</div>
 <output class="callout" id="listOut" aria-live="polite"></output>
 <p>An unmatched item supplies no conclusion about another item. Compare opposite results only for the same subject, target, facts and time.</p>`;
 $('#scopeItem').onchange=e=>location.hash='scope/'+id+'/'+e.target.value;
 function update(){
   const a=$('#listScope').value,b=$('#listEvidence').value;
   $('#listOut').textContent=$('#listConfirmed').value!=='yes'?'No result until the reading is confirmed.':
    [a,b].includes('no')?'This item supplies no basis.':
    [a,b].includes('missing')?([a,b].includes('both')?'This item supplies no settled basis.':'Evidence is missing.'):
    [a,b].includes('both')?'The premises are disputed.':
    +g.negative?'This item opposes the corresponding positive predicate.':'This item supports the positive predicate.';
 }
 main.oninput=update;update();
}
function tax(){
 main.innerHTML=head('Tax Code · 30 articles','What changes across languages?','A comparison of 5,137 cells found two rows with different numbers. A repeated volume limit and an unexpected reference required a separate reading.')+
 row('vat','Articles 99–102','VAT registration','Compare a transaction with cumulative turnover.','VAT')+
 row('excise','Article 537','Two products, two pairs of rates','Compare both texts at the same volume.','Excise',true)+
 row('oil','Article 778','Where does the last band start?','Try a volume above 10 million tonnes. Compare all 190 rates.','Oil',true)+
 row('profit','Articles 800–808','A reference that leads to gas reserves','Follow net income through seven bands.','Excess profit')+
 '<h3>What the numbers can tell us</h3>'+table(['Result','Aligned rows'],[['Same digits in the same order','1,264'],['Same numbers in a different order inside a cell','33'],['Different numbers','2'],['No digits, including separators','124']])+
 '<p>The screen compares numeric strings in corresponding cells. It can miss changes in meaning, signs, units and conditions. The archived texts have different capture dates. These examples illustrate readings of the texts. Check the applicable edition and official interpretations before relying on a rate.</p>';
}
const taxBack=()=>local('tax','← Tax tables');
function excise(){
 main.innerHTML=taxBack()+head('Tax Code · Article 537(6)(1)','Two texts, two excise rates','Row 8 uses the equivalent volume of pure alcohol. Row 10 uses litres of qualifying bulk wine. Enter whole litres for either example.')+
 '<div class="line excise">'+field('product','Printed row',{8:'8 · Pure alcohol equivalent',10:'10 · Bulk wine'},8)+'<label>Litres in the specified unit<input type="number" id="litres" required min="0" max="1000000000000" step="1" value="100"></label></div>'+
 '<output id="comparison" aria-live="polite"></output>'+
 '<h3>Which products count?</h3><p>Row 8 excludes wine, bulk wine, beer and beer drinks. Row 10 excludes bulk wine sold or used to make ethyl alcohol or alcoholic products. The row for wine is separate.</p>'+
 '<p>A '+link('https://www.gov.kz/org/kgd-kostanay/press/news/details/1213829?lang=kk','Kazakh-language tax authority notice')+' gives ₸2,805 and ₸187. This comparison leaves legal priority open.</p>'+sourceTax('18579-L18581','18567-L18569',9155,9157);
 listenVotes('#comparison',v=>{
   const [a,b]=T.excise[$('#product').value==='8'?0:1];
   return '<div class="pair">'+[a,b].map((r,i)=>'<div class="box"><div class="label">'+(i?'Kazakh':'Russian')+' text</div><h2>₸'+num(r*v)+'</h2><p>₸'+num(r)+' × '+num(v)+' L</p></div>').join('')+'</div><p class="tag alert">Difference of ₸'+num(Math.abs(a-b)*v)+'</p>';
 });
}
function oil(){
 main.innerHTML=taxBack()+head('Tax Code · Article 778(1)','The last two volume bands','In the 2027 table, the Russian text ends with “above 10 million tonnes”. The Kazakh text says “up to 10 million tonnes” twice.')+
 voteInputs([['tonnes','Annual tonnes under the contract',10000001],['usd','US dollars per barrel',190]])+
 '<output id="comparison" aria-live="polite"></output>'+
 '<p>Use the first matching row with an inclusive upper limit. The 2026 texts agree on the final boundary. Prices must be listed multiples of $10 from $20 to $200. Domestic adjustments, unlisted prices and special fields are outside this comparison.</p>'+
 '<h3>What happens at $200?</h3><p>Each row drops one percentage point between the final two columns. The two languages agree on all 190 percentages. The decline alone tells us nothing about legislative intent.</p>'+
 table(['Printed row','$180','$190','$200'],T.matrix.map((r,i)=>[i+1,...r.slice(-3).map(n=>n+'%')]))+
 sourceTax('26624-L26635','26604-L26632',12613,12613);
 listenVotes('#comparison',(t,p)=>{
   const i=T.bounds.filter(c=>c<t).length,k=T.kkUpper.findIndex(c=>t<=c),j=T.prices.indexOf(p);
   const value=r=>r<0?'No matching band':j<0?'Price not listed':T.matrix[r][j]+'%';
   return '<div class="pair">'+[i,k].map((r,n)=>'<div class="box"><div class="label">'+(n?'Kazakh':'Russian')+' · 2027</div><h2>'+value(r)+'</h2><p>'+(r<0?'Both upper limits are 10 million.':'Row '+(r+1))+'</p></div>').join('')+'</div><p>2026 table in both languages · '+T.old[i]+'%</p>';
 });
}
function scaled(x,unit){
 const remain=x%unit;
 return num(Math.floor(x/unit))+(remain?'.'+String(remain).padStart(String(unit).length-1,'0').replace(/0+$/,''):'');
}
function profit(){
 main.innerHTML=taxBack()+head('Tax Code · Articles 800, 807 and 808','Where does the seventh band lead?','Article 808 cites Article 761(2)(2), a provision on raw gas in the signature bonus rules. This example uses the separate level-seven formula in Article 807(2)(2).')+
 voteInputs([['income','Net income in whole units',80],['deductions','Deductions in the same unit',100]])+
 '<output id="comparison" aria-live="polite"></output><h3>What happens at exactly 25%?</h3><p>Article 807 gives strict comparisons for the first level. We assign the entire income to that level at equality to preserve the total. Article 800 taxes only the excess. This calculation takes the two statutory inputs as given and keeps fractional amounts without rounding.</p>'+
 '<p>'+file('ru/kodeksy/K2500000214.md#L26231','Article 761(2)(2)')+' · '+file('ru/kodeksy/K2500000214.md#L27243-L27273','Article 807(2)')+'</p>'+sourceTax('27282-L27288','27279-L27285',12887,12890);
 listenVotes('#comparison',(n,d)=>{
   let rest=n*100,total=0;
   const rows=T.percents.map((p,i)=>{
     const allocated=i<6?Math.min(rest,d*T.widths[i]):rest;
     rest-=allocated;total+=allocated*p;
     return [i+1,scaled(allocated,100),i?p+'%':'Exempt',scaled(allocated*p,10000)];
   });
   return '<div class="pair"><div class="box">Amount over 25%<h2>'+scaled(Math.max(0,n*100-d*25),100)+'</h2></div><div class="box">Calculated tax<h2>'+scaled(total,10000)+'</h2></div></div>'+table(['Level','Allocated','Rate','Tax'],rows);
 });
}
function ends(){
 const form={heading:'Heading only',withBody:'Historical body retained',noteOnly:'Only the Russian end note remains'};
 main.innerHTML=local('coverage','← Coverage')+head('Source review · Six acts','When does an article stop counting?','Nine articles have the same end date in both languages. Both snapshots were taken after that date. The parser now marks these articles as excluded, even where the body still appears.')+
 '<p>The earlier index treated eight as active and missed one. Article 197 of the Entrepreneurial Code still has five numbered positions. They remain searchable as historical text.</p>'+
 table(['Act and article','Printed end date','Evidence','Snapshots'],E.ends.map(r=>[
   local('act/'+r.act,title(r.act))+' · Art. '+h(r.article),r.end,form[r.form],file(r.ruFile+'#L'+r.ruLine,'RU '+r.ruDate)+'<br>'+file(r.kkFile+'#L'+r.kkLine,'KK '+r.kkDate)]))+
 '<p>This check leaves the final day itself open. Other wording, exceptions and later amendments can change the interpretation. Read both notices before relying on an address.</p>'+local('openings','Check headings without a body →');
}
function openings(){
 const types={sentence:'Sentence in the heading',opening:'Opening with body',future:'Future date in the note',otherNumber:'Note names another article'};
 const explanation=head('Source review · 280 openings','When the heading contains a rule','118 articles contain a sentence in the heading and no separate body. Another 156 have body text too. Six headings require a separate reading of the editorial notes.')+
 '<p>'+local('amnesty','Try a 2006 example')+' · '+local('ends','Compare nine end dates')+'</p>'+
 '<p>An exact text match means the opening occurs once in that act’s second archive. It does not establish equal legal effect.</p>';
 list(explanation,entries(E.headings,r=>[[r.act,title(r.act),r.article,types[r.status]].join(' '),r.status,+r.mirrorHits===1?'once':'review']),
   ({item:r})=>'<section class="entry"><h3>'+h(title(r.act))+' · Article '+h(r.article)+'</h3><p>'+h(types[r.status])+' · '+(+r.mirrorHits===1?'One exact match':+r.mirrorHits===0?'No exact match':'Multiple text matches')+'</p><p>'+
    file(r.file+'#L'+r.line,'Read the heading')+(r.noteLine?' · '+file(r.file+'#L'+r.noteLine,'Editorial note'):'')+
    (r.mirror?' · '+link('https://github.com/lexifina/kazakhstan-law/blob/2c50249bf73b75efd94902e7e641f8d0b2831c7b/'+r.mirror+'#L'+r.mirrorLine,'Second archive'):'')+
    ' · '+local('act/'+r.act,'Act coverage')+'</p></section>',
   'Act, article or category',{...types,once:'One exact match',review:'No unique match'});
}
const testsLabel={lt:'<',le:'≤',gt:'>',ge:'≥',rate:'Rate'};
const percentId=r=>r.act+' '+r.article+' '+r.path;
const ratioName=r=>testsLabel[r.op]+' '+decimalPct(BigInt(r.n),BigInt(r.d))+'%';
function decimalPct(a,b){
 let s=(a/b).toLocaleString('en-US'),r=a%b;
 if(r)s+='.';
 while(r){r*=10n;s+=String(r/b);r%=b}
 return s;
}
const pctInput=(id,label,value)=>'<label>'+h(label)+'<input type="text" inputmode="numeric" maxlength="30" id="'+id+'" value="'+value+'"></label>';
const pctRead=id=>/^\d{1,30}$/.test($('#'+id).value)?BigInt($('#'+id).value):null;
const pctPass=(r,p,b)=>{
 const x=p*100n*BigInt(r.d),y=b*BigInt(r.n);
 return {lt:x<y,gt:x>y,ge:x>=y,le:x<=y}[r.op];
};
const pctSource=(r,lang,label)=>official(r.act,label,lang,'#'+r[lang==='rus'?'ruAnchor':'kkAnchor']);
function care(){
 const act='Z020000345_',edit='Z2500000236',yes={yes:'Yes',no:'No'};
 main.innerHTML=local('home','← Findings')+
 head('Children’s Rights Act · Articles 1 and 28-2','Who counts as a mentor?',
 'Article 1 requires both adulthood and citizenship. The first exclusion in Article 28-2 uses “and” between two negative conditions. Try reading that exclusion on its own.')+
 `<div class="line">${field('adult','Adult',yes,'yes')}${field('citizen','Citizen of Kazakhstan',yes,'no')}</div>
 <output id="identityOut" class="callout" aria-live="polite"></output>
 <p>The combined reading keeps the definition. This comparison covers two attributes only. It cannot establish whether anyone can be appointed.</p>
 <p>${official(act,'Definition','rus','#z654')} · ${official(act,'First exclusion','rus','#z425')} · ${official(act,'Kazakh text','kaz','#z391')}</p>
 <h2>Which list applies on the selected date?</h2>
 <p>Two archive copies dated 5 March 2026 show different stages of the same amendment. The Russian copy still describes the changes as forthcoming. The Kazakh copy incorporates them.</p>
 <div class="line"><label>Compare editions on<input id="careDate" type="date" min="2025-12-05" max="2026-03-05" value="2026-02-04"></label>
 ${field('careList','List for',{family:'Spouse or co-resident',individual:'Mentor'},'family')}</div>
 <output id="editionOut" class="callout" aria-live="polite"></output>
 <p>Both newspapers printed Act 236-VIII on 5 December 2025. Counting 60 full calendar days after publication puts this edit on 4 February 2026. This simulation isolates one change. It preserves both original captures.</p>
 <p>${link(E.carePublication.source,'Publication register')} · ${official(edit,'Amendment','rus','#z251')} · ${official(edit,'Kazakh amendment','kaz','#z251')}</p>
 <p>${file('ru/zakony/2002/Z020000345_.md#L724-L748','Russian archive')} · ${file('kk/zandar/2002/Z020000345_.md#L720-L730','Kazakh archive')}</p>
 <h2>Follow the definitions</h2>
 <p>Compare the two references to a child in the ${local('restriction/164','Family Code')} and the ${local('restriction/2332','Children’s Rights Act')}. Each link stays within its own act.</p>
 <p>${local('restrictions','Explore the full set of conditional definitions →')}</p>`;
 function update(){
   const a=$('#adult').value==='yes',c=$('#citizen').value==='yes',defined=a&&c,bar=!a&&!c;
   $('#identityOut').className='callout'+(a!==c?' alert':'');
   $('#identityOut').textContent=(defined?'Both attributes are present. ':'The definition is unmet. ')+
     (bar?'The first exclusion also applies. ': 'The first exclusion does not apply. ')+
     (a!==c?'Reading the exclusion alone misses a requirement.':'The two tests agree on this example.');
   const input=$('#careDate'),out=$('#editionOut'),family=$('#careList').value==='family';
   if(!input.value||!input.validity.valid){out.textContent='Choose a date from 5 December 2025 through 5 March 2026.';return}
   const changed=input.value>='2026-02-04';
   const numbers=family?[4,5,6,10,12,13]:Array.from({length:14},(_,i)=>i+1);
   out.textContent=(changed?'Amended':'Earlier')+' list · '+numbers.filter(i=>!changed||i!==13).join(', ')+'. '+
     (changed?'Items 10 and 12 have new wording. Item 13 is removed. The new wording needs a separate assessment.':'Items 10 and 12 retain their earlier wording and item 13 is still listed.');
 }
 main.oninput=update;update();
}
function restrictions(){
 const s=E.restrictionStats;
 const top=local('care','← Mentoring example')+head('Defined terms · '+num(s.acts)+' acts','Conditional definitions',
  num(s.rules)+' definitions have a trailing condition. '+num(s.alternatives)+' contain two explicit alternatives. Compare how the condition affects each reading. The original passages are in Russian.')+
  `<p>${local('restriction/2458','Try a two-branch example')} · ${local('restriction/384','Try an exception')} · ${num(s.deferred)} await review.</p>`;
 list(top,entries(E.restrictions,r=>{
   const [a,n,p,,,term,body]=R.termsView[r.termId];
   return [[a,title(a),n,p,term,body,r.termId].join(' '),r.cue,r.alternative?'two':'one',+r.parent>=0||+r.alternativeParent>=0?'linked':'unlinked'];
 }),({item:r})=>{
   const [a,n,p,,,term]=R.termsView[r.termId];
   return row('restriction/'+r.termId,place(n,p),term,title(a),r.alternative?'Two alternatives':r.cue);
 },'Act, article, term or phrase',{two:'Two alternatives',linked:'Linked to a local definition',relative:'Relative clause',modifier:'Modifier',exception:'Exception'});
}
function restriction(id){
 const r=E.restrictions.find(x=>x.termId===id);
 if(!r)return restrictions();
 const [a,n,p,,,term,body,path,line]=R.termsView[id],two=!!r.alternative,exception=r.cue==='exception';
 const labels={yes:'Established',no:'Rejected',missing:'Unknown',both:'Disputed'};
 const parent=(k,name)=>+k<0?'':`<p>${local('entry/termsView/'+k,'Read the local definition of '+name)}</p>`;
 main.innerHTML=local('restrictions','← Conditional definitions')+head(title(a)+' · '+place(n,p),two?'Which alternative does the condition modify?':exception?'Testing an exception':'Testing a condition',
 'First check the wording and the scope. The model takes evidence about each phrase as input. It does not decide what the words mean.')+
 `<blockquote lang="ru"><b>${h(term)}</b> — ${h(body)}</blockquote>
 <p>${file(path+'#L'+line,'Archive line '+line)} · ${official(a)} · ${local('entry/termsView/'+id,'Definition record')}</p>
 ${parent(r.parent,r.head)}${parent(r.alternativeParent,r.alternative)}
 <div class="line">${field('scopeOk','Scope and phrase split',{no:'Unconfirmed',yes:'Assume this reading'},'no')}</div>
 <div class="line">${field('firstEv',(two?'First alternative · ':'Base · ')+r.head,labels,'yes')}
 ${two?field('otherEv','Second alternative · '+r.alternative,labels,'no'):''}</div>
 <p>${exception?'Exception':'Condition'} · <span lang="ru">${h(Array.from(body).slice(+r.start).join(''))}</span></p>
 <div class="line">${field('testEv',exception?'Evidence for the exception':'Evidence for the condition',labels,two?'no':'missing')}</div>
 <output class="callout" id="conditionOut" aria-live="polite"></output>
 <p>Unknown means there is no evidence in either direction. Disputed means there is evidence on both sides. ${two?'The comparison tests whether a qualifier applies to both alternatives or only to the second. Grammar or legal context may rule out one reading.':exception?'An established exception defeats this reading. Missing evidence about an exception leaves it unresolved.':'Both the base and the condition need support.'}</p>`;
 function update(){
   const out=$('#conditionOut');
   if($('#scopeOk').value!=='yes'){out.textContent='No result until the scope and phrase split are confirmed.';return}
   const ev=id=>({yes:1,no:2,missing:0,both:3})[$(id).value];
   const and=(x,y)=>(x&y&1)|((x|y)&2),or=(x,y)=>((x|y)&1)|(x&y&2);
   const say=v=>[labels.missing,labels.yes,labels.no,labels.both][v];
   const first=ev('#firstEv'),q=ev('#testEv'),test=exception?((q&1)<<1)|(q>>1):q;
   if(!two){out.textContent='Result · '+say(and(first,test));return}
   const other=ev('#otherEv');
   out.textContent='Both alternatives · '+say(and(or(first,other),test))+'. Second alternative only · '+say(or(first,and(other,test)))+'.';
 }
 main.oninput=update;update();
}
function percentages(a,n){
 const items=E.percentages.map((r,i)=>({r,i})).filter(({r})=>(!a||r.act===a)&&(!n||r.article===n));
 const top=local('percent','← Language comparisons')+head('Numerical rules · 138 acts','Percentage tests',num(E.percentStats.tests)+' local expressions. Each test isolates a comparison or a rate. The base, surrounding conditions and legal consequences still need review.')+
 (a?'<p>'+h(title(a))+' · '+h(place(n,''))+' · '+local('percentages','Remove filter')+'</p>':'');
 list(top,entries(items,({r})=>[[title(r.act),r.act,r.article,r.path,r.text,ratioName(r)].join(' '),r.op]),
 ({item:{r,i}})=>row('percentage/'+i,place(r.article,r.path),title(r.act),r.text,ratioName(r)),
 'Act, provision, percentage or phrase',{lt:'Less than',gt:'More than',le:'At most',ge:'At least',rate:'Rate'});
}
function percentage(id){
 const r=at(E.percentages,id);
 if(!r)return percentages();
 const rate=r.op==='rate',pair=E.percentPairs.find(x=>x.row===id);
 main.innerHTML=local('percentages','← All percentage tests')+head(place(r.article,r.path),title(r.act),ratioName(r)+' · Russian snapshot dated '+r.ruDate)+
 '<blockquote lang="ru">'+h(r.text)+'</blockquote><p>'+file(r.file+'#L'+r.line,'Russian source line '+r.line)+'</p>'+
 (r.kkText?'<blockquote lang="kk">'+h(r.kkText)+'</blockquote><p>'+file(r.kkFile+'#L'+r.kkLine,'Kazakh source · '+r.kkDate)+'</p>':'')+
 (pair?'<p>'+local('percent/'+id,'See the later official wording')+'</p>':'')+
 '<div class="line">'+(rate?'':pctInput('part','Part',r.n))+pctInput('base','Base',rate?1000000:Number(r.d)*100)+'</div>'+
 '<output id="pctOut" class="callout" aria-live="polite"></output><p>Only this expression is evaluated. Confirm the relevant base and whether any negation, exception or cap applies. No rounding is applied.</p>'+
 '<p><code>KzLaw.PercentageData.'+h(r.module)+'.checked</code> · row '+h(r.offset)+' (zero-based)</p>';
 main.oninput=()=>{
  const p=rate?0n:pctRead('part'),b=pctRead('base');
  $('#pctOut').textContent=p===null||b===null?'Enter whole numbers from zero upwards.':rate?'Uncapped amount · '+decimalPct(b*BigInt(r.n),100n*BigInt(r.d)):
      !b?'A comparison needs a positive base.':pctPass(r,p,b)?'Comparison satisfied.':'Comparison not satisfied.';
 };
 main.oninput();
}
function percent(id='306'){
 const record=E.percentPairs.find(x=>x.row===id);
 if(!record)return percent();
 const evidence=E.percentEvidence[percentId(record)],ru=evidence.rus,kk=evidence.kaz;
 const fee=record.act==='K2300000224',rail=record.act==='Z010000266_',gas=record.act==='Z1200000532';
 const label=fee?'How much does the cap change?':rail?'Which holding triggers the ban?':gas?'Does the exception apply at 0.1%?':'The later texts agree on this test';
 const intro=fee?'Both versions of Article 58(1) cap the monthly pension fund fee. One percentage is ten times the other. Try changing the assets to see when the cap erases the difference.':
 rail?'Compare the share retained by the national managing holding after a disposal of railway company shares. Both texts describe a prohibition.':
 gas?'Article 14(7)(4) sets a share condition for an exception to the state’s priority right. Assume that the other conditions are met.':
 'This address had different figures in the two archives. The later comparison uses the same article and numbered point in both languages.';
 const options=Object.fromEntries([...E.percentPairs].sort((a,b)=>(a.status==='same')-(b.status==='same')).map(r=>['r'+r.row,title(r.act)+' · '+place(r.article,r.path)]));
 const source=(lang,r)=>'<div><b>'+(lang==='rus'?'Russian':'Kazakh')+' · '+h(ratioName(r))+'</b><p lang="'+(lang==='rus'?'ru':'kk')+'">'+h(r.phrase)+'</p>'+pctSource(record,lang,'Check Adilet')+'</div>';
 main.innerHTML=local('home','← Findings')+head('Bilingual review · 12 December 2026',label,intro)+
 '<div class="line">'+field('casePct','Compare a provision',options,'r'+id)+'</div>'+
 '<div class="pairs">'+source('rus',ru)+source('kaz',kk)+'</div>'+
 '<div class="line">'+(fee?pctInput('assets','Pension assets · ₸',1000000)+pctInput('mci','January MCI · ₸',4000)+pctInput('accounts','Qualifying accounts',1):
 pctInput('part',rail?'Shares retained':'Part',rail?75:gas?1:50)+pctInput('base','Total',gas?1000:100))+'</div>'+
 '<output id="pctOut" class="callout" aria-live="polite"></output>'+
 (fee?'<p>Illustrative inputs. The cap equals 4% of the January monthly calculation index (MCI) times the number of qualifying accounts at the start of the month. No rounding is applied.</p>':'')+
 (rail?'<p>The July amendment replaced the old wording. Compare point 12 in '+official('Z2600000350','Russian','rus','#z380')+' and '+official('Z2600000350','Kazakh','kaz','#z382')+'.</p>':'')+
 '<p>This compares the printed mathematics. It cannot determine which wording a court would apply.</p>'+
 '<p>'+local('percentage/'+id,'Inspect the archive pair')+' · '+local('percentages','Browse all '+num(E.percentStats.tests)+' expressions')+'</p>'+
 '<h2>Seven differences in the archives</h2><p>Four have the same test in the later texts. A change of date or context can change the result. Other articles may contain differences that this scan missed.</p>'+
 table(['Article','Later Russian','Later Kazakh'],E.percentPairs.map(r=>{
  const z=E.percentEvidence[percentId(r)];
  return [local('percent/'+r.row,title(r.act)+' · '+place(r.article,r.path)),h(ratioName(z.rus)),h(ratioName(z.kaz))];
 }));
 $('#casePct').onchange=e=>location.hash='percent/'+e.target.value.slice(1);
 const update=()=>{
  const out=$('#pctOut');
  if(fee){
   const a=pctRead('assets'),m=pctRead('mci'),k=pctRead('accounts');
   if([a,m,k].includes(null)){out.textContent='Enter nonnegative whole numbers.';return}
   const c=500n*m*k,calc=x=>'₸'+decimalPct(x<c?x:c,12500n);
   out.textContent='Russian · '+calc(a)+'   /   Kazakh · '+calc(10n*a)+'   /   Cap · ₸'+decimalPct(c,12500n);
  }else{
   const p=pctRead('part'),b=pctRead('base');
   if(p===null||!b||p>b){out.textContent='Use a positive total and a whole part between zero and the total.';return}
   const result=r=>pctPass(r,p,b)?'yes':'no';
   out.textContent=(rail?'Prohibition triggered? ':gas?'Share condition met? ':'Comparison satisfied? ')+'Russian · '+result(ru)+'   /   Kazakh · '+result(kk);
  }
 };
 main.oninput=update;update();
}
function ombudsman(){
 const intake=['Outside the ombudsman’s remit','A court has accepted the matter','A court act is in force','An enforcement inscription exists','Written proof of prior contact with the provider','Repeat submission','New circumstances'];
 const review=['Ineligibility discovered during review','Provider satisfied the complaint before review ended','Applicant or representative missed the deadline for documents or explanations','Parties settled through mutual concessions','Outside the procedure and no decision possible','No breach of law or contract found','Consumer died or was declared missing or dead','Provider liquidated'];
 const boxes=(key,items,defaults)=>items.map((t,i)=>'<label class="pick"><input type="checkbox" id="'+key+i+'" '+(defaults.includes(i)?'checked':'')+'>'+h(t)+'</label>').join('');
 const dates={both:'Both July and January',july:'1 Jul 2026',january:'1 Jan 2027',general:'General rule · 19 Mar 2026'};
 main.innerHTML=local('home','← Findings')+head('Act 259-VIII · Article 1(25)(19)','One paragraph, two dates','In September, paragraphs 78 and 136 appeared in both commencement lists. Act 352-VIII removed them from the January list. The dates apply to the individual paragraphs.')+
 '<div class="line"><label>Paragraph (1–222)<input id="ordinal" type="number" min="1" max="222" value="136"></label><button id="prevCase">Try 78</button><button id="nextCase">Try 136</button></div>'+
 '<div id="dateResult" aria-live="polite"></div><p>The first two rows refer to archive captures on different days. The third applies the later amendment. A change in wording between them can reflect an amendment.</p>'+
 '<p>'+official('Z2600000259','Act 259 in Russian')+' · '+official('Z2600000259','In Kazakh','kaz')+' · '+official('Z2600000352','Amending act')+'</p>'+
 '<h2>Can a repeat complaint be considered?</h2><p>Try the inserted text of Article 15-33, scheduled for 1 January 2027. The two scenarios below are independent. This model covers only paragraphs 5 and 12 and cannot determine the outcome of an actual dispute.</p>'+
 '<h3>At intake · paragraph 5</h3><div class="pairs">'+boxes('in',intake,[4,5])+'</div><output id="intakeResult" aria-live="polite"></output>'+
 '<h3>During review · paragraph 12</h3><div class="pairs">'+boxes('stop',review,[2,5])+'</div>'+
 '<div class="line">'+field('basis','Ground cited in the decision',Object.fromEntries(review.map((t,i)=>[i+1,'Ground '+(i+1)])),'3')+'</div>'+
 '<output id="reviewResult" aria-live="polite"></output><p>'+file('ru/zakony/2026/Z2600000259.md#L2993-L3001','Intake text')+' · '+file('ru/zakony/2026/Z2600000259.md#L3057-L3079','Termination text')+'</p>';
 const draw=()=>{
  const n=Number($('#ordinal').value),r=Number.isInteger(n)&&E.ombudsman[n-1];
  const why=n===78?'Bank resolution in the candidate requirements':n===136?'Rules governing the debt settlement platform':r?.detail||'';
  $('#dateResult').innerHTML=!r?'<p>Enter a whole number from 1 to 222.</p>':
   '<h2>'+h((r.article?'Article '+r.article:'Introductory text')+(why?' · '+why:''))+'</h2>'+
   table(['Edition','Start listed'],[['4 Jul 2026 · Kazakh',dates[r.julyKK]],['7 Sep 2026 · Russian',dates[r.septemberRU]],['21 Oct 2026 · Amended',dates[r.amended]]])+
   '<p>'+file('ru/zakony/2026/Z2600000259.md#L'+r.ruLine,'Russian line '+r.ruLine)+' · '+file('kk/zandar/2026/Z2600000259.md#L'+r.kkLine,'Kazakh line '+r.kkLine)+'</p>';
  const x=intake.map((_,i)=>$('#in'+i).checked);
  const hits=[x[0],x[1]||x[2]||x[3],!x[4],x[5]&&!x[6]].flatMap((v,i)=>v?[i+1]:[]);
  $('#intakeResult').textContent=hits.length?'Grounds for declining review under paragraph 5 · '+hits.join(', '):'No paragraph 5 ground matched. Other requirements may still apply.';
  const stops=review.flatMap((_,i)=>$('#stop'+i).checked?[i+1]:[]),b=Number($('#basis').value);
  const detail=b===3?'The applicant may refile with all necessary materials. This does not guarantee acceptance.':[5,6].includes(b)?'The ombudsman may recommend a settlement to the provider.':'No additional permission is modelled for this ground.';
  $('#reviewResult').textContent='Matching grounds · '+(stops.join(', ')||'none')+'. '+(stops.includes(b)?'Notify the consumer and provider within two working days of the decision. '+detail:'The selected ground is unsupported by these facts.');
 };
 main.oninput=draw;
 for(const [id,n] of [['prevCase',78],['nextCase',136]])$('#'+id).onclick=()=>{$('#ordinal').value=n;draw()};
 draw();
}
function amnesty(){
 const check=(id,text,on=false)=>'<label class="pick"><input type="checkbox" id="'+id+'" '+(on?'checked':'')+'>'+text+'</label>';
 main.innerHTML=local('openings','← Opening text')+head('Historical case · Act 113 of 2006','Two dates, two tests','For a sentence of 18 months, five months served at entry into force falls short of one third. Try changing the review figure from six to seven months.')+
 '<p>This example isolates the custodial tests in Articles 1–5. Assume all unrelated exclusions and legal conditions have already been reviewed. It cannot establish eligibility in an actual case.</p>'+
 '<div class="line">'+field('category','Offence category',{lesser:'Minor or medium gravity',serious:'Serious',other:'Other'},'lesser')+'</div>'+
 voteInputs([['term','Term in months',18],['opening','Served at entry into force',5],['reviewed','Served at review',6]])+
 '<output id="comparison" aria-live="polite"></output><div class="pairs">'+check('listed','In a listed Article 1 group')+check('papers','Status documents available')+check('first','First custodial conviction')+
 check('period','Review within the implementation period',true)+check('object','Person objects')+check('otherOffence','Another offence falls outside the Act')+'</div>'+
 '<h3>Which date matters?</h3><p>Article 12 fixes the served fractions at the day the Act took effect. Article 5 separately asks whether less than a year remains during the six-month implementation period in Article 19. This model treats the counts as exact whole months.</p>'+
 '<p>The listed groups include minors, women with qualifying dependants, pregnant women, people in the stated disability groups and people who reached pension age. Articles 11, 13 and 18 supply separate checks for documentation, other offences and objections.</p>'+
 file('ru/zakony/2006/Z060000113_.md#L22-L40','Opening clauses')+' · '+file('kk/zandar/2006/Z060000113_.md#L22-L38','Kazakh text')+' · '+official('Z060000113_');
 const yes=id=>$('#'+id).checked;
 main.oninput=()=>{
   const inputs=['term','opening','reviewed'].map(id=>$('#'+id)),[t,s,r]=inputs.map(x=>x.valueAsNumber);
   const out=$('#comparison');
   if(inputs.some(x=>!x.validity.valid)||!t||s>r||r>t){out.innerHTML='<p>Use a positive term and whole months. The opening count cannot exceed the review count or the full term.</p>';return}
   const cat=$('#category').value,g=yes('listed');
   let answer;
   if(yes('object')||yes('otherOffence'))answer='Blocked by Article 13 or 18';
   else if(g&&!yes('papers'))answer='Article 11 requires evidence';
   else if(cat==='lesser'&&g)answer='Article 1 group test met';
   else if(cat==='lesser'&&3*s>=t)answer='Article 2 threshold met';
   else if(cat==='serious'&&g&&3*s>=t)answer='Article 3 threshold met';
   else if(cat==='serious'&&yes('first')&&2*s>=t)answer='Article 4 threshold met';
   else if(yes('period')&&t-r<12)answer='Article 5 threshold met';
   else answer='No match in Articles 1–5';
   out.innerHTML='<div class="box"><div class="label">Selected tests</div><h2>'+answer+'</h2><p>At entry into force · '+num(s)+' of '+num(t)+' months served<br>At review · '+num(t-r)+' months remaining</p></div>';
 };
 main.oninput();
}
const mcOps={amount:'Amount only',ge:'At least',le:'At most',gt:'More than',lt:'Less than'};
const mcValue=(n,d=1)=>{
 let a=BigInt(n),b=BigInt(d),res=(a/b).toLocaleString('en-US');
 if(a%b)res+='.';
 for(let j=0;a%b&&j<8;j++){a=a%b*10n;res+=String(a/b)}
 return res;
};
const mcCost=(n,d=1)=>'₸'+mcValue(n,d);
const mcTitle=r=>mcOps[r.op]+' · '+mcValue(r.num,r.den)+' MCI';
const mcPair=(a,k)=>['ru','kk'].map(l=>{
 const r=E.mciSources.find(x=>x.act===a&&x.language===l&&x.key===String(k));
 return file(r.file+'#L'+r.line,l==='ru'?'Russian source':'Kazakh source');
}).join(' · ');
const mcPick=(y,m,s)=>E.mciRates.filter(r=>+r.year===y&&+r.month<=m&&m<=12&&(!+r.socialOnly||s)).pop();
const mcInput=(id,label,value,max=4)=>'<label>'+h(label)+'<input type="text" inputmode="numeric" autocomplete="off" maxlength="'+max+'" id="'+id+'" value="'+h(value)+'"></label>';
const mcListen=fn=>{main.querySelectorAll('select,input').forEach(x=>x.addEventListener('input',fn));fn()};
function mciIndex(){
 const intro=head('Monthly calculation index','Amounts and thresholds',
    'Search 3,128 expressions from 90 acts. An amount alone sets no comparison. Each calculation uses an index you choose.')+
    '<p>'+local('plates','Vehicle fees')+' · '+local('zones','Residence examples')+' · '+local('indices/2022','Two rates in 2022')+'</p>';
 list(intro,entries(E.mci,r=>[[title(r.act),r.act,r.article,r.path,mcTitle(r),r.phrase].join(' '),r.op]),
    ({item:r})=>row('mci/'+r.id,place(r.article,r.path),mcTitle(r),title(r.act),'Try it'),
    'Act, article, amount or source text',mcOps);
}
function indices(year){
 const years=Object.fromEntries(E.mciRates.map(x=>[x.year,x.year]));
 main.innerHTML=local('mcis','← All index amounts')+head('Monthly calculation index · 2005–2026','One month, two index values',
   'A budget can set a different monthly calculation index (MCI) for allowances and other social payments. Compare the two schedules for each month.')+
   '<div class="line mcLine">'+field('idxY','Budget year',years,has(years,year)?year:2022)+
   field('idxM','Month',Object.fromEntries('Jan Feb Mar Apr May Jun Jul Aug Sep Oct Nov Dec'.split(' ').map((x,j)=>[j+1,x])),4)+'</div>'+
   '<output id="idxOut" aria-live="polite"></output><h2>Three midyear changes</h2>'+
   table(['Effective month','General payments','Social payments'],E.mciRates.filter(r=>+r.month>1).map(r=>[
     local('indices/'+r.year,(+r.month===7?'July ':'April ')+r.year),mcCost(mcPick(+r.year,+r.month,0).tenge),mcCost(r.tenge)]))+
   '<p>The 2009 and 2020 changes affect both columns. Only the April 2022 revision changes one. See the '+
   link('https://www.gov.kz/org/kgd/press/news/details/372579?lang=ru','State Revenue Committee explanation')+'. A rule that refers to January 1 may still use the January value for the rest of that year.</p>';
 if(year==='2009')$('#idxM').value='7';
 mcListen(()=>{
   const y=+$('#idxY').value,m=+$('#idxM').value,g=mcPick(y,m,0),b=mcPick(y,m,1);
   const refs=r=>mcPair(r.act,r.year+'-'+r.month.padStart(2,'0'));
   $('#idxOut').innerHTML='<div class="pair">'+ageBox('General payments',mcCost(g.tenge),'Per MCI for penalties, taxes and other payments.')+
     ageBox('Social payments',mcCost(b.tenge),'Per MCI for allowances and other social payments.')+'</div>'+
     '<p>General schedule · '+refs(g)+'</p>'+(g===b?'':'<p>Social revision · '+refs(b)+'</p>');
 });
}
function mci(id,year){
 const r=at(E.mci,id);if(!r)return mciIndex();
 const years=Object.fromEntries(E.mciRates.map(x=>[x.year,x.year]));
 const months=Object.fromEntries('Jan Feb Mar Apr May Jun Jul Aug Sep Oct Nov Dec'.split(' ').map((x,j)=>[j+1,x]));
 main.innerHTML=local('mcis','← All index amounts')+head(place(r.article,r.path)+' · '+r.act,mcTitle(r),title(r.act))+
   '<div class="line mcLine">'+field('mcY','Index year',years,has(years,year)?year:2026)+field('mcM','Month',months,4)+
   field('mcS','Purpose',{0:'General payments',1:'Social payments'},0)+'</div>'+
   (r.op==='amount'?'':'<div class="line">'+mcInput('mcN','Test amount in whole tenge',String(BigInt(r.num)*BigInt(mcPick(has(years,year)?+year:2026,4,0).tenge)/BigInt(r.den)),20)+'</div>')+
   '<output id="mcOut" aria-live="polite"></output>'+
   '<p>This is a numerical scenario. The purpose menu compares rates without classifying this provision. Use the month required by the rule. Choose January for a January 1 reference. The year changes the arithmetic only. Check which edition of the act applied, all conditions and any rounding separately.</p>'+
   '<details><summary>Original expression and evidence</summary><blockquote lang="ru">'+h(r.phrase)+'</blockquote>'+
   file(r.file+'#L'+r.line,'Archive line '+r.line)+' · '+official(r.act)+' · '+local('act/'+r.act,'Coverage')+
   '<p>Lean module MciData.'+h(r.module)+', entry '+h(r.offset)+'.</p></details>';
 mcListen(()=>{
   const y=+$('#mcY').value,m=+$('#mcM').value,s=+$('#mcS').value;
   const general=mcPick(y,m,0),benefits=mcPick(y,m,1),base=s?benefits:general;
   const n=BigInt(base.tenge)*BigInt(r.num),d=BigInt(r.den),str=$('#mcN')?.value;
   let label='No direction in the expression';
   if(str!==undefined){
    if(!/^\d{1,20}$/.test(str))label='Enter a whole number.';
    else{
     const value=BigInt(str)*d;
     label=({ge:value>=n,le:value<=n,lt:value<n,gt:value>n})[r.op]?'Threshold met':'Threshold missed';
    }
   }
   $('#mcOut').innerHTML='<div class="pair">'+ageBox('Index · '+months[m]+' '+y,mcCost(base.tenge),s?'Social payments':'General payments')+
    ageBox('Exact value',mcCost(n,d),label)+'</div>'+
    (general!==benefits?'<p class="callout">From April 2022, allowances and other social payments use '+mcCost(benefits.tenge)+'. General payments stay at '+mcCost(general.tenge)+'.</p>':'')+
    '<p>Budget schedule · '+mcPair(base.act,y+'-'+base.month.padStart(2,'0'))+'</p>';
 });
}
function plates(){
 const a='K2500000214',base=+mcPick(2026,1,0).tenge;
 main.innerHTML=local('home','← Findings')+head('Tax Code · Article 667(3)(7)','What makes 777 so expensive?',
   'Try a three-digit car number. The 2026 schedule lists 118 special numbers. Identical letters add 57 monthly calculation indices (MCI) to every listed number.')+
   '<div class="line mcLine">'+mcInput('mcDigits','Three digits','777',4)+
   field('mcLetters','Letters',{0:'Mixed',1:'All identical'},1)+
   field('mcMode','Issue type',{choose:'Requested combination',ordinary:'Standard issue',one:'One duplicate',two:'Two duplicates'},'choose')+'</div>'+
   '<output id="plateOut" aria-live="polite"></output>'+
   '<h2>Compare four numbers</h2>'+table(['Number','Mixed letters','Identical letters'],[['077',3],['707',3],['777',7],['787',9]].map(([c,i])=>
     [c,...[i,i+1].map(j=>mcCost(+E.carFees[j].tenths*base,10))]))+
   '<p>Both exclusion lists contain exactly the same 118 numbers. The other 881 combinations from 001 to 999 use the separate identical-letter, requested or ordinary rate. This exercise leaves availability, exemptions and eligibility open.</p>'+
   '<p>'+official(a,'Tax Code')+' · '+link('https://www.gov.kz/services/5126?lang=ru','Government service')+' · '+local('mcis','More index amounts')+'</p>';
 mcListen(()=>{
    const digits=$('#mcDigits').value,same=+$('#mcLetters').value,mode=$('#mcMode').value;
    const duplicate=['one','two'].includes(mode),out=$('#plateOut');
    $('#mcDigits').disabled=$('#mcLetters').disabled=duplicate;
    if(!duplicate&&(!/^\d{3}$/.test(digits)||digits==='000')){out.textContent='Use three digits from 001 through 999.';return}
    const i=[3,5,7,9].find(x=>E.carFees[x].codes.split(' ').includes(digits));
    const k=duplicate?(mode==='one'?2:1):i?i+same:same?11:mode==='choose'?12:0;
    const v=+E.carFees[k].tenths;
    out.innerHTML='<div class="pair">'+ageBox(duplicate?'Duplicate':digits+' · '+(i?'Listed':'Unlisted'),mcValue(v,10)+' MCI',
      duplicate?'Set by copy count.':i?'The listed rate takes priority.':same?'Separate identical-letter rate.':k?'Requested combination.':'Standard issue.')+
      ageBox('2026 fee',mcCost(v*base,10),'One MCI = '+mcCost(base))+'</div><p>'+mcPair(a,k)+'</p>';
 });
}
function zones(){
 const a='Z920003600_',z=E.zoneRates,areas={1:'Extraordinary risk',2:'Maximum risk',3:'Increased risk',4:'Minimum risk',5:'Preferential status'};
 main.innerHTML=local('home','← Findings')+head('Semipalatinsk · Articles 12 and 13','Which year sets the amount?',
  'Compare whole years of residence in one zone. The one-time compensation uses the monthly calculation index (MCI) on the date of issue.')+
  '<div class="line mcLine">'+field('mcArea','Historical zone',areas,1)+mcInput('mcStart','First year','1965')+mcInput('mcEnd','Last year','1966')+
  mcInput('mcBase','Issue-day MCI in tenge','4325',8)+'</div><output id="zoneOut" aria-live="polite"></output>'+
  '<p>This scenario counts both endpoints and ignores years outside 1949–1990. It assumes qualifying full years in a single zone. It leaves recognition, partial years, payment priority and rounding open.</p>'+
  '<h2>Current residence has separate rules</h2><p>Additional pay and annual paid leave depend on where the person lives now. The pension supplement here also requires retirement before January 1, 1998.</p>'+
  table(['Present zone','Extra pay · MCI','Leave · days','Pension · MCI'],Object.entries(areas).map(([k,label])=>
   [h(label),mcValue(z[13+(+k)].first,100),z[20+(+k)].first,+k<=2?mcValue(z[9+(+k)].first,100):'—']))+
   '<p>'+official(a)+' · '+mcPair(a,9)+' · '+local('mcis','More index amounts')+'</p>';
 mcListen(()=>{
    const area=+$('#mcArea').value,inputs=['#mcStart','#mcEnd','#mcBase'].map(x=>$(x).value);
    const [first,last,b]=inputs.map(Number),out=$('#zoneOut');
    if(inputs.some(x=>!/^\d+$/.test(x))||first<1||last<first||b<1){out.textContent='Enter ordered positive years and a positive index.';return}
    const part=(lo,hi)=>Math.max(0,Math.min(last,hi)-Math.max(first,lo)+1);
    const e=part(1949,1965),l=part(1966,1990),rate=z[area],v=e*rate.first+l*rate.second;
    out.innerHTML='<div class="pair">'+ageBox('Whole years',num(e+l),'1949–65 · '+e+' × '+mcValue(rate.first,100)+' MCI. 1966–90 · '+l+' × '+mcValue(rate.second,100)+' MCI.')+
      ageBox('Illustrative total',mcCost(v*b,100),mcValue(v,100)+' MCI at '+mcCost(b))+'</div><p>'+mcPair(a,area)+' · '+file(E.mciSources.find(r=>r.act===a&&r.key==='7'&&r.language==='ru').file+'#L163','Issue date rule')+'</p>';
 });
}

const startActs=new Map(E.startInventory.map(r=>[r.act,r]));
const startPaths=new Map(E.starts.map(r=>[[r.act,r.article,r.index].join(':'),r.id]).reverse());
const stSource=r=>r.id==='458'?'Art. 26':place(r.article,r.path);
const startTitle=r=>r.target?place(r.target,r.targetPath):'General start';
const stMode=r=>({fixed:'Fixed date · '+r.argument,afterDays:r.argument+' full days after publication',publication:'On publication',afterMonths:r.argument+' months after publication'})[r.kind];
function startLink(a){
 const x=startActs.get(a);
 if(!x)return '';
 if(x.general==='')return '<p class="note">'+(x.form==='fromDateReview'?'Counting from the publication day needs a separate review.':'No general start linked for this act.')+'</p>';
 return '<p>'+local('start/'+x.general,'Check the general start')+' · '+h(x.special)+' special targets modeled</p>';
}
function starts(){
 const intro=head('220 general clauses · 239 specific targets','When does a provision start?',
 'Ask about one date rule. The archive supplies a general start for 220 of 313 acts. Of those, 80 have qualifications. Some provisions start months or years apart.')+
 '<p>'+local('start/281','Three dates for the Constitutional Court')+' · '+local('start/39','Tax Code dates')+' · '+local('start/111','Two newspapers, one day apart')+' · '+local('petition','Article 66(3)')+'</p>'+
 '<details><summary>What is still open?</summary><p>Six acts use a different convention for counting from a date. Another 87 lack a matched general clause. The 72 passages left for review include conditions and references to unnumbered text. A missing exception can change a result.</p></details>';
 list(intro,entries(E.starts,r=>[[r.act,title(r.act),r.article,r.path,r.target,r.targetPath,stMode(r)].join(' '),r.target?'specific':'general',r.kind,r.qualified==='1'?'qualified':'']),
 ({item:r})=>row('start/'+r.id,startTitle(r),title(r.act),stMode(r)+' · Source '+stSource(r),r.target?'Specific':'General'),
 'Act, source article, target or date',{specific:'Special targets',general:'General starts',qualified:'With qualifications',fixed:'Fixed date',publication:'On publication',afterDays:'After full days',afterMonths:'After months'});
}
const stInput=(id,label,d='')=>'<label>'+h(label)+'<input type="date" id="'+id+'" min="0001-01-01" max="9999-12-31" value="'+h(d)+'"></label>';
function stNext(s,n){
 if(!s||!/^\d{4}-\d\d-\d\d$/.test(s)||s.slice(0,4)==='0000')return '';
 const d=new Date(s+'T00:00:00Z');
 if(!Number.isFinite(+d)||d.toISOString().slice(0,10)!==s)return '';
 d.setUTCDate(d.getUTCDate()+n);
 return d.getUTCFullYear()<=9999?d.toISOString().slice(0,10):'';
}
function stResult(r,day,pub,end,reviewed){
 if(!reviewed)return 'Review the edition, conditions and exceptions first.';
 if(!stNext(day,0))return 'Choose a valid test date.';
 let start=r.argument;
 if(r.kind!=='fixed'){
   if(!stNext(pub,0))return 'Supply a publication date for the hypothetical calculation.';
   if(r.kind==='afterMonths'){
     if(!stNext(end,0)||end<=pub)return 'Supply a confirmed last day of the '+r.argument+'-month period after publication.';
     start=stNext(end,1);
   }else start=stNext(pub,r.kind==='publication'?0:+r.argument+1);
 }
 if(!start)return 'Date outside the supported calendar.';
 const stop=E.courtEnds[r.id];
 if(stop&&day>=stop)return 'Excluded from '+stop+' · Historical start '+start+' · '+startTitle(r);
 return (day<start?'Before the start':stop?'Within the modeled dates':'Start reached')+' · '+start+' · '+startTitle(r);
}
function startCase(id){
 const r=at(E.starts,id);if(!r)return starts();
 const a=r.act,g=startActs.get(a),opts=E.starts.filter(x=>x.act===a),news=R.publication.find(x=>x[0]===a),
 court=a==='Z2200000153',tax=a==='K2500000214',energy=a==='Z090000165_',month=r.kind==='afterMonths';
 const day=energy?'2009-07-26':court?'2023-01-01':tax?'2026-07-01':r.kind==='fixed'?r.argument:'';
 const printed=news?[news[3],news[4],news[5]]:[];
 main.innerHTML=local('starts','← Start rules')+head(stSource(r)+' · '+a,title(a),stMode(r))+
 (r.id==='458'?'<p>Article 26 begins inside the paragraph indexed as Article 25(2). '+local('historicCase/109','Inspect the separate text ranges')+'. The trigger is publication. Supply its date separately.</p>':'')+
 (court?'<p>Article 67 gives a general start and two special dates. Chapter 10 ends at Article 65. Section 3 starts with Article 66. Compare items 6 and 7 under 44(4), then '+local('petition','check the new paragraph in Article 66')+'.</p>':'')+
 (E.courtEnds[id]?'<p class="callout" id="stHistorical"><b>Historical provision.</b> Act 305 removed this item on 1 July 2026. '+sourceAt('Z2600000305','rus',r.target==='44'?'z617':r.targetPath==='3'?'z647':'z644','Amendment')+' · '+sourceAt('Z2600000305','kaz',r.target==='44'?'z621':r.targetPath==='3'?'z651':'z648','Kazakh text')+'</p>':'')+
 (tax?'<p>The general start is 1 January 2026. Article 189 has a July date. Article 92 and the eight articles in Chapter 90 follow in 2027.</p>':'')+
 (energy?'<p>The two newspapers carry different publication dates. Try both below for 26 July 2009. The arithmetic cannot select the controlling publication.</p>':'')+
 '<div class="line">'+field('stAddress','Which rule?',Object.fromEntries(opts.map(x=>[x.id,startTitle(x)])),r.id)+stInput('stDay','Test date',day)+'</div>'+
 (r.kind==='fixed'?'':'<div class="line">'+stInput('stPub','Assumed publication',court?'2022-11-07':'')+
 (month?stInput('stEnd','Last day of the '+r.argument+'-month period'):'')+'</div>'+
 '<div class="line">'+printed.map((s,i)=>s?'<button type="button" data-print="'+h(s)+'">'+['Kazakhstanskaya Pravda','Egemen Qazaqstan','Electronic register'][i]+' · '+h(s)+'</button>':'').join('')+'</div>')+
 '<div class="line">'+field('stReview','Edition, scope and exceptions',{n:'Unconfirmed',y:'Assume reviewed for this example'},'n')+'</div>'+
 '<p id="stAnswer" class="callout" aria-live="polite"></p>'+
 '<p class="note">This tests one start and any displayed end date. Check other amendments and suspensions separately. Changing the selected rule resets your assumptions.</p>'+
 (g.qualified==='1'?'<p>Qualifications appear in this clause. There are '+h(g.special)+' modeled special targets and '+h(g.unresolved)+' passages flagged for further review. Other conditions may also apply.</p>':'')+
 '<p>'+file(r.file+'#L'+r.line+(r.form==='split'?'-L'+(+r.line+2):''),'Archived clause')+' · '+official(a)+' · '+official(a,'Kazakh text','kaz')+' · '+official(a,'Publication record','rus','/info')+' · '+local('act/'+a,'Coverage')+'</p>'+
 '<p><code>KzLaw.StartData.r'+h(r.id)+'</code></p>'+
 (opts.length>1?'<details><summary>All linked starts in this act</summary>'+table(['Target','Trigger','From'],opts.map(x=>[local('start/'+x.id,startTitle(x)),h(stMode(x))+(E.courtEnds[x.id]?'<br>Excluded from '+h(E.courtEnds[x.id]):''),h(place(x.article,x.path))]))+'</details>':'');
 function update(){
  $('#stAnswer').textContent=stResult(r,$('#stDay').value,$('#stPub')?.value,$('#stEnd')?.value,$('#stReview').value==='y');
 }
 $('#stAddress').onchange=()=>{location.hash='start/'+$('#stAddress').value};
 for(const btn of main.querySelectorAll('[data-print]'))btn.onclick=()=>{
  $('#stPub').value=btn.dataset.print;if(month)$('#stEnd').value='';update();
 };
 if(month)$('#stPub').oninput=()=>{$('#stEnd').value=''};
 main.oninput=update;update();
}
function petition(){
 const a='Z2200000153',b='Z2600000305';
 const yes={u:'Unknown',y:'Yes',n:'No'};
 main.innerHTML=local('start/281','← Constitutional Court dates')+head('Constitutional Court · Article 66(3)','Why did one archive lack a paragraph?',
 'The Russian capture is dated 13 November 2025. The Kazakh capture is dated 18 August 2026. Act 305 added paragraph 3 between the two dates. Both compared Adilet texts contain the addition.')+
 '<p>For petitions pending on 1 July 2026, the added paragraph describes consideration after the applicants bring them into conformity with the Constitution. Test only the order of these events.</p>'+
 '<div class="line">'+stInput('ccDate','Consideration date','2026-07-01')+field('ccPending','Pending on 1 July 2026',yes,'u')+field('ccAligned','Applicant completed alignment before consideration',yes,'u')+'</div>'+
 '<p class="callout" id="ccResult" aria-live="polite"></p>'+
 '<p class="note">The result leaves the actual merits, validity of the submission and procedural outcome open.</p>'+
 '<p>'+sourceAt(a,'rus','z574','Russian text')+' · '+sourceAt(a,'kaz','z557','Kazakh text')+' · '+sourceAt(b,'rus','z696','Amendment')+' · '+sourceAt(b,'kaz','z700','Kazakh amendment')+'</p>';
 function update(){
   const day=$('#ccDate').value,p=$('#ccPending').value,x=$('#ccAligned').value;
   $('#ccResult').textContent=!stNext(day,0)?'Choose a valid date.':day<'2026-07-01'?'Before the addition':p==='n'?'Outside this transition':p==='u'||x==='u'?'Evidence incomplete':x==='n'?'Alignment still required':'Sequence satisfied';
 }
 main.oninput=update;update();
}

const edGroups=new Map(E.editions.map(r=>[r.id,r]));
const edBySite=new Map(E.series.map(r=>[[r.act,r.article,r.index].join(':'),r]));
const edChange={
 '2383':'The candidate list and names of representative bodies differ.',
 '2483':'The compared edition ends Article 4-1 at paragraph 2. It refers to Article 9-4 of the Financial Market Act. Paragraph 4 below belongs to the archive.',
 '2605':'Item 7 in the archive requires a copy of a payment document in specified cases. The compared text marks that item as excluded.',
 '2606':'Item 4 now points to three document items in paragraph 8. The archive points to four.',
 '2805':'The compared wording adds an exception referring to Article 19-2.',
 '4441':'The wording for rating agencies and digital systems differs.'
};
const edMarket='Z030000474_',edFund='Z030000423_',edAct='Z2600000352';
const edLink=(act,l,z,s)=>z?sourceAt(act,l,z,s):official(act,s,l);
const edLinks=r=>edLink(r.act,'rus',r.rusAnchor,'Russian')+' · '+edLink(r.act,'kaz',r.kazAnchor,'Kazakh');
function editionNote(p){
 const r=edGroups.get(p.id),desc=edChange[p.id];
 if(!desc&&!r)return '';
 const refs=r?edLinks(r):sourceAt(edMarket,'rus','z3034','Russian')+' · '+sourceAt(edMarket,'kaz','z2667','Kazakh');
 const message=desc||(r.status==='notes'?'Exclusion notices appear as editorial notes in both versions.':'The normalized Russian paragraphs match. The Kazakh item numbers agree.');
 return '<p class="callout" id="editionNote"><b>'+(desc?'Archive only. ':'Source comparison. ')+'</b>'+h(message)+' '+refs+' · '+local('editions','Explore changes')+'</p>';
}
function editions(){
 const series=E.series,holding=series.find(r=>r.act===edMarket&&r.article==='9-5'&&r.path==='13');
 const cases=[['9(2)','8/3 8/4 8/5 8/6 8/7','z3040','z2668'],
  ['10(4)','8/1 8/3 8/4 8/7','z3053','z2669'],['13',holding.targets,'z3073','z2672']];
 const changed=E.editions.filter(r=>['changed','replaced'].includes(r.status));
 const tri={u:'Unknown',y:'Yes',n:'No'};
 main.innerHTML=local('home','← Findings')+head('Financial Market Act · Article 9-5','Which item 7 disappeared?',
 'Three clauses pointed to a copy of the fee payment document in item 8/7. Under the amendment they all drop that reference. Item 10/7, about authority to file, stays in paragraph 13.')+
 '<div class="line">'+dateField('edWhen','Compare on this date','2026-10-21')+
 field('edGateway','Paid through the government gateway',tri,'n')+field('edManager','Portfolio manager case under paragraph 8',tri,'n')+'</div>'+
 '<div id="edResult" aria-live="polite"></div>'+
 '<p>Act 352 was first published on 21 August 2026 according to the '+link('https://old.adilet.zan.kz/rus/docs/Z2600000352/info','publication record')+
 '. Sixty full calendar days end on 20 October. The immediate exception covers lines 15 to 17 of the amendment to Article 9-5. The document edits fall in lines 10 to 14.</p>'+
 '<p>'+sourceAt(edAct,'rus','z177','Russian amendment')+' · '+sourceAt(edAct,'kaz','z180','Kazakh amendment')+' · '+
 sourceAt(edAct,'rus','z757','Commencement')+' · '+local('bound/2605','Archived paragraph 8')+' · '+local('bound/2606','Archived paragraph 10')+'</p>'+
 '<p class="note">This comparison isolates one amendment. The questions about exceptions concern the document copy in paragraph 8 alone. The calculation leaves fee liability, other documents, later edits and transitional cases open.</p>'+
 '<h2>One person must reach half</h2><p>Article 4-1(1) of the Insurance Payments Guarantee Fund Act requires evidence for at least one executive body member. Try a complete two-member example. Each count refers to courses attended in the same minimum programme.</p>'+
 '<div class="line"><label>Total courses<input id="edTotal" type="number" min="1" value="11"></label>'+
 [1,2].map(i=>'<label>Member '+i+' · courses<input id="edCount'+i+'" type="number" min="0" value="'+(4+i)+'"></label>'+field('edDoc'+i,'Member '+i+' · documented',{y:'Yes',n:'No'},i===1?'y':'n')).join('')+'</div>'+
 '<p class="callout" id="edTraining" aria-live="polite"></p>'+
 '<p>'+file('ru/zakony/2003/Z030000423_.md#L234','Archived training rule')+' · '+sourceAt(edFund,'kaz','z450','Kazakh version')+' · '+local('bound/2483','Replaced paragraph 4')+'</p>'+
 '<h2>Five lists need an edition check</h2><p>Of 28 repaired lists, 21 matched the normalized Russian text. Two more had seven exclusion notices outside the paragraph tags. Four had different wording and one paragraph was replaced. These comparisons use saved Adilet pages. Matching labels alone cannot establish equivalence.</p>'+
 table(['Archived position','Difference','Compared text'],changed.map(r=>[local('bound/'+r.id,place(r.article,r.parent))+'<br>'+h(title(r.act)),h(edChange[r.id]),edLinks(r)]))+
 '<h2>What the parser missed</h2><p>In 16 citations across nine acts, several groups share the ending “of this article”. The original pass kept 30 targets. Reading each group recovered another 41. Lean checks the positions of all 71 in the archive.</p>'+
 table(['Source','All targets in the archive','Recovered'],series.map(r=>[file(r.file+'#L'+r.line,place(r.article,r.path))+'<br>'+h(title(r.act)),h(r.targets),h(r.additional)]))+
 '<p class="note">The slash separates a paragraph from its numbered item. Existence in the archive leaves legal effect and interpretation open.</p>';
 $('#edWhen').min='2026-09-09';
 function refresh(){
   const day=$('#edWhen').value,amended=day>='2026-10-21';
   const facts=[$('#edGateway').value,$('#edManager').value];
   const copy=amended?'Item removed':facts.includes('y')?'Copy excused':facts.includes('u')?'Exception unresolved':'Copy required';
   $('#edResult').innerHTML=day<'2026-09-09'||day>'2026-12-31'||!C.days.includes(day)?
    '<p class="callout">Choose a date from 9 September through 31 December 2026.</p>':
    '<div class="pair">'+ageBox('Document copy · 8/7',copy,amended?'After the change in Act 352':'Before the change in Act 352')+
    ageBox('References to 8/7',amended?'0 of 3':'3 of 3','The separate item 10/7 remains.')+'</div>'+
    table(['Clause','Referenced items on this date','Compared text'],cases.map(([p,refs,ru,kk])=>[h(p),
      h(refs.split(' ').filter(x=>!amended||x!=='8/7').join(' · ')),sourceAt(edMarket,'rus',ru,'Russian')+' · '+sourceAt(edMarket,'kaz',kk,'Kazakh')]));
   const [total,a,b]=['edTotal','edCount1','edCount2'].map(id=>{
     const s=$('#'+id).value;return /^\d+$/.test(s)&&Number.isSafeInteger(+s)?+s:NaN;
   });
   const minimum=Math.ceil(total/2);
   $('#edTraining').textContent=![total,a,b].every(Number.isSafeInteger)||!total||Math.max(a,b)>total?
    'Enter a positive total and whole course counts within it.':
    ([a,b].some((v,i)=>v>=minimum&&$('#edDoc'+(i+1)).value==='y')?'Threshold met':'Threshold missed')+
     ' · One member needs documentation for at least '+num(minimum)+' courses. Counts stay separate.';
 }
 main.oninput=refresh;refresh();
}

const parModes={every:'All applicable items',someOf:'At least one',one:'Exactly one',noneOf:'Prohibited acts',witness:'Listed basis',exceptionAt:'Exception or negative rule'};
const parHead=g=>({lists:R.ruleGroups,relations:R.relations,scope_lists:E.scopeLists,filings:E.filings})[g.source][g.group];
const parMap=new Map();
E.parents.forEach(p=>{
 parMap.set([p.act,p.article,p.index].join(':'),p.id);
 for(const [,i,,live] of p.slots)if(live)parMap.set([p.act,p.article,i].join(':'),p.id);
});
function parentList(){
 const top=head('274 acts · 4,650 numbered paragraphs','How do the items fit together?',
  'Choose a numbered list, then test its conditions. Excluded items have no input. An internal heading can introduce exceptions and the numbered list can resume afterwards.')+
  '<p>'+local('bound/1360','Bank duties · 25 items')+' · '+local('bound/1154','Social Code · one exclusion')+' · '+local('reporting','Compare the bank reporting criteria')+'</p>';
 list(top,entries(E.parents,p=>[[p.act,title(p.act),p.article,p.parent,p.kind,parHead(p).lead].join(' '),
    p.mode,+p.live>+p.prior?'repaired':'',+p.excluded?'removed':'']),
  ({item:p})=>row('bound/'+p.id,place(p.article,p.parent),title(p.act),parModes[p.mode]+' · '+p.live+' active · '+p.excluded+' excluded',
     +p.live>+p.prior?'Restored '+(p.live-p.prior):'Test'), 'Act, article, rule or original lead',{repaired:'28 interrupted lists',removed:'Contains exclusions',...parModes});
}
const parAnswers={O:'No applicable items',D:'Disputed evidence',Y:'List test met',N:'List test failed',F:'Listed basis found',M:'No listed match',X:'Negative or exception item matched',B:'Prohibited act reported','?':'Evidence incomplete'};
function parVerdict(mode,xs){
 const present=xs.filter(x=>x==='p').length,u=xs.includes('u');
 if(xs.includes('d'))return 'D';
 if(xs.every(x=>x==='e'))return 'O';
 if(mode==='every')return xs.includes('a')?'N':u?'?':'Y';
 if(mode==='one'&&present>1)return 'N';
 if(mode==='one'&&u)return '?';
 if(present)return ({witness:'F',exceptionAt:'X',noneOf:'B'})[mode]||'Y';
 if(u)return '?';
 return ({witness:'M',exceptionAt:'M',noneOf:'Y'})[mode]||'N';
}
function bound(id){
 const p=at(E.parents,id);if(!p)return parentList();
 const archiveOnly=has(edChange,p.id);
 const g=parHead(p),isBank=id==='1360',base=['lists','relations'].includes(p.source);
 const old=new Map(g.items.map(x=>[+x[base?4:1],x[3]]));
 const active=p.slots.filter(x=>x[3]);
 const labels=p.mode==='every'?['Satisfied','Missing']:p.mode==='noneOf'?['Act occurred','Did not occur']:p.mode==='one'?['Selected','Not selected']:['Matches','Does not match'];
 const options={u:'Unknown',p:labels[0],a:labels[1],e:'Does not apply',d:'Disputed'};
 main.innerHTML=local('parents','← All numbered lists')+head(place(p.article,p.parent)+' · '+title(p.act),parModes[p.mode],
  p.live+' active items and '+p.excluded+' excluded. '+(p.mode==='witness'?'A match identifies a listed basis. Other grounds may exist.':'Test the selected list in isolation.'))+
  editionNote(p)+
  (+p.live>+p.prior?'<p class="callout">The earlier parser stopped after '+p.prior+' of '+p.live+' active items. The restored list keeps the intervening text with its source positions.</p>':'')+
  (isBank?'<p>Notice exceptions under item 1 leave the reporting test in item 24 open. '+local('reporting','Compare two editions →')+'</p>':'')+
  '<details><summary>Read the introductory clause</summary><blockquote lang="ru">'+h(g.lead)+'</blockquote></details>'+
  '<div class="line">'+field('parScope',archiveOnly?'Test the archived wording only':'Edition, purpose, conditions and context',archiveOnly?{no:'Unconfirmed',archive:'Use the archive and assume context'}:{no:'Unconfirmed',yes:'Assume confirmed'},'no')+
  '<label>Set all active items<select id="parAll"><option value="">Choose a preset</option>'+Object.entries(options).map(([k,v])=>'<option value="'+k+'">'+v+'</option>').join('')+'</select></label></div>'+
  '<output id="parOut" class="callout" aria-live="polite"></output>'+
  '<p class="note">Each input covers a whole subpoint. Check the linked source for any additional conditions. This test alone cannot establish a right or a legal violation.</p>'+
  p.slots.map(([q,i,line,live,t])=>{
   const text=t||old.get(i)||'';
   const tag=isBank&&q==='2/24'?' · Reporting criterion':isBank&&q==='2/1'?' · Account notice':'';
   return '<div class="line"><div><b>'+h(q+tag)+'</b><details><summary>Source wording</summary><p lang="ru">'+h(text).replaceAll('\n','<br>')+'</p>'+file(p.file+'#L'+line,'Line '+line)+'</details></div>'+
       (live?field('parItem'+i,'Evidence for '+q,options,'u'):'<p class="note">Excluded in this snapshot</p>')+'</div>';
  }).join('')+
  '<p>'+file(p.file+'#L'+p.line+'-L'+p.endLine,'Full source range')+' · '+official(p.act)+' · '+official(p.act,'Kazakh version','kaz')+
  ' · <code>ParentData.'+h(p.module)+' · '+h(p.offset)+'</code></p>';
 const update=()=>{
   const xs=active.map(x=>$('#parItem'+x[1]).value);
   $('#parOut').textContent=$('#parScope').value!==(archiveOnly?'archive':'yes')?(archiveOnly?'Archived rule. Confirm the historical scenario to run this test.':'Confirm scope before running the test.'):
     (archiveOnly?'Archive only · ':'')+parAnswers[parVerdict(p.mode,xs)]+' · '+xs.filter(v=>v==='u').length+' unknown · '+xs.filter(v=>v==='e').length+' outside scope';
 };
 $('#parAll').onchange=()=>{
   if(!$('#parAll').value)return;
   for(const x of active)$('#parItem'+x[1]).value=$('#parAll').value;
   $('#parAll').value='';update();
 };
 main.querySelectorAll('select').forEach(s=>s.addEventListener('change',update));update();
}
function reporting(){
 const order='V2500037396',change='V2600040244';
 main.innerHTML=local('home','← Findings')+head('Tax Code · Article 55(2)(24)','One reporting rule, two thresholds',
    'For one hypothetical recipient, compare three consecutive calendar months in 2026. Use the number of distinct senders each month and the total received across qualifying personal accounts.')+
  '<div class="line mcLine">'+mcInput('pa1','Month 1 · senders','100')+mcInput('pa2','Month 2 · senders','100')+
  mcInput('pa3','Month 3 · senders','100')+mcInput('paT','Three-month total in ₸','1200000',18)+'</div>'+
  '<output id="parBank" aria-live="polite"></output>'+
  '<p>Both editions require 100 or more different senders in each month. Several transfers from one sender in a month still count once. The total must strictly exceed the threshold. Equality fails the amount test.</p>'+
  '<h2>Why two numbers?</h2><p>The original amount was 12 minimum monthly wages. The amendment uses 360 monthly calculation indices. Both use January 1 values for the relevant year. In 2026 the difference is ₸537,000.</p>'+
  table(['2026 edition','Formula','Strict threshold'],[['Original','12 × ₸85,000','₸1,020,000'],['Amended','360 × ₸4,325','₸1,557,000']])+
  '<h2>One start date, two clause numbers</h2><p>The Russian text of Order 718 labels the commencement provision 4. The Kazakh version labels it 3. Both specify ten full calendar days after first official publication. Counting from October 30 gives November 10, 2026.</p>'+
  '<p>'+sourceAt(change,'rus','z22','Russian clause 4')+' · '+sourceAt(change,'kaz','z23','Kazakh clause 3')+' · '+
  link('https://old.adilet.zan.kz/rus/docs/'+change+'/info','Publication record')+'</p>'+
  '<p>This comparison leaves the treatment of periods spanning the amendment open. Meeting the numerical criteria alone cannot establish business income, tax due or a violation. No personal data are needed.</p>'+
  '<p>'+link('https://old.adilet.zan.kz/rus/archive/docs/'+order+'/12.11.2025#z242','Original criterion')+' · '+sourceAt(order,'rus','z242','Amended criterion')+' · '+
  sourceAt(order,'kaz','z363','Kazakh criterion')+' · '+local('bound/1360','All 25 numbered bank duties')+'</p>';
 mcListen(()=>{
    const vals=['pa1','pa2','pa3','paT'].map(k=>$('#'+k).value),out=$('#parBank');
    if(!vals.every(x=>/^\d+$/.test(x))){out.textContent='Enter nonnegative whole numbers for all four inputs.';return}
    const amount=BigInt(vals[3]),low=vals.slice(0,3).findIndex(x=>+x<100);
    const box=(title,n)=>ageBox(title,low<0&&amount>n?'Criteria met':'Criteria missed',
       low>=0?'Month '+(low+1)+' has fewer than 100 senders.':amount===n?'Exactly at the threshold.':(amount>n?'Above ':'Below ')+mcCost(n)+'.');
    out.innerHTML='<div class="pair">'+box('Original · 12 wages',1020000n)+box('Amended · 360 MCI',1557000n)+'</div>';
 });
}

const parallel=E.parallel;
const pairedAt=new Map(parallel.terms.map(r=>[[r.act,r.article,r.index].join(':'),r.id]));
function pairedLink(a,n,i){
 const id=pairedAt.get([a,n,i].join(':'));
 return id===undefined?'':'<p>'+local('pairTest/'+id,'Test the two alternatives →')+'</p>';
}
function insurance(){
 const change='Z2500000205',aud='Z030000440_',car='Z030000444_';
 const ref=(r,label)=>r.anchor?sourceAt(r.act,r.lang,r.anchor,label):file(r.file+'#L'+r.line,label);
 const data=parallel.evidence,find=(a,lang,path,slot)=>data.find(r=>r.act===a&&r.lang===lang&&r.path===path&&+r.slot===slot);
 const compare=(a,lang)=>{
  const r=parallel.insurance.filter(x=>x.act===a&&x.lang===lang);
  const dest=find(a,lang,'3',0),own=find(change,lang,r[0].assigned,0),next=find(change,lang,r[0].other,0);
  const score=f=>r.filter(x=>x.source===x[f]).length;
  const points=score('expected'),other=score('adjacent');
  return [ref(dest,(a===aud?'Auditors':'Carriers')+' · '+(lang==='rus'?'Russian':'Kazakh')),
   ref(own,'Item '+r[0].assigned)+' · '+points+'/3',ref(next,'Item '+r[0].other)+' · '+other+'/3',
   '<span class="tag '+(points===3?'':'alert')+'">'+(points===3?'Assigned text':other===3?'Neighboring text':'Needs review')+'</span>'];
 };
 main.innerHTML=head('Insurance laws · Article 4(3)','Why are passengers in the auditors’ law?',
 'Act 205 added two paragraphs in adjacent amendments. Item 18 concerns auditors. Item 19 concerns carriers. The Russian text of the auditors’ law matches item 19 in all three lines.')+
 table(['Published text','Assigned item','Other item','Result'],[compare(aud,'rus'),compare(aud,'kaz'),compare(car,'rus'),compare(car,'kaz')])+
 '<p>The comparison checks the lead sentence and two numbered objectives in order. It normalizes whitespace and removes the amendment’s outer quotation marks. The two Russian passages match across 314 characters.</p>'+
 '<h2>Which loss does the objective describe?</h2><p>Change the example to compare the people and property named in each text. The example assumes all other facts in the description.</p>'+
 '<div class="line">'+field('lossExample','Example',{audit:'A client suffers property damage during an audit',life:'A passenger dies in transit',health:'A passenger is injured in transit',property:'A passenger’s property is damaged in transit',both:'Both an audit loss and a passenger loss',none:'Neither kind of loss'},'audit')+'</div>'+
 '<div id="aimResult" class="callout" aria-live="polite"></div>'+
 '<p>This tests the stated objectives. It cannot decide a claim, establish a payment obligation or choose which version governs. The cause of the wording difference is unknown.</p>'+
 '<details><summary>Check the archived lines against the amendment</summary>'+
 table(['Language','Line','Published','Item 18','Item 19'],['rus','kaz'].flatMap(lang=>['3','3/1','3/2'].map((p,k)=>{
  const pub=find(aud,lang,p,k),l=find(change,lang,'18',k),r=find(change,lang,'19',k);
  const show=x=>file(x.file+'#L'+x.line,x.content.slice(0,10));
  return [lang==='rus'?'Russian':'Kazakh',h(p),show(pub),show(l),show(r)];
 })))+'<p>These links show the first ten characters of the SHA-256 digest for navigation. The checker compares all 64 characters. Each link opens its original archive line.</p></details>'+
 '<p>'+local('sharedText','Explore 483 shared passages')+' · '+local('conjunction','Compare “and” with “and/or”')+'</p>';
 function update(){
  const v=$('#lossExample').value;
  const audit=['audit','both'].includes(v),passenger=['life','health','property','both'].includes(v);
  const text=(act,lang)=>{
   const data=parallel.insurance.filter(x=>x.act===act&&x.lang===lang);
   const same=f=>data.length===3&&data.every(x=>x.source===x[f]);
   if(same('expected')===same('adjacent'))return 'Unresolved';
   const readsAudit=(act===aud)===same('expected');
   return (readsAudit?audit:passenger)?'Included':'Outside this description';
  };
  $('#aimResult').innerHTML=table(['Article 4(3)','Russian','Kazakh'],[[ 'Auditors',text(aud,'rus'),text(aud,'kaz')],['Carriers',text(car,'rus'),text(car,'kaz')]]);
 }
 main.oninput=update;update();
}
function sharedText(){
 const intro=head('313 acts · Russian snapshots','Where do laws share a passage?',
 'Each result links two different acts. At least three consecutive parsed lines in a single article on each side match after spacing is normalized, with 150 or more characters in total. Shared wording often reflects a standard provision.')+
 '<p>'+local('insurance','Check the auditor and carrier amendments →')+'</p>';
 const side=(r,k)=>{
  const lines=r[k+'Lines'].split(' ');
  return file(r[k+'File']+'#L'+lines[0]+'-L'+lines.at(-1),title(r[k+'Act'])+' · '+place(r[k+'Article'],r[k+'Path']));
 };
 list(intro,entries(parallel.shared,r=>[[r.leftAct,title(r.leftAct),r.rightAct,title(r.rightAct),r.leftArticle,r.rightArticle].join(' '),
  r.leftArticle===r.rightArticle?'same':'different',+r.lines>=5?'long':'short']),
  ({item:r})=>'<div class="row"><code>'+h(r.lines)+' lines</code><div>'+side(r,'left')+'<br>'+side(r,'right')+'</div><span class="tag">'+num(r.characters)+' characters</span></div>',
  'Act, subject or article number',{same:'Same article number',different:'Different article numbers',long:'At least five lines'});
}
const yesNo={u:'Unknown',n:'No',y:'Yes'};
function conjunction(){
 const a='K2000000350';
 main.innerHTML=head('Administrative Procedure and Justice Code · Article 11(2)','One act, one action, or both?',
 'The Russian text joins adopting an administrative act and performing an administrative action with “and/or”. The Kazakh text prints “and (and)”. The two readings below test what would change if both were required.')+
 '<div class="line">'+field('adAct','Act adopted',yesNo,'y')+field('adAction','Action or inaction',yesNo,'n')+'</div>'+
 '<div id="adAnswer" aria-live="polite"></div>'+
 '<p>The paragraph concerns the purpose of discretionary powers. This example only checks the local connective. Neither interpretation decides whether that purpose was met. The repeated “and” stays unresolved.</p>'+
 '<p>'+sourceAt(a,'rus','z127','Russian · Article 11(2)')+' · '+sourceAt(a,'kaz','z91','Kazakh · Article 11(2)')+'</p>'+
 '<h2>Another difference in the same code</h2><p>Article 47(2), item 5 mentions central and local executive bodies. The Russian text uses “and/or”, while the Kazakh text uses “and”. A reference to a class of authorities may be collective. Neither wording alone establishes that both must participate.</p>'+
 '<p>'+sourceAt(a,'rus','z484','Russian · Article 47')+' · '+sourceAt(a,'kaz','z270','Kazakh · Article 47')+' · '+local('paired','Test 1,321 paired phrases →')+'</p>';
 function update(){
  const a=$('#adAct').value,b=$('#adAction').value;
  $('#adAnswer').innerHTML=table(['Assumed reading','Local condition'],[['At least one',pairLabel(pairOr(a,b))],['Both required',pairLabel(pairAnd(a,b))],['Kazakh wording without interpretation','Unresolved']]);
 }
 main.oninput=update;update();
}
function pairOr(a,b){return a==='y'||b==='y'?'y':a==='n'&&b==='n'?'n':'u'}
function pairAnd(a,b){return a==='n'||b==='n'?'n':a==='y'&&b==='y'?'y':'u'}
function pairLabel(x){return {y:'Satisfied',n:'Not satisfied',u:'Unresolved'}[x]}
function paired(){
 const intro=head('148 acts · 31 kinds of alternatives','What does “and/or” cover?',
 'The checker found 6,972 numbered lines with one explicit “and/or” in each archive language. It recognizes both alternatives in 1,321 of those lines. The remaining lines receive no result from this check.')+
 '<p>'+local('pairTest/630','Appoint a crew member')+' · '+local('pairTest/1101','Classify a filmed stage performance')+' · '+local('conjunction','One word repeated in Article 11')+'</p>'+
 '<p class="note">Another '+num(parallel.states.differentCount)+' pairs have different connector counts. This can reflect word order, formatting or editions. Each needs review.</p>';
 list(intro,entries(parallel.terms,r=>[[title(r.act),r.act,r.article,r.path,r.left,r.right,r.ruText,r.kkText].join(' '),r.family]),
  ({item:r})=>row('pairTest/'+r.id,place(r.article,r.path),r.left+' or '+r.right.toLowerCase()+' or both',title(r.act),r.act),
  'Act, article, alternative or source phrase',Object.fromEntries(parallel.terms.map(r=>[r.family,r.left+' / '+r.right])));
}
function pairTest(id){
 const r=at(parallel.terms,id);if(!r)return paired();
 const extra=r.family==='31'?'Captain agrees to the appointment':r.family==='30'?'A stage performance is adapted for the screen':'';
 main.innerHTML=local('paired','← Paired terms')+head(place(r.article,r.path)+' · '+r.act,title(r.act),
 'Test a local alternative in the positive sense. One or both may satisfy it. The surrounding clause may impose further conditions or negate the result.')+
 '<div class="line">'+field('paLeft',r.left,yesNo,'y')+field('paRight',r.right,yesNo,'n')+(extra?field('paExtra',extra,yesNo,'u'):'')+'</div>'+
 '<div class="line">'+field('paScope','Scope and meaning of the phrase',{u:'Unconfirmed',y:'Assume checked for this example'},'u')+'</div>'+
 '<p class="callout" id="paResult" aria-live="polite"></p>'+
 '<h2>Compare the exact phrases</h2>'+table(['Language','Terms','Archive'],[['Russian','<span lang="ru">'+h(r.ruText)+'</span>',file(r.ruFile+'#L'+r.ruLine,'Line '+r.ruLine)],['Kazakh','<span lang="kk">'+h(r.kkText)+'</span>',file(r.kkFile+'#L'+r.kkLine,'Line '+r.kkLine)]])+
 '<p>'+official(r.act,'Adilet · Russian')+' · '+official(r.act,'Adilet · Kazakh','kaz')+' · '+local('act/'+r.act,'Act coverage')+'</p>';
 function update(){
  const a=pairOr($('#paLeft').value,$('#paRight').value);
  $('#paResult').textContent=$('#paScope').value!=='y'?'Confirm the intended scope to test this example.':
   'Local alternative — '+pairLabel(a)+(extra?'. With the additional condition — '+pairLabel(pairAnd(a,$('#paExtra').value)):'')+'.';
 }
 main.oninput=update;update();
}

const edits=E.edits;
const editStates={same:'Full match',different:'Different text',leadOnly:'Same opening',longer:'Longer destination',shorter:'Shorter destination',noAddress:'Item not located',oldUnit:'Inactive item',oldArticle:'Inactive article',noArticle:'Article not located',multiple:'Repeated number'};
function changes(){
 const top=head('Amendment index · 612 amending acts','Where did the new wording land?',
 'Search 21,460 additions and replacements in 243 acts. Each comparison uses one archived edition. Later amendments can explain a difference. No archived text has been changed.')+
 '<p>'+local('edit/19744','The one match in another act')+' · '+local('numbering','Six numbering warnings')+' · '+local('cargo','Cargo sale example')+'</p>';
 const index=entries(edits.ops,([src,g,,,end,op,a,n,p,status,other,later],i)=>
  [[i,src,g,op,a,n,p,title(a),place(n,p),editStates[status]].join(' '),op,status,other?'cross':'',later?'later':'']);
 list(top,index,({item:[src,g,,,,op,a,n,p,status,other],i})=>
   row('edit/'+i,'#'+i+' · '+op,title(a),place(n,p)+' · '+src+(g==='0'?'':' · item '+g),other?'Other act matches':editStates[status],!!other),
   'Act ID, title, article or edit number',{cross:'Matches another act',later:'Matches a later text',add:'Add',replace:'Replace',...editStates});
}
function edit(id){
 const item=at(edits.ops,id);
 if(!item)return changes();
 const [src,g,cmd,lo,hi,op,a,n,p,status,other,later]=item;
 const info=edits.acts.find(v=>v.source===src);
 const show=ids=>ids.split(' ').map(k=>local('edit/'+k,'Edit '+k+' · '+edits.ops[k][0])).join(', ');
 main.innerHTML=head('Edit '+id+' · '+(op==='add'?'Addition':'Replacement'),title(a),place(n,p)+' · '+editStates[status])+
 table(['Amending act','Instruction','Quoted text','Destination'],[[
  official(src,src)+(g==='0'?'':' · item '+h(g))+'<br>'+h(info.date),
  file(info.file+'#L'+cmd,'Line '+cmd),file(info.file+'#L'+lo+'-L'+hi,'Lines '+lo+'–'+hi),official(a,a)
 ]])+
 (other?'<p>The destination matches the complete wording assigned to a different act in this amendment. '+show(other)+' · '+local('insurance','Compare both languages')+'</p>':'')+
 (later?'<p>A later dated amendment to this address matches the archived wording. '+show(later)+'</p>':'')+
 '<p>A match checks the complete normalized text, including subordinate items. The date above belongs to the amending act. The effective date and earlier version require separate evidence.</p>'+
 '<h2>Try a hypothetical change</h2><div class="line">'+
 field('editReview','Scope and dates',{unknown:'Unconfirmed',before:'Before the start',live:'Confirmed and in force',ended:'At or after the end'},'unknown')+
 field('editPrior','Earlier item',{unknown:'Unknown',absent:'Absent',existing:'Present'},'unknown')+
 '</div><p id="editAnswer" class="note" role="status"></p><p>'+local('changes','Back to all edits')+' · '+local('numbering','Review numbering')+'</p>';
 function decide(){
  const state=$('#editReview').value,prior=$('#editPrior').value;
  $('#editAnswer').textContent=state==='unknown'?'Withheld until scope and dates are confirmed.':
    state==='before'?'Too early.':state==='ended'?'The review window has ended.':
    prior==='unknown'?'Withheld until the earlier text is known.':
    op==='add'&&prior==='existing'?'Blocked. An addition cannot overwrite an existing item.':
    op==='replace'&&prior==='absent'?'Blocked. A replacement needs an existing item.':
    'Applies in this hypothetical scenario. The archive stays unchanged.';
 }
 main.oninput=decide;decide();
}
function sectionLink(section,lang,label){
 const part=edits.sources.filter(r=>r.section===section&&r.language===lang);
 const r=part[0],end=part[part.length-1];
 return file(r.file+'#L'+r.line+(end===r?'':'-L'+end.line),label);
}
function numbering(){
 const issues=[
 ['Electricity','remove','A later amendment removes paragraphs 6, 9 and 10. Counting from the instruction puts items 17, 20 and 21 at those positions.'],
 ['Trade','sunset','The 2026 change removes the three paragraphs of point 2-3. The printed gap follows that transition.'],
 ['Doctoral students','title','Only the Russian directive requests 19-2. Both quotations print 19-1. A later definition appears at 28.'],
 ['Administrative offences','officer','Both languages request item 64 and print 65. The archived role appears at 65 with changed wording.'],
 ['Shipping','definitions','The Russian quotation repeats 1, which already defines a shipping accident. Both destination texts use 1-1.'],
 ['Insurance','insurer','Both directives request 18-4. The wording printed at 18-3 matches the corresponding archived definition.']
 ];
 main.innerHTML=head('Bilingual source review','Which number did the amendment mean?',
 'Two gaps follow dated changes. Four instructions disagree with the quoted number in at least one language. The scanner sets all six aside for review.')+
 issues.map(([t,other,explain],i)=>{
  const q=edits.warnings[i];
  return '<h2>'+h(t)+'</h2><p>'+h(explain)+'</p>'+
  table(['Source','Requested','Printed','Review'],['rus','kaz'].map(lang=>{
   const r=edits.labels.find(v=>+v.id===i&&v.language===lang);
   return [sectionLink(r.case,lang,lang==='rus'?'Russian':'Kazakh'),h(r.requested),h(r.printed),
    sectionLink(other,lang,i<2?'Date rule':'Item '+r.destination)];
  }))+'<p class="note">'+official(q.source,q.source)+' · '+official(q.target,place(q.article,q.path))+(i===4?' · '+local('cargo','Try Article 95'):'')+'</p>';
 }).join('')+'<p>'+local('changes','Explore 21,460 accepted edits')+'</p>';
}
function cargo(){
 const input=(k,label,v)=>'<label>'+label+'<input inputmode="numeric" id="'+k+'" value="'+v+'" maxlength="24"></label>';
 main.innerHTML=head('Merchant Shipping · Article 95(5)','Who gets the sale proceeds?',
 'Assume a permitted sale of retained cargo. Enter whole tenge. Paragraph 1 charges are supplied separately from the expenses of selling the cargo.')+
 '<div class="line">'+input('saleGross','Gross proceeds',105000)+input('saleDue','Charges due',100000)+input('saleCosts','Sale costs',10000)+'</div>'+
 '<div id="saleAnswer" role="status"></div><p>The recipient gets any positive balance after charges and sale costs. The shortfall test compares gross proceeds with charges alone. This calculation leaves responsibility for uncovered sale costs open.</p>'+
 '<p>'+sectionLink('cargo','rus','Russian source')+' · '+sectionLink('cargo','kaz','Kazakh source')+' · '+local('numbering','Shipping definition')+'</p>';
 function calculate(){
  const values=['Gross','Due','Costs'].map(k=>$('#sale'+k).value.trim());
  if(values.some(v=>!/^[0-9]{1,24}$/.test(v))){
   $('#saleAnswer').textContent='Enter a nonnegative whole number in each field.';return;
  }
  const [g,d,c]=values.map(v=>BigInt(v)),positive=v=>v>0n?v:0n;
  const amount=v=>'₸'+positive(v).toLocaleString('en-US');
  $('#saleAnswer').innerHTML=table(['To recipient','Charge shortfall','Uncovered sale costs'],
   [[amount(g-d-c),amount(d-g),amount(c-positive(g-d))]]);
 }
 main.oninput=calculate;calculate();
}
const modality=E.modality,forceLabels={mayAct:'May do',barAct:'Cannot do',mayOmit:'May omit',barOmit:'Cannot omit'};
function modalRefs(section){
 const links=modality.evidence.filter(r=>r.section===section);
 return links.map(r=>sourceAt(r.act,r.language,r.anchor,r.language==='rus'?'Russian':'Kazakh')).join(' · ');
}
function modalities(){
 const top=head('4,413 readings · 252 acts','What does “may” allow?',
 'A permission to leave something out and a ban on including it give different answers. Review each archived sentence before applying the legal reading. Some describe a practical possibility.')+
 '<p>'+local('mutual','Compare two membership rules')+' · '+local('rotation','Count elections and reelections')+'</p>'+
 '<details><summary>How were the passages selected?</summary><p>Of 8,951 occurrences, 4,538 remain outside the model. Reasons include several predicates, a subordinate clause, uncertain scope and a numerical limit. Kazakh links use the same printed address when the numbered lines can be paired. A match in numbering does not establish the same legal meaning.</p></details>';
 const idx=entries(modality.rules,(r,i)=>[[i,r.act,r.article,r.path,title(r.act),r.word,forceLabels[r.force]].join(' '),r.force,r.kkLine==='0'?'unpaired':'paired']);
 list(top,idx,({item:r,i})=>row('modalCase/'+i,'#'+i,title(r.act),place(r.article,r.path)+' · line '+r.line,forceLabels[r.force]),
 'Act, article, infinitive or record number',{mayAct:'May do',barAct:'Cannot do',mayOmit:'May omit',paired:'Paired numbered lines',unpaired:'No automatic pairing'});
}
function modalCase(id){
 const r=at(modality.rules,id);
 if(!r)return modalities();
 const [ru,kk]=modality.paths[r.act];
 const stories={3266:'outsider',3268:'audit',4112:'expert',4117:'commission'};
 const selected=has(stories,id)?stories[id]:'';
 main.innerHTML=head('Reading '+id+' · '+place(r.article,r.path),title(r.act),
 'Proposed reading · '+forceLabels[r.force]+'. The test applies only to the exact proposition in the source, with all qualifications preserved.')+
 '<p>'+file(ru+'#L'+r.line,'Russian line '+r.line)+(r.kkLine!=='0'?' · '+file(kk+'#L'+r.kkLine,'Kazakh line '+r.kkLine):' · No automatic Kazakh pairing')+'</p>'+
 '<p class="note">Infinitive in the source · <span lang="ru">'+h(r.word)+'</span> · Sentence offsets '+h(r.start)+'–'+h(r.end)+' (end excluded)</p>'+
 (selected?'<p>'+modalRefs(selected)+' · '+local(+id<4000?'mutual':'rotation','Worked example')+'</p>':'')+
 '<div class="line">'+field('norm','What does the passage describe?',{unknown:'Unconfirmed',legal:'A rule of law',fact:'A factual possibility'},'unknown')+
 field('scopeM','Scope and effective date',{unknown:'Unconfirmed',yes:'Both confirmed'},'unknown')+'</div>'+
 '<div class="line">'+field('secondM','Optional second rule for the same action and facts',{single:'No second rule',...forceLabels},'single')+'</div>'+
 '<div id="mResult" role="status"></div><p>Use the second rule to test a hypothesis. A clash means no consistent set of permitted outcomes satisfies both assumptions. The test cannot settle legal priority or establish a conflict between laws.</p>'+
 '<p>'+local('modalities','Back to all readings')+'</p>';
 function solve(){
  if($('#norm').value!=='legal'||$('#scopeM').value!=='yes'){
   $('#mResult').textContent='Withheld. Confirm the legal reading, scope and date first.';return;
  }
  const second=$('#secondM').value,selected=[r.force,...(second==='single'?[]:[second])];
  const cases=[[true,false],[true,true],[false,true]].filter(([a,o])=>
    selected.every(f=>({mayAct:a,barAct:!a,mayOmit:o,barOmit:!o})[f]));
  const answer=k=>cases.every(s=>s[k])?'Permitted':cases.every(s=>!s[k])?'Barred':'Undetermined';
  $('#mResult').innerHTML=cases.length?table(['Doing it','Omitting it'],[[answer(0),answer(1)]]):'<p>Inconsistent assumptions</p>';
 }
 main.oninput=solve;solve();
}
function signedVAT(){
 const cite=(id)=>{
  const links=modality.signs.filter(r=>+r.id===id);
  return links.map(r=>sourceAt('K2500000214',r.language,r.anchor,r.language==='rus'?'RU':'KK')).join(' · ');
 };
 const input=(id,label,v)=>'<label>'+label+'<input id="'+id+'" value="'+v+'" maxlength="24"></label>';
 const rows=modality.signs.filter(r=>r.language==='rus'&&r.force!=='context');
 main.innerHTML=head('Tax Code · Articles 350 and 488','Can the amount be negative?',
 'The rule for adjusted advance payments says no. The proportional VAT calculation allows negative amounts. The same words refer to different quantities.')+
 '<p>For Article 488, use nonnegative turnover after any required separate accounting exclusions. This example keeps exact fractions. It does not calculate tax payable.</p>'+
 '<div class="line">'+input('svX','Adjusted VAT','-120')+input('svT','Taxable turnover','3')+input('svE','Exempt turnover','1')+'</div>'+
 '<div class="line">'+field('svNone','Sales during the period',{present:'Sales occurred',absent:'No sales confirmed'},'present')+'</div>'+
 '<div id="svOut" role="status"></div><p class="note">Creditable VAT equals adjusted VAT times the taxable share. The remainder is the difference. With no sales, Article 488(1) assigns the full adjusted amount to the credit.</p>'+
 '<p>Formula '+cite(6)+' · Exclusions '+cite(11)+' · No sales '+cite(12)+' · Difference '+cite(14)+'</p>'+
 '<h2>Why eight matches are not eight conflicts</h2><p>Eight passages share the same Russian wording after the modal verb as '+local('modalCase/1586','the advance payment rule')+'. Each has a different opening. Comparing nearby formula definitions adds eight more passages ending in a semicolon.</p>'+
 table(['Article','Amount','Negative value','Text'],rows.map(r=>[
   h(r.article)+'('+h(r.path)+')',r.predicate?local('modalCase/'+r.predicate,r.label):h(r.label),
   r.force==='barAct'?'Barred':'Allowed',cite(+r.id)]))+
 '<p>'+local('modalities','Explore the full index')+'</p>';
 function draw(){
  const s=$('#svX').value.trim(),t=$('#svT').value.trim(),e=$('#svE').value.trim(),none=$('#svNone').value==='absent';
  const out=$('#svOut');
  if(!/^-?\d{1,23}$/.test(s)||![t,e].every(v=>/^\d{1,23}$/.test(v))){
   out.textContent='Enter a signed whole amount and two nonnegative whole turnover amounts.';return;
  }
  const x=BigInt(s),a=BigInt(t),b=BigInt(e),d=a+b;
  if(none&&d!==0n){out.textContent='The no-sales case requires both turnover amounts to be zero.';return;}
  if(!none&&d===0n){out.textContent='No ratio is available. Zero included turnover alone cannot establish the absence of sales.';return;}
  const amount=(p,q)=>{
    let g=p<0n?-p:p,k=q;
    while(k){const r=g%k;g=k;k=r;}
    return (p/g).toLocaleString('en-US')+(q===g?'':'/'+(q/g).toLocaleString('en-US'));
  };
  out.innerHTML=table(['Creditable VAT','Remainder'],[[none?amount(x,1n):amount(x*a,d),none?'0':amount(x*b,d)]])+
   '<p>If the input were an adjusted advance payment under Article 350(4), it would '+(x<0n?'fail':'pass')+' the sign test.</p>';
 }
 main.oninput=draw;draw();
}
function rotation(){
 main.innerHTML=head('Elections · Four offices','Does the first election count?',
 'An election and a reelection are different events. Compare the same uninterrupted history for one person in the same office. A pass means only that this consecutive limit leaves room.')+
 '<div class="line">'+field('streak','Previous consecutive elections',{unknown:'Unknown',0:'None',1:'One',2:'Two',3:'Three or more'},2)+
 field('appraiser','Appraiser and commission member?',{unknown:'Unconfirmed',yes:'Yes',no:'No'},'yes')+'</div>'+
 '<div id="streakResult" role="status"></div>'+
 '<p>The Valuation Act bars a second consecutive election for two chairs. Its qualification commission also requires a member who is an appraiser. A public council counts elections. The National Academy of Sciences provision counts reelections, so the first election is outside its two-reelection cap.</p>'+
 '<p>Confirm the identity of the office and any break separately. Other eligibility rules and election procedures are outside this comparison.</p>'+
 '<p>'+local('modalities','All readings')+' · '+local('mutual','Try a board vote')+'</p>';
 function draw(){
  const k=$('#streak').value,qual=$('#appraiser').value;
  const offices=[['Expert council chair','expert',1],['Qualification commission chair','commission',1],['Public council member','council',2],['Academy presidium member','academy',3]];
  $('#streakResult').innerHTML=table(['Office','Limit on next election','Source'],offices.map(([label,s,max])=>{
   const result=k==='unknown'?'Unknown history':Number(k)>=max?'Blocked':'Passes limit';
   let extra='';
   if(s==='commission')extra='<br><small>'+(qual==='yes'?'Qualification met':qual==='no'?'Qualification failed':'Qualification unresolved')+'</small>';
   return [label,result+extra,modalRefs(s)];
  }));
 }
 main.oninput=draw;draw();
}
function mutual(){
 const input=(id,label,v)=>'<label>'+label+'<input inputmode="numeric" id="'+id+'" value="'+v+'" maxlength="6"></label>';
 main.innerHTML=head('Mutual Insurance Act · Articles 17–20','Can a nonmember chair the society?',
 'Article 19(2) lets a chair be a nonmember. Article 20(3) bars members of the executive body from the internal audit service. The two rules concern different memberships.')+
 table(['Question','Reading','Evidence'],[
  ['Must the chair belong to the society?','No. Nonmembership is allowed.',modalRefs('outsider')],
  ['Can an executive body member serve on internal audit?','No. The roles are incompatible.',modalRefs('audit')]])+
 '<p>Article 17 distinguishes a sole executive from a board. Whether the sole executive counts as a member for the audit restriction needs separate interpretation. The general meeting elects the chair or the board. Board size and term come from the charter.</p>'+
 '<p>'+local('modalCase/3266','May omit')+' · '+local('modalCase/3268','Cannot do')+' · '+modalRefs('organ')+'</p>'+
 '<h2>Can this board adopt a resolution?</h2><p>Assume one vote per attending member. Count the chair’s vote once in the totals. The chair decides a tie.</p>'+
 '<div class="line">'+input('mbTotal','Board size',7)+input('mbPresent','Present',4)+input('mbYes','For',2)+input('mbNo','Against',2)+'</div>'+
 '<div class="line">'+field('mbChair','Chair’s vote',{yes:'For',no:'Against',unknown:'Unconfirmed or absent'},'yes')+'</div>'+
 '<p id="mbResult" class="note" role="status"></p><p>Article 19(5) · '+modalRefs('vote')+' · '+local('rotation','Compare election limits')+'</p>';
 function draw(){
  const values=['Total','Present','Yes','No'].map(k=>$('#mb'+k).value.trim());
  const [n,p,y,b]=values.map(Number),c=$('#mbChair').value;
  const invalid=values.some(x=>!/^[0-9]{1,6}$/.test(x))||!n||p>n||y+b>p||(c==='yes'&&!y)||(c==='no'&&!b);
  $('#mbResult').textContent=invalid?'Invalid counts. Check attendance and the chair’s vote.':
   2*p<=n?'No quorum. More than half the board must attend.':
   y+b!==p?'Unresolved. This test assumes every attendee cast a yes or no vote.':
   y>b?'Adopted by majority.':b>y?'Rejected by majority.':
   c==='yes'?'Adopted on the chair’s vote.':c==='no'?'Rejected on the chair’s vote.':'Unresolved. A tie needs the chair’s vote.';
 }
 main.oninput=draw;draw();
}
const electionData=E.carveouts;
function electionRefs(section,edition='Z950002464_'){
 return electionData.evidence.filter(r=>r.section===section&&r.edition===edition).map(r=>{
  const dated=r.edition!==r.act;
  return link('https://old.adilet.zan.kz/'+r.language+(dated?'/archive/docs/':'/docs/')+r.act+
   (dated?'/'+r.edition:'')+(r.anchor?'#'+r.anchor:''),r.language==='rus'?'Russian':'Kazakh');
 }).join(' · ');
}
function recount(){
 const amendment='Z2600000305',june='11.06.2026',july='01.07.2026';
 main.innerHTML=head('Election law · Article 43(7-1) · Finding 33','Where did paragraph 2 go?',
 'The recount rule refers to two paragraphs for its timing. The July amendment removed the second one. Both language versions kept the reference.')+
 table(['Edition','Paragraph 1','Paragraph 2','Recount rule'],[
 ['11 June 2026','Counting at polling stations','Senate procedure','Cites 1 and 2<small>'+electionRefs('before7',june)+'</small>'],
 ['1 July 2026','Counting at polling stations','Removed<small>'+electionRefs('removed',july)+'</small>','Still cites 1 and 2<small>'+electionRefs('recount',july)+'</small>']])+
 '<p>Act 305 removed a Senate reference from the recount clause itself. Its instruction left the paragraph numbers intact. This explains the broken reference. The text alone cannot settle its legal effect.</p>'+
 '<details><summary>Trace the amendment in both languages</summary>'+
 table(['Act 305','Text'],[['Remove paragraph 2',electionRefs('delete',amendment)],['Edit paragraph 7-1',electionRefs('rewrite',amendment)],['Effective date',electionRefs('effect',amendment)],['Later text of Article 43(7-1)',electionRefs('recount')]])+
 '<p>Compare the same dates. The local Russian snapshot already includes the amendment. The local Kazakh snapshot predates it.</p></details>'+
 '<h2>When does counting end?</h2><p>Paragraph 1 sets the ordinary start at 20:00 local time. A lawfully changed schedule uses the actual closing time. The count can last up to twelve hours.</p>'+
 '<div class="line">'+field('rcSchedule','Schedule',{regular:'Ordinary',changed:'Changed'},'regular')+
 '<label>Changed closing time<input id="rcTime" type="time" value="18:30"></label></div>'+
 '<p role="status" id="rcOut"></p><p class="note">This is a limit on the count. A filing deadline for a recount cannot be calculated here. '+electionRefs('duration')+'</p>'+
 '<h2>Does the request meet the separate conditions?</h2>'+
 '<div class="line">'+field('rcWho','Applicant',{yes:'Authorized representative',no:'Other person'},'yes')+
 field('rcPaper','Form',{yes:'Written',no:'Oral'},'yes')+field('rcUsed','Previous recount under this rule',{no:'None',yes:'One or more'},'no')+'</div>'+
 '<p role="status" id="rcReq"></p><p>'+local('ballotCheck','Try the ballot and portable box rules')+' · '+local('carveouts','Explore all exceptions')+'</p>';
 function solve(){
  const changed=$('#rcSchedule').value==='changed',time=$('#rcTime');
  time.disabled=!changed;
  const value=changed?time.value:'20:00';
  const [hh,mm]=value.split(':').map(Number),end=hh*60+mm+720;
  const pad=n=>String(n).padStart(2,'0');
  $('#rcOut').textContent=value?'Start at '+value+' · Finish by '+pad(Math.floor(end/60)%24)+':'+pad(end%60)+(end>=1440?' the next day.':' the same day.'):'Enter the closing time.';
  $('#rcReq').textContent=$('#rcUsed').value==='yes'?'This procedure allows one recount only.':
    $('#rcWho').value==='no'||$('#rcPaper').value==='no'?'A written request from an authorized representative is required.':
    'These conditions pass. Timing and the commission’s authority still need review.';
 }
 main.oninput=solve;solve();
}
function ballotCheck(){
 const binary={no:'No',yes:'Yes'};
 main.innerHTML=head('Election law · Articles 42 and 43','What if a voter marks two names?',
 'One exception protects multiple candidate marks in elections to other local self-government bodies. The law expressly leaves maslikhats, the local representative councils, outside that exception.')+
 '<div class="line">'+field('bcRace','Contest',{candidate:'Single candidate choice',party:'Party list',maslikhat:'Maslikhat',other:'Other local body'},'maslikhat')+
 pctInput('bcN','Names or parties marked',2)+field('bcAll','Against all marked',binary,'no')+'</div>'+
 '<div class="line">'+field('bcDefect','Other feature of this ballot',{none:'None supplied',form:'Wrong form',signature:'Missing commission signature',pencil:'Pencil mark',forgery:'Erasure or forgery',unclear:'Unclear intent',correction:'Other correction alone'},'none')+'</div>'+
 '<p id="bcOut" role="status"></p><p class="note">A correction is prohibited. It still takes a separate finding to classify that correction as erasure or forgery. A review result also covers blank or mixed choices. This example never certifies a ballot.</p>'+
 '<p>'+local('exceptionCase/1544','Inspect the nested exception')+' · '+electionRefs('multiple')+'</p>'+
 '<h2>Can the commission resolve a disagreement?</h2><p>For a disputed ballot, the decision needs more than half the full membership. '+electionRefs('decision')+'</p>'+
 '<div class="line">'+pctInput('bcMembers','Full membership',8)+pctInput('bcSupport','Votes for the decision',4)+'</div><p id="bcVote" role="status"></p>'+
 '<h2>Which papers in the portable box are affected?</h2><p>Supply counts for the comparison required by Article 43(3-1). Establish the comparison set and the relevant election separately.</p>'+
 '<div class="line">'+pctInput('bcPapers','Standard ballots',11)+pctInput('bcRequests','Written requests',10)+field('bcSame','Paper from the relevant election',binary,'no')+'</div>'+
 '<div id="bcBox" role="status"></div><p>The amendment also changes the description of the papers in the written record. '+electionRefs('recordChange','Z2600000305')+'</p>'+
 '<p>'+local('recount','Compare the recount clause')+' · '+local('carveouts','Explore exceptions')+'</p>';
 function solve(){
  const n=pctRead('bcN'),multi=n>1n&&$('#bcRace').value!=='other',a=$('#bcAll').value==='yes',feature=$('#bcDefect').value;
  $('#bcOut').textContent=n===null?'Enter a nonnegative whole number.':multi?'Listed ground for invalidity. More than one choice in this contest.':
   !['none','correction'].includes(feature)?'Listed ground for invalidity. A separate defect applies.':
   feature==='correction'?'Review required. Article 42 prohibits corrections.':(a?n!==0n:n===0n)?'Review required. Check voter intent.':
   'No listed ground found in this example. Other requirements may apply.';
  const members=pctRead('bcMembers'),support=pctRead('bcSupport');
  $('#bcVote').textContent=!members||support===null||support>members?'Check membership and vote counts.':
    (2n*support>members?'Passes. ':'Falls short. ')+(members/2n+1n)+' votes required.';
  const x=pctRead('bcPapers'),r=pctRead('bcRequests'),same=$('#bcSame').value==='yes';
  $('#bcBox').innerHTML=x===null||r===null?'<p>Enter nonnegative whole numbers.</p>':table(['Edition','Effect on this paper','Text'],[
   ['11 June 2026',x>r?'Affected by the excess':'No excess',electionRefs('box','11.06.2026')],
   ['1 July 2026',x<=r?'No excess':same?'Affected by the excess':'Outside this election',electionRefs('box','01.07.2026')]]);
 }
 main.oninput=solve;solve();
}
const clauseKinds={bracket:'Parentheses',middle:'Mid-sentence',tail:'Final phrase',expanded:'Extended phrase',nested:'Nested exception'};
function carveouts(){
 const top=head('3,281 readings · 237 acts','Which cases are left out?',
 'Each entry identifies one possible exception in a numbered provision. Check the source before deciding which rule it narrows.')+
 '<p>'+local('ballotCheck','What if a voter marks two names?')+' · '+local('exceptionCase/1544','Try the nested example')+'</p>'+
 '<details><summary>What stays open?</summary><p>Of 6,229 Russian markers, 2,948 remain for review. Some introduce a new thought. Others have several possible boundaries, appear under a repeated number or cannot be located exactly. A parallel Kazakh link identifies a numbered passage. Its date and meaning still need checking.</p></details>';
 const idx=entries(electionData.rules,(r,i)=>[[i,r.act,title(r.act),r.article,r.path,clauseKinds[r.kind]].join(' '),r.kind,r.kkLine==='0'?'single':'paired']);
 list(top,idx,({item:r,i})=>row('exceptionCase/'+i,'#'+i,title(r.act),place(r.article,r.path)+' · line '+r.line,clauseKinds[r.kind]),'Act, article or entry number',{...clauseKinds,paired:'Paired numbered lines',single:'No automatic pairing'});
}
function exceptionCase(id){
 const r=at(electionData.rules,id);
 if(!r)return carveouts();
 const [ru,kk]=electionData.paths[r.act],nested=r.kind==='nested';
 const states={yes:'Established',no:'Ruled out',unknown:'Unknown',both:'Conflicting evidence'};
 main.innerHTML=head('Exception '+id+' · '+place(r.article,r.path),title(r.act),
 nested?'A voter marked several candidates. Is this a local body, and is it a maslikhat? A maslikhat falls outside the exception, so the original ground can apply again.':
 'Use the archive link to identify the underlying condition and the exception. Change the evidence for each separately.')+
 '<p>'+file(ru+'#L'+r.line,'Russian line '+r.line)+(r.kkLine==='0'?' · No automatic Kazakh pairing':' · '+file(kk+'#L'+r.kkLine,'Kazakh line '+r.kkLine))+'</p>'+
 '<p class="note">'+h(clauseKinds[r.kind])+' · Normalized Russian text from character '+h(r.start)+' to '+h(r.stop)+(nested?' · Inner phrase '+h(r.inner)+' to '+h(r.until):'')+'. Offsets start at zero and exclude the end.</p>'+
 '<div class="line">'+field('ceScope','Reading, scope and date',{no:'Unconfirmed',yes:'Confirmed for this example'},'no')+'</div>'+
 '<div class="line">'+field('ceBase',nested?'Several candidates marked':'Underlying condition',states,nested?'yes':'unknown')+
 field('ceCut',nested?'Local body':'Exception',states,nested?'yes':'unknown')+
 (nested?field('ceInner','Maslikhat',states,'no'):'')+'</div>'+
 '<p role="status" id="ceOut"></p><p>Only this ground is tested. A separate ground could still apply.</p>'+
 '<p>'+local('carveouts','All exceptions')+(nested?' · '+local('ballotCheck','Check the other grounds'):'')+'</p>';
 function solve(){
  const evidence=id=>({yes:[true,false],no:[false,true],unknown:[false,false],both:[true,true]})[$(id).value];
  const except=([p,n],[x,y])=>[p&&y,n||x];
  const cut=evidence('#ceCut'),[positive,negative]=except(evidence('#ceBase'),nested?except(cut,evidence('#ceInner')):cut);
  $('#ceOut').textContent=$('#ceScope').value!=='yes'?'Withheld. Check the source, scope and date first.':
   positive?(negative?'Conflicting evidence for this ground.':'This ground applies in the example.'):
   negative?'This ground is ruled out in the example.':'Insufficient evidence for this ground.';
 }
 main.oninput=solve;solve();
}
const procData=E.procedures;
const procLabels={
 apply:'Application',requirement:'Requirement',admissible:'Permission',perform:'Performance',conduct:'Conduct',
 determine:'Determination',set:'Setting a rule or date',approve:'Approval',issue:'Issuance',file:'Filing',
 submit:'Submission',provide:'Provision',register:'Registration',send:'Dispatch',review:'Review',
 adopt:'Adoption or acceptance',sign:'Signature',notify:'Notice',record:'Recording',indicate:'Indication',
 compile:'Preparation',formalize:'Documentation',publish:'Publication',enter:'Entry',include:'Inclusion',
 exclude:'Exclusion',pay:'Payment',returnItem:'Return',reimburse:'Reimbursement',charge:'Collection',
 assess:'Accrual',calculate:'Calculation',retain:'Withholding',credit:'Credit',account:'Accounting',
 suspend:'Suspension',resume:'Resumption',extend:'Extension',terminate:'Termination',cancel:'Cancellation'
};
function procRefs(section){
 return procData.evidence.filter(r=>r.section===section).map(r=>link('https://old.adilet.zan.kz/'+r.language+'/docs/'+r.act+(r.anchor?'#'+r.anchor:''),r.language==='rus'?'Russian':'Kazakh')).join(' · ');
}
function trainees(){
 const targets=procData.targets;
 const items=Object.fromEntries(targets.map(t=>[t.article+'/'+t.path,place(t.article,t.path)]));
 main.innerHTML=head('Law on Law Enforcement Service · Article 11(9)','Do the same 13 provisions apply to trainees?',
 'The two texts list the same provisions for people undergoing initial professional training. The Russian text extends their application to this group. The Kazakh text says they do not apply.')+
 table(['Text','Article 11(9)','2019 amendment'],[['Russian','Applies','Applies'],['Kazakh','Does not apply','Does not apply']])+
 '<p>Compare Article 11(9) in '+procRefs('case11486')+' and its replacement text in '+procRefs('inserted')+'. Each language preserves its own 2019 wording.</p>'+
 '<h2>Follow one reference</h2><div class="line">'+field('trRef','Provision',{...items,'16/1/2':'Art. 16 · 1/2 (unlisted)'},'16/1/1')+
 field('trGroup','Initial professional training',{yes:'Yes',unknown:'Group unconfirmed',no:'Outside the group'},'yes')+
 field('trEdition','Applicable edition',{yes:'Confirmed for this example',unknown:'Unconfirmed'},'yes')+'</div>'+
 '<div id="trResult" role="status"></div>'+
 '<p class="note">This tests only the wording of this reference. A court’s interpretation, other legal grounds and which text controls remain open.</p>'+
 '<details><summary>See the 13 destinations and the amendment</summary>'+
 '<p>Article 1, item 14(5) of Act 292 directed a replacement of Article 11. See the '+procRefs('owner')+' identification of the act and the '+procRefs('order')+' instruction.</p>'+
 table(['Destination','Text','General parser'],targets.map(t=>[h(place(t.article,t.path)),procRefs(t.article+'/'+t.path),t.baseline==='1'?'Found':'Added by sentence check']))+
 '<p>The general citation parser found the last destination. A separate check reads both lists in full, including the eight references to Article 16 and five to Article 17.</p></details>'+
 '<p>'+local('verbLimits','Why seven other differences disappear')+' · '+local('procedures','Search procedural readings')+'</p>';
 function solve(){
   const key=$('#trRef').value;
   $('#trResult').innerHTML=$('#trGroup').value!=='yes'||$('#trEdition').value!=='yes'?'<p>No inference from this clause for the selected group or edition.</p>':
    !has(items,key)?'<p>This provision is absent from the list. The clause leaves its status open.</p>':
    table(['Selected provision','Russian reading','Kazakh reading'],[[h(items[key])+'<small>'+procRefs(key)+'</small>','Applies','Does not apply']]);
 }
 main.oninput=solve;solve();
}
const thresholdCopy={
 '3104':['License renewal','Years remaining','Assume the license has yet to expire. Test how far in advance the application can be filed.'],
 '3187':['Opening of applications','Months elapsed','Measure from approval of the program or the relevant amendment. Check territorial eligibility separately.'],
 '10164':['Repeat meeting of fund unit holders','Calendar days elapsed','Count from the failed meeting with the same agenda.'],
 '11248':['Consumer protection','Checks per half year','Count preventive controls without a visit in the applicable half-year period.'],
 '14530':['Geodesy and cartography','Checks per year','Count preventive controls without a visit in the applicable year.'],
 '14851':['Research leave','Periods of leave per ten years','Check eligibility, the leave duration and the return to work separately.'],
 '14926':['Thermal energy','Checks per year','Count preventive controls without a visit in the applicable year.']
};
function verbLimits(id){
 const pairs=procData.pairs.filter(r=>r.test!=='applicability'),chosen=has(thresholdCopy,id)?id:'10164';
 const opts=Object.fromEntries(pairs.map(r=>[r.id,thresholdCopy[r.id][0]]));
 main.innerHTML=head('Seven comparisons · Time and frequency','Where does the negative belong?',
 'The Russian lines use an affirmative verb with a limit. The Kazakh lines negate the action beyond that limit. The seven tests agree at the boundary and on either side.')+
 '<div class="line">'+field('vlCase','Example',opts,chosen)+'</div><div id="vlForm"></div><div id="vlOut" role="status"></div>'+
 '<p class="note">Enter the exact magnitude in the stated unit. Establish dates and the applicable counting period separately. Passing a single test leaves other requirements open.</p>'+
 '<h2>All seven thresholds</h2>'+table(['Example','Article','Test'],pairs.map(r=>[local('verbLimits/'+r.id,opts[r.id]),h(r.article+' · '+r.path),h(thresholdCopy[r.id][1])+' '+(r.test.startsWith('elapsed')?'≥ ':'≤ ')+r.value]))+
 '<p>'+local('trainees','See the difference that remains')+' · '+local('procedures','Search the procedure index')+'</p>';
 let active='';
 function solve(){
  const r=pairs.find(p=>p.id===$('#vlCase').value),[name,label,desc]=thresholdCopy[r.id],count=r.test==='frequency',floor=r.test.startsWith('elapsed');
  if(active!==r.id){
   active=r.id;
   $('#vlForm').innerHTML='<p>'+h(desc)+'</p><div class="line">'+pctInput('vlN',label,r.value)+(count?
      field('vlPeriod','Period in months',{6:'6 months',12:'12 months',120:'120 months'},r.months):
      pctInput('vlD','Divide by',1))+'</div><p>'+h(title(r.act)+' · '+place(r.article,r.path))+' · '+procRefs('case'+r.id)+'</p>';
  }
  const n=pctRead('vlN'),d=count?1n:pctRead('vlD'),out=$('#vlOut');
  if(n===null||!d){out.textContent='Use a whole number and a positive denominator.';return;}
  if(count&&$('#vlPeriod').value!==r.months){out.textContent='Different period. No automatic conversion between windows.';return;}
  const boundary=BigInt(r.value)*d,ru=floor?n>=boundary:n<=boundary,kk=floor?!(n<boundary):!(n>boundary);
  const labelFor=x=>x?'Passes the limit':'Outside the limit';
  out.innerHTML=table(['Russian reading','Kazakh reading','Compared with '+r.value],[[labelFor(ru),labelFor(kk),n===boundary?'At the boundary':n>boundary?'Above':'Below']]);
 }
 main.oninput=solve;solve();
}
const procConditions={context:'Whole clause',when:'If',unless:'Except',limit:'Limit'};
function procedures(){
 const top=head('15,302 readings · 281 acts','What does the procedure say?',
 'Waiving a requirement removes one obligation. A prohibition bars it. Compare the operation, the sign of the verb and the conditions separately.')+
 '<p>'+local('trainees','Do 13 provisions apply?')+' · '+local('verbLimits','Test seven limits')+'</p>'+
 '<details><summary>What is included?</summary><p>The scan found 33,464 occurrences of a finite set of Russian verbs. It deferred 18,162 for reasons including complex scope, several predicates and incomplete sentences. Of 10,135 entries with a parallel numbered line, 6,515 have a single matching Kazakh verb form. Eight have opposite surface signs. The remaining pairs still require a legal and linguistic review.</p></details>';
 const idx=entries(procData.rules,(r,i)=>[[i,title(r.act),r.act,r.article,r.path,procLabels[r.kind],procConditions[r.guard],r.sign].join(' '),r.sign,r.kind,r.guard,r.kkSign&&r.sign!==r.kkSign?'opposite':'other']);
 list(top,idx,({item:r,i})=>row('procedureCase/'+i,'#'+i,title(r.act),place(r.article,r.path)+' · '+procLabels[r.kind]+' · '+procConditions[r.guard],r.sign,r.sign==='negative'),'Act, article, operation or entry',{opposite:'Opposite verb signs',negative:'Negative verb',positive:'Affirmative verb',...procConditions,...procLabels});
}
function procedureCase(id){
 const r=at(procData.rules,id);
 if(!r)return procedures();
 const [ru,kk]=procData.paths[r.act],neg=r.sign==='negative',pair=procData.pairs.find(p=>p.id===id);
 const states={open:'Unknown',yes:'Established',no:'Ruled out',both:'Conflicting evidence'};
 const condition={when:'Stated condition',unless:'Exception',limit:'Limit met'};
 main.innerHTML=head('Reading '+id+' · '+place(r.article,r.path),title(r.act),
  procLabels[r.kind]+' · '+(neg?'Negative':'Affirmative')+' Russian verb · '+procConditions[r.guard])+
 '<p>'+file(ru+'#L'+r.line,'Russian line '+r.line)+(r.kkLine!=='0'?' · '+file(kk+'#L'+r.kkLine,'Kazakh line '+r.kkLine):' · No automatic Kazakh pairing')+'</p>'+
 '<p class="note">Normalized Russian text · Sentence '+h(r.first)+'–'+h(r.last)+' · Verb '+h(r.cue)+'–'+h(r.after)+(r.stop!=='0'?' · Condition '+h(r.start)+'–'+h(r.stop):'')+'. Offsets start at zero and exclude the end.</p>'+
 (pair?'<p>'+local(pair.test==='applicability'?'trainees':'verbLimits/'+id,'Open the bilingual comparison')+'</p>':'')+
 '<div class="line">'+field('prConfirmed','Source and reading',{no:'Unconfirmed',yes:'Confirmed for this example'},'no')+
 field('prScope','Scope and all remaining facts',states,'open')+
 (r.guard==='context'?'':field('prTest',condition[r.guard],states,'open'))+'</div>'+
 '<p id="prResult" role="status"></p><p>Keep every qualifier in the original clause. Confirm the correct edition, actor and action before reading the result. Withheld means this clause supplies no conclusion here.</p>'+
 '<p>'+local('procedures','All procedural readings')+'</p>';
 function solve(){
  const scope=$('#prScope').value, test=$('#prTest')?.value;
  const effect={apply:neg?'Outside the stated scope.':'Applies under this clause.',requirement:neg?'Requirement waived. No prohibition follows from the waiver.':'Required under this clause.',admissible:neg?'Prohibited under this clause.':'Permitted under this clause.'};
  $('#prResult').textContent=$('#prConfirmed').value!=='yes'?'Withheld. Check the source and the proposed reading.':
   scope!=='yes'?'Withheld. Scope and remaining facts must be established.':
   r.guard!=='context'&&test!==(r.guard==='unless'?'no':'yes')?'Withheld. The separate condition has not cleared.':
   effect[r.kind]||procLabels[r.kind]+(neg?' is negated':' is affirmed')+' for this clause, with the original qualifications.';
 }
 main.oninput=solve;solve();
}

const groupData=E.grouped;
const groupRoles={cases:'Listed case',exception:'Exception',grounds:'Grounds',compliance:'Compliance',conditions:'Conditions',procedure:'Procedure',disapply:'Exclusion',definedBy:'Provision cited',identified:'Named item',link:'Reference only'};
const groupStates={live:'Located',articleRemoved:'Article removed',removed:'Unit removed',absent:'No exact match',repeated:'Repeated number'};
const groupJoin={single:'One destination',alternative:'Alternative wording',series:'List'};
function groupReview(r){return r.targets.some(t=>t[5]==='1'&&t[3]!=='live');}
function citationGroups(){
 const top=head('268 acts · 15,938 destinations','Where do the references lead?',
  'One reference to “this Law” can govern several articles. The reader follows each list back to the individual numbered provisions. It found 2,029 links beyond the original index and its earlier supplement.')+
 '<p>'+local('citationGroup/6641','Three references to removed articles')+' · '+local('citationGroup/8100','The 13 trainee provisions')+' · '+local('citationGroup/17','Test a land exception')+'</p>'+
 '<details><summary>How to read the results</summary><p>The reader looked for six kinds of Russian scope markers, including “this article” and “this Code”. It read 10,072 groups and set aside 11,232 occurrences, including 2,791 single links already indexed. It records a missing number, a repeated number and a removed unit separately.</p><p>Of the 27 additional links with an unresolved destination, 17 occur in passages flagged for possible time limits or changes of law. The ten other links are in eight groups. The timing filter can miss exceptions. Each result needs review against its edition.</p></details>';
 const index=entries(groupData.rules,(r,i)=>[[i,r.act,title(r.act),r.article,r.path,groupRoles[r.role],...r.targets.map(t=>t[0]+' '+t[1])].join(' '),
   r.role,r.eligible==='1'?'eligible':'held',r.unresolved!=='0'?'unresolved':'located',r.targets.length>1?'multiple':'one',
   groupReview(r)?(r.transition==='1'?'timing':'review'):'other']);
 list(top,index,({item:r,i})=>row('citationGroup/'+i,'#'+i,title(r.act),place(r.article,r.path)+' · '+groupRoles[r.role]+' · '+r.targets.length+' listed',
   r.unresolved==='0'?'Located':r.unresolved+' to review',r.unresolved!=='0'),'Act, article, destination or group number',
   {review:'New unresolved links without a timing flag',timing:'New unresolved links with a timing flag',unresolved:'All groups with unresolved links',multiple:'More than one destination',eligible:'Conditional readings',...groupRoles});
}
function citationGroup(id){
 const r=at(groupData.rules,id);
 if(!r)return citationGroups();
 const [ru,kk]=groupData.paths[r.act],net=id==='6641',trainee=id==='8100',isException=r.role==='exception',ok=r.eligible==='1';
 const v={open:'Unknown',yes:'Established',no:'Ruled out',both:'Conflicting evidence'};
 const statement=net?'Both versions of Article 48(7-1) list 15 provisions. Twelve appear in this edition. Three belong to Articles 55-1 and 55-4, removed by the same amendment that added the list.':
  trainee?'Both languages list the same 13 destinations. The separate bilingual check finds opposite answers about trainees.':
  id==='17'?'Article 17 lists four exceptions to a power to grant land rights. Try changing one fact and the way the exceptions combine.':
  groupRoles[r.role]+' · '+groupJoin[r.join]+' · '+r.targets.length+' listed. '+r.extra+' additional links compared with the original parser.';
 const actLink=(lang,act,anchor,label)=>link('https://old.adilet.zan.kz/'+lang+'/docs/'+act+'#'+anchor,label);
 const evidence=net?'<p>'+actLink('rus',r.act,'z9005','Russian text')+' · '+actLink('kaz',r.act,'z1848','Kazakh text')+'</p>'+
  '<p>Act 138 of 12 July 2022, Article 1, point 11 · '+actLink('rus','Z2200000138','z940','List inserted')+' · '+actLink('rus','Z2200000138','z1054','Item 48 removes 55-1')+' · '+actLink('rus','Z2200000138','z1060','Item 50 removes 55-4')+'</p>':
  '<p>'+file(ru+'#L'+r.line,'Russian line '+r.line)+(r.kkLine!=='0'?' · '+file(kk+'#L'+r.kkLine,'Kazakh line '+r.kkLine):'')+(trainee?' · '+local('trainees','Compare both readings'):'')+'</p>';
 const prompt=isException?'Does the exception apply?':r.role==='disapply'?'Does the stated exclusion cover the facts?':'Is the cited requirement met?';
 const hold=r.transition==='1'?'Possible transition or timing clause. Check the governing edition.':r.unresolved!=='0'?'The list contains unresolved destinations. Check the edition and any rules on effective dates.':'A reference alone leaves the legal effect open.';
 main.innerHTML=head('Group '+id+' · '+place(r.article,r.path),net?'Why do three references lead to removed articles?':title(r.act),statement)+evidence+
 (ok?'<div class="line">'+field('cgMode','Confirmed interpretation',{none:'Unconfirmed',any:'Any one suffices',all:'All are required'},'none')+
  field('cgScope','Scope and remaining facts',v,'open')+'</div><p>'+h(prompt)+'</p>':'')+
 '<div id="cgAnswer" role="status" class="note">'+(ok?'':'Withheld. '+h(hold))+'</div>'+
 table(ok?['Destination','Status','Evidence']:['Destination','Status'],r.targets.map(([n,p,k,s],i)=>
  [h(place(n,p)),h(groupStates[s]),...(ok?[field('cg'+i,'Item '+(i+1),v,'open')]:[])]))+
 '<p class="note">A slash separates a point from its subpoint. A leading zero denotes an item under an unnumbered lead. Each status refers to the selected edition. A local result cannot determine rights, liability or the validity of a transaction.</p>'+
 '<p>'+local('citationGroups','Browse all 10,072 groups')+' · '+local('refs','Original citation index')+'</p>';
 if(!ok)return;
 function update(){
   const target=$('#cgAnswer'),mode=$('#cgMode').value;
   if(mode==='none'){target.textContent='Withheld. Confirm an interpretation first.';return;}
   const bits=id=>({open:[false,false],yes:[true,false],no:[false,true],both:[true,true]})[$('#cg'+id).value];
   const facts=r.targets.map((_,i)=>bits(i)),[s,t]=bits('Scope');
   let [positive,negative]=mode==='all'?[facts.every(x=>x[0]),facts.some(x=>x[1])]:[facts.some(x=>x[0]),facts.every(x=>x[1])];
   if(isException)[positive,negative]=[negative,positive];
   const status=['Unknown','Ruled out','Established','Conflicting evidence'][2*Number(s&&positive)+Number(t||negative)];
   target.textContent=status+' · '+(isException?'Ordinary branch after exceptions':r.role==='disapply'?'Stated exclusion':'Cited condition')+' · This reading only';
 }
 main.oninput=update;update();
}


const tg=E.triggers;
const tgNames={consent:'Consent',participation:'Participation',terms:'Stated terms',approval:'Approval',decision:'Decision or instruction',request:'Request or demand',initiative:'Initiative or proposal',basis:'Supporting basis',presence:'Presence',receipt:'Receipt',application:'Application or motion',compliance:'Compliance',limits:'Within limits',consideration:'Taken into account'};
const tgSigns={positive:'Positive condition',absent:'Absence required',dispensed:'Requirement waived',optional:'Two possible readings'};
const tgForms={plain:'No extra form in this phrase',written:'In writing',prior:'In advance',priorWritten:'In advance and in writing'};
const tgStates={0:'Unknown',1:'Ruled out',2:'Established',3:'Conflicting evidence'};
const tgInput=(id,label,v='0')=>field('tg'+id,label,tgStates,v);
const tgValue=id=>Number($('#tg'+id).value);
const tgMeet=(...items)=>2*Number(items.every(n=>n>=2))+Number(items.some(n=>n%2===1));
const tgOfficial=(a,lang,anchor,label)=>link('https://old.adilet.zan.kz/'+lang+'/docs/'+a+'#'+anchor,label);
function triggers(){
 const top=head('288 acts · 14,796 numbered positions','Which facts does this clause depend on?',
 'Select a condition, check its context and test what follows when the evidence is unknown or disputed.')+
 '<p>'+local('consent','Five ways consent can matter')+' · '+local('microfinance','Compare two paragraph 7s')+'</p>'+
 '<details><summary>Scope and limits</summary><p>Of 21,107 Russian phrases in the dictionary, 17,513 have an indexed condition. Another 3,594 were set aside for reasons including incomplete sentences, unclear complements and ambiguous numbering. The cue and its context do not establish the intended legal effect. Confirm how it attaches before evaluating a branch.</p><p>There are 13,095 automatic links to a Kazakh line with the same numbering. Matching numbers do not prove equivalence.</p></details>';
 const index=entries(tg.rules,(r,i)=>[[i,r.act,title(r.act),r.article,r.path,tgNames[r.kind],tgForms[r.form],tgSigns[r.sign]].join(' '),r.kind,r.sign,r.form]);
 list(top,index,({item:r,i})=>row('triggerCase/'+i,'#'+i,title(r.act),place(r.article,r.path)+' · '+tgNames[r.kind]+(r.form==='plain'?'':' · '+tgForms[r.form]),tgSigns[r.sign],r.sign==='optional'),
  'Act, article, condition or entry',{...tgSigns,written:'In writing',prior:'In advance',priorWritten:'Prior written form',...tgNames});
}
function triggerCase(id,source){
 const root=source===true,data=root?ob:tg;
 const r=at(data.rules,id);
 if(!r)return root?obligations():triggers();
 const [ru,kk]=data.paths[r.act],modes={positive:{yes:'Condition must hold'},absent:{no:'Absence must be established'},dispensed:{waive:'No need to establish the event'},optional:{no:'Absence must be established',waive:'No need to establish the event'}};
 const writing=['written','priorWritten'].includes(r.form),advance=['prior','priorWritten'].includes(r.form);
 main.innerHTML=head((root?'Article condition ':'Condition ')+id+' · '+place(r.article,r.path)+(r.note==='1'?' · Article note':''),title(r.act),tgNames[r.kind]+' · '+tgSigns[r.sign]+' · '+tgForms[r.form])+
 '<p>'+file(ru+'#L'+r.line,'Russian line '+r.line)+(r.kkLine!=='0'?' · '+file(kk+'#L'+r.kkLine,'Kazakh line '+r.kkLine):'')+'</p>'+
 '<div class="line caseForm">'+field('tgMode','Confirmed reading',{open:'Unconfirmed',...modes[r.sign]},'open')+tgInput('Base','Scope and remaining facts')+tgInput('Event',tgNames[r.kind])+
 (writing?tgInput('Written','In writing'):'')+(advance?tgInput('Prior','In advance'):'')+'</div>'+
 '<p class="callout" id="tgOut" role="status"></p>'+
 '<p>Evidence of absence and a waiver have different effects. If a condition is waived, its evidence does not affect this test. If absence is required, missing information leaves the question open.</p>'+
 '<p class="note">Check the full provision. Russian sentence '+h(r.first)+'–'+h(r.last)+' · Cue '+h(r.cue)+'–'+h(r.after)+' · Context after the cue '+h(r.start)+'–'+h(r.stop)+'. Character offsets start at zero and exclude the end. The context window can include more words than the legal condition.</p>'+
 '<p>'+(root?local('obligations','Article conditions and costs'):local('triggers','All conditional readings'))+' · '+local('consent','Compare five examples')+'</p>';
 function solve(){
   const mode=$('#tgMode').value,out=$('#tgOut');
   if(mode==='open'){out.textContent='Withheld. Confirm the wording and scope first.';return;}
   const event=tgMeet(tgValue('Event'),writing?tgValue('Written'):2,advance?tgValue('Prior'):2);
   out.textContent=tgStates[tgMeet(tgValue('Base'),mode==='waive'?2:mode==='no'?[0,2,1,3][event]:event)]+' · This branch only';
 }
 main.oninput=solve;solve();
}
function consent(){
 const routes=[
 ['Ordinary transfer','38(2–3)',2378,'z394','z589','Assume the change qualifies as a transfer, no exception applies and the required documents are in order. The rule calls for the worker’s consent.'],
 ['Secondment','40(4)',2380,'z1031','z1665','Confirm the parties’ written consent and the required supplemental agreement. Other restrictions remain separate.'],
 ['Transfer during downtime','42(1–2)',2382,'z406','z603','Assume a temporary transfer within the period of downtime. Consent is waived. Health restrictions still matter. Pay is addressed separately in paragraph 2.'],
 ['Move within the same role','45(1)',2385,'z410','z607','Assume a qualifying change of workplace or equipment within the specified role and location. Pay and its conditions must be preserved.'],
 ['Renaming or restructuring','45(2)',2387,'z411','z608','The named changes can proceed without consent if the worker’s conditions of employment remain unchanged.']];
 main.innerHTML=head('Labour Code · Five different situations','When does a transfer require consent?',
  'Keep the facts fixed and switch from an ordinary transfer to a transfer during downtime. An absent signature and a waived requirement answer different questions.')+
 '<div class="line caseForm">'+field('tcRoute','Situation',Object.fromEntries(routes.map((x,i)=>[i,x[0]])),'0')+
 field('tcRead','Source and reading',{yes:'Confirmed for this example',no:'Unconfirmed'},'yes')+'</div>'+
 '<p id="tcText"></p><p class="callout" id="tcOut" role="status"></p>'+
 '<div class="line caseForm">'+tgInput('Scope','Scope and remaining facts','2')+tgInput('Consent','Relevant consent','1')+tgInput('Writing','Written form','0')+
 tgInput('Health','No medical contraindication','2')+tgInput('Terms','Required terms preserved','0')+'</div>'+
 '<p id="tcSource"></p><p class="note">Disabled fields do not enter the selected test. Only this branch is evaluated. Article 41 and other possible exceptions require a separate review.</p>'+
 '<p>'+local('triggers','Browse all conditions')+' · '+local('microfinance','See the experience test')+'</p>';
 function solve(){
  const i=Number($('#tcRoute').value),[,ref,id,ru,kk,caption]=routes[i];
  const vals=['Consent','Writing','Health','Terms'].map(tgValue),used=[[0,2],[0,1],[2],[3],[3]][i];
  ['Consent','Writing','Health','Terms'].forEach((key,j)=>{$('#tg'+key).disabled=!used.includes(j)});
  $('#tcText').textContent='Article '+ref+' · '+caption;
  $('#tcOut').textContent=$('#tcRead').value!=='yes'?'Withheld. Confirm the source and reading.':
    tgStates[tgMeet(tgValue('Scope'),...used.map(j=>vals[j]))]+' · '+(i>=2?'Consent waived':i===1?'Written consent required':'Consent required');
  $('#tcSource').innerHTML=tgOfficial('K1500000414','rus',ru,'Russian text')+' · '+tgOfficial('K1500000414','kaz',kk,'Kazakh text')+' · '+local('triggerCase/'+id,'Condition '+id);
 }
 main.oninput=solve;solve();
}

function microfinance(){
 const M='Z1200000056',F='Z030000474_',A='Z2600000352',B='Z2600000259';
 const pair=(a,b,c)=>tgOfficial(a,'rus',b,'Russian')+' · '+tgOfficial(a,'kaz',c,'Kazakh');
 const input=(id,label,v)=>'<label>'+h(label)+'<input type="number" id="'+id+'" min="0" step="1" value="'+v+'"></label>';
 main.innerHTML=head('Microfinance · Article 14(5)','Did changing 9 to 7 fix the reference?',
  'Both versions changed the number. The Russian sentence still points to “this article”. The Kazakh sentence names Article 9-4 of another law. Both destinations exist, and they concern different questions.')+
 '<div class="mfDest">'+table(['Reading','Destination','What it covers'],[
 [tgOfficial(M,'rus','z3659','Russian'),tgOfficial(M,'rus','z3672','Microfinance · 14(7)'),'Years of experience for specific roles'],
 [tgOfficial(M,'kaz','z672','Kazakh'),tgOfficial(F,'kaz','z2623','Financial supervision · 9-4(7)'),'A waiting period before reappointment']])+'</div>'+
 '<details><summary>See both amendments</summary><p>Act 259 of 16 January 2026 used 9 in both versions. '+pair(B,'z2105','z2105')+
 '.</p><p>Item 20(8) in Act 352 of 23 July 2026 changed 9 to 7. Replaying both edits reproduced the two saved consolidated paragraphs. '+pair(A,'z283','z286')+
 '.</p><p>The '+local('citationGroup/8304','earlier snapshot')+' ends at paragraph 8. A literal reading points outside the article in Kazakh. These tests do not decide which interpretation controls.</p></details>'+
 '<h2>Test Article 14(7)</h2><p>This example uses the local experience requirement. A head needs at least three years, including one in management. A member or chief accountant needs two years.</p>'+
 '<div class="line caseForm">'+field('mfScope','Local scope',{yes:'Confirmed for this example',no:'Unconfirmed'},'yes')+
 field('mfOrg','Organization',{m:'Microfinance organization',c:'Credit partnership',p:'Pawnshop'},'m')+
 field('mfRole','Role',{h:'Head of a listed body',m:'Member of a listed body',a:'Chief accountant'},'h')+
 input('mfTotal','Completed years',3)+input('mfMgmt','Of which in management',0)+'</div>'+
 '<p id="mfOut" class="callout" role="status"></p><p class="note">The management years are part of total experience. The exemption applies only to this experience test. Other appointment and licence requirements remain open.</p>'+
 '<p>Article 14(7) · '+pair(M,'z3672','z674')+' · '+local('consent','Compare consent rules')+'</p>';
 function solve(){
  const y=$('#mfTotal').valueAsNumber,m=$('#mfMgmt').valueAsNumber,head=$('#mfRole').value==='h';
  const msg=$('#mfScope').value!=='yes'?'Withheld. Confirm the local reading.':
   !Number.isSafeInteger(y)||!Number.isSafeInteger(m)||m<0||y<0||m>y?'Withheld. Enter whole years with management experience no greater than total experience.':
   $('#mfOrg').value!=='m'?'Exempt from this experience test.':
   (head?y>=3&&m>=1:y>=2)?'Passes this experience test.':head&&y>=3?'Falls short. At least one year must be in management.':'Falls short of the minimum experience.';
  $('#mfOut').textContent=msg;
 }
 main.oninput=solve;solve();
}


const ob=E.obligations;
const obNames={liability:'Liability applies',noLiability:'No liability',release:'Release from liability',noRelease:'No release on this ground',joint:'Joint liability',secondary:'Secondary liability',refund:'Reimbursement',noRefund:'No reimbursement',free:'No specified charge',paid:'Charge applies',self:'Own expense',budget:'Public funds',funded:'Named source of funds',condition:'Article condition'};
function obligations(){
 const top=head('294 acts · 3,708 locations','Who pays, and on what terms?',
 'Find an explicit statement about liability, reimbursement or cost. Article conditions also cover text outside numbered paragraphs.')+
 '<p>'+local('jointDebt','Compare three ways of sharing a debt')+' · '+local('triggers','Conditions inside numbered provisions')+'</p>'+
 '<details><summary>What was checked?</summary><p>Of 5,731 expressions, 3,297 have a proposed reading about liability or cost, 885 are conditions and 1,549 were set aside. The reader must establish the parties, scope, date and any exceptions. A fee waiver covers only the charge named in the text. Language links are suggestions based on numbering.</p></details>';
 const index=entries(ob.rules,(r,i)=>[[i,r.act,title(r.act),r.article,r.path,obNames[r.action],tgNames[r.kind],r.note==='1'?'note':''].join(' '),r.action,r.index==='-1'?'root':'numbered',r.note==='1'?'note':'']);
 list(top,index,({item:r,i})=>row('obligation/'+i,'#'+i,title(r.act),place(r.article,r.path)+(r.note==='1'?' · Article note':'')+(r.action==='condition'?' · '+tgNames[r.kind]:''),obNames[r.action]),
 'Act, article or reading',{root:'Article text',numbered:'Numbered provision',note:'Article note',...obNames});
}
function obligation(id){
 const r=at(ob.rules,id);
 if(!r)return obligations();
 if(r.action==='condition')return triggerCase(id,true);
 const [ru,kk]=ob.paths[r.act];
 main.innerHTML=head('Reading '+id+' · '+place(r.article,r.path)+(r.note==='1'?' · Article note':''),title(r.act),'Proposed reading · '+obNames[r.action])+
 '<p>'+file(ru+'#L'+r.line,'Russian line '+r.line)+(r.kkLine!=='0'?' · '+file(kk+'#L'+r.kkLine,'Kazakh line '+r.kkLine):'')+'</p>'+
 '<div class="line caseForm">'+field('obCheck','Parties and meaning',{open:'Unconfirmed',yes:'Checked against the text'},'open')+
 tgInput('OScope','Scope and date')+tgInput('OApply','All other conditions and exceptions')+'</div>'+
 '<p class="callout" id="obOut" role="status"></p>'+
 '<p>A refusal to release a person from liability on one ground leaves the underlying liability question open. A funding source alone tells us nothing about a fee charged to a user.</p>'+
 '<p class="note">Russian sentence '+h(r.first)+'–'+h(r.last)+' · Expression '+h(r.cue)+'–'+h(r.after)+'. Offsets start at zero and exclude the end. This test determines no amount or penalty.</p><p>'+local('obligations','Browse all readings')+'</p>';
 function check(){
   const s=tgMeet(tgValue('OScope'),tgValue('OApply'));
   $('#obOut').textContent=$('#obCheck').value!=='yes'?'Withheld. Check the reading first.':s===2?obNames[r.action]+' · Within the stated assumptions':'Withheld. Combined evidence · '+tgStates[s];
 }
 main.oninput=check;check();
}
function jointDebt(){
 const amount=(key,label,v)=>'<label>'+label+'<input inputmode="numeric" maxlength="18" id="db'+key+'" value="'+v+'"></label>';
 const choices={ordinary:'Equal shares by default',enterprise:'Business debt by default',agreedJoint:'Joint by law or agreement',agreedSecondary:'Secondary by law or agreement',openIssue:'Unresolved'};
 const yesNo={yes:'Yes',no:'No'};
 const sources=['286','287','288','289'].map(n=>'Art. '+n+' · '+['ru','kk'].map(lang=>{
   const x=ob.evidence.find(r=>r.article===n&&r.language===lang);
   return tgOfficial(x.act,lang==='ru'?'rus':'kaz',x.anchor,lang==='ru'?'RU':'KK');
 }).join(' ')).join(' &nbsp; ');
 main.innerHTML=head('Civil Code · Articles 286–289','How much can one debtor owe?','Change the example to see how much one debtor can be asked to pay and what happens if a co-debtor falls short.')+
 '<div class="line caseForm">'+amount('D','Original principal (₸)',300000)+amount('N','Debtors, including the payer',3)+'</div>'+
 '<h2>What can the creditor claim?</h2><div class="line caseForm">'+field('dbBasis','Applicable rule',choices,'enterprise')+field('dbScope','Rule and exceptions checked?',yesNo,'yes')+
 amount('P','Amount already credited (₸)',80000)+field('dbUnmet','Demand on primary debtor unmet?',yesNo,'no')+'</div>'+
 '<p class="callout" id="dbOut" role="status"></p><p class="note" id="dbNote"></p>'+
 '<h2>What if one debtor paid it all?</h2><p>This separate example starts again with the full original principal. Assume joint liability and equal internal shares. One other debtor contributes only the amount below.</p>'+
 '<div class="line caseForm">'+field('dbFull','One debtor paid all principal?',yesNo,'yes')+field('dbEqual','Joint debt and equal shares checked?',yesNo,'yes')+amount('Q','Co-debtor reimbursed (₸)',40000)+'</div>'+
 '<p class="callout" id="dbBack" role="status"></p><p>When a share is unpaid, the original payer takes part in the redistribution. The creditor has already received the whole principal.</p>'+
 '<p class="note">Example facts are preselected. Only divisible principal in a single currency is considered. Enter whole tenge. Fractions are exact. Interest, enforcement, rounding, set-off and other exceptions are outside the example.</p><p>'+sources+'</p><p>'+local('obligations','Browse liability and cost provisions')+'</p>';
 const input=k=>$('#db'+k).value;
 const value=k=>/^\d{1,18}$/.test(input(k))?BigInt(input(k)):null;
 const fmt=(x,y=1n)=>{
   let a=x,b=y;
   while(b){[a,b]=[b,a%b]}
   return '₸'+(x/a).toLocaleString('en-US')+(y===a?'':'/'+(y/a).toLocaleString('en-US'));
 };
 function solve(){
   const d=value('D'),n=value('N'),p=value('P'),q=value('Q'),basis=input('Basis'),eq=basis==='ordinary',sub=basis==='agreedSecondary';
   const out=$('#dbOut'),back=$('#dbBack');
   $('#dbUnmet').disabled=!sub;
   $('#dbNote').textContent=eq?'Credit only payments against this debtor’s own share.':'Credit all payments against this one principal, regardless of payer.';
   if(d===null||n===null||d===0n||n<2n){out.textContent=back.textContent='Enter a positive principal and at least two debtors.';return}
   if(input('Scope')!=='yes'||basis==='openIssue')out.textContent='Withheld. Establish the applicable rule and exceptions first.';
   else if(p===null||p*(eq?n:1n)>d)out.textContent='Invalid credit. Check the amount against the applicable balance.';
   else if(sub&&(p===d||input('Unmet')!=='yes'))out.textContent=p===d?'No remaining principal.':'Withheld. Establish an unmet demand on the primary debtor.';
   else out.textContent='Up to '+(eq?fmt(d-p*n,n):fmt(d-p))+(eq?' from this debtor.':sub?' from the secondary debtor.':' from any one joint debtor. The balance is shared.');
   if(input('Full')!=='yes'||input('Equal')!=='yes')back.textContent='Withheld. This example requires a sole full payer and confirmed equal shares.';
   else if(q===null||q*n>d)back.textContent='Enter a contribution from zero through one share of '+fmt(d,n)+'.';
   else back.textContent='Original share '+fmt(d,n)+'. After the contribution of '+fmt(q)+', each of the remaining '+(n-1n).toLocaleString('en-US')+' bears '+fmt(d-q,n-1n)+', including the original payer.';
 }
 main.oninput=solve;solve();
}

const cl=E.clemency;
const clTypes={release:'Release',reduce:'Reduction',member:'Listed category',procedure:'Procedure',terminate:'Proceedings',exclude:'Exclusion',start:'Commencement'};
const clWhere=r=>r.year+' · Article '+r.article+(r.item==='0'?'':'('+r.item+')');
const clSources=r=>['ru','kk'].map(l=>{
 const x=cl.sources.find(p=>p.act===r.act&&p.article===r.article&&p.item===r.item&&p.language===l);
 const word=l==='ru'?'Russian':'Kazakh';
 return file(x.file+'#L'+x.line,word+' line '+x.line)+' · '+official(x.act,'Adilet',l==='ru'?'rus':'kaz');
}).join(' &nbsp; ');
const clTerms={cap36:'Term ≤ 36 months',cap60:'Term ≤ 60 months',cap72:'Term ≤ 72 months',half:'At least half served',third:'At least one third served',near:'Less than six months left'};
const clLabels={listed:'In an Article 1 category',lesser:'Minor or medium gravity offence',custody:'Custodial sentence',negligent:'Offence by negligence',serious:'Serious offence',firstCustody:'First custodial sentence',halfReading:'Half served under the confirmed reading',ssr232:'Former code · Article 232',ssr233:'Former code · Article 233',ssr236:'Former code · Article 236',charge3:'Covered charge with up to three years',charge5:'Covered charge with up to five years',atMostOnePrior:'At most one prior custodial conviction',settlement96:'Transfer category in 1996 Article 7',settlement99:'Transfer category in 1999 Article 7',above50:'Older than 50',above55:'Older than 55',above60:'Older than 60',cutArticle:'Cited reduction article',servedArticle:'Cited article about time served',published:'Official publication established',TB:'Tuberculosis',disability12:'Group I or II disability',disabledChild12:'Child with Group I or II disability',dependentDisabledChild12:'Dependent child with Group I or II disability'};
const clName=k=>clTerms[k]||clLabels[k]||k.replace(/([a-z])([A-Z0-9])/g,'$1 $2').replaceAll('_',' · ').replace(/^./,v=>v.toUpperCase());
function clemency(){
 const top=head('Historical laws · 1996, 1999 and 2000','Where did Article 15 go?',
 'Article 15 of the 1996 amnesty law cuts the unserved portion by half. Article 34 sets the date for measuring that portion but names only Articles 12–14 and 17.')+
 '<div class="clTiming">'+table(['Year','Reduction articles','Timing rule','Absent from list'],cl.timing.filter(t=>t.kind==='unserved').map(t=>{
   const all=cl.rules.filter(r=>r.year===t.year&&r.cut&&r.item==='0'),miss=all.filter(r=>!t.targets.split(' ').includes(r.article));
   const timing=cl.rules.find(r=>r.year===t.year&&r.article===t.article);
   return [t.year,all.map(r=>local('historicCase/'+r.id,r.article)).join(' · '),local('historicCase/'+timing.id,'Art. '+t.article)+' → '+t.targets.split(' ').join(', '),miss.map(r=>local('historicCase/'+r.id,'Art. '+r.article)).join(', ')||'None']
 }))+'</div>'+
 '<p>The 1996 list is the same in Russian and Kazakh. The missing reference leaves a question about the date. It does not establish an error in the law or decide an individual case.</p>'+
 '<p>'+local('historicCase/21','Test 1996 Article 15')+' · '+local('historicCase/64','Compare 1999 Article 14')+' · '+local('historicCase/88','Why “listed” matters')+'</p>'+
 '<details><summary>How the parser lost a whole article</summary><p>The 2000 Russian page combines '+local('historicCase/107','Article 25(2)')+', '+local('historicCase/108','25(3)')+' and '+local('historicCase/109','Article 26')+' in one paragraph. The Kazakh page separates them. Three text ranges recover the distinction without counting one physical address three times.</p></details>'+
 '<h2>Explore the readings</h2><p>These are local tests under hypothetical facts, including historical laws. Dates, scope and exceptions require separate confirmation.</p>';
 list(top,entries(cl.rules,(r,i)=>[[clWhere(r),r.effect,r.terms,i].join(' '),r.action,r.year]),
  ({item:r,i})=>row('historicCase/'+i,'#'+i,clWhere(r),r.effect,clTypes[r.action]),'Year, article or consequence',
  {1996:'1996',1999:'1999',2000:'2000',...clTypes});
}
function historicCase(id){
 const r=at(cl.rules,id);
 if(!r)return clemency();
 const branches=r.terms.split('|').map(v=>v.split(' '));
 const named=Array.from(new Set(branches.flat().filter(k=>!clTerms[k])));
 const timed=r.cut||branches.flat().some(k=>clTerms[k]);
 const prev=r.unless?r.unless.split(' '):[];
 const clock=cl.timing.find(t=>t.year===r.year&&t.kind==='unserved');
 const target=cl.timing.find(t=>t.year===r.year&&t.article===r.article);
 const ex=r.year==='2000'&&r.article==='4',tail=r.year==='2000'&&r.ruLine==='202';
 const nbox=(k,label,v)=>'<label>'+label+'<input id="hc'+k+'" value="'+v+'" inputmode="numeric" maxlength="6"></label>';
 main.innerHTML=head('Historical reading · '+clTypes[r.action],clWhere(r),r.effect)+
 '<p>'+clSources(r)+'</p>'+
 (target?'<p>Express references · '+target.targets.split(' ').join(', ')+'</p>':'')+
 (r.action==='start'?'<p>'+local('start/458','Test the general commencement rule')+'</p>':'')+
 (tail?'<p>The same Russian line holds three provisions. This span runs from '+r.ruFirst+' to '+r.ruLast+' in normalized text, counting from zero and excluding the end. Compare '+[107,108,109].map(i=>local('historicCase/'+i,clWhere(cl.rules[i]))).join(' · ')+'.</p>':'')+
 (ex?'<p>Article 1 combines membership in a listed category with an offence condition. In this example the person is listed, yet Article 1 as a whole does not apply. Set Article 1 to Established below to test the other reading.</p>':'')+
 '<p>Example facts are preselected. Establish at least one line in full.</p><ul>'+branches.map(seq=>'<li>'+seq.map(k=>h(clName(k))).join(' + ')+'</li>').join('')+'</ul>'+
 '<div class="line caseForm">'+(timed?nbox('Total','Total months',60)+nbox('Served','Months served',ex?30:10):'')+
 tgInput('HScope','Scope and all remaining conditions','2')+named.map(k=>tgInput('H'+k,clName(k),'2')).join('')+'</div>'+
 (prev.length?'<h2>Does an earlier article apply?</h2><p>Each named article must be ruled out. Unknown evidence keeps the question open.</p><div class="line caseForm">'+prev.map(j=>tgInput('HP'+j,'Article '+j,'1')).join('')+'</div>':'')+
 '<p class="callout" id="hcResult" role="status"></p><p id="hcReason"></p>'+
 '<p class="note">This test covers the displayed branch only. It assumes the entered facts have the meaning required by the text. Other legal grounds and exceptions remain separate. No rounding or final eligibility decision is made.</p><p>'+local('clemency','Compare the three laws')+'</p>';
 function solve(){
   const out=$('#hcResult'),reason=$('#hcReason');
   reason.textContent='';
   const get=k=>/^\d{1,6}$/.test($('#hc'+k).value)?Number($('#hc'+k).value):NaN;
   const d=timed?get('Total'):1,s=timed?get('Served'):0;
   if(!(d>0&&s>=0&&s<=d)){out.textContent='Enter a positive term and months served between zero and that term.';return}
   const numTest={cap36:d<=36,cap60:d<=60,cap72:d<=72,third:s*3>=d,half:s*2>=d,near:d-s<6};
   const fact=k=>clTerms[k]?(numTest[k]?2:1):tgValue('H'+k);
   const localTests=branches.map(seq=>tgMeet(...seq.map(fact)));
   const any=2*Number(localTests.some(k=>k>=2))+Number(localTests.every(k=>k%2===1));
   const v=tgMeet(tgValue('HScope'),any,...prev.map(j=>[0,2,1,3][tgValue('HP'+j)]));
   out.textContent=tgStates[v]+(v===2?' · '+r.effect:' · No conclusion from this branch');
   if(v!==2||!r.cut)return;
   if(!clock.targets.split(' ').includes(r.article)){
     reason.textContent='Date unresolved. Article '+clock.article+' does not name Article '+r.article+'. The calculation at commencement is withheld.';return
   }
   const [a,b]=r.cut.split('/').map(Number),rem=d-s;
   const show=x=>x%b?x+'/'+b:String(x/b);
   reason.textContent='Article '+clock.article+' names this reduction. Assuming '+rem+' months unserved at commencement, remove '+show(rem*a)+' months and retain '+show(rem*(b-a))+' months.';
 }
 main.oninput=solve;solve();
}

const tr=E.treaties,byTreaty=new Map(tr.rules.map(r=>[r.act,r]));
const treatyType={ratification:'Ratification',accession:'Accession',denunciation:'Denunciation'};
const treatyStatus={singleDifference:'Single dates differ',differentLists:'Date lists differ',reordered:'Order differs',sameOrder:'Same dates',incomplete:'Incomplete dates',oneSided:'One language only',neither:'No direction recognized',differentAction:'Directions differ'};
const treatyNames={Z980000271_:'Kazakhstan–Kyrgyzstan VAT agreement',Z960000021_:'Asian Development Bank education loan',Z980000240_:'Economic Cooperation Organization status agreement',Z980000286_:'Employment Policy Convention',Z080000071_:'Exchange of notes on the NATO liaison officer',Z090000130_:'Optional Protocol to the Covenant on Civil and Political Rights',Z2300000197:'Protocol on Kyrgyzstan’s accession to the Eurasian Economic Union'};
const treatyName=r=>treatyNames[r.act]||treatyType[r.category]+' · '+r.act;
const treatyFlag=r=>['singleDifference','differentLists','differentAction'].includes(r.comparison);
const treatySource=(r,l)=>{
 const fileName=r[l+'_file'],a=r[l+'_first'],b=r[l+'_last'];
 if(!fileName)return 'No archived file';
 return file(fileName+(a?'#L'+a+(a===b?'':'-L'+b):''),a?'Line '+a+(a===b?'':'–'+b):'Inspect file');
};
function treaties(){
 const top=head('1,164 archive records · Outside numbered coverage','Do the two languages name the same dates?',
 'Four records give different single dates. Two more mention different sets of dates. Another 64 contain the same dates in a different order.')+
 '<p>'+local('vatAgreement','Try the eight-day example')+' · '+local('treaty/291','See a false alarm')+' · '+local('catalogue','All 3,778 identifiers')+'</p>'+
 '<details><summary>What do these comparisons mean?</summary><p>In 936 records the scanner recognized a direction in both languages. It found one language in 224 records and neither in four. The index checks the domestic instruction only. Confirm the exact instrument, qualifications and any reservations in the linked texts.</p><p>Dates in the instruction can refer to different events or earlier instruments. Reordering preserves duplicate dates. A difference is a review prompt. This check cannot establish an international obligation or its status.</p></details>';
 const input=entries(tr.rules,(r,i)=>[[i,r.act,treatyName(r),R.catalog[r.act]?.[0],r.ru_dates,r.kk_dates].join(' '),r.category,r.comparison,treatyFlag(r)?'review':'']);
 input.sort((a,b)=>Number(treatyFlag(b.item))-Number(treatyFlag(a.item)));
 list(top,input,({item:r,i})=>row('treaty/'+i,'#'+i,treatyName(r),r.act+' · '+(r.ru_dates||'—')+' / '+(r.kk_dates||'—'),treatyStatus[r.comparison],treatyFlag(r)),
 'Identifier, title or date',{review:'Six date differences',...treatyType,...treatyStatus});
}
function treaty(id){
 const r=at(tr.rules,id);
 if(!r)return treaties();
 const note={Z980000271_:'The Russian direction says 10 February 1997. The Kazakh direction and the execution lines in both attached texts say 18 February. Test how the two dates affect the provisional threshold.',
 Z960000021_:'The Kazakh direction says 27 April 1996, but a heading of the attached loan in that same file gives 26 April. The Russian direction also gives 26 April.',
 Z980000240_:'The two texts give different September days for signing in Izmir. The comparison does not select the correct date.',
 Z980000286_:'The Russian version describes adoption in 1964. The Kazakh wording refers to signing in 1998. Establish whether the events are the same before drawing a conclusion.',
 Z080000071_:'The Brussels and Astana dates share the year 2007. The Russian text supplies it after the second date and the Kazakh text before the first. Both dates align once that year is applied to both.',
 Z090000130_:'The Russian direction includes a 1966 date referring to the Covenant. Both contain the 2007 signature date. The additional reference alone does not imply a conflict.',
 Z2300000197:'The Russian direction includes 19 April 2022 in addition to earlier dates. Check the surrounding instruments before comparing their legal effects.'}[r.act];
 main.innerHTML=local('treaties','← All directions')+head(r.act+' · '+treatyType[r.category],treatyName(r),treatyStatus[r.comparison])+
 table(['Language','Dates found','Source'],['ru','kk'].map(l=>[l==='ru'?'Russian':'Kazakh',h(r[l+'_dates']||'—'),treatySource(r,l)]))+
 (note?'<p>'+h(note)+'</p>':'')+
 (r.act==='Z980000271_'?'<p>'+local('vatAgreement','Compare the two dates in the agreement')+'</p>':'')+
 (r.act==='Z960000021_'?'<p>'+file(r.kk_file+'#L34','Kazakh loan heading')+'</p>':'')+
 '<p>'+official(r.act,'Russian text')+' · '+official(r.act,'Kazakh text','kaz')+' · '+local('source/'+r.act,'Archive titles')+'</p>'+
 '<h2>Check one direction</h2><div class="line caseForm">'+field('trLanguage','Text',{ru:'Russian',kk:'Kazakh'},'ru')+
 tgInput('TrScope','Edition, scope and qualifications')+tgInput('TrObject','Instrument identified')+'</div><p id="trResult" role="status" class="callout"></p>'+
 '<p class="note">A domestic direction does not supply the dates of exchange, entry into force or withdrawal. Some date lists describe endpoints of ranges. A blank date means no complete date was recognized.</p>';
 function solve(){
  const action=r[$('#trLanguage').value+'_action'];
  $('#trResult').textContent=!action?'No recognized direction in this version.':tgMeet(tgValue('TrScope'),tgValue('TrObject'))===2?
   treatyType[action]+' direction · Domestic text only':'Withheld. Confirm both inputs from the source.';
 }
 main.oninput=solve;solve();
}
function vatAgreement(){
 const r=byTreaty.get('Z980000271_');
 const evidence=(l,role)=>{
   const s=tr.sources.find(s=>s.act===r.act&&s.language===l&&s.role===role);
   return file(s.file+'#L'+s.line,'Line '+s.line)
 };
 const pair=role=>evidence('ru',role)+' · '+evidence('kk',role);
 main.innerHTML=head('Kazakhstan and Kyrgyzstan · VAT agreement','Eight days in February',
 'The Russian ratification clause names 10 February 1997. The Kazakh clause and both attached execution lines give 18 February. Article 5 ties provisional application to signature.')+
 table(['Passage','Russian','Kazakh'],[['Domestic instruction','10 Feb · '+treatySource(r,'ru'),'18 Feb · '+treatySource(r,'kk')],['Agreement as executed','18 Feb · '+evidence('ru','execution'),'18 Feb · '+evidence('kk','execution')]])+
 '<p>'+local('treaty/'+r.id,'Compare the record')+' · '+official(r.act,'Adilet')+'</p>'+
 '<h2>Does the assumed date matter?</h2><div class="line caseForm">'+stInput('vaDay','Test date','1997-02-14')+stInput('vaExchange','Assumed exchange date')+'</div>'+
 '<p class="callout" role="status" id="vaTime"></p><p id="vaForce"></p>'+
 '<p>The signature tests disagree from 10 through 17 February inclusive. The separate entry-into-force test requires an exchange of instruments. An editorial note reports entry on 18 December 1998. The example leaves the exchange date open.</p>'+
 '<h2>What tax rule would apply?</h2><div class="line caseForm">'+field('vaType','Object',{goods:'Goods',works:'Works',services:'Services'},'goods')+
 field('vaSide','Direction',{export:'Export',import:'Import'},'export')+tgInput('VaScope','Covered movement and applicable law','2')+
 '</div><p role="status" id="vaTax" class="callout"></p><p>For covered transactions between the parties, the exporting side applies zero VAT. The importing side uses its own legislation. The customs collection provision specifically concerns goods.</p>'+
 '<h2>Other conditions</h2><div class="line caseForm">'+tgInput('VaParties','Dispute between the parties')+tgInput('VaIssue','Interpretation or application issue')+'</div>'+
 '<p id="vaDispute" role="status"></p><div class="line caseForm">'+tgInput('VaWrite','Written notice to the other party')+tgInput('VaEarly','At least six months in advance')+
 tgInput('VaPaid','Financial and other obligations settled')+'</div><p id="vaLeave" role="status"></p>'+
 '<details><summary>Read the sources · Russian then Kazakh</summary>'+table(['Passage','Source links'],[
 ['Art. 1 · Destination principle',pair('1b')],['Art. 1 · Finance ministries',pair('1c')],['Art. 2 · Export',pair('2')],['Art. 3 · Import',pair('3.1')],
 ['Art. 4 · Disputes',pair('4')],['Art. 5 · Exchange',pair('5.1')],['Art. 5 · Signature',pair('5.2')],['Art. 5 · Departure',pair('5.3')],['Language clause',pair('interpretation')],['Editorial note',pair('notice')]])+'</details>'+
 '<p class="note">Historical wording and hypothetical inputs only. The language clause concerns interpretation of the agreement. This example does not establish the present tax regime, the actual exchange date or whether the agreement remains in force.</p>';
 function solve(){
   const d=$('#vaDay').value,x=$('#vaExchange').value;
   const reach=y=>d>=y?'reached':'before';
   $('#vaTime').textContent=!stNext(d,0)?'Enter a valid date.':'10 February assumption · '+reach(r.ru_dates)+' / 18 February assumption · '+reach(r.kk_dates);
   $('#vaForce').textContent=!stNext(d,0)?'':!x?'Exchange date unknown.':!stNext(x,0)?'Invalid exchange date.':'Exchange threshold · '+reach(x);
   $('#vaTax').textContent=tgValue('VaScope')!==2?'Withheld. Check coverage.':$('#vaSide').value==='export'?'Zero rate on the export.':"Importer’s domestic rules apply."+
    ($('#vaType').value==='goods'?' Customs collects VAT on the goods.':'');
   const result=(label,keys)=>label+' · '+tgStates[tgMeet(...keys.map(k=>tgValue('Va'+k)))];
   $('#vaDispute').textContent=result('Consultations and negotiations by the finance ministries',['Parties','Issue']);
   $('#vaLeave').textContent=result('Listed withdrawal conditions',['Write','Early','Paid']);
 }
 main.oninput=solve;solve();
}

function headingRules(){
 const top=head('Four acts · 35 articles','When the heading contains the rule',
 'These articles have no separately parsed body. Their openings carry the operative text. Explore the selected conditions or check the historical budget figures.')+
 '<p>'+local('headingCase/22','Check the 1993 deficit')+' · '+local('clemency','Other historical readings')+'</p>';
 list(top,entries(E.headingReadings,(r,i)=>[[i,title(r.act),r.article,r.act,r.kind,r.reading].join(' '),r.kind]),
 ({item:r,i})=>row('headingCase/'+i,'#'+i,r.reading,title(r.act)+' · Article '+r.article,r.kind),
 'Act, article or consequence',Object.fromEntries([...new Set(E.headingReadings.map(r=>r.kind))].map(t=>[t,clName(t)])));
}
function headingCase(id){
 const r=at(E.headingReadings,id);
 if(!r)return headingRules();
 const branches=r.condition.split('|').map(x=>x.split(' '));
 const names=Array.from(new Set(branches.flat()));
 main.innerHTML=local('headingRules','← Heading readings')+head('Article '+r.article+' · '+r.kind,title(r.act),r.reading)+
 '<p>'+link(r.source,'Russian source line '+r.line)+' · '+official(r.act)+'</p>'+
 (r.thousandRubles?'<p class="callout">'+num(r.thousandRubles)+' thousand rubles · Historical budget amount</p>':'')+
 (id==='22'?'<h2>Do the numbers agree?</h2><p>Article 1 lists revenue of 1,990,704,829 and expenditure of 2,420,332,074 in thousands of rubles. The difference of 429,627,245 equals both the deficit ceiling and the credit here in Article 40. Actual disbursement would require separate evidence.</p>':'')+
 '<p>Check the full article and confirm at least one line.</p><ul>'+branches.map(v=>'<li>'+v.map(k=>h(clName(k))).join(' + ')+'</li>').join('')+'</ul>'+
 '<div class="line caseForm">'+tgInput('DhScope','Scope and remaining conditions')+names.map(k=>tgInput('Dh'+k,clName(k))).join('')+'</div>'+
 '<p id="dhOut" class="callout" role="status"></p><p>Permission alone does not guarantee a benefit. Award categories require a separate merits assessment. A liability marker supplies no penalty amount.</p>';
 function solve(){
   const items=branches.map(v=>tgMeet(...v.map(k=>tgValue('Dh'+k))));
   const any=2*Number(items.some(k=>k>=2))+Number(items.every(k=>k%2===1));
   $('#dhOut').textContent=tgStates[tgMeet(tgValue('DhScope'),any)]+' · Selected reading';
 }
 main.oninput=solve;solve();
}
const enList=E.enumerations;
const enRoles={definition:'Definition',exception:'Exception',forbidden:'Prohibition',outside:'Exclusion',mandatory:'Duty',permitted:'Permission',power:'Competence',grounds:'Ground or condition',qualification:'Qualifying factor',purpose:'Purpose or principle',content:'Content or document',method:'Method',member:'Inclusion',activity:'Function'};
const enQuestions={definition:'The described case meets the definition',exception:'This exception defeats the stated basis',forbidden:'The prohibited limb occurred',outside:'The stated exclusion applies',mandatory:'This required item is missing',permitted:'The selected permission applies',power:'The matter falls within the specified competence',grounds:'This ground is present',qualification:'The qualifying factor is present',purpose:'The stated aim or principle is engaged',content:'The specified element is present',method:'The specified method is used',member:'The case falls in the stated category',activity:'The specified function is engaged'};
enList.rules.forEach(([a,n,p,i,j],k)=>{
 scopeLinks.set([a,n,i].join(':'),'limb/'+k);
 if(j!=='-1'&&!scopeLinks.has([a,n,j].join(':')))scopeLinks.set([a,n,j].join(':'),'limb/'+k);
});
function enumerations(){
 list(head('277 acts · 4,297 opening clauses','What does the opening clause change?',
 'Search 18,522 items with a candidate reading. Each test uses the whole opening clause and one numbered item. Review the sources before choosing facts.')+
 '<p>'+local('oilClause','Why one version has 17 exceptions and the other has 18')+' · '+local('coverage','Coverage')+'</p>',
 entries(enList.rules,([a,n,p,i,j,s,t,r],k)=>[[a,title(a),n,p,enRoles[r],k].join(' '),r]),
 ({item:[a,n,p,i,j,s,t,r],i:k})=>row('limb/'+k,place(n,p),title(a),a+' · Lines '+s+' and '+t,enRoles[r]),
 'Act title, number or position',enRoles);
}
function limb(id){
 const rec=at(enList.rules,id);
 if(!rec)return enumerations();
 const [a,n,p,i,j,s,t,r]=rec,path=enList.paths[a],choices={0:'Unknown',1:'Evidence against',2:'Evidence for',3:'Disputed'};
 main.innerHTML=local('enumerations','← All items')+head(enRoles[r]+' · '+place(n,p),title(a),'Read the opening clause and the full item together. Check the date, surrounding paragraphs, exceptions and whether this item can operate independently.')+
 '<p>'+file(path+'#L'+s,'Opening clause · '+s)+' · '+file(path+'#L'+t,'Item · '+t)+' · '+file(path+'#L'+s+'-L'+t,'Full passage')+' · '+official(a)+'</p>'+
 '<div class="line">'+field('confirmLimb','Source and reading',{no:'Needs review',yes:'Confirmed for this test'},'no')+field('limbScope','All other conditions',choices,0)+field('limbFact',r==='mandatory'?'Required step performed':r==='definition'?'Definition criteria met':'Item matches the facts',choices,0)+'</div>'+
 '<h2>'+h(enQuestions[r])+'</h2><p class="callout" id="limbResult" role="status"></p><p>A negative result concerns only this item. It cannot establish the opposite conclusion for the full article. Unknown and disputed evidence remain separate.</p>'+
 (a==='Z1800000167'&&n==='6'?local('oilClause','Test the additional exception →'):'');
 function calc(){
  const s=+$('#limbScope').value,f=+$('#limbFact').value,x=r==='mandatory'?[0,2,1,3][f]:f;
  const v=(s&x&2)|((s|x)&1);
  $('#limbResult').textContent=$('#confirmLimb').value==='yes'?['Insufficient evidence','Evidence against this reading','Supported under the selected assumptions','Conflicting evidence'][v]:'Review the source and confirm the reading first.';
 }
 for(const el of main.querySelectorAll('select'))el.onchange=calc;
 calc();
}
function oilClause(){
 const src='Z1800000167',am='Z2600000259';
 const linkTo=(lang,dir,year,id,n,label)=>file(lang+'/'+dir+'/'+year+'/'+id+'.md#L'+n,label);
 const links=(lang,dir,n,m)=>linkTo(lang,dir,2018,src,n,'Archived list')+' · '+linkTo(lang,dir,2026,am,m,'Amendment');
 const checks=['Currency transaction','Both parties resident','In Kazakhstan','Between shippers','Mutual monetary settlement','Products transported by trunk oil pipeline','Statutory quality bank mechanism'];
 main.innerHTML=local('enumerations','← All list items')+head('Act 167-VI · Article 6(1)','The eighteenth exception','The archived Kazakh text stops at item 17. A note points to the amendment that adds item 18. Both languages on Adilet include the additional item.')+
 table(['Archive','Snapshot','Items','Evidence'],[['Kazakh','5 Mar 2026','17',links('kk','zandar',345,6309)],['Russian','7 Sep 2026','18',links('ru','zakony',319,6305)]])+
 '<p>'+link('https://old.adilet.zan.kz/rus/docs/Z1800000167/compare/kaz','Compare both languages on Adilet')+' · '+official(am,'Act 259-VIII')+'</p>'+
 '<h2>When does adding item 18 matter?</h2><p>Hold the first 17 exceptions fixed and switch only the additional exception. The example starts with all its conditions met. Change one to compare the outcomes.</p>'+
 '<div class="line">'+checks.map((s,i)=>field('oil'+i,s,{yes:'Yes',no:'No'},'yes')).join('')+field('earlierOil','An earlier exception applies',{yes:'Yes',no:'No'},'no')+'</div>'+
 '<div id="oilOutput" aria-live="polite"></div><p>This tests one prohibition under supplied facts. It cannot determine an effective date, resolve the other amendments or establish whether a transaction is lawful.</p>';
 function calc(){
  const facts=checks.map((_,i)=>$('#oil'+i).value==='yes');
  const a=facts.slice(0,3).every(Boolean)&&$('#earlierOil').value==='no',b=a&&!facts.slice(3).every(Boolean);
  const label=v=>v?'Prohibition survives this list':'This basis does not establish a prohibition';
  $('#oilOutput').innerHTML=table(['Controlled comparison','Result'],[['First 17 only',label(a)],['With item 18',label(b)]])+'<p class="callout">'+(a!==b?'Item 18 changes this result.':'Same result under both assumptions.')+'</p>';
 }
 for(const el of main.querySelectorAll('select'))el.onchange=calc;
 calc();
}

function render(){
 main.oninput=null;
 const [k,a,b,c]=(location.hash.slice(1)||'home').split('/');
 const route={home,enumerations,limb,oilClause,vatAgreement,treaties,treaty,headingRules,headingCase,clemency,historicCase,jointDebt,obligations,obligation,microfinance,consent,triggers,triggerCase,citationGroups,citationGroup,trainees,verbLimits,procedures,procedureCase,recount,ballotCheck,carveouts,exceptionCase,signedVAT,rotation,mutual,modalities,modalCase,numbering,changes,edit,cargo,insurance,conjunction,paired,pairTest,sharedText,starts,start:startCase,petition,editions,parents:parentList,bound,reporting,indices,plates,mci,mcis:mciIndex,zones,spending,transfers,identity,filings,filing,priority,bank,housing,revision,ages,age,scientist,pensions,duplicates,duplicate,affiliates,vat,scopes:scopeIndex,scope,care,restrictions,restriction,percent,percentage,percentages,ombudsman,ends,openings,amnesty,tax,excise,oil,profit,votes,ballot,commission,deal,company,coverage,act,refs,ref:reference,calendar,labour,lab,budgets,budget,years:()=>fiscal('years'),sums:()=>fiscal('sums'),skips:()=>fiscal('skips'),publications,pub:imprint,browse,entry,catalogue,source,method,land,debt,teachers};
 const current=({enumerations:'browse',limb:'browse',oilClause:'home',vatAgreement:'home',treaties:'catalogue',treaty:'catalogue',headingRules:'browse',headingCase:'browse',clemency:'home',historicCase:'home',jointDebt:'home',obligations:'browse',obligation:'browse',microfinance:'home',consent:'home',triggers:'browse',triggerCase:'browse',citationGroups:'browse',citationGroup:'browse',trainees:'home',verbLimits:'home',procedures:'browse',procedureCase:'browse',recount:'home',ballotCheck:'home',carveouts:'browse',exceptionCase:'browse',signedVAT:'tax',rotation:'home',mutual:'home',modalities:'browse',modalCase:'browse',numbering:'home',changes:'home',edit:'home',cargo:'home',insurance:'home',conjunction:'home',paired:'browse',pairTest:'browse',sharedText:'home',starts:'publications',start:'publications',petition:'publications',editions:'home',reporting:'home',parents:'browse',bound:'browse',indices:'budgets',plates:'tax',mci:'coverage',mcis:'coverage',zones:'home',spending:'budgets',transfers:'budgets',identity:'home',filing:'browse',filings:'browse',priority:'home',bank:'coverage',housing:'refs',revision:'refs',ages:'coverage',age:'coverage',scientist:'home',pensions:'home',affiliates:'home',duplicates:'refs',duplicate:'refs',vat:'tax',scope:'browse',scopes:'browse',care:'home',restrictions:'browse',restriction:'browse',percent:'home',percentage:'coverage',percentages:'coverage',ombudsman:'home',ends:'coverage',openings:'coverage',amnesty:'coverage',excise:'tax',oil:'tax',profit:'tax',commission:'votes',company:'votes',deal:'votes',ballot:'votes',act:'coverage',ref:'refs',lab:'labour',budget:'budgets',years:'budgets',sums:'budgets',skips:'budgets',pub:'publications',entry:'browse',source:'catalogue',land:'home',debt:'home',teachers:'home'})[k]||k;
 $('nav').innerHTML=Object.entries(nav).map(([id,text])=>`<a href="#${id}" ${current===id?'aria-current="page"':''}>${text}</a>`).join('');
 (has(route,k)?route[k]:home)(a,b,c);
 window.scrollTo(0,0);$('nav [aria-current]')?.scrollIntoView({block:'nearest',inline:'nearest'});
 document.title=(main.querySelector('h1')?.innerText||'Kazakhstan law')+' · kz-law-lean';
}
window.addEventListener('hashchange',render);render();
})();
