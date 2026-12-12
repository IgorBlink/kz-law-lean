'use strict';
const $=s=>document.querySelector(s);
const {summary:S,hits,questions,catalog,edges,direct}=window.report;
const T=S.labour;
const esc=s=>String(s??'').replace(/[&<>"']/g,c=>'&#'+c.charCodeAt(0)+';');
const format=n=>n.toLocaleString('ru-RU');
const full=(s='')=>String(s).toLowerCase().replaceAll('ё','е');
const status={'gap':'Пробел','contradiction':'Конфликт','special':'Частное правило','dominated':'Более строгая общая норма','ordered-by-text':'Явное исключение','consistent':'Совместимо'};
const kinds={'level-slip':'Другой уровень','excluded':'Исключено','missing-unit':'Нет пункта','unit-in-gap':'Разрыв нумерации','missing-article':'Нет статьи'};
const names={must:'Обязательно',mustNot:'Запрещено',may:'Разрешено',mayNot:'Можно не делать',floor:'Нижняя граница',ceiling:'Верхняя граница'};
const sources={same:'Текст совпал',different:'Различия в тексте',unavailable:'Нет сопоставления','not-indexed':'Номер не найден в индексе','found-in-other':'Номер есть во второй версии'};
const scope={'in-force':'Структура в Lean',catalogue:'Дополнительный акт',repealed:'Помечен утратившим силу'};
const urls=(id,lang='rus')=>'https://adilet.zan.kz/'+lang+'/docs/'+encodeURIComponent(id);
const external=(url,label)=>'<a target="_blank" rel="noreferrer" href="'+esc(url)+'">'+esc(label)+' ↗</a>';
const actURL=id=>external(urls(id),'Әділет · '+id);
const place=(n,p)=>(n==='body'?'Текст акта':n.startsWith('annex')?'Приложение'+(n==='annex0'?'':' '+esc(n.slice(5))):'Ст. '+esc(n))+(p?' · '+esc(p):'');
const row=(href,index,title,sub,tag='',bad=false)=>'<a class="row" href="#'+esc(href)+'"><code>'+esc(index)+'</code><div><b>'+esc(title)+'</b><small>'+esc(sub)+'</small></div><span class="'+(bad?'bad':'tag')+'">'+esc(tag)+' ↗</span></a>';
const remember={};
const opts=(o,label)=>'<option value="">'+esc(label)+'</option>'+Object.entries(o).map(([v,t])=>'<option value="'+esc(v)+'">'+esc(t)+'</option>').join('');
const back=(tab,title)=>'<a href="#'+tab+'">← '+title+'</a>';
const tabs={publications:['Даты публикаций',report.publication.length],powers:['Ссылки и полномочия',report.dependencies.length],teachers:['Оплата замещения',''],constitution:['Конституция',''],grounds:['Банкротство',''],subjects:['Определения и условия',report.subjects.length],gates:['Условия',report.gates.length],sanctions:['Санкции',report.sanctions.length],operating:['Операционные сутки',''],timing:['Первый день',''],deadlines:['Интервалы',report.windows.count],exchange:['Обмен товара',''],clauses:['Предложения',report.clauseCounts.entries],sources:['Сверка',report.sourceCounts.total],atlas:['Покрытие',S.acts_in_force],repeats:['Повторы',report.siblingCounts.pairs],travel:['Детский билет',''],business:['ИП и самозанятые',''],lists:['Перечни',S.lists.groups+S.conditions.groups],amend:['Поправки',S.overrides.notes],dates:['Сроки',S.time.boundaries],refs:['Ссылки',hits.length],tax:['Ставки НК',334],links:['Связи',edges.length],terms:['Термины',report.shared.length],family:['Пособие',''],lab:['Трудовой кодекс',questions.length],acts:['Каталог',S.catalog],ops:['Фрагменты',phrases.length],method:['Методика','']};
const panel=$('#panel');
function list(key,entries,filters,placeholder,draw,blurb=''){
  const st=remember[key]??={text:'',page:0,filters:[]};
  panel.innerHTML=blurb+'<div class="bar"><input id="query" type="search" placeholder="'+esc(placeholder)+'" aria-label="Поиск">'+filters.map(([f,label])=>'<select aria-label="'+esc(label)+'">'+opts(f,label)+'</select>').join('')+'</div><div class="count" aria-live="polite"></div><div id="items"></div><div class="pages"><button id="prev">← Назад</button><small></small><button id="next">Дальше →</button></div>';
  const search=$('#query'),sels=[...panel.querySelectorAll('.bar select')];
  search.value=st.text;sels.forEach((s,i)=>s.value=st.filters[i]||'');
  let data;
  const render=()=>{
    const per=24,max=Math.ceil(data.length/per);
    st.page=Math.max(0,Math.min(st.page,max-1));
    $('.count').textContent='Показано '+format(data.length)+' из '+format(entries.length);
    $('#items').innerHTML=data.slice(st.page*per,(st.page+1)*per).map(draw).join('')||'<p>Совпадений нет. Измените поиск или фильтры.</p>';
    $('.pages').hidden=max<=1;$('.pages').style.display=max<=1?'none':'flex';
    $('.pages small').textContent=(st.page+1)+' / '+max;
    $('#prev').disabled=!st.page;$('#next').disabled=st.page+1>=max;
  };
  const filter=(reset=true)=>{
    if(reset)st.page=0;st.text=search.value;st.filters=sels.map(s=>s.value);
    const tokens=full(st.text.trim()).split(/\s+/);
    data=entries.filter(e=>st.filters.every((v,i)=>!v||(Array.isArray(e.f[i])?e.f[i].includes(v):e.f[i]===v))&&tokens.every(t=>e.s.includes(t)));
    render();
  };
  search.oninput=()=>filter();sels.forEach(s=>s.onchange=()=>filter());
  $('#prev').onclick=()=>{st.page--;render();scrollPanel()};$('#next').onclick=()=>{st.page++;render();scrollPanel()};filter(false);
}
function scrollPanel(){$('#nav').scrollIntoView({block:'start'})}
const matched=h=>h.source==='same'&&h.target==='same';
const rank=q=>['contradiction','gap','special','dominated','ordered-by-text','consistent'].indexOf(q.status);
const reg=Object.entries(catalog).sort((a,b)=>Number(!!articles[b[0]])-Number(!!articles[a[0]])||a[1][0].localeCompare(b[1][0],'ru'));
const refs=hits.map(h=>({h,s:full(Object.values(h).join(' ')),f:[h.verdict,matched(h)?'yes':'no']})).sort((a,b)=>(b.h.index==='24')-(a.h.index==='24')||Number(matched(b.h))-Number(matched(a.h)));
const lab=questions.map(q=>({q,s:full([q.id,q.about,...q.measures,...q.provs.flat()].join(' ')),f:[q.status,q.provs.length>1?'many':'one']})).sort((a,b)=>rank(a.q)-rank(b.q));
function reference(h){
  const article=(stem,label)=>{
    const id=h[stem+'_act'],file=h[stem==='citing'?'source_path':'target_path'];
    return '<section><div class="cap">'+label+'</div><h3>'+place(h[stem+'_article'],h[stem+'_unit'])+'</h3><b>'+esc(h[stem+'_title'])+'</b><p>'+esc(h[stem+'_heading']||'Заголовок отсутствует в снимке')+'</p><p class="note">Снимок '+esc(h[stem+'_captured'])+'</p>'+actURL(id)+(file?' · '+external('https://github.com/lexifina/kazakhstan-law/blob/2c50249bf73b75efd94902e7e641f8d0b2831c7b/'+file,'Другой снимок'):'')+'</section>';
  };
  panel.innerHTML=back('refs','Все ссылки')+'<div class="detail"><small>№ '+h.index+' · '+esc(h.verdict)+'</small><h2>'+kinds[h.verdict]+'</h2><div class="split">'+article('citing','Откуда')+article('cited','Куда')+'</div><blockquote>…'+esc(h.words)+'…</blockquote>'+
  '<h3>'+esc(h.review)+'</h3><p>'+esc(h.comment)+'</p>'+
  (h.index==='29'?'<a href="#tax">Проверить возраст и год регистрации ↗</a>':'')+
  (h.index==='24'?'<p>В статье 439 после расчёта дохода идут строки формулы, а затем пункт 2. Нумерации 3) внутри пункта 1 нет. '+external('https://www.gov.kz/org/kgd-akmola/documents/details/1084149?lang=ru','Текст на gov.kz')+'</p><code>KzLaw.Checks.tax510</code>':'')+
  '<h3>Сверка с архивом Lexifina</h3><p>Цитата — '+sources[h.source].toLowerCase()+'. Целевая статья — '+sources[h.target].toLowerCase()+'.</p><p class="note">Проверка относится к структуре снимка. Расхождение может объясняться датой, разметкой или ссылкой на прежний кодекс.</p><code>KzLaw/Faults/F'+Math.floor((+h.index-1)/40)+'.lean</code></div>';
}
const demos={'Cross.RotationPregnant':[1,30,8,0,0,1,0],'Cross.SeasonStoppage':[1,15,1,0],'Ch06.MinorHours':[13],'Ch22.Service':[1,50],'Ch07.Maternity':[0,0,1,1],'Cross.SeasonResign':[1,0,1,0,0],'Ch04b.Extend':[2,0,1,0,1,0,0,0],'Ch06.Weekly':[15,0,0],'Supplement.Balance':[1,5]};
function test(code,x){
  let pos=0;
  function go(){
    const op=code[pos++];
    if(op===0)return true;
    if(op===1||op===2){const v=x[code[pos++]],k=code[pos++];return op===1?v<k:v>=k}
    if(op===5)return !go();
    if(op!==3&&op!==4)throw Error('bad operator');
    const a=go(),b=go();return op===3?a&&b:a||b
  }
  const ok=go();if(pos!==code.length)throw Error('trailing terms');return ok
}
function question(q){
 const v=demos[q.id]||q.measures.map(()=>0);
 const phrase=r=>names[r[4]]||({value:'Значение ',max:'Не более ',min:'Не менее '}[r[4]]+r[5]);
 const show=r=>'<p><b>'+phrase(r)+'</b><br>'+place(r[0],r[1])+' · '+esc(r[2])+'</p>';
 panel.innerHTML=back('lab','Все вопросы')+'<div class="detail"><small>'+esc(q.id)+' · '+status[q.status]+'</small><h2>'+esc(q.about)+'</h2>'+
 '<div class="split"><div><h3>Условия</h3><p class="note">Для признаков укажите 1 или 0. Для чисел — целое значение. Можно менять условия.</p>'+
 (q.measures.map((m,i)=>'<label class="cond">'+esc(m)+'<input type="number" required min="0" max="999999999" step="1" value="'+v[i]+'"></label>').join('')||'<p>Нет входных параметров.</p>')+'</div><div id="answer" aria-live="polite"></div></div>'+
 '<p class="note">Показана исходная модель вопроса. Выбранные значения могут не встречаться вместе. Симулятор в браузере повторяет условия Lean и не выносит юридических решений.</p>'+
 (q.note?'<p>'+esc(q.note)+'</p>':'')+'<details><summary>Все правила ('+q.provs.length+')</summary>'+q.provs.map(show).join('')+'</details>'+actURL('K1500000414')+'</div>';
 const inputs=[...panel.querySelectorAll('input')];
 function run(){
  if(inputs.some(i=>!i.validity.valid)){$('#answer').textContent='Нужны неотрицательные целые значения.';return}
  const x=inputs.map(i=>i.valueAsNumber),answers=q.provs.filter(r=>test(r[3],x));
  const ops=answers.map(r=>r[4]),has=s=>ops.includes(s);
  const lower=Math.max(0,...answers.filter(r=>['min','value'].includes(r[4])).map(r=>r[5]));
  const upper=Math.min(Infinity,...answers.filter(r=>['max','value'].includes(r[4])).map(r=>r[5]));
  const clash=lower>upper||has('mustNot')&&(has('may')||has('must'))||has('must')&&has('mayNot');
  $('#answer').innerHTML=(clash?'<h3 class="bad">Ответы несовместимы</h3>':answers.length?'<h3>Применимые правила</h3>':'<h3>Нет ответа в модели</h3><p>Отсутствие ответа не означает разрешения или запрета.</p>')+answers.map(show).join('')
 }
 inputs.forEach(i=>i.oninput=run);run()
}
function browse(id){
 const [title,state,date,kk,verb]=catalog[id];
 const data=(articles[id]||[]).map(([n,t,l,count])=>({n,t,count,s:full(n+' '+t),f:[String(l)]}));
 let intro=back('acts','Каталог')+'<h2>'+esc(title)+'</h2><p>'+scope[state]+' · '+actURL(id)+' · RU '+date+(kk?' · '+external(urls(id,'kaz'),'KK '+kk):'')+'</p>';
 intro+=srcWarning(id)+entryClause(id);
 if(!data.length){panel.innerHTML=intro+(state==='catalogue'?'<p>'+(verb?'Формула в начале документа — «'+esc(verb)+'».':'Вводная формула не распознана.')+'</p>':'')+'<p>Отдельные статьи этого документа не включены в основную модель.</p>';return}
 const c=direct[id]||{},incoming=edges.filter(e=>e[4]===id).length,outgoing=edges.filter(e=>e[0]===id).length;
 intro+='<p>Нумерованные позиции · частичная модель '+format(c['manual-partial']||0)+' · по вводной строке '+format(c['list-rule']||0)+' · связь с перечнем '+format(c.relation||0)+' · по предложению '+format(c.clause||0)+' · по сроку '+format(c['time-window']||0)+' · санкции '+format(c.sanction||0)+' · условия '+format(c.gate||0)+' · определения с условиями '+format(c.subject||0)+' · зависимости '+format(c.dependency||0)+' · только фраза '+format(c.fragment||0)+' · повтор номера '+format(c['ambiguous-path']||0)+' · без модели '+format(c.unmodelled||0)+' · исключено '+format(c.excluded||0)+'</p>';
 if(Object.hasOwn(report.depPaths,id))intro+='<p><a href="#powers/'+id+'">Все ссылки на источники и полномочия ↗</a></p>';
 if(report.publication.some(r=>r[0]===id))intro+='<p><a href="#imprint/'+id+'">Даты публикаций ↗</a></p>';
 if(Object.hasOwn(report.atlas,id))intro+='<p><a href="#atlas/'+id+'">Покрытие по пунктам и подпунктам ↗</a></p>';
 if(report.gates.some(r=>r.act===id))intro+='<p><a href="#gates/'+id+'">Условия и исключения по этому акту ↗</a></p>';
 if(['K1400000226','K1400000235'].includes(id))intro+='<p><a href="#sanctions/'+id+'">Санкции по этому кодексу ↗</a></p>';
 if(Object.hasOwn(report.windowFiles,id))intro+='<p><a href="#deadlines/'+id+'">Интервалы по этому акту ↗</a></p>';
 const numLists=allLists.filter(g=>g.act===id).length;
 if(numLists)intro+='<p><a href="#lists/'+id+'">Перечни этого акта · '+numLists+' ↗</a></p>';
 if(incoming+outgoing)intro+='<p><a href="#links/'+id+'">Ссылки между актами · входят '+incoming+' · выходят '+outgoing+' ↗</a></p>';
 list(id,data,[[{'1':'В структуре','0':'Исключённые'},'Все статусы']],'Номер или заголовок статьи',e=>'<div class="row"><code>'+place(e.n,'')+'</code><div>'+esc(e.t||'Без заголовка')+'</div><span>'+(e.f[0]==='1'?e.count+' пунктов и подпунктов':'Исключена')+'</span></div>',intro)
}
// Executable illustration of KzLaw.Tables. Use integer arithmetic throughout.
// The client is tested against Lean examples; it is not a proof checker.
const localDate=iso=>iso.split('-').reverse().join('.');
const dateSource='https://www.gov.kz/org/kgd-akmola/documents/details/1084149?lang=ru';
const archive='https://github.com/LawCodex/kz/blob/9f09e0847651bbee25e5ffb88db2cc112ab3c5d4/';
function entryClause(id){
 const record=report.timeline.triggers[id];
 if(!record||record[0]!=='candidate')return '<p class="note">Общее правило начала действия не определено этим разбором. Уточните по акту и его переходным положениям.</p>';
 const [,line,k,arg,qual,text,proof,offset]=record;
 const labels={fixed:'Названная дата · '+localDate(arg),publication:'Требуется дата опубликования',
    afterDays:'После опубликования должно пройти календарных дней · '+arg,
    afterMonths:'Требуется дата окончания периода в месяцах · '+arg,signing:'Требуется дата подписания'};
 return '<div class="box"><div class="cap">Фрагмент о начале действия</div><h3>'+esc(labels[k])+'</h3><p>«'+esc(text)+'»'+(qual==='1'?' · формулировка продолжается':'')+'</p>'+
   '<small>Строка '+esc(line)+' в источнике · '+esc(proof)+' · '+esc(offset)+'</small><p class="note">Дата в вводном положении не определяет применимость отдельных статей. Для этого нужно проверить исключения, изменения и официальное опубликование.</p></div>';
}
let chosenDay='2027-01-01';
function dateDemo(){
 const T=report.timeline,day=chosenDay;
 const fault=T.clashes.find(r=>r.act==='K2500000214'&&r.article==='337'&&r.path==='2/13');
 const taxStart=T.triggers[fault.act][3], conflict=day>=fault.from&&day<fault.until_exclusive;
 const verdict=stop=>day<taxStart?'До общей даты начала':day<stop?'Срок ещё не истёк':'Срок истёк';
 const state=b=>b.qualifier?'partial':(b.direction==='start'?day<b.day:day>=b.day)?(b.direction==='start'?'future':'ended'):'passes';
 const labels={future:'Ещё до начала',ended:'Срок истёк',passes:'Граница пройдена',partial:'Только часть текста'};
 const entries=T.bounds.map(b=>({b,s:full([b.act,catalog[b.act][0],b.source_article,b.source_unit,b.article,b.path,b.day,b.qualifier].join(' ')),f:[state(b),b.act]}));
 const affected=entries.filter(e=>e.f[0]==='future'||e.f[0]==='ended');
 const keys=new Set(affected.map(e=>e.b.index));
 const links=new Set(T.edges.filter(e=>keys.has(e.boundary)).map(e=>e.theorem+'/'+e.offset));
 const names={K2500000214:'Налоговый кодекс',K2500000171:'Бюджетный кодекс',K2500000178:'Водный кодекс',K2300000224:'Социальный кодекс',K1400000226:'Уголовный кодекс'};
 function reading(id){
   const r=T.bounds[Number(id)];
   return '<section><div class="cap">Статья '+r.source_article+' · '+r.source_unit.replace('/',' пп. ').replace(/^2/,'п. 2')+'</div><h3>До '+localDate(r.day)+'</h3><b>'+verdict(r.day)+'</b></section>';
 }
 const sources=T.traces.map(r=>external(archive+(r.language==='ru'?'ru/kodeksy/':'kk/kodekster/')+r.act+'.md#L'+r.physical_line,
    r.language.toUpperCase()+' · '+r.path)).join(' · ');
 const blurb='<section class="detail calendar"><div class="cap">Налоговый кодекс · ст. 337 · п. 2 · ч. 1 · пп. 13</div>'+
  '<h2>Когда заканчивается срок одной нормы?</h2>'+
  '<p>В пункте 2 статьи 848 для одного и того же подпункта названы две даты. Речь о вознаграждении по банковскому вкладу для указанной в тексте организации. Обе даты есть и в примечаниях к статье 337.</p>'+
  '<div class="dateControls"><label>Проверить на <input type="date" id="onDay" value="'+day+'" min="1900-01-01" max="9999-12-31"></label>'+
  ['2026-12-31','2027-01-01','2028-12-31','2029-01-01'].map(date=>'<button type="button" data-date="'+date+'" aria-pressed="'+(date===day)+'">'+localDate(date)+'</button>').join('')+'</div>'+
  '<div class="split readings">'+reading(fault.early_row)+reading(fault.late_row)+'</div>'+
  '<p id="dateAnswer" class="'+(conflict?'bad':'')+'"><b>'+(conflict?'Ответы расходятся.':'Оба срока дают одинаковый ответ на эту дату.')+'</b> Расхождение длится '+fault.days+' день, с 01.01.2027 по 31.12.2028 включительно.</p>'+
  '<p class="note">Слово «до» исключает названную дату. Сравниваются две записи независимо друг от друга. Модель не определяет приоритет и налоговые последствия.</p>'+
  '<p>'+external(dateSource,'Текст на gov.kz')+' · '+sources+'</p><small>KzLaw.Timeline.disagreement · KzLaw.Timeline.noSingleStop</small></section>'+
  '<details><summary>Почему расхождение дат не всегда означает коллизию</summary>'+
  '<p>В Трудовом кодексе статья 204 называет разные даты для всего акта и пяти изменений. Кодекс введён с начала 2016 года. В статьях 1, 26, 30, 57 и 60 перечисленные редакции действуют с начала 2017 года. '+external('https://www.gov.kz/org/adilet-bko/documents/details/475615?lang=ru','Статья 204')+'</p>'+
  '<p>В примечаниях найдено '+format(S.notices.count)+' указаний о начале действия. По дате и номеру удалось связать '+format(S.notices.lookup.unique)+' с документом. В '+format(S.notices.labels.agrees)+' случаях совпадает общее условие начала действия. Это не проверка всех редакций.</p></details>'+
  '<h2>Что меняется на '+localDate(day)+'?</h2>'+
  '<p id="dateCounts">Из '+T.bounds.length+' границ в пяти кодексах '+keys.size+' исключают выбранную дату для целой статьи или нумерованной позиции. Связанных с ними ссылок в графе · '+links.size+'. Ещё '+(T.bounds.length-S.time.whole)+' границ затрагивают только части текста.</p>'+
  '<p class="note">Проверяются только указанные границы. Они не доказывают, что норма действовала или не действовала во всех редакциях. Ссылка на будущую или прежнюю норму может быть намеренной.</p>';
 function draw({b,f}){
  const qualifier=b.qualifier.replace(/paragraph/g,'абз. ').replace(/part/g,'ч. ');
  const refs=T.edges.filter(e=>e.boundary===b.index);
  const item='<b>'+names[b.act]+' · '+place(b.article,b.path)+(qualifier?' · '+esc(qualifier):'')+'</b>'+
     '<small>Основание · '+place(b.source_article,b.source_unit)+' · '+(b.direction==='start'?'с ':'до ')+localDate(b.day)+' · запись '+b.index+'</small>';
  return '<div class="row"><div>'+item+(refs.length?'<details><summary>Адресов в графе · '+refs.length+'</summary>'+
     refs.map(x=>'<small>'+(x.side==='source'?'Источник':'Цель')+' · '+esc(x.theorem)+' · '+esc(x.offset)+'</small>').join('')+'</details>':'')+
     '</div><span class="'+(keys.has(b.index)?'bad':'tag')+'">'+labels[f[0]]+'</span></div>';
 }
 list('dates',entries,[[labels,'Все состояния'],[names,'Все кодексы']],'Статья, кодекс, путь или дата',draw,blurb);
 function choose(iso){
   if(!iso||iso===day)return;
   chosenDay=iso;
   dateDemo();
 }
 $('#onDay').onchange=ev=>{if(ev.target.validity.valid)choose(ev.target.value)};
 for(const button of panel.querySelectorAll('[data-date]'))button.onclick=()=>choose(button.dataset.date);
}

function termsDemo(){
 const names={act:'акт',chapter:'глава',paragraph:'параграф',unspecified:'область не определена'};
 const items=report.shared.map(([name,count,entries])=>({name,count,entries,
    s:full([name,...entries.map(e=>catalog[e[0]][0]+' '+e[0])].join(' ')),f:[count===1?'equal':'different']}));
 const draw=({name,count,entries})=>{
   const variants=[...new Set(entries.map(e=>e[4]))];
   const rows=entries.map(([a,n,p,scope,hash,m,r])=>'<p><b>Текст '+(variants.indexOf(hash)+1)+'</b> · <a href="#act/'+esc(a)+'">'+esc(catalog[a][0])+'</a> · '+place(n,p)+' · '+names[scope]+' · '+esc(m)+'/'+esc(r)+'</p>').join('');
   return '<details><summary>'+esc(name)+' <small> · формулировок '+count+' · позиций '+entries.length+'</small></summary>'+rows+'</details>';
 };
 list('terms',items,[[{different:'Текст различается',equal:'Одинаковый текст'},'Все формулировки']],'Например, финансовый год',draw,
   '<div class="caseLinks"><a href="#glossary">Все 6 893 определения ↗</a><a href="#operating">Два определения в одной статье ↗</a></div><h2>Один термин в нескольких актах</h2><p>Выделено '+format(S.definitions.candidates)+' возможных определений в '+S.definitions.acts+' актах. У '+S.definitions.different+' общих терминов различается написание определений. Проверьте предмет и область действия. Разный текст может иметь одинаковый смысл.</p><p class="note">Откройте термин. Номер текста обозначает совпадение формулировок внутри этой группы после нормализации пробелов и снятия конечной точки или точки с запятой. Буква D и номер указывают на модуль Lean и позицию с нуля.</p>');
}
function familyDemo(){
 panel.innerHTML='<div class="detail taxes"><div class="cap">Социальный кодекс · статьи 90 и 91</div><h2>Студент живёт отдельно. Его учитывать?</h2>'+
 '<p>В семье трое несовершеннолетних дома. Четвёртый живёт в другом городе и учится очно. Меняйте возраст и условия, чтобы увидеть, когда срабатывает пункт 8 статьи 90.</p>'+
 '<div class="split"><div><label>Остальные дети, уже учтённые в семье<input id="siblings" type="number" min="0" max="99" value="3" required></label>'+
 '<label>Возраст рассматриваемого ребёнка<input id="memberAge" type="number" min="0" max="99" value="22" required></label>'+
 '<label><input id="home" type="checkbox"> Живёт вместе с семьёй</label><label><input id="studies" type="checkbox" checked> Учится очно по подходящей программе, обучение ещё идёт</label>'+
 '<label><input id="excluded" type="checkbox"> Уже учтён у другого родителя или находится на полном гособеспечении</label></div><output id="award"></output></div>'+
 '<p>Предполагаем, что заявитель постоянно живёт в Казахстане, имеет гражданство РК и представил все документы. Дети относятся к перечисленным в пункте 3 категориям, родительские права сохранены. Каждый ребёнок учитывается один раз.</p>'+
 '<p>Проверяем только первоначальное назначение за полный месяц. Перерасчёты, сроки обращения и приостановление выплаты не включены. Сумма показана в МРП без округления.</p>'+
 '<small>KzLaw.Family.livingAway · KzLaw.Family.exception_iff · '+external('https://www.gov.kz/org/astana-uzsp/documents/details/1060115?lang=ru','Источник')+'</small></div>';
 function update(){
  if(!$('#siblings').checkValidity()||!$('#memberAge').checkValidity()){$('#award').textContent='Введите целые числа от 0 до 99.';return}
  const age=$('#memberAge').valueAsNumber, siblings=$('#siblings').valueAsNumber, home=$('#home').checked;
  const adultStudent=age>=18&&age<23&&$('#studies').checked;
  const allowed=!$('#excluded').checked, included=allowed&&((age<18&&home)||adultStudent);
  const n=siblings+Number(included);
  const reason=!allowed?'Исключение по пунктам 3–4.':!included?'Этот ребёнок не входит в расчёт.':
    adultStudent&&!home?'Пункт 8 позволяет учесть очника отдельно от семьи.':'Ребёнок учтён.';
  const rate=n<4?'Меньше четырёх детей':(n<8?['16,03','20,04','24,05','28,06'][n-4]:String(n*4))+' МРП в месяц';
  $('#award').textContent=reason+'\nУчтено детей · '+n+'\n'+rate;
 }
 panel.querySelector('.taxes').oninput=update;
 update();
}

function taxDemo(){
 const D=window.report.schedules;
 panel.innerHTML='<div class="detail taxes"><div class="cap">НК · 334 строки ставок</div>'+
  '<h2>Где меняется результат?</h2><p>Проверьте соседние значения. Здесь действуют допущения модели. Итог до округления, без льгот и местных поправок.</p>'+
  '<section><h3>Один балл уменьшает ставку</h3><p>В трёх земельных таблицах из 301 перехода только один идёт вниз. Сравните баллы 46 и 47 для земель промышленности.</p>'+
  '<div class="split"><div><label>Земли<select id="zone"><option value="industry">Промышленность вне поселений</option><option value="steppe">Степь и сухая степь</option><option value="desert">Полупустыня и пустынные зоны</option></select></label>'+
  '<label>Балл бонитета<input id="score" type="number" step="1" min="0" max="101" value="46"></label></div><output id="landResult"></output></div>'+
  '<small>Ст. 576 и 578 · за гектар · KzLaw.Tables.landAudit</small></section>'+
  '<section><h3>Один тенге на границе 450 миллионов</h3>'+
  '<p>У одного собственника два объекта на 31 декабря. Оба в собственности весь год. Введите их налоговую стоимость в целых тенге. Для одного объекта оставьте второе поле пустым.</p>'+
  '<div class="split"><div><label>Первый объект<input id="first" inputmode="numeric" maxlength="22" value="225 000 000"></label>'+
  '<label>Второй объект<input id="second" inputmode="numeric" maxlength="22" value="225 000 000"></label></div><output id="amount"></output></div>'+
  '<p>При сумме до 450 млн включительно шкала применяется к каждому объекту. Выше порога в модели действует общая база. На одном объекте все 15 стыков шкалы сходятся.</p>'+
  '<small>Ст. 600, 602–604 · KzLaw.Tables.twoObjects</small></section>'+
  '<section><h3>Когда действует исключение для тягачей?</h3>'+
  '<p>В <a href="#ref/29">ссылке № 29</a> под пунктом 4 статьи 615 мы предполагаем строку 4 таблицы в пункте 3. Слово «до» читаем строго. Год выпуска учитывается в возрасте.</p>'+
  '<div class="split"><div><label>Категория<select id="vehicle"><option value="3">Седельный тягач N3</option><option value="2">M2, M3, N1–N3 без тягачей</option><option value="0">M1 электрический без гибрида</option><option value="1">M1 без электродвигателя</option></select></label>'+
  '<label>Возраст в годах<input id="age" value="6" type="number" min="1" max="150"></label>'+
  '<label>Год регистрации<input id="year" value="2027" type="number" min="2026" max="9999"></label>'+
  '<label class="permit"><input type="checkbox" id="permit" checked> Есть удостоверение допуска к международным автоперевозкам грузов</label></div><output id="charge"></output></div>'+
  '<small>Ст. 615 и 830 · по выбранной редакции · KzLaw.Tables.crossing</small></section>'+
  '<p class="note">Числа во всех 334 строках сопоставлены с казахской копией от 27 августа 2026 года. Русская копия от 10 сентября 2026 года. Проверка чисел не устанавливает смысловое равенство переводов.</p>'+
  '<p>'+external('https://www.gov.kz/org/kgd-akmola/documents/details/1084149?lang=ru','Публикация на gov.kz')+' · '+actURL('K2500000214')+'</p>'+
  '<p class="note">Примеры в браузере пересчитывает JavaScript по данным из тех же таблиц. Lean отдельно проверяет теоремы в репозитории. Перед практическим применением проверьте редакцию на нужную дату.</p></div>';
 const decimal=(x,d)=>{
   const digits=String(x<0n?-x:x).padStart(d+1,'0');
   const tail=digits.slice(-d).replace(/0+$/,'');
   return (x<0n?'−':'')+format(BigInt(digits.slice(0,-d)))+(tail?','+tail:'');
 };
 function property(x){
   const [l,,b,r]=D.property.find(([,h])=>h===null||x<=BigInt(h));
   return 10000n*BigInt(b)+(x-BigInt(l))*BigInt(r);
 }
 function portfolio(xs){
   const sum=xs.reduce((a,b)=>a+b,0n);
   return sum<=450000000n?[xs.reduce((a,b)=>a+property(b),0n),'по объектам']:
    [29466000000n+200n*(sum-450000000n),'совокупно'];
 }
 const num=id=>$(id).checkValidity()?$(id).valueAsNumber:NaN;
 function update(){
   const z=$('#zone').value, score=num('#score'),first=z==='industry'?0:1;
   const get=x=>D[z][Math.min(x,101)-first];
   const a=get(score),b=get(score+1);
   $('#landResult').textContent=Number.isNaN(score)?'Введите целый балл от 0 до 101.':
    a===undefined?'В таблице нет строки для нулевого балла.':
    (score>100?'Свыше 100':score+' балл. → '+(score===100?'свыше 100':score+1))+'\n'+decimal(a,2)+' → '+decimal(b,2)+' ₸/га\nИзменение '+decimal(b-a,2)+' ₸/га';
   const values=[$('#first').value,$('#second').value].map(s=>s.replace(/\s/g,''));
   if(!values[1])values.pop();
   if(!values.every(s=>/^\d{1,18}$/.test(s)))$('#amount').textContent='Введите целые неотрицательные суммы до 18 цифр.';
   else{
     const xs=values.map(BigInt),[x,m]=portfolio(xs);
     xs[xs.length-1]+=1n;
     const [y,n]=portfolio(xs);
     $('#amount').textContent=decimal(x,4)+' ₸ · '+m+'\nПри +1 ₸ к стоимости\n'+decimal(y,4)+' ₸ · '+n+'\nИзменение '+decimal(y-x,4)+' ₸';
   }
   const v=Number($('#vehicle').value),age=num('#age'),year=num('#year');
   const fee=D.registration[v].find(([l,h])=>l<=age&&(h===null||age<h));
   $('#charge').textContent=!fee||Number.isNaN(year)?'Проверьте возраст и год.':
    v===3&&age<7&&year<2028&&$('#permit').checked?'Ставка не применяется.\nДругие сборы не проверялись.':
    'Первичная регистрация\n'+decimal(fee[2],2)+' МРП';
 }
 panel.querySelector('.taxes').oninput=update;
 update();
}

function connections(id){
 if(!Object.hasOwn(catalog,id))id='';
 const entries=edges.filter(e=>!id||e[0]===id||e[4]===id).map(e=>({
   e,s:full([catalog[e[0]][0],catalog[e[4]][0],...e].join(' ')),f:[e[7],e[0]===id?'out':'in']
 }));
 const filters=[[{exact:'Точная цель',article:'Только статья'},'Все уровни']];
 if(id)filters.push([{out:'Исходящие',in:'Входящие'},'Оба направления']);
 const header=id?back('links','Все связи')+'<h2>'+esc(catalog[id][0])+'</h2>':
  '<h2>Какие акты ссылаются друг на друга?</h2><p>'+format(edges.length)+' проверенных ссылок между актами, '+S.pairs+' направленные пары. Внутренние ссылки здесь скрыты. Указана теорема Lean и позиция в списке с нуля.</p>';
 function end(a,n,p){return '<a href="#act/'+esc(a)+'">'+esc(catalog[a][0])+'</a> · '+place(n,p)}
 list('links/'+id,entries,filters,'Акт, статья, номер или теорема',({e})=>
   '<div class="row connection"><div>'+end(...e.slice(0,3))+' → '+end(...e.slice(4,7))+
   '<small>'+esc(e[8])+' · '+esc(e[9])+' · '+(e[7]==='exact'?'точная цель':'только статья')+'</small></div></div>',header);
}
const amLabels={article:'Есть статья',partial:'Часть текста',instrument:'Только акт',trigger:'Только срок',unresolved:'Требует разбора'};
const amReason={
 article:'Совпали условие, акт и статья в команде о поправке. В этой строке проверяется одна связь. Другие поправки могут менять результат.',
 partial:'Найдено указание на отдельные абзацы. Срок нельзя перенести на всю статью.',
 instrument:'Совпали срок и адресат поправки. Связь с конкретной статьёй требует проверки.',
 trigger:'Срок встречается среди исключений. Адресат пока не подтверждён.',
 unresolved:'Подходящее исключение этим разбором не найдено. Для разных формул может получиться один календарный день.'
};
function timeText(k,v){
 return ({fixed:localDate(v),publication:'Со дня публикации',afterDays:'После публикации · '+v+' дн.',afterMonths:'После публикации · '+v+' мес.',signing:'Со дня подписания'})[k]||'Нет даты';
}
function pinned(id,n,label){
 return external(archive+report.amendments.paths[id]+'#L'+n,label+' · '+n);
}
function amendmentDetail(i){
 const A=report.amendments;
 const [a,n,offset,article,id,k,v,level,e,m,count,proof,index]=A.overrides[i];
 const ex=A.exceptions[e],cmd=A.instructions[m];
 const pos=cmd?'Ст. 1 · п. '+cmd[1]+(cmd[2]!=='0'?' · пп. '+cmd[2]:''):'';
 let path='<section class="box"><div class="cap">01 / Примечание</div><h3>'+esc(catalog[a][0])+(article?' · ст. '+esc(article):'')+'</h3>'+
 '<p>'+pinned(a,n,'Строка')+' · символ '+esc(offset)+' · '+esc(timeText(k,v))+'</p></section>';
 if(ex)path+='<section class="box"><div class="cap">02 / Закон о поправках</div><h3>'+esc(id)+'</h3><p>'+pinned(id,ex[2],'Общее правило')+' · '+pinned(id,ex[3],'Исключение')+'</p></section>';
 if(cmd)path+='<section class="box"><div class="cap">03 / Адрес поправки</div><h3>'+esc(pos)+'</h3><p>'+pinned(id,cmd[4],'Заголовок')+
 (cmd[6]!=='0'?' · '+pinned(id,cmd[6],'Команда'):'')+(cmd[7]?' · указана ст. '+esc(cmd[7]):'')+'</p>'+
 (Number(count)>1?'<p>Показан первый из '+esc(count)+' вариантов связи на этом уровне.</p>':'')+'</section>';
 panel.innerHTML=back('amend','Все пометки')+'<div class="detail"><h2>'+esc(amLabels[level])+'</h2><p>'+esc(amReason[level])+'</p>'+path+
 (proof?'<p><code>'+esc(proof)+' · '+esc(index)+'</code></p>':'')+
 '<p>'+esc(catalog[id][0])+'</p>'+entryClause(id)+
 '<p class="note">Ссылки ведут в зафиксированный снимок. Номера строк начинаются с 1, смещения и индексы с 0.</p></div>';
}
function versionsDemo(){
 const A=report.amendments;
 const state={overlap:'Пересечение',unknown:'Нужна сверка',disjoint:'Разные абзацы'};
 const paragraphs=A.paragraphs.map(([id,p,u,i,x,j,y,status,both],n)=>({
    n,id,p,u,x,y,status,both,l:A.exceptions[i],r:A.exceptions[j],
    f:[status],s:full([id,catalog[id][0],p,u,x,y,A.exceptions[i][6],A.exceptions[j][6]].join(' '))
 })).sort((a,b)=>Object.keys(state).indexOf(a.status)-Object.keys(state).indexOf(b.status));
 const info='https://old.adilet.zan.kz/rus/docs/Z2600000352/info';
 const update='https://prg.kz/m/amp/document/35228365/4/20202/';
 const head=back('amend','Поправки')+'<section class="detail calendar">'+
 '<div class="cap">Разные сроки · '+format(S.overrides.multi)+' адресов · 297 пар</div>'+
 '<h2>Две даты для одних и тех же абзацев</h2>'+
 '<p>У 294 пар списки абзацев не пересекаются. В двух есть совпадения. В одной паре русский текст требует ручной проверки. Отдельно проверено чтение на казахском.</p>'+
 '<h3>№ 269-V · две девятки в статье 3</h3>'+
 '<p>В пункте 1 дважды встречается номер 9). Первый ведёт к поправке на 2019 год, второй к другой поправке на 2020 год. Такое же повторение есть на казахском.</p>'+
 '<div class="split readings">'+A.repeated_numbers.map(([a,start,t,n,v],i)=>'<section><div class="cap">Пункт 1 · подпункт '+t+')</div><h3>'+localDate(v)+'</h3><p>'+
 (i?'Ст. 1 · п. 9 · пп. 33 · абз. 4–7':'Ст. 1 · п. 64 · пп. 2 · абз. 2, 8, 17')+'</p>'+
 pinned(a,n,'RU')+' · '+external(archive+'kk/zandar/2014/Z1400000269.md#L'+(Number(n)+4),'KK')+' · '+
 (i?pinned('Z1500000432',4087,'№ 432-V'):pinned('Z1500000394',919,'№ 394-V'))+'</section>').join('')+'</div>'+
 '<p>Есть и другое совпадение. Абзацы 2, 8 и 17 подпункта 2 пункта 64 указаны и в '+pinned('Z1400000269',6855,'подпункте 7')+
 ' со сроком 01.01.2016, и в первом подпункте 9 со сроком 01.01.2019. Сверьте две редакции подпункта 7 по '+pinned('Z1500000394',915,'№ 394-V')+' и '+pinned('Z1500000432',4083,'№ 432-V')+'. Выбор применимого срока остаётся открытым.</p>'+
 '<small>KzLaw.VersionCases.power · duplicate · not_a_key</small></section>'+
 '<section class="detail calendar"><div class="cap">№ 259-VIII · ст. 1 · п. 25 · пп. 19</div>'+
 '<h2>Как следующая поправка снимает пересечение</h2>'+
 '<p>Снимок от 7 сентября 2026 года уже содержит изменение для первой группы. Вторая группа ещё указана целиком. Сравните границы до и после второй поправки.</p>'+
 '<div class="dateControls"><button data-patch="old">20 октября 2026</button><button data-patch="new">21 октября 2026</button></div>'+
 '<div id="patchView" aria-live="polite"></div>'+
 '<p>'+pinned('Z2600000259',7393,'Первая группа')+' · '+pinned('Z2600000259',7401,'Примечание')+' · '+pinned('Z2600000259',7403,'Вторая группа')+'</p>'+
 '<p class="note">Для '+external(update,'закона № 352-VIII')+' модель считает 60 полных дней после '+external(info,'публикации 21 августа')+
 '. Применяется только указанная замена диапазона. Это проверка двух редакций, без вывода о действующем праве.</p>'+
 '<small>KzLaw.VersionCases.sixty · resolved · before_after</small></section>'+
 '<section class="detail"><h3>№ 196-VIII · когда помогает казахский текст</h3>'+
 '<p>В '+pinned('Z2500000196',4101,'русской строке')+' написано «девяностого второго». Автоматический разбор оставил этот случай открытым. В '+external(archive+'kk/zandar/2025/Z2500000196.md#L4106','казахской строке')+' указаны абзацы 67 и 92–96. Для второго срока указаны '+external(archive+'kk/zandar/2025/Z2500000196.md#L4110','103 и 104')+'. В этом прочтении пересечения нет.</p><small>KzLaw.VersionCases.kazakh</small></section>'+
 '<h2>Все пары сроков</h2><p>Совпадение адреса в статье 1 не гарантирует, что речь об одном абзаце. Каждый список можно раскрыть. Номер строки относится к снимку закона о поправках.</p>';
 const address=o=>'П. '+o.p+(o.u==='0'?'':' · пп. '+o.u);
 function cell(e,parts){return '<p>'+pinned(e[1],e[3],timeText(e[5],e[6]))+' · абз. '+(parts||'Числительное требует сверки')+'</p>'}
 list('versions',paragraphs,[[state,'Все результаты']],'Поиск по номеру закона, пункту, дате',o=>
   '<details><summary>'+esc(o.id)+' · '+address(o)+' · '+state[o.status]+(o.both?' · '+esc(o.both):'')+'</summary>'+
   cell(o.l,o.x)+cell(o.r,o.y)+'<p>KzLaw.Paragraphs.checked'+Math.floor(o.n/25)+' · '+o.n%25+'</p></details>',head);
 const pair=paragraphs.find(o=>o.id==='Z2600000259'&&o.status==='overlap');
 function show(patched){
  for(const b of panel.querySelectorAll('[data-patch]'))b.setAttribute('aria-pressed',String((b.dataset.patch==='new')===patched));
  const early=pair.x.split(' ').map(Number);
  const late=pair.y.split(' ').map(Number).filter(n=>!patched||!(n===78||n===136));
  const overlap=early.filter(n=>late.includes(n));
  $('#patchView').innerHTML='<div class="split readings"><section><div class="cap">С 1 июля 2026</div><h3>5, 13–28, 78, 136</h3></section><section><div class="cap">С 1 января 2027</div><h3>'+(patched?'40–77, 79–135, 137–220':'40–220')+'</h3></section></div>'+
   '<b>'+(overlap.length?'В обоих списках есть абзацы '+overlap.join(' и '):'Общих абзацев нет')+'</b>';
 }
 for(const b of panel.querySelectorAll('[data-patch]'))b.onclick=()=>show(b.dataset.patch==='new');
 show(false);
}

function amendmentDemo(){
 const A=report.amendments,N=S.overrides;
 const entries=A.overrides.map(([a,n,offset,article,id,k,v,level],i)=>({
   a,n,article,id,k,v,level,i,s:full([a,article,id,k,v,timeText(k,v),catalog[a][0],catalog[id][0]].join(' ')),f:[level,k]
 }));
 const intro='<a class="dateCall" href="#versions"><b>Два подпункта с номером 9) и две даты для одних абзацев</b><span>Сверить 297 пар ↗</span></a><section class="detail calendar"><div class="cap">Закон № 295-VIII · статья 2</div>'+
 '<h2>Что меняется для работника на скрининге?</h2>'+
 '<p>В законе указан общий срок в 60 дней после первого официального опубликования. Для двух поправок о скрининге отдельно указано 1 января 2027 года.</p>'+
 '<div class="dateControls" id="editions"><button data-edition="old">31 декабря 2026</button><button data-edition="new">1 января 2027</button>'+
 '<span>Использовано дней в примере</span><select id="used" aria-label="Уже использовано дней за год"><option selected>0</option><option>1</option><option>2</option><option>3</option></select></div>'+
 '<div id="editionResult" aria-live="polite"></div>'+
 '<p class="note">Работник входит в целевую группу, условия для отпуска выполнены. В обоих примерах число дней задаётся отдельно от даты. Учитываются только две поправки. Сведения о том, кому нужен скрининг, не означают передачу результатов.</p>'+
 '<small>'+pinned('Z2600000295',189,'RU')+' · '+external(archive+'kk/zandar/2026/Z2600000295.md#L189','KK · 189')+
 ' · '+pinned('K1500000414',2119,'ТК · лимит')+' · KzLaw.Screening.change_alone</small></section>'+
 '<section class="detail"><h3>Сроки в примечаниях и законах о поправках</h3><p>У '+format(N.notes)+' пометок формула отличается от общей. В '+format(N.labels.article)+' случаях удалось связать её с исключением и статьёй. Каждую строку можно открыть и проверить.</p></section>';
 list('amend',entries,[[amLabels,'Все уровни связи'],[{fixed:'Дата',afterDays:'Дни',afterMonths:'Месяцы',publication:'Опубликование',signing:'Подписание'},'Все сроки']],
 'Поиск по статье, дате или акту',({a,n,article,id,k,v,level,i})=>row('amendment/'+i,article?'Ст. '+article:'—',catalog[a][0],id+' · '+timeText(k,v)+' · строка '+n,amLabels[level],level==='unresolved'),intro);
 let changed=true;
 function show(){
   for(const b of panel.querySelectorAll('[data-edition]'))b.setAttribute('aria-pressed',String((b.dataset.edition==='new')===changed));
   const left=3-Number($('#used').value);
   $('#editionResult').innerHTML='<div class="split readings"><section><div class="cap">Работодатель · ТК, ст. 23 и 87</div>'+
    '<h3>Остаток до лимита · '+left+' из 3</h3><p>Сохраняются место работы и средняя зарплата. '+(changed?'Добавляется обязанность принять меры для направления работника на скрининг.':'Обязанность по направлению из этой поправки ещё не действует.')+'</p>'+
    pinned('K1500000414',883,'Примечание')+' · '+pinned('Z2600000295',51,'Поправка')+'</section>'+
    '<section><div class="cap">Медорганизация · Кодекс о здоровье, ст. 87</div><h3>'+(changed?'Два уведомления':'До новой редакции')+'</h3><p>'+
    (changed?'Организация по месту прикрепления уведомляет работника и направляет работодателю сведения о работниках, подлежащих скринингу.':'Оба действия из дополнения к пункту 4 ещё не требуются по этой поправке.')+'</p>'+
    pinned('K2000000360',4427,'Примечание')+' · '+pinned('Z2600000295',171,'Поправка')+'</section></div>';
 }
 for(const b of panel.querySelectorAll('[data-edition]'))b.onclick=()=>{changed=b.dataset.edition==='new';show()};
 $('#used').onchange=show;show();
}

const ruleNames={require:'Обязанность',permit:'Разрешение',right:'Право',forbid:'Запрет',contents:'Содержание документа',someOf:'Хотя бы одно',every:'Все условия',member:'Отнесение к категории',competence:'Компетенция',exemption:'Исключение'};
const outcomes={outside:'Вне условий нормы',pending:'Нужны факты',duty:'Действие обязательно',ban:'Действие запрещено',breach:'Условие нарушено',met:'Условие выполнено',permitted:'Действие разрешено',claim:'Предусмотрено право',authority:'Названо в полномочиях',included:'Входит в категорию',needField:'Элемент требуется',missingField:'Элемент отсутствует',exempt:'Можно не регистрироваться по этому основанию',predicate:'Условие'};
const factLabels={yes:'Да',no:'Нет',missing:'Неизвестно'};
const allLists=[...report.ruleGroups,...report.relations];
const relatedNames={carveout:'Исключение',oneChoice:'Один из вариантов',oneOrMore:'Один или несколько',designation:'Признание или определение',partOf:'Состав',means:'Способ',power:'Компетенция или функция',evidence:'Документы и сведения',functionOf:'Функция органа или лица',field:'Реквизит',attachment:'Приложение к документу',category:'Классификация',ground:'Основание',caseOf:'Случай',purpose:'Цель или задача',principle:'Принцип'};
Object.assign(ruleNames,relatedNames);
Object.assign(outcomes,{listedException:'Исключение перечислено',optionEntry:'Вариант указан',alternativeEntry:'Вариант указан',named:'Элемент назван',component:'Входит в перечень',methodEntry:'Способ указан',powerEntry:'Полномочие указано',dataEntry:'Элемент назван',attributed:'Функция указана',citedGround:'Основание названо',listedCase:'Случай перечислен',listedGoal:'Цель или задача указана',listedPrinciple:'Принцип назван',checkContent:'Проверьте наличие',present:'Элемент есть',absent:'Элемент не найден'});
const listCount=S.lists.items+S.conditions.items;
const hasSplit=i=>Object.hasOwn(report.qualifications,i);
const findGroup=(act,article,parent)=>allLists.findIndex(g=>g.act===act&&g.article===article&&g.parent===parent);
function listsDemo(act){
 const id=Object.hasOwn(catalog,act)?act:'';
 const src=allLists.map((g,i)=>({g,i,f:[g.kind,hasSplit(i)?'split':g.items.some(x=>x[2])?'cue':'plain'],s:''})).filter(e=>!id||e.g.act===id);
 for(const e of src)e.s=full([e.g.act,e.g.article,e.g.parent,catalog[e.g.act][0],e.g.lead,...e.g.items.map(x=>x[3])].join(' '));
 const examples=[['Z2200000178','5','1','Банкротство · четыре условия'],['Z2200000178','6','2','Пять подпунктов статьи 6'],['K1500000414','27','','Признаки трудового договора'],['K1500000375','143','3','Критерии проверочного листа'],['K1500000414','23','2','Обязанности работодателя'],['K2600000253','29','1','Дважды одно полномочие']];
 const intro=(id?back('lists','Все акты'):'')+'<section class="detail"><div class="cap">Во всём корпусе · '+format(listCount)+' подпунктов · '+new Set(allLists.map(g=>g.act)).size+' актов</div><h2>'+(id?esc(catalog[id][0]):'Как читать норму со списком')+'</h2>'+
 '<p>Вводная строка задаёт смысл подпункта. В '+format(S.conditions.tests)+' подпунктах можно задать отдельно условие или исключение. Фильтр «Выделена оговорка» покажет эти перечни. Ещё '+format(S.conditions.skipped)+' перечней не разобраны.</p>'+
 '<div class="caseLinks">'+examples.map(z=>'<a href="#list/'+findGroup(...z)+'">'+z[3]+' ↗</a>').join('')+'</div></section>';
 list('lists/'+id,src,[[ruleNames,'Все типы'],[{split:'Выделена оговорка',cue:'Только словесный маркер',plain:'Маркер не найден'},'Любая формулировка']],'Номер акта, статья или слова из подпункта',
 ({g,i})=>row('list/'+i,'Ст. '+g.article,g.lead,catalog[g.act][0]+' · '+ruleNames[g.kind]+(hasSplit(i)?' · выделена оговорка':''),g.items.length+' пп.'),intro);
}
function repeatNote(i){
 const d=report.siblings.filter(x=>x.pair==='0');
 if(i!==findGroup(d[0].act,d[0].article,d[0].parent))return '';
 return '<section class="detail repeat"><div class="cap">Строительный кодекс · ст. 29 · п. 1</div><h3>16 и 20 совпадают дословно</h3>'+
 ['ru','kk'].map(lang=>{
  const xs=d.filter(x=>x.source===lang);
  return '<p lang="'+lang+'">'+esc(xs[0].body)+'</p><small>'+lang.toUpperCase()+' · '+xs.map(x=>external(archive+x.file+'#L'+x.line,'Подпункт '+x.label)).join(' · ')+'</small>';
 }).join('')+'<p>После удаления номеров совпали даже знаки препинания. Два адреса сохранены. При одинаковых условиях повтор не меняет содержание полномочия.</p><small>KzLaw.Repeats.same_words · <a href="#repeats">Сравнить все три пары ↗</a></small></section>';
}
function foldFacts(kind,xs){
 if(!xs.length)return 'missing';
 return xs.reduce((v,f)=>report.transitions.fold[kind+'/'+v+'/'+f]);
}
function listDemo(i){
 const g=allLists[i],related=Object.hasOwn(relatedNames,g.kind),split=report.qualifications[i]||{},test=['every','someOf'].includes(g.kind),obs=['require','forbid','contents','field','attachment'].includes(g.kind);
 const sel=(title,cl)=>'<label>'+title+' <select class="'+cl+'"><option value="missing">Неизвестно</option><option value="yes">Да</option><option value="no">Нет</option></select></label>';
 const anchors=(line)=>external(archive+g.file+'#L'+line,'Строка '+line);
 const subtitle=g.kind==='oneChoice'||g.kind==='oneOrMore'?'Проверяется число отмеченных вариантов при заданной применимости нормы. Условия выделенных вариантов отмечаются отдельно и не изменяют число выбранных.':test?(g.kind==='every'?'Требуются все перечисленные условия. Достаточно одного «нет», чтобы проверка не прошла.':'Достаточно одного «да». Если есть сомнения и нет подтверждённых условий, результат останется открытым.'):
 'В применимость включите обстоятельства, исключения, срок и действие редакции. Если фактов недостаточно, оставьте «Неизвестно».';
 panel.innerHTML=back('lists','Все списки')+srcWarning(g.act)+repeatNote(i)+'<section class="detail"><div class="cap">'+ruleNames[g.kind]+' · '+place(g.article,g.parent)+'</div>'+
 '<h2>'+esc(g.lead)+'</h2><p><a href="#act/'+g.act+'">'+esc(catalog[g.act][0])+'</a> · '+anchors(g.line)+'</p>'+
 (g.items.some(x=>x[3].includes('\n'))?'<p class="note">Сохранены абзацы между подпунктами. Проверьте по источнику, к какой части относится каждое уточнение. Текст после последнего подпункта в расчёт автоматически не входит.</p>':'')+
 '<p>'+subtitle+' Исключённых подпунктов вне расчёта — '+g.excluded+'.</p><p class="note">'+(related?'Название функции, основания или случая не доказывает обязанность или достаточность основания. ':'')+(hasSplit(i)?'Для выделенной оговорки укажите отдельно остальные обстоятельства. Область действия оговорки требует проверки. ':'')+'Знак † отмечает возможное ограничение. Отсутствие значка не гарантирует, что ограничений нет.</p>'+
 '<p><code>KzLaw.'+(related?'Conditions.'+g.module+'.checked':'Lists.'+g.module+'.sourced')+' · '+g.offset+'</code></p></section>'+
 '<div class="ruleStatus"><b id="listResult" aria-live="polite"></b><button id="clearFacts">Сбросить</button></div>'+
 g.items.map(([p,n,cue,body,k],j)=>'<section class="ruleItem"><div><p>'+esc(body).replaceAll('\n','</p><p class="note">')+(cue?' †':'')+'</p><small>'+place(g.article,p)+' · '+anchors(n)+timingLinks(g.act,g.article,k)+'</small>'+(split[j]?'<p class="qualifier">'+esc(split[j][1])+'</p>':'')+'</div><div>'+
 sel(g.kind==='oneChoice'||g.kind==='oneOrMore'?'Вариант выбран':test?'Условие выполнено':split[j]?'Остальные условия':'Норма применима','guard')+
 (split[j]?sel(split[j][0]==='unless'?'Есть исключение':'Условие выполнено','localTest'):'')+
 (obs?sel(['contents','field','attachment'].includes(g.kind)?'Элемент есть':g.kind==='require'?'Требование выполнено':'Действие совершено','observed'):'')+'<b class="reading"></b></div></section>').join('');
 const boxes=[...panel.querySelectorAll('.ruleItem')];
 function evaluate(){
   const results={},facts=[];
   for(const [j,box] of boxes.entries()){
     const rest=box.querySelector('.guard').value;
     const guard=split[j]?report.decisions.test[[split[j][0],rest,box.querySelector('.localTest').value].join('/')]:rest;
     const action=box.querySelector('.observed')?.value||'missing';
     const key=(related?report.decisions.related:report.transitions.item)[[g.kind,guard,action].join('/')];
     const result=box.querySelector('.reading');
     result.textContent=test||['oneChoice','oneOrMore'].includes(g.kind)?'':outcomes[key];
     result.classList.toggle('bad',key==='breach'||key==='missingField'||key==='absent');
     if(['oneChoice','oneOrMore'].includes(g.kind)&&split[j]&&rest==='yes'){
       result.textContent=guard==='no'?'Условие не выполнено':guard==='missing'?'Условие не проверено':'Условие выполнено';
       result.classList.toggle('bad',guard==='no');
     }
     facts.push(['oneChoice','oneOrMore'].includes(g.kind)?rest:guard);results[key]=(results[key]||0)+1;
   }
   if(g.kind==='oneChoice'||g.kind==='oneOrMore'){
     const n=f=>Math.min(2,facts.filter(x=>x===f).length);
     const state=report.insolvency.choice[3*n('yes')+n('missing')][g.kind==='oneChoice'?0:1];
     $('#listResult').textContent=(g.kind==='oneChoice'?'Выбран ровно один вариант':'Есть хотя бы один вариант')+' · '+factLabels[state];
     return;
   }
   $('#listResult').textContent=test?('Проверка условий · '+factLabels[foldFacts(g.kind,facts)]):
     Object.entries(results).map(([k,v])=>outcomes[k]+' — '+v).join(' · ');
 }
 panel.querySelectorAll('select').forEach(s=>s.onchange=evaluate);
 $('#clearFacts').onclick=()=>{panel.querySelectorAll('select').forEach(s=>s.value='missing');evaluate()};evaluate();
}
const monthsRu=['Янв','Фев','Мар','Апр','Май','Июн','Июл','Авг','Сен','Окт','Ноя','Дек'];
function evaluateYear(xs,staff,category,eligible,energy){
 const t=report.transitions,[,annual,month]=t.limits;
 if(xs.length!==12||xs.some(n=>!Number.isSafeInteger(n)||n<0||n>9999999999))return null;
 const total=xs.reduce((s,n)=>s+n,0);
 const qualified=xs.map(n=>t.month[[staff,eligible,n>month].join('/')]==='true');
 const [duty,exception,result]=t.annual[[staff,category,energy,total>annual].join('/')];
 return {total,qualified,duty,exception,result,exceeds:xs.filter(n=>n>month).length};
}
function businessDemo(){
 const [mci,annual,cap]=report.transitions.limits;
 const money=n=>format(n)+' ₸';
 const src=(key)=>report.business.filter(s=>s.key===key).map(s=>external(archive+s.file+'#L'+s.line,s.lang.toUpperCase()+' · '+s.line)).join(' · ');
 const reg='K1500000375',groupLink=(p)=>'<a href="#list/'+findGroup(reg,'35',p)+'">Пункт '+p+' ↗</a>';
 panel.innerHTML='<section class="detail business"><div class="cap">Казахстан · 2026 · 1 МРП = '+money(mci)+'</div>'+
 '<h2>Один годовой доход, два разных результата</h2><p>Сравните 12 поступлений по 200 000 ₸ с одним платежом в 2,4 млн ₸. Годовая сумма та же. Для режима самозанятых важен каждый календарный месяц.</p>'+
 '<div class="dateControls" id="presets"><button data-set="spread">По 200 000 в месяц</button><button data-set="peak">Всё в январе</button><button data-set="exact">Ровно 360 МРП за год</button><button data-set="max">Ровно 300 МРП в месяц</button></div>'+
 '<div id="profileChart"></div><div class="split readings" id="yearView" aria-live="polite"></div>'+
 '<details id="editor"><summary>Изменить доходы по месяцам и условия расчёта</summary><div class="monthEdit">'+monthsRu.map((n,i)=>'<label>'+n+', ₸<input id="m'+i+'" type="number" min="0" max="9999999999" required step="1" value="200000"></label>').join('')+'</div>'+
 '<div class="caseOptions"><label>Наёмный труд<select id="staff"><option value="none">Нет</option><option value="temporary">Непостоянный</option><option value="permanent">Постоянный</option></select></label>'+
 '<label>Режим налогообложения всех доходов<select id="category"><option value="uncertain">Не установлен или смешанный</option><option value="sourceTaxed">У источника выплаты</option><option value="assessedByIndividual">Физлицом самостоятельно</option><option value="confirmedSpecial">Подтверждён режим для самозанятых</option><option value="other">Иной, вне п. 3</option></select></label></div>'+
 '<label class="toggle"><input type="checkbox" id="eligible" checked> Прочие условия ст. 718 выполнены</label>'+
 '<label class="toggle"><input type="checkbox" id="energy"> Только деятельность нетто-потребителя, подпадающая под п. 3-1</label></details>'+
 '<h3>Что меняют исключения</h3><div id="registration" aria-live="polite"></div>'+
 '<p class="note">По умолчанию физлицо не зарегистрировано как ИП, имеет гражданство РК или статус кандаса, ведёт разрешённую деятельность, соблюдает порядок режима и не использует труд работников. Для примера суммы за месяц и за год считаются на одной базе, без иных доходов. Месяцы проверяются независимо. Переход на другой режим после превышения лимита здесь не моделируется. Отнесение дохода к режиму вводится отдельно. Модель не определяет ваш налоговый статус.</p>'+
 '<details><summary>Откуда взяты суммы и условия</summary><p>Годовой доход · '+src('annual')+' · '+groupLink('2')+' · '+groupLink('3')+'</p>'+
 '<p>Календарный месяц · '+src('month')+'</p><p>МРП · '+external(archive+'ru/zakony/2025/Z2500000239.md#L87','Бюджет, ст. 7 пп. 4')+'</p>'+
 '<p>'+external('https://www.gov.kz/org/kgd-vko/press/news/details/1219153?lang=ru','Разъяснение органов госдоходов о п. 3')+' · '+external('https://www.gov.kz/org/kgd-abay/documents/details/1068535?lang=ru','Статья 718')+'</p></details>'+
 '<small>KzLaw.Business.same_total · no_annual_substitute · edges</small></section>';
 const amounts=monthsRu.map((n,i)=>$('#m'+i));
 const presets={spread:Array(12).fill(200000),peak:[2400000,...Array(11).fill(0)],exact:Array(12).fill(annual/12),max:Array(12).fill(cap)};
 const verdict={belowTrigger:'Общее условие п. 2 не выполнено. Из этого не следует запрет на регистрацию.',exceptionOnly:'Есть основание для освобождения в выбранном примере.',overlap:'Сработали и общее правило п. 2, и основание не регистрироваться. Проверьте применимость специальной нормы к этому доходу.',requiredByTwo:'Сработал п. 2. Введённые данные не указывают на исключение в п. 3 или 3-1.',needsReview:'Пункт 2 сработал. Чтобы проверить исключение, укажите, как облагается доход. По одной сумме этого установить нельзя.'};
 function run(){
   const amountsNow=amounts.map(el=>el.valueAsNumber);
   const staff=$('#staff').value,cat=$('#category').value;
   const y=evaluateYear(amountsNow,staff,cat,$('#eligible').checked,$('#energy').checked);
   for(const b of panel.querySelectorAll('[data-set]'))b.setAttribute('aria-pressed',String(presets[b.dataset.set].every((v,i)=>amountsNow[i]===v)));
   if(!y){$('#yearView').textContent='Введите 12 целых сумм от 0 до 9 999 999 999 ₸.';$('#registration').textContent='';$('#profileChart').innerHTML='';return}
   const good=y.qualified.every(Boolean);
   $('#yearView').innerHTML='<section><div class="cap">ПК · ст. 35 п. 2 · год</div><h3>'+money(y.total)+'</h3>'+
    '<p>Порог 360 МРП · '+money(annual)+'</p><b>'+(y.duty==='true'?'Общее условие выполнено':'Общее условие не выполнено')+'</b>'+
    '<p>'+(staff==='permanent'?'Постоянный наём сам по себе выполняет условие.':y.total===annual?'Равенство не считается превышением.':y.total>annual?'Выше порога на '+money(y.total-annual)+'.':'До порога ещё '+money(annual-y.total)+'.')+'</p></section>'+
    '<section><div class="cap">НК · ст. 718 · календарный месяц</div><h3>'+y.qualified.filter(Boolean).length+' из 12 месяцев</h3><p>Лимит 300 МРП · '+money(cap)+'</p><b>'+(good?'Проверка пройдена во всех месяцах':'Есть месяцы вне условий')+'</b>'+
    '<p>'+(y.exceeds?'Месяцев с превышением — '+y.exceeds+'. ':'Доход ни разу не превысил лимит. ')+(staff!=='none'?'Для этого режима исключён любой наём. ': '')+(!$('#eligible').checked?'Другие условия не выполнены.':'')+'</p></section>';
   $('#registration').textContent=cat==='confirmedSpecial'&&!good?'Введённые факты расходятся. Подтверждение режима для всех доходов несовместимо с результатами помесячной проверки в этом сценарии.':verdict[y.result];
   const scale=Math.max(2400000,...amountsNow),height=104,base=126;
   const bars=amountsNow.map((n,i)=>{
    const h=height*n/scale,x=i*55+16;
    return '<g><title>'+monthsRu[i]+' · '+money(n)+'</title><rect x="'+x+'" y="'+(base-h)+'" width="32" height="'+h+'" fill="'+(n>cap?'#a6351e':'#00675c')+'"/><text x="'+(x+16)+'" y="146" text-anchor="middle">'+monthsRu[i]+'</text></g>';
   }).join('');
   const ty=base-height*cap/scale;
   $('#profileChart').innerHTML='<div class="chartKey"><span>Доход за месяц</span><span>— — Лимит '+money(cap)+'</span></div><svg viewBox="0 0 670 153" role="img" aria-label="Помесячный доход. Месяцев выше лимита — '+y.exceeds+'"><path d="M 5 126 H665" stroke="#a1ada6"/>'+bars+'<path d="M 5 '+ty+' H665" stroke="#a6351e" stroke-width="1.8" stroke-dasharray="5 4"/></svg>';
 }
 for(const b of panel.querySelectorAll('[data-set]'))b.onclick=()=>{amounts.forEach((s,i)=>s.value=presets[b.dataset.set][i]);run()};
 for(const el of panel.querySelectorAll('input,select'))el.oninput=run;
 run();
}

function render(){
 const [key,arg]=location.hash.slice(1).split('/'),mode=key||'refs';
 const active=({power:'powers',imprint:'publications',pairs:'subjects',role:'subjects',sport:'subjects',gas:'subjects',taxi:'subjects',buyer:'subjects',service:'subjects',moves:'subjects',gate:'gates',contract:'gates',treaties:'gates',gateEdits:'gates',penalty:'sanctions',tests:'sanctions',removed:'atlas',glossary:'terms',sense:'terms',timeEdits:'deadlines',deadline:'deadlines',embedded:'sources',clause:'clauses',source:'sources',page:'sources',turnover:'sources',list:'lists',ref:'refs',amendment:'amend',versions:'amend',q:'lab',act:'acts'})[mode]||mode;
 $('#nav').innerHTML=Object.entries(tabs).map(([k,[t,n]])=>'<a '+(active===k?'aria-current="page"':'')+' href="#'+k+'">'+t+' <small>'+(n?format(n):'')+'</small></a>').join('');
 if(mode==='refs') list(mode,refs,[[kinds,'Все виды'],[{yes:'Оба текста совпали',no:'Остальные случаи'},'Любая сверка']],'Поиск по закону, статье, цитате',({h})=>row('ref/'+h.index,h.index,h.citing_title,'Ст. '+h.citing_article+' → '+(h.cited_act===h.citing_act?'':h.cited_title+' · ')+'ст. '+h.cited_article+(h.cited_unit?' / '+h.cited_unit:'')+(matched(h)?' · Два совпадения':''),kinds[h.verdict],true));
 else if(mode==='ref'&&hits.find(h=>h.index===arg))reference(hits.find(h=>h.index===arg));
 else if(mode==='lab') list(mode,lab,[[status,'Любой результат'],[{many:'Два и более',one:'Одно правило'},'Число правил']],'Тема, номер статьи или правило',({q})=>row('q/'+q.id,'ТК',q.about,'Ст. '+[...new Set(q.provs.map(r=>r[0]))].join(', ')+' · Правил '+q.provs.length,status[q.status],rank(q)<2),'<p>Выберите вопрос, чтобы изменить условия и увидеть применимые правила. Статус относится к вопросу в целом.</p>');
 else if(mode==='q'&&questions.some(q=>q.id===arg))question(questions.find(q=>q.id===arg));
 else if(mode==='acts') list(mode,reg.map(([id,[t,state,date,kk]])=>({id,t,date,kk,s:full(id+' '+t),f:[state,kk?'kk':'ru']})),[[scope,'Весь каталог'],[{kk:'Есть снимок KK',ru:'Только RU'},'Любой язык']],'Название или идентификатор акта',e=>row('act/'+e.id,'§',e.t,e.id+' · RU '+e.date+(e.kk?' · KK '+e.kk:''),scope[e.f[0]]));
 else if(mode==='act'&&Object.hasOwn(catalog,arg))browse(arg);
 else if(mode==='ops') list(mode,phrases.map(r=>({r,s:full(r.join(' ')+' '+catalog[r[0]][0]),f:[r[4]]})),[[names,'Любой оператор']],'Закон, номер статьи или фрагмент',({r})=>'<div class="row"><div><b>'+esc(r[3])+' · '+names[r[4]]+'</b>'+esc(catalog[r[0]][0])+' · '+place(r[1],r[2])+'<small>'+esc(r[8])+'['+esc(r[9])+'] · '+esc(r[0])+'</small></div>'+actURL(r[0])+'</div>','<p>Автоматическая разметка выражений. Субъект, действие, условия и исключения остаются открытыми. Каждый фрагмент требует чтения статьи целиком.</p>');
 else if(mode==='timeEdits')timeEdits();
 else if(mode==='timing')timingDemo(arg);
 else if(mode==='deadlines')deadlineList(arg);
 else if(mode==='deadline'&&/^(0|[1-9]\d*)$/.test(arg)&&Number(arg)<report.intervals.length)deadlineDetail(Number(arg));
 else if(mode==='embedded'&&Object.hasOwn(report.embedded,arg))embeddedDemo(arg);
 else if(mode==='exchange')exchangeDemo();
 else if(mode==='clauses')clausesDemo(arg);
 else if(mode==='clause'&&/^(0|[1-9]\d*)$/.test(arg)&&Number(arg)<report.clauses.length)clauseDetail(Number(arg));
 else if(mode==='versions')versionsDemo();
 else if(mode==='sources')dataSources();
 else if(mode==='source'&&Object.hasOwn(report.sources,arg))sourceDetail(arg);
 else if(mode==='turnover')turnover();
 else if(mode==='atlas')atlasDemo(arg);
 else if(mode==='repeats')siblingsDemo();
 else if(mode==='travel')travelDemo();
 else if(mode==='business')businessDemo();
 else if(mode==='powers')powerList(arg);
 else if(mode==='power')powerDetail(arg);
 else if(mode==='teachers')teacherDemo();
 else if(mode==='publications')publicationList();
 else if(mode==='imprint')imprintDetail(arg);
 else if(mode==='constitution')constitution();
 else if(mode==='page'&&arg)secondaryDetail(arg);
 else if(mode==='grounds')incomeGrounds();
 else if(mode==='lists')listsDemo(arg);
 else if(mode==='list'&&/^(0|[1-9]\d*)$/.test(arg)&&Number(arg)<allLists.length)listDemo(Number(arg));
 else if(mode==='amend')amendmentDemo();
 else if(mode==='amendment'&&/^(0|[1-9]\d*)$/.test(arg)&&Number(arg)<report.amendments.overrides.length)amendmentDetail(Number(arg));
 else if(mode==='dates')dateDemo();
 else if(mode==='pairs')pairsDemo(arg);
 else if(mode==='subjects')subjectList();
 else if(mode==='role'&&/^(0|[1-9]\d*)$/.test(arg)&&subjectMap.has(Number(arg)))sRole(Number(arg));
 else if(mode==='gas')sGas();
 else if(mode==='sport')sSport();
 else if(mode==='taxi')sTaxi();
 else if(mode==='service')sService();
 else if(mode==='buyer')sBuyer();
 else if(mode==='moves')moveDemo(arg);
 else if(mode==='gates')gateList(arg);
 else if(mode==='gate'&&/^(0|[1-9]\d*)$/.test(arg)&&Number(arg)<report.gates.length)gateDetail(Number(arg));
 else if(mode==='contract')assignmentCase();
 else if(mode==='treaties')treatyCase();
 else if(mode==='gateEdits')gateRevision(arg);
 else if(mode==='sanctions')sanctionList(arg);
 else if(mode==='penalty'&&/^(0|[1-9]\d*)$/.test(arg)&&Number(arg)<report.sanctions.length)sanctionDetail(Number(arg));
 else if(mode==='tests')sanctionTest(arg);
 else if(mode==='removed')removedList();
 else if(mode==='operating')operatingDemo();
 else if(mode==='terms')termsDemo();
 else if(mode==='glossary')glossary();
 else if(mode==='sense'&&/^(0|[1-9]\d*)$/.test(arg)&&Number(arg)<report.termsView.length)sense(Number(arg));
 else if(mode==='family')familyDemo();
 else if(mode==='tax')taxDemo();
 else if(mode==='links')connections(arg);
 else if(mode==='method')panel.innerHTML='<div class="detail"><h2>Что проверено</h2><p>Наличие адреса и статус по разметке проверяются отдельно от сроков. Положительный результат проверки ссылки не устанавливает действие нормы на дату. Даты снятия архивных копий не используются вместо дат опубликования.</p><p>В структуре '+format(S.articles)+' статей, '+S.appendices+' приложения и '+S.bodies+' текста без нумерованных статей. Отдельно отмечены '+S.verdicts['ambiguous-target']+' ссылок с неоднозначной целью. Они не включены в число доказанных.</p><p>Для '+format(S.coverage['manual-partial'])+' позиций есть частичная ручная модель. Для '+format(S.coverage['list-rule'])+' подпунктов тип правила выведен из вводной строки автоматически. В '+format(S.coverage.fragment)+' отмечены только фразы. У '+format(S.coverage['ambiguous-path'])+' повторяется номер. У '+format(S.coverage.unmodelled)+' нет прямой модели.</p><p>Отдельная сверка нашла '+format(S.bilingual.match)+' строк таблиц с совпадающими числовыми записями внутри соответствующих ячеек двух языков. Проверка ограничена распознанными строками с номером в первой колонке.</p><h3>1. Источник</h3><p>В каталоге '+format(S.catalog)+' русских документов и '+format(S.kk)+' казахских копий из '+external('https://github.com/LawCodex/kz/tree/9f09e0847651bbee25e5ffb88db2cc112ab3c5d4','LawCodex')+'. Структура построена для '+S.acts_in_force+' актов, отобранных по заголовкам и статусу. Снимки разных дат. Здесь нет полной базы подзаконных актов или проверки эквивалентности языков.</p><h3>2. Ссылки</h3><p>В Lean проверены '+format(S.references_proved_exact)+' точных ссылок и ещё '+S.references_proved_at_article+' до уровня статьи. У '+hits.length+' других ссылок есть структурные расхождения. В '+S.both+' случаях цитата и целевой текст после удаления пунктуации, пробелов и различий регистра встречаются во втором архиве Lexifina. Оба архива опираются на «Әділет».</p><h3>3. Логика</h3><p>В ТК есть '+T.questions+' вопросов и '+T.rules+' правил и фактов. У '+T.single_rule_questions+' вопросов только одно правило. Представлены все '+T.articles_cited+' статьи снимка, напрямую указаны '+T.directly_cited_units+' из '+format(T.units)+' действующих пунктов и подпунктов. Покрытие статьи одной ссылкой не означает перевода всех её условий.</p><p>Lean проверяет совместимость сочетаний записанных условий для одного вопроса. Разметка текста, правовая иерархия и допустимость реальных обстоятельств требуют отдельной проверки. Если поменять смысл «до», вывод о пробеле на границе тоже может поменяться.</p><h3>4. Частичные правила</h3><p>Найдены '+format(S.modal)+' модальных выражений и '+format(S.bounds)+' числовых границ. Для них проверена привязка к структурным единицам. Определение роли и области действия по словам остаётся гипотезой.</p><h3>5. Что ещё не разобрано</h3><p>Из '+format(S.units-S.units_excluded)+' действующих в снимках пунктов и подпунктов у '+format(S.coverage["manual-partial"])+' есть ручное правило или проверка, у '+format(S.coverage.fragment)+' только автоматически размеченные фрагменты. Для '+format(S.coverage["ambiguous-path"])+' путь неоднозначен. У '+format(S.coverage.unmodelled)+' нет прямой формализации. В эти числа не включены ненумерованные абзацы.</p></div>';
 else panel.innerHTML=back('refs','Вернуться к отчёту');
 if(key)scrollPanel();
}


function travelDemo(){
 const vehicles={train:'Поезд',bus:'Междугородный автобус',ship:'Морской транспорт',river:'Внутренний водный',plane:'Самолёт'};
 const ages=Array.from({length:19},(_,i)=>i);
 let age=7;
 panel.innerHTML='<section id="ticket"><div class="cap">Поездка по Казахстану · возраст в полных годах на день отправления</div>'+
 '<h2>Если ребёнку уже семь</h2><div class="tripInputs"><label>Транспорт <select id="vehicle">'+Object.entries(vehicles).map(([k,v])=>'<option value="'+k+'">'+v+'</option>').join('')+'</select></label>'+
 '<label><input id="seat" type="checkbox"> Отдельное место</label><label><input id="usedSlot" type="checkbox"> Бесплатно едет другой ребёнок</label></div>'+
 '<div id="ageLine" aria-label="Возраст в годах">'+ages.map(n=>'<button data-years="'+n+'">'+n+'</button>').join('')+'</div>'+
 '<div id="railLimit" class="tripInputs"><span>Пункт 267 · подпункт 1</span><select aria-label="Прочтение границы" id="limit"><option value="throughSeven">«Не старше 7» · включая 7</option><option value="underSeven">Проверить вариант «до 7»</option></select></div>'+
 '<div id="fare" aria-live="polite"></div></section>'+
 '<section class="detail"><h3>Что сравниваем</h3><p>Взрослый с документами едет с ребёнком внутри Казахстана. Перевозчик и вагон казахстанские. Пересадки, международные договоры и другие льготы не учитываются. Читаем «до» как строгую границу. Для проверки семилетнего возраста переключите прочтение слов «не старше».</p>'+
 '<p>Каждая строка показывает самостоятельное основание. Пробел в строке означает отсутствие ответа в выбранной формулировке. Билет за половину стоимости и право занять отдельное место проверяются по разным признакам. Для авиаперелёта база скидки — обычный тариф.</p>'+
 '<p>Правила перевозок внесены вручную по '+external(urls('V1500013714'),'п. 267 приказа № 545')+' в редакции '+external(urls('V2500035966'),'№ 112')+' · '+external(urls('V2500035966','kaz'),'қазақша')+'. Пояснение перевозчика от 26 января 2026 года доступно на '+external('https://railways.kz/ru/news2026/nacperevozchik-napominaet-o-pravilah-perevozki-detei-v-poezde/','сайте КТЖ')+'.</p>'+
 '<small>KzLaw.Passenger.overlap · KzLaw.Passenger.gap_between_texts · KzLaw.Passenger.road_extra</small></section>';
 const cite=k=>report.passenger.filter(x=>x.mode===k).map(x=>external(archive+x.file+'#L'+x.first+'-L'+x.last,x.lang.toUpperCase())).join(' · ');
 const years=n=>n===1?'1 год':n>1&&n<5?n+' года':n+' лет';
 function show(){
  const v=$('#vehicle').value, seat=$('#seat').checked,slot=!$('#usedSlot').checked,l=$('#limit').value;
  $('#railLimit').hidden=v!=='train';
  for(const b of panel.querySelectorAll('[data-years]'))b.setAttribute('aria-pressed',String(age===+b.dataset.years));
  const key=[age,seat,slot].join('/');
  const [free,half,sectorFree,sectorHalf]=report.decisions.travel[v+'/'+key];
  const [under,extra,band,ordinary]=report.decisions.rule[l+'/'+key];
  const overlap=v==='train'&&under&&band;
  const outcome=(x,y)=>x?'Бесплатно без места':y?'Билет за 50 %':'Основание не найдено';
  const line=(source,desc,answer,links='')=>'<div class="fareLine"><b>'+source+'</b><span>'+desc+'</span><strong>'+answer+'</strong><small>'+links+'</small></div>';
  const underText=l==='throughSeven'?'Не старше 7 лет':'Строго младше 7 лет';
  const hints={bus:['20','До 15 с местом или от 7 до 15'],train:['67','До 7 без места, от 7 до 15 с местом'],ship:['112','До 7 без места, от 7 до 15'],river:['52','До 7 без места, от 7 до 15']};
  let rows=line('О транспорте · ст. 13',v==='plane'?'До 2 без места, от 2 до 15':'До 7 без места, от 7 до 15',outcome(free,half),cite('general'));
  if(v!=='plane')rows+=line(vehicles[v]+' · ст. '+hints[v][0],hints[v][1],outcome(sectorFree,sectorHalf),cite(v));
  if(v==='train')rows+=line('П. 267 · пп. 1)',underText,under?'Бесплатно без места':extra?'Льготный билет':'Вне условия',external(urls('V1500013714'),'№ 545'))+
    line('П. 267 · пп. 2)','От 7 до 15 лет',band?'Билет за 50 %':'Вне диапазона')+
    (ordinary?line('Правила · 267','С 15 лет','Взрослый билет'):'');
  const title=overlap?'Подходят сразу две формулировки':v==='train'?'Пересечения двух подпунктов нет':v==='plane'?'Здесь учтена только общая норма':free===sectorFree&&half===sectorHalf?'Основания совпали':'Формулировки дают разные основания';
  const note=overlap?'В первом подпункте семилетний ребёнок может ехать бесплатно без места. Он же попадает в возрастную группу второго подпункта. Выбор тарифа требует дополнительного правила.':
    v==='train'?(l==='underSeven'?'Показана гипотеза о строгой границе в первом подпункте. ':'')+(extra?'В первом подпункте есть основание для льготного билета. Сам размер скидки из слова «льготный» не следует.':'Указание на возраст само по себе не определяет право на отдельное место.'):
    v==='bus'&&sectorHalf&&!half?'Пункт 1 статьи 20 отдельно упоминает детей до 15 лет с местом. Нижней границы в этой части подпункта 4 нет.':'Отсутствие основания в модели не означает запрета или полного тарифа.';
  $('#fare').innerHTML='<div class="fareResult'+(overlap?' double':'')+'"><span>'+years(age)+'</span><div><h3>'+title+'</h3><p>'+note+'</p></div></div>'+rows;
 }
 panel.querySelectorAll('input,select').forEach(x=>x.onchange=show);
 for(const b of panel.querySelectorAll('[data-years]'))b.onclick=()=>{age=+b.dataset.years;show()};
 show();
}

function siblingsDemo(){
 const names=['Одинаковый текст под разными номерами','По-русски одинаково, по-казахски по-разному','Дважды напечатан номер 9'];
 const notes=['Полномочие районного акимата записано дважды. Удалили номера, и обе строки совпали вплоть до точки с запятой. То же получилось в казахском тексте.',
 'В законе о государственном имуществе повторяется строка про специальные социальные услуги. В казахском тексте различаются слова «арнаулы» и «арнайы», а также окончание фразы. Вопрос о смысле этих отличий остаётся открытым.',
 'В русских выгрузках статьи 4 об обязательном социальном медицинском страховании две одинаковые строки с одним номером. В казахской копии перед сноской одна. Возможен повтор при выгрузке или различие редакций.'];
 const lex='https://github.com/lexifina/kazakhstan-law/blob/2c50249bf73b75efd94902e7e641f8d0b2831c7b/';
 const link=(x,label)=>external((x.source==='lex'?lex:archive)+x.file+'#L'+x.line,label);
 const draw=i=>{
   const d=report.siblings.filter(x=>Number(x.pair)===i),[r,b]=d;
   const kk=d.filter(x=>x.source==='kk'), ru=d.filter(x=>x.source==='ru');
   const same=kk.length===2&&kk[0].body===kk[1].body;
   const id=r.act, [, ,date,dateKK]=catalog[id], label=r.parent==='0'?'':' · п. '+r.parent;
   const quote=(xs,lang)=>'<div><div class="cap">'+lang.toUpperCase()+' · '+(lang==='ru'?date:dateKK)+'</div>'+
      (xs.length===2&&xs[0].body===xs[1].body?'<p lang="'+lang+'">'+esc(xs[0].body)+'</p>':xs.map(z=>'<p lang="'+lang+'">'+esc(z.label)+') '+esc(z.body)+'</p>').join(''))+
      '<small>'+xs.map(x=>link(x,'Пп. '+x.label+' · строка '+x.line)).join(' · ')+'</small></div>';
   return '<section class="compareRows"><div class="cap">0'+(i+1)+' / 03 · Ст. '+r.article+label+' · <a href="#act/'+id+'">'+esc(catalog[id][0])+'</a></div>'+
    '<h3>'+names[i]+'</h3><div class="twin"><span>'+r.label+')</span><b>=</b><span>'+b.label+')</span><div>Текст на русском совпадает<small>'+ (same?'На казахском тоже':kk.length===1?'В казахской копии одна строка':'На казахском строки различаются')+'</small></div></div>'+
    '<div class="split">'+quote(ru,'ru')+quote(kk,'kk')+'</div>'+
    '<p>'+notes[i]+'</p><small>Вторая выгрузка RU · '+d.filter(x=>x.source==='lex').map(x=>link(x,'строка '+x.line)).join(' · ')+' · KzLaw.Siblings.witness'+i+'</small>'+
    (i===0?'<p><a href="#list/'+findGroup(id,r.article,r.parent)+'">Весь перечень полномочий ↗</a></p>':'')+'</section>';
 };
 panel.innerHTML='<div class="repeats"><h2>Три повтора в законах Казахстана</h2><p>Проверили '+format(report.siblingCounts.rows)+' строк внутри нумерованных перечней. Сравнивали текст после номера, включая пунктуацию. Две выгрузки могут содержать одну и ту же ошибку. Даты снимков указаны отдельно.</p>'+
 names.map((_,i)=>draw(i)).join('')+
 '<p class="note">В поиск попали первые строки действующих по разметке подпунктов, завершённые точкой или точкой с запятой. Родительская позиция и последовательность нумерации должны совпадать. Продолжения и переформулировки не проверяются.</p></div>';
}

function atlasDemo(id){
 const names=['Исключено','Повтор адреса','Ручная модель части нормы','По вводной строке','Роль в перечне','Только фраза','Без модели','Правило из предложения','Интервал от события','Условие и санкция','Условие или исключение','Определение с условием','Зависимость','Процент','Возраст'];
 const category={constitution:'Конституция',code:'Кодексы','constitutional-law':'Конституционные законы',law:'Законы'};
 const items=Object.keys(report.atlas),detail=Object.hasOwn(report.atlas,id);
 const count=(c,i)=>c[report.tags[i]]||0;
 const total=c=>report.tags.slice(1).reduce((a,k)=>a+(c[k]||0),0);
 const fmt=n=>format(n);
 const pct=(v,n)=>n?(100*v/n).toLocaleString('ru-RU',{maximumFractionDigits:1})+' %':'—';
 const c=detail?(direct[id]||{}):S.coverage, n=total(c);
 const order=[2,3,4,7,8,9,10,11,12,13,5,1,6];
 const strip=(a,num)=>{
   if(!num)return '';
   let x=0;
   return '<svg class="strip" viewBox="0 0 '+num+' 10" preserveAspectRatio="none" aria-hidden="true">'+order.map(j=>{
     const size=count(a,j),offset=x;
     x+=size;
     return '<rect x="'+offset+'" y="0" width="'+size+'" height="10" class="tone'+j+'"></rect>';
   }).join('')+'</svg>';
 };
 const intro=(detail?srcWarning(id):'')+'<section class="atlas">'+(detail?back('atlas','Все 313 актов'):'<div class="cap">Структура · '+items.length+' актов из '+fmt(S.catalog)+' в каталоге</div>')+
 '<h2>'+(detail?esc(catalog[id][0]):'Какие пункты уже разобраны?')+'</h2>'+
 (detail?'<small><a href="#act/'+id+'">Карточка акта</a> · '+esc(id)+' · RU '+esc(catalog[id][2])+' · <code>KzLaw.Coverage.'+report.atlas[id][0]+'.ok_'+id+'</code></small>':'')+
 '<p>'+(n?'Из '+fmt(n)+' нумерованных позиций без отметки об исключении у '+fmt(count(c,6))+' пока нет прямой модели. Даже ручная модель может охватывать лишь часть нормы.':'В этом акте нет нумерованных позиций без пометки об исключении. Сами статьи можно открыть в карточке акта.')+'</p>'+
 strip(c,n)+'<div class="atlasLegend">'+[...order,0].map(j=>'<button data-view="'+j+'" aria-pressed="false" '+(count(c,j)?'':'disabled')+'><i class="tone'+j+'"></i>'+names[j]+'<b>'+fmt(count(c,j))+'</b></button>').join('')+'</div>'+
 '<p class="note">В полосе показаны только позиции без отметки об исключении. Каждый пункт и подпункт учитывается один раз. Заголовки, абзацы и статьи целиком в подсчёт не входят. Нажмите на категорию, чтобы отфильтровать список.</p>'+
 '<p><a href="#removed">Проверить 146 исправленных отметок об исключении ↗</a></p><details><summary>Как читать категории</summary><p>Сначала отделены исключённые позиции и неоднозначные адреса. Затем по порядку учитываются частичная ручная модель, тип правила из вводной строки, дополнительная роль в перечне, правило из предложения, интервал от события, санкция, условие или исключение, определение с условием и отдельные слова или числовые границы. Остальные попадают в «Без модели». В эту последнюю группу могут входить определения и ссылки, проверенные отдельно. Lean сверяет число позиций в каждой статье и статус исключения. Разметка остальных категорий и её связь с текстом проверяются отдельно от юридического смысла.</p></details></section>';
 const filters=Object.fromEntries(names.map((v,i)=>[String(i),v]));
 if(detail){
  const positions=new Map();
  report.dependencies.forEach(([a,n,,k],i)=>{if(a===id&&!positions.has(n+'@'+k))positions.set(n+'@'+k,i)});
  const groups=new Map();
  allLists.forEach((g,i)=>{if(g.act===id)for(const x of g.items)groups.set(g.article+'@'+x[4],i)});
  const src=[];
  report.atlas[id][1].forEach(([number,paths,codes],i)=>{
    if(!codes)return;
    const words=paths.split(' '),title=articles[id][i][1];
    for(let k=0;k<codes.length;k++){
      const path=words[k],kind=String(parseInt(codes[k],16)),link=groups.get(number+'@'+k);
      const ci=clauseIndex.get(id+'@'+number+'@'+k);
      const wi=windowIndex.get(id+'@'+number+'@'+k);
      const di=termPosition.get(id+'@'+number+'@'+k);
      const si=sanctionPosition.get(id+'@'+number+'@'+k),gi=gatePositions.get(id+'@'+number+'@'+k)?.[0];
      const pi=positions.get(number+'@'+k);
      src.push({number,title,path,kind,link,k,ci,wi,di,si,gi,pi,f:[kind,[...(pi===undefined?[]:['power']),...(wi?['interval']:[]),...(ci!==undefined?['clause']:[]),...(link!==undefined?['rule']:[]),...(di!==undefined?['sense']:[]),...(si!==undefined?['sanction']:[]),...(gi!==undefined?['gate']:[]),...(pi===undefined&&gi===undefined&&!wi&&ci===undefined&&link===undefined&&di===undefined&&si===undefined?['none']:[])]],s:full([number,path,title,names[+kind]].join(' '))});
    }
  });
  const showPower=e=>e.pi!==undefined&&(remember['atlas/'+id]?.filters[1]==='power'||(!remember['atlas/'+id]?.filters[1]&&e.kind==='12'));
  const showGate=e=>e.gi!==undefined&&(remember['atlas/'+id]?.filters[1]==='gate'||(!remember['atlas/'+id]?.filters[1]&&(e.kind==='10'||e.si===undefined&&e.di===undefined&&!e.wi&&e.ci===undefined&&e.link===undefined)));
  list('atlas/'+id,src,[[filters,'Все категории'],[{rule:'Открыть перечень',clause:'Открыть предложение',interval:'Есть интервал',sense:'Есть определение',sanction:'Есть санкция',gate:'Есть условие',power:'Есть зависимость',none:'Без связи'},'Любая связь']],'Статья, название или путь, например 2/13',
      e=>row(showPower(e)?'power/'+e.pi:e.kind==='11'&&subjectMap.has(e.di)&&remember['atlas/'+id]?.filters[1]!=='sense'?'role/'+e.di:showGate(e)?'gate/'+e.gi:e.si!==undefined&&(!e.wi||remember['atlas/'+id]?.filters[1]==='sanction')?'penalty/'+e.si:e.di!==undefined&&(!e.wi||remember['atlas/'+id]?.filters[1]==='sense')?'sense/'+e.di:e.wi&&(e.kind==='8'||remember['atlas/'+id]?.filters[1]==='interval')?'deadline/'+e.wi[0]:e.ci!==undefined?'clause/'+e.ci:e.link===undefined?'act/'+id:'list/'+e.link,place(e.number,e.path),e.title||'Без заголовка','Индекс '+e.k+' · '+(showPower(e)?'Открыть зависимость':showGate(e)?'Читать условие':e.si!==undefined&&(!e.wi||remember['atlas/'+id]?.filters[1]==='sanction')?'Читать санкцию':e.di!==undefined&&(!e.wi||remember['atlas/'+id]?.filters[1]==='sense')?'Читать определение':e.wi&&(e.kind==='8'||remember['atlas/'+id]?.filters[1]==='interval')?'Рассчитать срок':e.ci!==undefined?'Читать предложение':e.link===undefined?'Карточка акта':'Читать перечень'),names[+e.kind]),intro);
 }else{
  const src=items.map(key=>{
    const z=direct[key]||{},m=total(z),a=catalog[key];
    return {key,z,m,f:[report.tags.flatMap((t,j)=>z[t]?[String(j)]:[]),a[4]],s:full([key,a[0],a[2]].join(' '))};
  }).sort((a,b)=>count(b.z,6)-count(a.z,6)||b.m-a.m||a.key.localeCompare(b.key));
  list('atlas',src,[[filters,'Все категории'],[category,'Все виды актов']],'Код, название или дата снимка',
     ({key,z,m})=>'<a class="row coverageRow" href="#atlas/'+key+'"><div><b>'+esc(catalog[key][0])+'</b>'+strip(z,m)+
      '<small>'+esc(key)+' · учтено '+fmt(m)+' · исключено '+fmt(count(z,0))+'</small></div><span><b>'+fmt(count(z,6))+'</b><small>Без модели · '+pct(count(z,6),m)+'</small></span></a>',intro+
     '<p class="note">Сначала акты, в которых больше всего позиций без модели. Фильтр оставляет акты с выбранной категорией. У девяти актов в разметке нет нумерованных позиций.</p>');
 }
 const picker=$('.bar select'), buttons=[...panel.querySelectorAll('[data-view]')];
 const sync=()=>buttons.forEach(b=>b.setAttribute('aria-pressed',String(picker.value===b.dataset.view)));
 for(const b of buttons)b.onclick=()=>{picker.value=picker.value===b.dataset.view?'':b.dataset.view;picker.dispatchEvent(new Event('change'))};
 picker.addEventListener('change',sync);sync();
}

function lexURL(path){
 return 'https://github.com/lexifina/kazakhstan-law/blob/2c50249bf73b75efd94902e7e641f8d0b2831c7b/'+path;
}
function srcState(st){
 return {checkStatus:'Проверить статус',primaryOnly:'Только LawCodex',shared:'В обеих копиях',secondaryOnly:'Только Lexifina'}[st];
}
function srcLabel(id){return catalog[id]?.[0]||report.sources[id][1]||id}
function srcWarning(id){
 const record=report.sources[id];
 if(!record||record[0]!=='checkStatus')return '';
 return '<section class="statusNote"><b>В другой копии указана утрата силы</b><p>'+esc(record[2])+'</p>'+
 '<a href="#source/'+id+'">Сверить основания и исключения ↗</a></section>';
}
function dataSources(){
 const c=report.sourceCounts;
 const intro='<section class="atlas"><div class="cap">Два архива · совпадение по коду «Әділет»</div>'+
 '<h2>Какие редакции попали в модель?</h2>'+
 '<p>Кодов в LawCodex — '+format(c.primary)+', в Lexifina — '+format(c.second)+'. Совпало '+format(c.common)+'. Это снимки разных лет, в том числе архивные документы.</p>'+
 '<div class="sourceBreak"><div><b>'+c.states.checkStatus+'</b> актов требуют проверки статуса</div><div><b>'+c.additional+'</b> кода только в Lexifina</div><div><b>'+format(c.articleFiles)+'</b> файлов статей у дополнительных актов</div></div>'+
 '<p>Первые девять актов входят в структуру Lean. В другой копии есть отметка об утрате силы. У некоторых норм отдельная дата окончания. Для дополнительных кодов разобраны номера статей и строк. В подсчёт покрытия 313 актов они не входят.</p>'+
 '<p>В '+format(report.secondaryCounts.acts)+' документах найдено '+format(report.secondaryCounts.numbers)+' строк с нумерацией. Из них '+format(report.secondaryCounts.byStatus.found)+' можно открыть по номеру без неоднозначности. У '+format(report.secondaryCounts.extraSuffix)+' файлов номер отличается от напечатанного в статье. <a href="#page/K930001000_:1-2">Конституция 1993 года ↗</a> · <a href="#page/T090000099_:11-2">Три файла об одной статье ↗</a></p>'+
 '<p>В '+report.clockSources.keys+' файлах «преамбула» найдены заголовки статей. '+external(lexURL(report.sources.K1400000231[3].replace('README.md','преамбула.md')),'Пример УПК')+' · <a href="#embedded/K1400000231">Найти статью по номеру ↗</a></p>'+
 '<div class="caseLinks"><a href="#turnover">Что изменилось 1 июля 2026 года ↗</a><a href="#source/Z010000242_">Девять исключений ↗</a><a href="#source/Z2600000296">Статьи закона о Президенте ↗</a></div></section>';
 const labels=Object.fromEntries(['checkStatus','secondaryOnly','primaryOnly','shared'].map(k=>[k,srcState(k)]));
 const data=Object.entries(report.sources).map(([id,[st,name,marked]])=>({id,st,marked,f:[st,marked?'yes':'no'],s:full([id,name,marked,srcLabel(id)].join(' '))})).sort((a,b)=>Object.keys(labels).indexOf(a.st)-Object.keys(labels).indexOf(b.st)||a.id.localeCompare(b.id));
 list('sources',data,[[labels,'Все источники'],[{yes:'Есть пометка об утрате силы',no:'Без найденной пометки'},'Все пометки']],'Код документа или слова из названия',
 ({id,st,marked})=>row('source/'+id,id,srcLabel(id),marked?'Есть пометка об утрате силы':catalog[id]?scope[catalog[id][1]]:'Дополнительный индекс',srcState(st),st==='checkStatus'),intro);
}
function sourceDetail(id){
 const [st,name,marked,file,count]=report.sources[id],data=report.extra[id]||[];
 const notes=report.changes.filter(r=>r.old===id||r.new===id);
 const intro=back('sources','Оба архива')+'<section class="detail"><div class="cap">'+srcState(st)+' · '+id+'</div><h2>'+esc(srcLabel(id))+'</h2>'+
 (name&&name!==srcLabel(id)?'<p>Заголовок Lexifina · '+esc(name)+'</p>':'')+
 '<p>'+actURL(id)+(file?' · '+external(lexURL(file),'Заголовок Lexifina'):'')+(catalog[id]?' · <a href="#act/'+id+'">Карточка LawCodex ↗</a>':'')+'</p>'+
 (marked?'<p class="statusNote">'+esc(marked)+'</p>':'<p>Пометка об утрате силы не найдена в проверенном заголовке. Действие документа требует отдельной проверки.</p>')+
 notes.map(r=>'<p><a href="#source/'+(id===r.old?r.new:r.old)+'">'+r.old+' → '+r.new+'</a> · '+external(lexURL(r.file)+'#L2-L'+r.at,'Ст. '+r.article)+' · 01.07.2026</p>').join('')+
 (notes.length||['Z010000242_','K2600000253'].includes(id)?'<p><a href="#turnover">Сравнить даты и исключения ↗</a></p>':'')+
 (Object.hasOwn(report.embedded,id)?'<p><a href="#embedded/'+id+'">Заголовки внутри преамбулы · '+format(report.embedded[id].length)+' ↗</a></p>':'')+
 (['K950001000_','K2600000000','Z010000267_'].includes(id)?'<p><a href="#constitution">Сравнить редакции Конституции и даты праздников ↗</a></p>':'')+
 (st==='secondaryOnly'?'<p>В дополнительном индексе '+format(+count)+' файлов статей. Время действия, редакции и содержание статей отдельно не подтверждены.</p>':'')+'</section>';
 if(!data.length){panel.innerHTML=intro;return}
 secondaryList(id,data,intro);
}
function turnover(){
 const sources=report.construction;
 const refs=sources.map(x=>external(archive+x.file+'#L'+x.first+'-L'+x.last,(x.file.slice(0,2).toUpperCase()+' · '+x.first))).join(' · ');
 panel.innerHTML=back('sources','Оба архива')+'<section class="atlas"><div class="cap">Проверка по датам · ст. 148 Строительного кодекса</div>'+
 '<h2>Что сохранилось от старого закона?</h2><p>Закон об архитектурной деятельности отменён с 1 июля 2026 года с девятью исключениями. У новых положений тоже разные даты. Выберите день, чтобы сопоставить границы.</p>'+
 '<div class="tripInputs"><label>Дата проверки <input type="date" id="switchDate" value="2026-07-01" min="2026-01-01" max="2099-12-31"></label>'+
 '<select id="turnDay" aria-label="Граница"><option value="">Другая дата</option>'+['2026-06-30','2026-07-01','2027-01-01','2028-06-30','2028-07-01'].map(d=>'<option value="'+d+'">'+localDate(d)+'</option>').join('')+'</select></div>'+
 '<div id="preserved" aria-live="polite"></div><small>'+refs+' · KzLaw.Replacement.retained</small>'+
 '<details><summary>Какие именно девять фрагментов?</summary><p>Ст. 20, подпункты 11-1, 23-19, 23-20, 23-22, 23-25, 23-26. Ст. 24, п. 1, пп. 17-6. Ст. 25, п. 1, пп. 18-6. Ст. 32-1, п. 1, только второй абзац.</p></details>'+
 '<p class="note">Для строительных норм учитывается только статья 148. Дату после «до» читаем как первый день после окончания срока. Продление одного абзаца не распространяется на весь пункт. До начала действия этой статьи ответ о прежнем законе остаётся открытым.</p>'+
 '<h3>Пять отмен в четырёх конституционных законах</h3><p id="whichDay"></p>'+
 report.changes.map(r=>'<div class="row"><div><a href="#source/'+r.old+'">'+esc(srcLabel(r.old))+'</a><small>'+r.old+'</small></div><div><a href="#source/'+r.new+'">'+esc(srcLabel(r.new))+'</a><small>'+r.new+' · '+external(lexURL(r.file)+'#L2-L'+r.at,'Статья '+r.article)+'</small></div></div>').join('')+
 '<p class="note">Слева прежние акты, справа документы с положением об отмене. Переход не устанавливает юридическое правопреемство и не переносит ссылки автоматически.</p></section>';
 const input=$('#switchDate'),select=$('#turnDay');
 function update(){
   const d=input.value;
   select.value=[...select.options].some(x=>x.value===d)?d:'';
   if(!d||!input.validity.valid){$('#preserved').textContent='Проверьте дату';$('#whichDay').textContent='';return}
   const active=d>='2026-07-01', end=d>='2028-07-01';
   $('#preserved').innerHTML='<div class="split readings"><section><div class="cap">Закон № 242 · 2001</div><h3>'+
    (!active?'До общей отмены':end?'Срок девяти исключений истёк':'Сохраняются девять фрагментов')+'</h3><p>'+
    (active&&!end?'В ст. 32-1 у п. 1 второй абзац проходит эту проверку. Первый и третий уже нет.':'Граница для исключений — 1 июля 2028 года.')+'</p></section>'+
    '<section><div class="cap">Кодекс № 253 · 2026</div><h3>'+(active?'Общая дата наступила':'До общей даты')+'</h3><p>Ст. 61, п. 3, ч. 2 · '+(d>='2027-01-01'?'срок наступил':'с 01.01.2027')+'<br>Ст. 57 и 58 · '+(end?'срок наступил':'с 01.07.2028')+'</p></section></div>';
   $('#whichDay').textContent=localDate(d)+(active?' · Дата всех пяти отмен наступила.':' · Эти отмены ещё не наступили. Действие старых актов на выбранный день отдельно не проверено.');
 }
 input.oninput=update;select.onchange=()=>{if(select.value)input.value=select.value;update()};update();
}

const clauseIndex=new Map(report.clauses.map(([a,n,,k],i)=>[a+'@'+n+'@'+k,i]));
const clauseNames={ban:'Запрет',duty:'Обязанность',may:'Разрешение',claim:'Право',admit:'Допустимость',
 subjectTo:'Подлежит',notSubjectTo:'Не подлежит',deemed:'Признаётся',notDeemed:'Не признаётся',applies:'Применяется',
 notApplies:'Не применяется',defines:'Устанавливается',approves:'Утверждается',performs:'Осуществляется'};
const scopeNames={plain:'Без отдельной проверки',given:'Условие',unless:'Исключение'};
const inputChoice=(id,label,items,value)=>'<label>'+esc(label)+'<select id="'+id+'">'+Object.entries(items).map(([k,v])=>'<option value="'+esc(k)+'"'+(String(value)===k?' selected':'')+'>'+esc(v)+'</option>').join('')+'</select></label>';
function clausesDemo(act){
 const id=Object.hasOwn(report.clauseFiles,act)?act:'';
 const items=report.clauses.map(([a,n,p,k,line,kind,sign,,,,,,,body],i)=>({i,a,n,p,body,kind,sign,f:[kind,sign],s:full([a,n,p,body,catalog[a][0]].join(' '))})).filter(e=>!id||e.a===id);
 const c=report.clauseCounts;
 list('clauses/'+id,items,[[clauseNames,'Все виды'],[scopeNames,'Условия и исключения']],'Например, покупатель или обязательства',
  x=>row('clause/'+x.i,place(x.n,x.p),x.body.length>160?x.body.slice(0,157)+'…':x.body,catalog[x.a][0]+(x.sign==='plain'?'':' · '+scopeNames[x.sign]),clauseNames[x.kind]),
  '<section class="atlas">'+(id?back('clauses','Все акты'):'')+'<h2>'+(id?esc(catalog[id][0]):'Как работает одна фраза закона?')+'</h2>'+
  '<p>В '+c.acts+' актах выделены '+format(c.entries)+' предложений с одним предикатом. В '+(c.guards.given+c.guards.unless)+' случаях условие или исключение проверяется отдельно. Откройте строку и задайте факты.</p>'+
  '<p class="note">Совпадений обеих частей фразы с противоположными операторами — '+c.opposite+'. Это узкая проверка слов без синонимов. Она не исключает коллизий. Смысл текста по обе стороны от выделенного слова требует проверки.</p></section>');
}
function clauseDetail(i){
 const [a,n,p,k,line,kind,sign,start,first,end,stop,u,v,body,mod,offset]=report.clauses[i];
 const chars=Array.from(body),part=(x,y)=>esc(chars.slice(x,y).join(''));
 const spans=[[first,end,'op']];if(v)spans.push([u,v,'test']);
 let at=0,quote='';
 for(const [x,y,name] of spans.sort((a,b)=>a[0]-b[0])){quote+=part(at,x)+'<mark class="'+name+'">'+part(x,y)+'</mark>';at=y}
 quote+=part(at);
 const obs=['ban','duty'].includes(kind);
 const labels={...clauseNames,...outcomes,satisfied:'Условие выполнено',allowed:'Действие разрешено',entitled:'Предусмотрено право',admissible:'Допустимо'};
 panel.innerHTML=back('clauses','Все предложения')+' · <a href="#clauses/'+a+'">Только этот акт</a> · <a href="#atlas/'+a+'">Покрытие</a>'+
  '<section class="atlas">'+srcWarning(a)+'<h2>'+place(n,p)+' · '+clauseNames[kind]+'</h2><p>'+esc(catalog[a][0])+' · '+esc(catalog[a][2])+'</p>'+
  '<blockquote class="verbatim">'+quote+'</blockquote><small>'+external(archive+report.clauseFiles[a]+'#L'+line,'Строка '+line)+' · '+actURL(a)+' · KzLaw.Clauses.'+mod+'.entries['+offset+']'+timingLinks(a,n,k)+'</small>'+
  '<div class="controls">'+inputChoice('residual','Прочие условия выполнены?',factLabels,'missing')+
  (sign==='plain'?'':inputChoice('condition',sign==='given'?'Условие выполнено?':'Исключение применимо?',factLabels,'missing'))+
  (obs?inputChoice('conduct','Действие совершено?',factLabels,'missing'):'')+'</div>'+
  '<div id="clauseOut" class="outbox" aria-live="polite"></div>'+
  '<p>В прочие условия входят дата, участники, область применения и все оговорки, кроме выделенной отдельно. Разбор автоматический. Проверьте, верно ли он выделил действие или признак.</p>'+
  '<p class="note">Фрагменты слева и справа от оператора сохранены целиком. Ни один из них автоматически не считается субъектом. Отказ по этой проверке оставляет открытыми другие основания.</p></section>';
 function calc(){
   const key=[kind,sign,$('#residual').value,$('#condition')?.value||'missing',$('#conduct')?.value||'missing'].join('/');
   const out=report.exchange.clause[key];
   $('#clauseOut').textContent=labels[out];$('#clauseOut').classList.toggle('flag',out==='breach');
 }
 for(const e of panel.querySelectorAll('select'))e.onchange=calc;
 calc();
}

function exchangeDemo(){
 const select=inputChoice,D=report.exchange;
 const goods={ordinary:'Вне шести исключений',medical:'Лекарства и медизделия',underwear:'Нательное бельё',hosiery:'Чулочно-носочные изделия',animalsPlants:'Животные и растения',listedByLength:'Метражный товар из списка',phone:'Абонентское устройство'};
 const goodState=['Непродовольственный товар','Надлежащее качество','Не был в употреблении','Сохранён товарный вид','Сохранены свойства','Пломбы сохранены','Ярлыки сохранены'];
 const shift={0:'Без переноса',1:'+1 день',2:'+2 дня',3:'+3 дня'};
 const sources=report.exchangeSources.map(r=>external((r.source==='law'?archive+r.file:lexURL(r.file))+'#L'+r.first+'-L'+r.last,
   (r.source==='law'?r.lang.toUpperCase():'Lexifina')+' · '+({Z100000274_:'ЗПП',Z2600000320:'№ 320',K940001000_:'ГК',K990000409_:'ГК'})[r.act]+' '+r.article));
 const opt={14:'14 дней',21:'21 день',30:'30 дней'};
 const num=(lo,hi)=>Object.fromEntries(Array.from({length:hi-lo+1},(_,i)=>[lo+i,lo+i]));
 panel.innerHTML='<section class="atlas exchange"><div class="cap">Защита прав потребителей · статьи 14 и 30</div>'+
  '<h2>С какого дня считать две недели?</h2>'+
  '<p>Предположим, что приобретение и передача произошли в разные дни. В статье 14 срок привязан к передаче, в статье 30 — к приобретению. Нулевой день здесь означает приобретение. Дата оплаты сама по себе его не определяет.</p>'+
  '<div class="controls">'+select('lag','День передачи',num(0,15),3)+select('after','Дней после передачи',num(1,45),12)+select('advert','Срок, объявленный продавцом',opt,14)+select('contract','Срок по договору',opt,14)+'</div>'+
  '<div id="clockChart"></div><div class="outbox" id="difference" aria-live="polite"></div>'+
  '<p class="note">Статья 14 отсылает к статье 30. Разница в сроках показывает, где важно толкование. Если считать приобретением передачу, выберите день 0. Срок начнётся на следующий день. Статьи 238 и 452 ГК содержат оговорки о переходе права собственности и доставке.</p>'+
  '<details><summary>Последний день оказался нерабочим</summary><p>Укажите сдвиг до ближайшего рабочего дня отдельно для каждого срока по статье 175 ГК. Производственный календарь в модель не входит.</p><div class="controls">'+select('buyerShift','Статья 14',shift,0)+select('sellerShift','Статья 30 п. 1',shift,0)+select('extraShift','Статья 30 п. 1-1',shift,0)+'</div></details>'+
  '<h3>Какие условия выполняются?</h3>'+
  '<div class="controls">'+select('product','Товар',goods,'ordinary')+select('version','Редакция подпункта 6)',{false:'До 20.08.2026',true:'С 20.08.2026'},true)+
  select('verified','Устройство верифицировано?',factLabels,'missing')+select('receipt','Документ о покупке',{present:'Сохранён',lost:'Утерян',notIssued:'Не выдан',other:'Иной случай'},'present')+
  select('sale','Покупка у продавца доказана?',factLabels,'missing')+select('stock','Есть нужный товар для обмена?',factLabels,'no')+
  select('otherFacts','Прочие условия п. 1 выполнены?',factLabels,'yes')+select('special','Все условия п. 1-1 выполнены?',factLabels,'no')+'</div>'+
  '<p class="note" id="phoneCase"></p><details><summary>Вид и состояние товара</summary><div class="checks">'+goodState.map((x,i)=>'<label><input type="checkbox" checked id="good'+i+'"> '+x+'</label>').join('')+'</div></details>'+
  '<div id="exchangeTests" aria-live="polite"></div>'+
  '<p>Первая строка изолирует срок из статьи 14. Вторая добавляет срок из статьи 30. В обеих принимаются одинаковые остальные требования пункта 1. Третья показывает самостоятельную обязанность обеспечить обмен или возврат. Право на возврат при отсутствии замены показано отдельно.</p>'+
  '<p>Пункт 1-1 даёт отдельный срок 30 дней от приобретения для прямо названных случаев, в том числе продажи с истекшим сроком годности. Не каждый недостаток подпадает под него. Выберите «Да» только если проверили все основания. Эта ветка независима от состояния товара в пункте 1.</p>'+
  '<p class="note">Проверки независимы. Значение «Нет» оставляет открытыми другие основания. Здесь не решается вопрос о применимой редакции для переходящих случаев, о допустимости продажи устройства или о других требованиях покупателя.</p>'+
  '<details><summary>Расчёт, редакции и исходные строки</summary><p>Сроки из статей 173 и 175 ГК применены как явные предпосылки. Статья 454 ГК также привязывает 14 дней к передаче. В этой модели сравниваются календарные дни без часов. Изменения периода проверяются по одному, связь между объявлением и договором требует проверки в конкретной сделке.</p>'+
  '<p>В старую строку 6) добавлены слова «прошедшего верификацию». Результат сверён со второй копией. Первая публикация '+external('https://www.gov.kz/org/zhetysu-oblysy/press/news/details/1263494?lang=ru','20 июня 2026 года')+' · '+external('https://kazpravda.kz/n/zakon-respubliki-kazahstan-ub/','Текст поправки')+'</p>'+
  '<p>'+sources.join(' · ')+'</p><small>KzLaw.Exchange · split_iff · gap_size · extension · changed · divergence</small></details></section>';
 const el=id=>document.getElementById(id),value=id=>el(id).value;
 const lookup=(x,...ks)=>D[x][ks.join('/')];
 function run(){
  const lag=+value('lag'),since=+value('after'),day=lag+since;
  const [buyer,bt]=lookup('clock',value('advert'),value('buyerShift'),since);
  const [seller,st]=lookup('clock',value('contract'),value('sellerShift'),day);
  const endB=lag+Number(bt),endS=Number(st),max=Math.max(day,endB,endS)+1;
  const track=(title,start,end,ok)=>'<div class="period"><b>'+title+'</b><svg viewBox="0 0 800 28" preserveAspectRatio="none" aria-hidden="true" class="rail"><rect y="6" height="16" width="800" fill="#e2e4da"/><rect y="6" height="16" x="'+800*start/max+'" width="'+800*(end-start)/max+'" fill="'+(ok==='false'?'#c38a67':'#007063')+'"/><rect x="'+(800*day/max-2)+'" width="4" height="28" fill="#111"/></svg><span>Дни '+(start+1)+'–'+end+'</span></div>';
  el('clockChart').innerHTML=track('Ст. 14 · от передачи',lag,endB,buyer)+track('Ст. 30 · от приобретения',0,endS,seller);
  const difference=el('difference');difference.classList.toggle('flag',buyer!==seller);
  difference.textContent='Обращение в день '+day+' · '+(buyer===seller?(buyer==='true'?'оба срока соблюдены':'оба срока прошли'):(buyer==='true'?'по ст. 14 ещё в срок, по ст. 30 уже поздно':'по ст. 30 ещё в срок, по ст. 14 уже поздно'));
  const phone=value('product')==='phone',now=value('version')==='true',kind=lookup('kind',value('product'),now,value('verified'));
  el('verified').disabled=!phone||!now;
  el('sale').disabled=!['lost','notIssued'].includes(value('receipt'));
  el('phoneCase').textContent=phone?(now?'В новой редакции исключение касается верифицированных устройств. Без данных о верификации результат остаётся открытым.':'В старом тексте исключение охватывает все абонентские устройства сотовой связи.'):'Документ о покупке можно заменить доказательством покупки у этого продавца, если документ утерян или не выдан.';
  const mask=goodState.reduce((n,x,i)=>n+(el('good'+i).checked?1<<i:0),0);
  const proof=lookup('proof',value('receipt'),value('sale'));
  const base=lookup('base',value('otherFacts'),kind,proof,D.state[mask]);
  const [one,both,duty]=lookup('read',base,buyer,seller);
  const refund=lookup('refund',both,value('stock'));
  const special=lookup('exceptional',value('special'),value('extraShift'),day);
  el('exchangeTests').innerHTML=[['Обмен с проверкой срока статьи 14',one],['Обмен при соблюдении обоих сроков',both],['Обмен или возврат по статье 30 п. 1',duty],['Возврат при отсутствии замены и соблюдении обоих сроков',refund],['Отдельное основание по статье 30 п. 1-1',special]].map(([x,r])=>'<div><span>'+x+'</span><b data-out="'+r+'">'+factLabels[r]+'</b></div>').join('');
 }
 for(const e of panel.querySelectorAll('select,input'))e.onchange=run;
 run();
}


function timingLinks(a,n,k){
 return (windowIndex.get(a+'@'+n+'@'+k)||[]).map(i=>{const r=report.intervals[i];return ' · <a href="#deadline/'+i+'">Срок '+r[9]+' · '+timeUnit[r[8]]+' ↗</a>'}).join('');
}
const groupByPosition=new Map();
allLists.forEach((g,i)=>g.items.forEach(x=>groupByPosition.set(g.act+'@'+g.article+'@'+x[4],i)));
const windowIndex=new Map();
report.intervals.forEach(([a,n,,k],i)=>{
 const key=a+'@'+n+'@'+k;
 if(!windowIndex.has(key))windowIndex.set(key,[]);
 windowIndex.get(key).push(i);
});
const timeUnit={work:'Рабочие дни',calendar:'Календарные дни',days:'Дни без уточнения',daily:'Сутки',weeks:'Недели',hours:'Часы',months:'Месяцы',years:'Годы'};
const timeBound={upper:'Верхняя граница',lower:'Нижняя граница',length:'Длительность',noticeMin:'Минимум до события',noticeMax:'Максимум до события'};
const timeMark={article:'Совпадает строка статьи',preamble:'Совпадает в преамбуле',noKey:'Нет второго ключа',noHeading:'Нет второго заголовка',noExactLine:'Строка не совпала',ambiguous:'Несколько вариантов'};
const timeAnchor={fromDay:'Со дня',fromDate:'С даты',fromMoment:'С момента',after:'После',next:'Со следующего дня',prior:'До события'};
const viaTiming=i=>i>=177&&i<=179?'court':i===1315||i===1316?'eco':[1167,1168,1178,1179,1180].includes(i)?'admin':'';
function embeddedDemo(id){
 const path=report.sources[id][3].replace(/README\.md$/,'преамбула.md');
 const src=report.embedded[id].map(([n,lo,hi,m])=>({n,lo,hi,m,f:[m===1?'one':'multi'],s:full('статья '+n+' '+lo)}));
 list('preamble/'+id,src,[[{one:'Без повтора номера',multi:'Повтор номера'},'Все номера']],'Статья или первая строка',
  r=>'<div class="row"><div>'+external(lexURL(path)+'#L'+r.lo+'-L'+r.hi,'Статья '+r.n)+'<small>Строки '+r.lo+'–'+r.hi+'</small></div><span>'+(r.m===1?'Один заголовок':'Номер встречается '+r.m+' раз')+'</span></div>',
  back('source/'+id,'К сверке')+'<section class="atlas"><h2>'+esc(srcLabel(id))+'</h2><p>В файле «преамбула.md» встречаются строки, начинающиеся со слова «Статья» и номера. Диапазон идёт до следующего такого заголовка или конца файла. Он может включать цитату, другую редакцию или служебный текст. Эти заголовки отдельно в покрытие не добавлены.</p></section>');
}
function deadlineList(arg){
 const id=Object.hasOwn(report.windowFiles,arg)?arg:'';
 const src=report.intervals.map(([a,n,p,k,l,u,v,w,scale,qty,rel,anchor,body,,,status],i)=>({a,n,p,i,body,qty,scale,rel,anchor,u,w,f:[scale,rel,status,anchor],s:full([a,catalog[a][0],n,p,qty,body].join(' '))})).filter(x=>!id||x.a===id);
 const c=report.windows,t=report.clockSources.cases;
 list('deadlines/'+id,src,[[timeUnit,'Все единицы'],[timeBound,'Все границы'],[timeMark,'Любая сверка'],[timeAnchor,'Любое начало']],'Слова из текста, акт или число',
  x=>row('deadline/'+x.i,place(x.n,x.p),Array.from(x.body).slice(x.u,x.w+66).join('')+(x.body.length>x.w+66?'…':''),catalog[x.a][0]+' · '+timeBound[x.rel],x.qty+' · '+timeUnit[x.scale]),
  (id?back('deadlines','Все интервалы'):'')+'<section class="atlas"><h2>'+(id?esc(catalog[id][0]):'Сроки от даты или события')+'</h2>'+
  '<p>В '+c.acts+' актах найдено '+format(c.count)+' интервалов с числом, единицей и указанием на исходное событие. Для '+format(t.article+t.preamble)+' совпала вся строка в двух копиях. Откройте интервал, чтобы проверить границу и прочитать исключения.</p>'+
  '<p class="note">Одна строка может задавать несколько интервалов. Проверка отдельного числа не устанавливает применимость всей нормы.</p>'+
  '<div class="caseLinks"><a href="#timeEdits">Три изменения срока ↗</a><a href="#timing">Начало отсчёта ↗</a><a href="#timing/admin">Обращение ↗</a><a href="#timing/court">Суд ↗</a><a href="#timing/eco">Публикация заключения ↗</a></div></section>');
}
const dayMS=86400000;
const dayId=s=>Date.parse(s+'T00:00:00Z')/dayMS;
const isoDay=x=>new Date(x*dayMS).toISOString().slice(0,10);
const weekday=x=>((x+3)%7+7)%7;
const describeDay=x=>isoDay(x).split('-').reverse().join('.')+' · '+['пн','вт','ср','чт','пт','сб','вс'][weekday(x)];
const dateField=(title,day='2026-02-05')=>'<label>'+title+'<input type="date" id="dayBase" min="1900-01-01" max="2200-12-31" value="'+day+'"></label>';
function shiftedMonth(base,n){
 const d=new Date(base*dayMS);
 const last=new Date(Date.UTC(d.getUTCFullYear(),d.getUTCMonth()+n+1,0)).getUTCDate();
 return Date.UTC(d.getUTCFullYear(),d.getUTCMonth()+n,Math.min(last,d.getUTCDate()))/dayMS;
}
function calendarFields(){
 return '<details class="calEdit"><summary>Изменить рабочие и выходные дни</summary><div class="controls"><label>Ещё выходные<input id="closedDates" placeholder="2026-02-06 2026-02-09"></label><label>Рабочие вместо выходных<input id="openDates" placeholder="2026-02-07"></label></div><p class="note">Перечислите даты через пробел в формате ГГГГ-ММ-ДД. По умолчанию рабочие дни с понедельника по пятницу, без праздников и переносов.</p></details>';
}
function readCal(){
 const tokens=id=>$(id).value.trim().split(/\s+/).filter(Boolean);
 const closed=new Set(tokens('#closedDates')),open=new Set(tokens('#openDates'));
 if([...closed].some(s=>open.has(s))||[...closed,...open].some(s=>!/^(19|20|21|22)\d\d-\d\d-\d\d$/.test(s)||!Number.isInteger(dayId(s))||isoDay(dayId(s))!==s))return null;
 return d=>open.has(isoDay(d))||(!closed.has(isoDay(d))&&weekday(d)<5);
}
function nthOpen(base,n,cal){
 for(let i=0;i<5000;i++)if(cal(base+i)&&--n===0)return base+i;
 return null;
}
function calendarLimit(base,scale,n,start,cal){
 if(scale==='work')return nthOpen(base+start,n,cal);
 if(scale==='months'||scale==='years')return shiftedMonth(base,n*(scale==='years'?12:1));
 return base+start+n*(scale==='weeks'?7:1)-1;
}
function deadlineDetail(i){
 const [a,n,p,k,line,u,v,w,scale,qty,rel,anchor,body,mod,off,status,file,at]=report.intervals[i];
 const chars=Array.from(body),part=(x,y)=>esc(chars.slice(x,y).join(''));
 const edit=report.edits.find(e=>Number(e.row)===i);
 const dateOK=anchor!=='prior'&&scale!=='hours';
 const choice=dateOK&&!['months','years'].includes(scale)&&!['next','after'].includes(anchor);
 const siblings=windowIndex.get(a+'@'+n+'@'+k).filter(j=>j!==i);
 const gi=groupByPosition.get(a+'@'+n+'@'+k);
 const hint=(rel==='length'?'Длительность':anchor==='prior'?'Сколько оставалось до события':'Сколько прошло от события')+' · '+timeUnit[scale].toLowerCase();
 const ci=clauseIndex.get(a+'@'+n+'@'+k);
 panel.innerHTML=back('deadlines','Все интервалы')+' · <a href="#deadlines/'+a+'">Только этот акт</a> · <a href="#atlas/'+a+'">Покрытие</a>'+
  '<section class="atlas periodBox">'+srcWarning(a)+'<h2>'+place(n,p)+' · '+timeBound[rel]+'</h2><p>'+esc(catalog[a][0])+' · '+esc(catalog[a][2])+'</p>'+
  '<blockquote class="verbatim">'+part(0,u)+'<mark class="op">'+part(u,v)+'</mark><mark class="test">'+part(v,w)+'</mark>'+part(w)+'</blockquote>'+
  '<small>'+external(archive+report.windowFiles[a]+'#L'+line,'Исходник · '+line)+' · '+(file?external(lexURL(file)+'#L'+at,timeMark[status]):timeMark[status])+' · '+actURL(a)+' · KzLaw.Deadlines.'+mod+'.spans['+off+']</small>'+
  (edit?'<p class="statusNote">Срок в этой копии изменён поправкой. <a href="#timeEdits">Сравнить редакции ↗</a></p>':'')+
 '<div class="caseLinks">'+(viaTiming(i)?'<a href="#timing/'+viaTiming(i)+'">Сравнить связанные сроки ↗</a>':'')+
  (gi!==undefined?'<a href="#list/'+gi+'">Открыть перечень ↗</a>':'')+
  (ci!==undefined?'<a href="#clause/'+ci+'">Правило из предложения ↗</a>':'')+
  siblings.map(j=>'<a href="#deadline/'+j+'">'+esc(timeBound[report.intervals[j][10]])+' · '+report.intervals[j][9]+' · '+timeUnit[report.intervals[j][8]]+' ↗</a>').join('')+'</div>'+
  '<div class="controls"><label>'+hint+'<input id="distance" type="number" min="0" max="999999" step="1" value="'+qty+'"></label></div>'+
  '<div id="constraint" class="outbox" aria-live="polite"></div><p class="note">Сравнивается только число в указанных единицах. Проверьте, что выбрано нужное событие. Обе границы считаются включительными. Период со словом «до» требует отдельной проверки.</p>'+
  (dateOK?'<h3>Пример по календарю</h3><div class="controls">'+dateField('Исходная дата')+
    (choice?inputChoice('firstDay','Первый день',{1:'Следующий день',0:'День события'},1):'')+
    (rel!=='lower'&&scale!=='work'?inputChoice('roll','Если последний день нерабочий',{no:'Оставить дату',yes:'Перенести на рабочий'},'no'):'')+'</div>'+
    '<p id="calDate" class="outbox" aria-live="polite"></p><p class="note">Пример для пятидневной недели без праздников. '+(['months','years'].includes(scale)?'Берём соответствующее число исходной даты в целевом месяце или его последний день.':choice?'Начало отсчёта нужно подтвердить по применимой норме.':'Отсчёт после события, с последующего дня.')+' Дата вычисляется отдельно от числовой проверки выше.</p>'+calendarFields():
    '<p class="note">Для этого интервала проверяем только расстояние. Обратный отсчёт и часы не переводятся автоматически в дату.</p>')+'</section>';
 function calc(){
  const x=$('#distance').valueAsNumber;
  const out=$('#constraint');
  const valid=$('#distance').checkValidity()&&Number.isInteger(x);
  const pass=valid&&report.timing.cmp[rel+'/'+(1+Math.sign(x-qty))]==='true';
  out.textContent=valid?(pass?'Числовое условие выполнено':'Числовое условие не выполнено')+' · '+x+' '+({upper:'≤',noticeMin:'≥',noticeMax:'≤',length:'=',lower:'≥'})[rel]+' '+qty+(pass?'':' — неверно'):'Укажите неотрицательное целое число';
  out.classList.toggle('flag',!pass);
  if(!dateOK)return;
  const d=$('#dayBase'),y=$('#calDate'),cal=readCal();
  if(!cal||!d.value||!d.checkValidity()){y.textContent='Проверьте даты и исключите повторы между двумя списками.';return}
  const base=dayId(d.value),start=Number($('#firstDay')?.value??1);
  const raw=calendarLimit(base,scale,qty,start,cal);
  const actual=raw!==null&&$('#roll')?.value==='yes'?nthOpen(raw,1,cal):raw;
  y.textContent=actual===null?'Недостаточно календарных данных':'Граница · '+describeDay(actual)+(raw===actual?'':' · до переноса '+describeDay(raw));
 }
 for(const x of panel.querySelectorAll('input,select'))x.oninput=calc;
 calc();
}

function timeLinks(a,n){
 return report.timeEvidence.filter(r=>r.act===a&&r.article===n).map(r=>external((r.source==='lex'?lexURL(r.file):archive+r.file)+'#L'+r.first+'-L'+r.last,({ru:'RU',kk:'KK',lex:'Lexifina'})[r.source]+' · '+n)).join(' · ');
}
function timingDemo(mode){
 const names={start:'Статья 14',admin:'Обращение',court:'Суд',eco:'Открытый доступ'};
 if(!Object.hasOwn(names,mode))mode='start';
 const num=(lo,hi)=>Object.fromEntries(Array.from({length:hi-lo+1},(_,i)=>[lo+i,lo+i]));
 const menu='<div class="switchTime">'+Object.entries(names).map(([k,t])=>'<a href="#timing/'+k+'" '+(mode===k?'aria-current="page"':'')+'>'+t+'</a>').join('')+'</div>';
 const shell=(title,body)=>{panel.innerHTML=menu+'<section class="atlas periodBox"><h2>'+title+'</h2>'+body+'<p class="note">Расчёт проверяет указанные предпосылки. Применимость нормы, специальные сроки и исключения проверяются отдельно.</p></section>'};
 const v=id=>$('#'+id).value;
 const choice=inputChoice,D=report.timing;
 const caseLink=(i,label)=>'<a href="#deadline/'+i+'">'+label+' ↗</a>';
 const fresh=id=>{const el=$('#'+id);return !el.value||!el.checkValidity()?null:dayId(el.value)};
 const result=(s,flag)=>{const el=$('#momentOut');el.classList.toggle('flag',flag);el.textContent=s};
 const output='<div class="outbox" aria-live="polite" id="momentOut"></div>';
 const pair=(name,x)=>'<div class="tick"><span>'+esc(name)+'</span><b>'+esc(x)+'</b></div>';
 let calc;
 if(mode==='start'){
  shell('Входит ли день события в срок?',
   '<p>Закон «О правовых актах», статья 14. В пункте 2 отдельно описаны сроки в днях. Пункт 3 говорит об отсчёте периода в целом. Ниже три буквальных прочтения. Выберите основание и посмотрите, на какой день придётся окончание.</p>'+
   '<div class="controls">'+dateField('Дата или день события')+choice('basis','Что запускает отсчёт',{event:'Событие',date:'Календарная дата',constitutionalEvent:'Событие из Конституции¹'},'event')+
   choice('lengthDays','Сколько дней',num(1,31),2)+'</div>'+
   '<div id="timeGrid"></div>'+output+
   '<p class="note">Учебная пятидневка без праздников. Если последний день нерабочий, показан ближайший следующий рабочий. Для сравнения попробуйте 6 февраля 2026 года.</p>'+
   calendarFields()+
   '<details open><summary>Как прочитаны два пункта</summary>'+
   '<p>В п. 2 на русском следующий день прямо назван для календарной даты, для события употреблено «со дня». В казахской копии п. 2 обе привязки читаются с исходного дня. В п. 3 на обоих языках для обычного периода указан следующий день.</p>'+
   '<p>¹ Особый случай здесь означает только конституционный срок от указанного в Конституции события. В модели для него во всех трёх строках начало совпадает. Общий перенос на рабочий день в примере показан как отдельное допущение.</p>'+
   '<p>Обе копии взяты в разные дни. Это повод сверить толкование и редакции. Приоритет одного пункта по его расположению не задан.</p>'+
   '<small>'+timeLinks('Z1600000480','14')+' · '+actURL('Z1600000480')+' · TimeCases.exact_difference</small></details>');
  calc=()=>{
   const base=fresh('dayBase'),cal=readCal(),n=+v('lengthDays'),basis=v('basis');
   if(base===null||!cal){$('#timeGrid').innerHTML='';result('Проверьте даты в календаре.',true);return}
   const rows=Object.entries({ruTwo:'П. 2 · русский',kkTwo:'П. 2 · казахский',three:'П. 3 · оба языка'}).map(([key,label])=>{
    const offset=+D.first[basis+'/'+key],start=base+offset,raw=start+n-1,rolled=nthOpen(raw,1,cal);
    return {label,start,raw,rolled};
   });
   const captions=['Чтение','Первый день','Последний день','С переносом'];
   $('#timeGrid').innerHTML='<div class="timeHeader">'+captions.map(s=>'<span>'+s+'</span>').join('')+'</div>'+rows.map(r=>
     '<div class="timeRow"><b>'+r.label+'</b>'+[r.start,r.raw,r.rolled].map((d,j)=>'<span data-label="'+captions[j+1]+'">'+(d===null?'Нет данных':describeDay(d))+'</span>').join('')+'</div>').join('');
   if(rows.some(r=>r.rolled===null)){result('Календарь недостаточен для переноса.',true);return}
   const days=rows.map(r=>r.rolled);
   const delta=Math.max(...days)-Math.min(...days);
   const same=rows.every(r=>r.raw===rows[0].raw);
   result(delta?'Разница после переноса в календарных днях — '+delta:same?'Начало и окончание совпадают':'Начало разное, но перенос даёт одну дату',delta>0);
  };
 }else if(mode==='admin'){
  shell('Регистрация или получение?',
    '<p>Статьи 64, 65 и 76 АППК. В обоих примерах исходный день — поступление в компетентный орган. Для прямого обращения берётся регистрация. При перенаправлении по статье 65 проверяется поступление в компетентный орган.</p>'+
    '<div class="controls">'+dateField('Поступило в орган','2026-02-06')+choice('late','Когда поступило',{true:'После окончания рабочего дня',false:'В рабочее время'},'true')+'</div><div id="adminTicks"></div>'+output+
    '<p>Для обоих вариантов отсчитаны 15 рабочих дней со следующего дня после события. Без продления и особого срока. Если день нерабочий, регистрация сдвигается и при выборе «В рабочее время».</p>'+
    '<p class="note">Календарь с понедельника по пятницу без праздников. Срок в три рабочих дня для перенаправления из первого органа идёт отдельно. Дата отправки не заменяет получение.</p>'+calendarFields()+
    '<div class="caseLinks">'+caseLink(1167,'Перенаправление')+caseLink(1178,'Основной срок')+caseLink(1179,'Предел продления')+caseLink(1180,'Извещение')+'</div>'+
    '<small>'+['64','65','76'].map(n=>timeLinks('K2000000350',n)).join(' · ')+'</small>');
  calc=()=>{
   const base=fresh('dayBase'),cal=readCal();
   if(base===null||!cal){$('#adminTicks').innerHTML='';result('Проверьте даты в календаре.',true);return}
   const reg=nthOpen(base+Number(v('late')==='true'),1,cal);
   const direct=reg===null?null:nthOpen(reg+1,15,cal),via=nthOpen(base+1,15,cal);
   if([reg,direct,via].includes(null)){$('#adminTicks').innerHTML='';result('Не хватает рабочих дней.',true);return}
   $('#adminTicks').innerHTML=pair('Регистрация',describeDay(reg))+pair('Прямое обращение · окончание',describeDay(direct))+pair('Перенаправленное · окончание',describeDay(via));
   result(direct===via?'Сроки совпадают':'Расхождение в календарных днях — '+(direct-via),direct!==via);
  };
 }else if(mode==='court'){
  shell('Можно ли назначить заседание в срок?',
   '<p>Частное обвинение, УПК, ст. 411 ч. 2. Поступление жалобы в суд — день 0. Суду дано не более 15 суток. До начала разбирательства нужно отсчитать не менее трёх суток от получения копии с разъяснением прав.</p>'+
   '<div class="controls">'+choice('receiptDay','День получения копии',num(0,21),13)+choice('completeDays','Когда можно начинать',{false:'На третьи сутки',true:'После трёх полных суток'},'false')+
   choice('lowShift','Сдвиг нижней границы в днях',num(0,3),0)+choice('highShift','Сдвиг верхней границы в днях',num(0,3),0)+'</div><div id="trialTicks"></div>'+output+
   '<p>Вручение копии в пределах семи суток по статье 409 оставляет время для заседания. При неявке предусмотрена отправка копии. День отправки и день получения могут различаться.</p>'+
   '<p>В расчёте день события пропускается. Переносы по статье 48 задаются вручную. Наличие календарной даты внутри границ ещё не гарантирует возможность заседания. Разбор не устанавливает законность задержки вручения.</p>'+
   '<div class="caseLinks">'+caseLink(177,'Ст. 409 · вручение')+caseLink(178,'Ст. 411 · максимум')+caseLink(179,'Ст. 411 · минимум')+'</div>'+
   '<small>'+['48','409','411'].map(n=>timeLinks('K1400000231',n)).join(' · ')+'</small>');
  calc=()=>{
   const [lo,hi,ok]=D.court[['receiptDay','completeDays','lowShift','highShift'].map(v).join('/')];
   $('#trialTicks').innerHTML=pair('Самое раннее начало','День '+lo)+pair('Крайний срок','День '+hi);
   result(ok==='true'?(lo===hi?'Остаётся один день — '+lo:'Подходят дни с '+lo+' по '+hi):'Нет дня, удовлетворяющего обеим границам',ok!=='true');
  };
 }else{
  shell('Пять дней на публикацию, тридцать на доступ',
   '<p>Пункт 3 статьи 95 Экологического кодекса. Условия относятся к заключению государственной экологической экспертизы. Срок размещения отсчитывается от выдачи. Продолжительность доступа — от размещения.</p>'+
   '<div class="controls">'+choice('publishedIn','Рабочих дней до размещения',num(0,8),5)+choice('visibleFor','Рабочих дней в открытом доступе',num(0,35),30)+'</div>'+output+
   '<div class="caseLinks">'+caseLink(1315,'Публикация')+caseLink(1316,'Длительность доступа')+'</div><small>'+timeLinks('K2100000400','95')+'</small>');
  calc=()=>{
   const ok=D.eco[v('publishedIn')+'/'+v('visibleFor')]==='true';
   result(ok?'Обе границы соблюдены':'Хотя бы одна граница нарушена',!ok);
  };
 }
 for(const el of panel.querySelectorAll('input,select'))el.oninput=calc;
 calc();
}


function timeEdits(){
 const explanations={
  3118:['Сторона договора о приватизации','В том же пункте для иных заинтересованных лиц и прокурора сохранены шесть месяцев с момента, когда стало или должно было стать известно об основаниях, и предел в три года от подписания. Поправка затрагивает первую ветку.'],
  3286:['Обращение администратора в суд','Срок отсчитывается от выявления сделки при обстоятельствах из пунктов 1 и 2. Месяц меняет и число, и единицу. Приравнивать его к фиксированному числу рабочих дней нельзя.'],
  3408:['Заключительный отчёт и ликвидационный баланс','Отсчёт связан с согласованием с собранием кредиторов. Новый числовой предел допускает ещё три рабочих дня.']};
 const changes=report.edits.map(e=>{
  const [a,n,p,k,l]=report.intervals[+e.row],src=report.sources[e.law][3];
  const home=e.source==='law'?archive+e.file:lexURL(e.file);
  const initial=e.source==='law'?archive+e.intro:lexURL(e.intro);
  const link=(root,x,y)=>root+'#L'+x+'-L'+y;
  const [title,note]=explanations[e.row];
  const before=e.row==='3408'?'двух рабочих дней':e.before,after=e.row==='3408'?'пяти рабочих дней':e.after;
  return '<section class="timeEdit"><div class="cap">'+esc(catalog[a][0])+' · '+place(n,p)+'</div><h3>'+title+'</h3>'+
    '<div class="termsPair"><div>'+external(archive+report.windowFiles[a]+'#L'+l,'Было')+'<b>'+esc(before)+'</b></div><span>→</span><div>'+
    external(lexURL(e.changedFile)+'#L'+e.changedLine,'Стало')+'<b>'+esc(after)+'</b></div></div>'+
    '<p>'+note+'</p><p data-version="'+e.start+'"></p><small>'+
    external(link(home,e.at,e.at),'№ '+Number(e.law.slice(-3))+' · ст. 1 п. '+e.unit)+' · '+
    external(lexURL(src)+'#L5','Публикация '+e.published)+' · '+external(link(initial,e.first,e.last),'Введение в действие')+
    ' · '+caseLinkForEdit(e.row)+'</small></section>';
 }).join('');
 panel.innerHTML=back('deadlines','Все интервалы')+'<section class="atlas periodBox"><h2>Почему в копиях разные сроки?</h2>'+
   '<p>Три расхождения объясняются поправками. В каждом случае после замены слов из закона совпала вся строка. Для сравнения выберите дату редакции.</p>'+
   '<div class="controls">'+choiceForEdit()+'</div><div id="editResult" class="outbox" aria-live="polite"></div>'+
   '<p class="note">Показан только переход между двумя выбранными формулировками без проверки других редакций. Какая норма применяется к конкретному спору, зависит в том числе от переходных правил и фактов.</p>'+changes+'</section>';
 function choiceForEdit(){return inputChoice('asOfEdit','Дата проверки',{'2026-07-10':'10 июля 2026','2026-07-11':'11 июля 2026','2026-10-20':'20 октября 2026','2026-10-21':'21 октября 2026'},'2026-10-21')}
 function caseLinkForEdit(i){return '<a href="#deadline/'+i+'">Старая строка ↗</a>'}
 function draw(){
   const day=$('#asOfEdit').value;
   let count=0;
   for(const p of panel.querySelectorAll('[data-version]')){
    const edited=day>=p.dataset.version;
    count+=Number(edited);p.textContent='Дата введения — '+p.dataset.version.split('-').reverse().join('.')+' · '+(edited?'наступила':'ещё не наступила');
    p.parentElement.querySelector('.termsPair').classList.toggle('later',edited);
   }
   $('#editResult').textContent='Даты введения поправок наступили для '+count+' из 3 строк';
 }
 $('#asOfEdit').onchange=draw;draw();
}
const termScopes={act:'Весь акт',chapter:'Глава',paragraph:'Параграф',unspecified:'Область не определена'};
const termPosition=new Map(report.termsView.map(([a,n,p,k],i)=>[a+'@'+n+'@'+k,i]));
function glossary(){
 const data=report.termsView.map(([a,n,p,k,scope,name,body],i)=>({i,a,n,p,name,scope,
   f:[scope,a==='Z040000588_'&&name==='операционные сутки'?'same':'single'],s:full([name,a,catalog[a][0],n,p,body].join(' '))}));
 list('glossary',data,[[termScopes,'Любая область'],[{same:'Повтор в одном акте',single:'Одна запись в акте'},'Все названия']],
   'Термин, слова из определения, название или код акта',
   x=>row('sense/'+x.i,place(x.n,x.p),x.name,catalog[x.a][0],termScopes[x.scope]),
   '<section class="atlas">'+back('terms','Общие термины')+'<h2>Что означает термин в этом законе?</h2>'+
   '<p>'+format(data.length)+' однострочных определений из '+S.definitions.acts+' актов. Внутри одного акта дважды встретилось только одно название. <a href="#operating">Операционные сутки ↗</a></p>'+
   '<p class="note">Поиск идёт по выделенным строкам. Похожие выражения, синонимы, продолжения и нормы со специальными условиями требуют отдельной проверки.</p></section>');
}
function sense(i){
 const [a,n,p,k,scope,name,body,file,line]=report.termsView[i];
 const siblings=report.termsView.flatMap(([b,u,v,,,t],j)=>t===name&&j!==i?['<p><a href="#sense/'+j+'">'+esc(catalog[b][0])+' · '+place(u,v)+'</a></p>']:[]);
 panel.innerHTML=back('glossary','Все определения')+' · <a href="#atlas/'+a+'">Покрытие акта</a><section class="atlas">'+srcWarning(a)+
    '<div class="cap">'+place(n,p)+' · '+termScopes[scope]+'</div><h2>'+esc(name)+'</h2><p>'+esc(body)+'</p>'+
    '<p>'+esc(catalog[a][0])+' · '+esc(catalog[a][2])+'</p><small>'+external(archive+file+'#L'+line,'Строка '+line)+' · D'+Math.floor(i/100)+'/'+(i%100)+' · '+actURL(a)+'</small>'+
    (subjectMap.has(i)?'<p><a href="#role/'+i+'">Проверить условия определения ↗</a></p>':'')+specialTerm(i)+
    (a==='Z040000588_'&&name==='операционные сутки'?'<p><a href="#operating">Проверить начало суток ↗</a></p>':'')+
    (siblings.length?'<h3>Так же написано</h3>'+siblings.join(''):'')+
    '<p class="note">Заголовок приведён к нижнему регистру. Границу названия и пояснения выделяет программа. Сверяйте её по строке источника. Совпадение названия не переносит определение в другой акт.</p></section>';
}
function dayClock(t,start){return [t<0,start==='?'?null:t<Number(start)]}
function dayScope(purchase,supplier,paid){
 return [purchase&&!supplier?paid:null,purchase&&!paid,purchase&&!supplier&&!paid];
}
function operatingDemo(){
 const lex='https://github.com/lexifina/kazakhstan-law/blob/2c50249bf73b75efd94902e7e641f8d0b2831c7b/';
 const refs=report.operating;
 const ln=(x,t)=>external((x.source==='lex'?lex:archive)+x.file+'#L'+x.line,t);
 const cite=i=>[ln(refs[i],'RU'),ln(refs[i+1],'ҚАЗ'),ln(refs[i+2],'Второй архив')].join(' · ');
 const example=Object.fromEntries(['?','-240','-60','0','60','240'].map(v=>[v,v==='?'?'Не задано':v==='0'?'В то же время':Math.abs(Number(v))/60+' ч '+(Number(v)>0?'позже':'раньше')]));
 panel.innerHTML='<section class="atlas periodBox daybox">'+back('glossary','Все определения')+
   '<div class="cap">Об электроэнергетике · статьи 1 и 19-1</div><h2>Когда начинаются операционные сутки?</h2>'+
   '<div class="split"><div><h3>19) Текущие сутки</h3><p>Здесь речь об управлении исполнением договоров системным оператором. Часовой пояс в подпункте не указан.</p><small>'+cite(0)+'</small></div>'+
   '<div><h3>20-3) Сутки по графику</h3><p>Для реализации суточного графика названы начало и конец — с 00.00 до 24.00 по среднеевропейскому времени.</p><small>'+cite(3)+'</small></div></div>'+
   '<h3>Платёж до начала суток</h3><p>Предположим, что участник оптового рынка купил энергию у единого закупщика. Нулевая минута — начало суток по подпункту 20-3. Введите условное начало по подпункту 19 и сравните один и тот же платёж.</p>'+
   '<div class="controls">'+inputChoice('otherStart','Начало по подпункту 19',example,'?')+
   '<label>Минута платежа относительно нуля<input type="number" min="-300" max="300" step="1" required id="sentAt" value="-1"></label>'+
   inputChoice('supply','Энергоснабжающая организация?',{no:'Нет',yes:'Да'},'no')+'</div>'+
   '<div id="dayAnswer" aria-live="polite"></div>'+
   '<p class="note">Модель читает «до начала» строго. Ровно в момент начала уже поздно. Сдвиги условны. Подпункт 19 не задаёт альтернативный часовой пояс. Различия текста сами по себе не доказывают коллизию.</p>'+
   '<details><summary>Откуда взялось второе определение</summary><p>Подпункт 20-3 добавлен законом № 223-VII. '+ln(refs[17],'Инструкция')+' · '+ln(refs[18],'Формулировка')+'</p><p>'+actURL('Z040000588_')+' · RU '+esc(catalog.Z040000588_[2])+' · ҚАЗ '+esc(catalog.Z040000588_[3])+'</p></details>'+
   '<details><summary>Два определения и условия оплаты на двух языках</summary>'+[0,3,6,9,12].map(i=>'<p>'+esc(refs[i].text)+'</p><p lang="kk">'+esc(refs[i+1].text)+'</p><small>'+cite(i)+'</small>').join('')+'</details>'+
   '<small>KzLaw.OperatingDay · both · changes · consequences · cutoff</small></section>';
 function draw(){
  const field=$('#sentAt'),box=$('#dayAnswer');
  if(!field.checkValidity()){box.textContent='Введите целую минуту от −300 до 300.';return}
  const start=$('#otherStart').value,t=field.valueAsNumber,supplier=$('#supply').value==='yes';
  const [scheduled,current]=dayClock(t,start);
  const desc=v=>v===null?'Нет границы':v?'До начала':'В момент начала или позже';
  const sign=v=>v>0?'+'+v:String(v).replace('-','−');
  const conclusion=current===null?'Сравнение требует второй границы.':current===scheduled?'При заданных границах ответ одинаков.':
   'Разные ответы для платежей от минуты '+sign(Math.min(0,Number(start)))+' включительно до '+sign(Math.max(0,Number(start)))+' исключительно.';
  const detail=(paid,title)=>{
    if(paid===null)return '';
    const [applies,literal,inherited]=dayScope(true,supplier,paid);
    return '<p><b>'+title+'</b> · '+(applies===null?'В подп. 15 п. 5 есть исключение. ':applies?'Временное условие подп. 15 п. 5 выполнено. ':'Временное условие подп. 15 п. 5 не выполнено. ')+
      (literal!==inherited?'Без переноса исключения в п. 6 срабатывает основание для исключения заявки. С переносом такого основания здесь нет.':
       literal?'Условие п. 6 об исключении заявки выполнено при обоих прочтениях.':'Неоплаты к началу суток по п. 6 нет. Это ещё не означает допуск заявки.')+'</p>';
  };
  box.innerHTML='<div class="outbox"><div class="split"><span>19) '+desc(current)+'</span><span>20-3) '+desc(scheduled)+'</span></div><p>'+conclusion+'</p></div>'+
    '<h3>Что с заявкой на следующие сутки?</h3><p>Подпункт 15 пункта 5 исключает энергоснабжающие организации из своего условия оплаты. В пункте 6 эта оговорка прямо не повторена. Сравниваем два прочтения. Считаем, что все прочие условия соблюдены.</p>'+
    detail(current,'Подп. 19')+detail(scheduled,'Подп. 20-3')+
    '<small>П. 5, подп. 15 · '+cite(9)+'<br>П. 6 · '+cite(12)+'</small>';
 }
 for(const el of panel.querySelectorAll('input,select'))el.oninput=draw;
 draw();
}
const sanctionPosition=new Map(report.sanctions.map((r,i)=>[r.act+'@'+r.article+'@'+r.index,i]));
const codeNames={K1400000235:'КоАП',K1400000226:'УК'};
const effects={fine:'Штраф',warning:'Предупреждение',custody:'Лишение свободы',restriction:'Ограничение свободы',correction:'Исправительные работы',arrest:'Арест',service:'Общественные работы',deprivation:'Лишение',suspension:'Приостановление',prohibition:'Запрет',expulsion:'Выдворение',unstated:'Проверить формулировку'};
const comparisons={571:'Вес на границе',239:'Пять процентов',517:'Сутки',402:'Пропущенное слово',44:'Возраст',56:'Доли срока',179:'Тысячи МРП',623:'Провоз пассажиров'};
const comparisonsFor=i=>[2719,2722].includes(i)?571:[1661,1662].includes(i)?239:i>=2596&&i<=2599?517:i===2176?402:i>=2894&&i<=2897?623:[195,528].includes(i)?179:null;
const caseLinks=()=>'<div class="miniLinks">'+[571,239,402,517,44,56,179,623].map(n=>'<a href="#tests/'+n+'">'+n+' · '+comparisons[n]+' ↗</a>').join('')+'</div>';
function removedList(){
 const reasons={direct:'Прямая отметка',history:'История изменений',title:'Заголовок',rangeStart:'Начало диапазона'};
 list('removed',report.removed.map(r=>({r,s:full([r.act,r.article,srcLabel(r.act),r.note].join(' ')),f:[r.reason]})),[[reasons,'Все основания']],'Название, номер статьи, фраза',
 ({r})=>'<div class="row"><code>'+place(r.article,'')+'</code><div><b><a href="#act/'+esc(r.act)+'">'+esc(srcLabel(r.act))+'</a></b><p>'+esc(r.note)+'</p><small>'+esc(reasons[r.reason])+' · '+external(archive+r.file+'#L'+r.line,'Строка '+r.line)+'</small></div></div>',
 back('atlas','Карта покрытия')+'<h2>Заголовок остался, статью исключили</h2><p>В 65 актах исправлены 146 отметок. До сверки парсер принимал оставшийся заголовок за действующую статью. Ни один из 21 029 результатов проверки ссылок из-за этих правок не изменился.</p>');
}
let lastSanctionCode='';
function sanctionList(id){
 const code=Object.hasOwn(codeNames,id)?id:'';
 lastSanctionCode=code;
 const rows=[];
 report.sanctions.forEach((r,i)=>{
  if(code&&r.act!==code)return;
  const f=[];
  if(r.bands.some(b=>b[9]))f.push('cap');
  if(r.bands.some(b=>b[0]==='custody'&&b[4]*2>b[5]))f.push('half');
  if(r.bands.some(b=>b[0]==='custody'&&b[4]*4>b[5]*3))f.push('three');
  if(r.life==='1')f.push('life');
  if(r.bands.length===0)f.push('none');
  if(comparisonsFor(i))f.push('case');
  rows.push({i,r,f:[r.act,r.primary,f],s:full([codeNames[r.act],r.act,r.article,r.path,r.condition,r.body].join(' '))});
 });
 const sample=s=>s.length>150?s.slice(0,147)+'…':s;
 const heading=(code?back('sanctions','Оба кодекса'):'')+'<h2>Условия и санкции'+(code?' · '+codeNames[code]:'')+'</h2>'+
 '<p>По 1 043 статьям из двух особенных частей удалось связать 3 041 условие с последствием и выделить 6 839 сумм и сроков. Фильтр по виду показывает первый названный вид. Откройте строку, чтобы увидеть другие варианты и сверить исходный текст.</p>'+caseLinks()+
 '<details><summary>Что получилось при сравнении с общими нормами?</summary><p>Из 3 102 фиксированных штрафов с сопоставимым пределом по ч. 2 ст. 44 КоАП ни один не превышает его. Проценты, смешанные категории без общего предела и общие формулировки без однозначного адресата в сравнение не входят.</p><p>Для 209 диапазонов лишения свободы минимум выше половины максимума, для 17 из них выше и трёх четвертей. Это арифметическая проверка. <a href="#tests/56">Ограничения сравнения со ст. 56 УК ↗</a></p></details>';
 list('sanctions/'+code,rows,[[code?{[code]:codeNames[code]}:codeNames,'Кодекс'],[effects,'Первый вид'],[{case:'Есть пример',cap:'Проверен предел',none:'Без числовой модели',life:'Есть пожизненное',half:'Минимум выше ½',three:'Минимум выше ¾'},'Любая проверка']],
 'Номер статьи, условие или последствие',({r,i})=>row('penalty/'+i,codeNames[r.act]+' · '+place(r.article,r.path),sample(r.condition),sample(r.body),effects[r.primary],r.primary==='unstated'),heading);
}
const bandUnit=k=>({fine:'МРП',correction:'МРП',custody:'лет',restriction:'лет',service:'ч',arrest:'сут.'}[k]);
const bandLabel=([k,actor,label,op,lo,hi])=>effects[k]+(label?' · '+label:'')+' · '+(op==='range'?format(lo)+'–':op==='ceiling'?'до ':'')+format(hi)+' '+bandUnit(k);
const numField=(id,title,value,max=100000000,min=0)=>'<label>'+title+'<input type="number" id="'+id+'" min="'+min+'" max="'+max+'" step="1" required value="'+value+'"></label>';
function liveSanction(draw){
 const paint=()=>{
  const bad=[...panel.querySelectorAll('input[type=number]')].find(el=>!el.checkValidity());
  if(bad){$('#sanAnswer').textContent='Введите целое число от '+format(+bad.min)+' до '+format(+bad.max)+'.';return}
  $('#sanAnswer').innerHTML=draw();
 };
 for(const el of panel.querySelectorAll('input,select'))el.oninput=paint;
 paint();
}
const answerBox='<div id="sanAnswer" aria-live="polite"></div>';
function sanctionDetail(i){
 const r=report.sanctions[i],test=comparisonsFor(i),first=r.intro==='0'?r.fromLine:r.intro;
 const options=Object.fromEntries(r.bands.map((b,n)=>[n,(n+1)+'. '+bandLabel(b)]));
 const proof=external(archive+'ru/kodeksy/'+r.act+'.md#L'+first+'-L'+r.line,'LawCodex · строки '+first+'–'+r.line)+
  (r.second?' · '+external(lexURL(r.second)+'#L'+r.secondLine,'Lexifina · совпадение'):' · Вторая копия не индексирована');
 const route=lastSanctionCode===r.act?r.act:'';
 panel.innerHTML=back('sanctions'+(route?'/'+route:''),'Условия и санкции')+'<section class="detail periodBox sanctionCard"><div class="cap">'+esc(codeNames[r.act])+' · RU '+esc(catalog[r.act][2])+'</div>'+
 '<h2>'+place(r.article,r.path)+' · '+effects[r.primary]+'</h2>'+
 (test?'<p><a href="#tests/'+test+'">'+comparisons[test]+' · сравнить прочтения ↗</a></p>':'')+
 '<div class="split"><div><h3>Условие в тексте</h3><p class="literal">'+esc(r.condition)+'</p>'+(r.omitted?'<small>Исключённые подпункты пропущены.</small>':'')+'</div><div><h3>Последствие в тексте</h3><blockquote>'+esc(r.body)+'</blockquote></div></div>'+
 '<p>'+proof+'</p><div class="controls">'+inputChoice('applies','Все условия этой ветви выполнены?',{'?':'Неизвестно',yes:'Да',no:'Нет'},'?')+
 (r.bands.length?inputChoice('band','Число или диапазон',options,0)+numField('quantity','Проверить число в указанной единице',r.bands[0][5],100000000,1):'')+'</div>'+answerBox+
 '<p class="note">Модель получает применимость на входе. Она не устанавливает состав, выбор между альтернативами и дополнительные последствия. Числа проверяются отдельно, включая обе напечатанные границы. «До» задаёт здесь только верхнюю границу.</p>'+
 '<p><a href="#atlas/'+r.act+'">Карта кодекса</a> · '+actURL(r.act)+'</p><small>KzLaw.Sanctions.'+esc(r.module)+'.rules['+esc(r.offset)+'] · SHA-256 '+esc(r.sha256)+'</small></section>';
 liveSanction(()=>{
  const how=$('#applies').value,tag=how==='?'?'Недостаточно данных о применимости.':how==='no'?'Условие не выполнено.':r.primary==='unstated'?'Проверьте вид взыскания по двум языкам.':'Первый названный вид · '+effects[r.primary];
  let html='<div class="outbox">'+tag+'</div>';
  if(r.bands.length){
   const b=r.bands[+$('#band').value],v=$('#quantity').valueAsNumber;
   const ref=Array.from(r.body).slice(b[6],b[7]).join('');
   html+='<p><b>'+(b[4]<=v&&v<=b[5]?'Числовая проверка пройдена':'Вне указанной границы')+'</b> · '+esc(bandLabel(b))+'</p><p>«'+esc(ref)+'»</p>'+
    ({bilingual:'Масштаб числа уточнён по казахской копии.',same:'Использован предыдущий диапазон по словам «тот же».',shared:'Единица указана для группы сумм.',direct:''}[b[8]]||'')+
    (b[9]?'<p>Общий предел для этой категории · '+format(b[9])+' МРП. <a href="#tests/44">Статья 44 КоАП и возраст ↗</a></p>':'')+
    (b[0]==='custody'&&b[4]*2>b[5]?'<p><a href="#tests/56">Минимум выше '+(4*b[4]>3*b[5]?'¾':'½')+' максимума. Что это значит? ↗</a></p>':'');
  }else html+='<p>Эту строку нужно читать целиком. Числа для автоматического сравнения не выделены.</p>';
  return html;
 });
}

function mass(kg,c,inc){
 const bands=report.sanctions[2719].bands;
 return [0,1,2].filter(j=>kg>=[1000,5000,10000][j]&&(j===2||kg<[5000,10000][j]||inc&&kg===[5000,10000][j])).map(j=>bands[4*j+c][5]);
}
function tardy(t,inc,ev){
 if(t===0)return 'noDelay';
 if(t<=4320)return 'warning';
 if(t<7200||inc&&t===7200)return 'ten';
 if(t>7200&&(t<14400||inc&&t===14400))return 'fifteen';
 if(t>14400)return ev?'fourth':'needEvasion';
 return 'boundary';
}
const acct=(m,d,b)=>[d>100*m&&b>=2000*m,Math.max(2000*m,Math.min(80000*m,b)),Math.max(500*m,Math.min(20000*m,b))];
const ageCap=y=>y<16?'?':y<18?'10':'200';
const massSender=kg=>kg>1000;
function sanctionTest(arg){
 const key=Object.hasOwn(comparisons,arg)?arg:'571';
 const data={
  571:['Превышение ровно на пять тонн', [2719,2722],[571],'weights · overlap · everywhere_else · sender_boundary'],
  239:['Как совместить 5 % и минимум 100 МРП?', [1662,1661],[239,44],'exists_fourth · floor_wins · both_readings · percent_may_exceed'],
  517:['Ровно пять суток после истечения срока', [2596,2597,2598,2599],[517],'endpoints · separate'],
  402:['Сумма есть. Как названо взыскание?', [2176],[402],'verb · no_imputation'],
  44:['Как возраст меняет предел штрафа?', [],[44,65,66],'minor · extra_limit'],
  56:['Можно ли совместить обе границы?', [],[56],'KzLaw.Sanctions.Band.tension'],
  179:['Три или три тысячи?', [195,528],[179,293],'thousands'],
  623:['Одна статья, четыре суммы по видам транспорта', [2894,2895,2896,2897],[623],'branches']
 }[key];
 const [title,ids,refs,lemmas]=data,act=key==='56'||key==='179'?'K1400000226':'K1400000235';
 const rows=report.fines.filter(r=>r.act===act&&refs.includes(+r.article));
 const quote=r=>'<div lang="'+r.lang+'"><small>'+external(archive+r.file+'#L'+r.first+'-L'+r.last,(r.lang==='ru'?'RU':'ҚАЗ')+' · ст. '+r.article+(r.path?' · '+(r.path==='note'?'примечание':r.path):'')+' · '+r.first+'–'+r.last)+'</small><blockquote class="literal">'+esc(r.body)+'</blockquote></div>';
 const linked=ids.map(i=>'<a href="#penalty/'+i+'">'+place(report.sanctions[i].article,report.sanctions[i].path)+' ↗</a>').join(' &nbsp; ');
 const lines=rows.filter(r=>r.lang==='ru').map(r=>'<div class="split">'+quote(r)+quote(rows.find(t=>t.lang==='kk'&&t.article===r.article&&t.path===r.path))+'</div>').join('');
 const split=(a,b,x,y)=>'<div class="split"><div><small>'+a+'</small><div>'+x+'</div></div><div><small>'+b+'</small><div>'+y+'</div></div></div>';
 let content='',draw;
 if(key==='571'){
  const actorLabels=['Физическое лицо','Малый бизнес','Средний бизнес','Крупный бизнес'];
  content='<p>Часть 6 описывает проезд тяжеловесного транспорта. Соседние диапазоны встречаются на 5 и 10 тоннах. Меняйте величину превышения и сравните две трактовки слова «до».</p>'+
   '<div class="controls">'+numField('kg','Превышение допустимого веса, кг',5000)+inputChoice('actor571','Категория',actorLabels,0)+'</div>'+answerBox+
   '<p class="note">Считаем «от» включительно. Два числа означают альтернативные результаты. Складывать их нельзя. Lean проверил, что для целого числа килограммов ответы расходятся только на 5 000 и 10 000 кг у всех четырёх категорий. Прочие условия части 6 предполагаются выполненными.</p>';
  draw=()=>{
   const kg=$('#kg').valueAsNumber,c=+$('#actor571').value;
   const a=mass(kg,c,false),b=mass(kg,c,true),amount=ns=>ns.length?ns.map(format).join(' или ')+' МРП':'Нет диапазона';
   return '<div class="outbox'+(b.length>1?' flag':'')+'">'+split('«До» исключая границу','«До» включая границу',amount(a),amount(b))+'</div>'+
    '<div class="steps">'+['От 1 до 5 т','От 5 до 10 т','От 10 т'].map((s,i)=>{
     const v=report.sanctions[2719].bands[4*i+c][5];
     return '<div class="'+(b.includes(v)?'inside':'')+'">'+s+'<b>'+format(v)+' МРП</b><small>'+(a.includes(v)?'Оба прочтения':b.includes(v)?'Только при «≤»':'Вне диапазона')+'</small></div>';
    }).join('')+'</div><p>У грузоотправителя при загрузке по ч. 9 другое условие. Превышение должно быть свыше 1 т. При '+format(kg)+' кг это условие '+(massSender(kg)?'выполнено':'не выполнено')+'. Габариты здесь не проверяем.</p>';
  };
 }else if(key==='239'){
  content='<p>Часть 4 для перечисленных в ней организаций и филиалов задаёт до 5 % от суммы, учтённой ненадлежащим образом. Ещё два условия ограничивают штраф снизу и сверху. По примечанию важно также искажение отчётности свыше 100 МРП.</p>'+
   '<div class="controls">'+numField('base239','Ненадлежаще учтено, МРП',1000)+numField('diff239','Искажение отчётности, МРП',200)+'</div>'+answerBox+
   '<p class="note">Суммы введены в целых МРП, вычисление до округления. Прочие признаки предполагаются выполненными. Вариант с приоритетом минимума служит для сравнения. Правило выбора толкования не задано.</p>'+
   '<details><summary>Часть 3 · другая база и 20 %</summary><p>Для неучтённой суммы часть 3 задаёт 20 % с границами 100 и 4 000 МРП. При сумме более 10 000 МРП результат превышает 2 000 МРП. В ч. 3 ст. 44 есть отдельное правило для процентов. Сравнение с обычным пределом само по себе не доказывает противоречие.</p></details>';
  draw=()=>{
   const b=$('#base239').valueAsNumber,d=$('#diff239').valueAsNumber,[ok,top]=acct(1,d,b);
   const interval=x=>x===100?'100 МРП':'100–'+format(x)+' МРП';
   return '<div class="outbox'+(!ok&&d>100?' flag':'')+'">'+(d<=100?'Условие об искажении не выполнено.':split('Все ограничения одновременно','Приоритет минимума',ok?interval(top/20):'Нет общей суммы',interval(top/20)))+'</div>'+
    '<p>5 % от '+format(b)+' МРП дают '+format(b/20)+' МРП. Минимум равен 100 МРП, максимум — 4 000 МРП. Если потребовать все три границы одновременно, подходящая сумма существует ровно при базе от 2 000 МРП и искажении свыше 100 МРП.</p>';
  };
 }else if(key==='517'){
  content='<p>Невыезд иностранца или лица без гражданства после истечения срока. Что меняется, если прочитать «до истечения» строго либо включить конечную минуту?</p>'+
   '<div class="controls">'+numField('minute517','Минут после срока',7200)+inputChoice('evasion','Установлено уклонение?',{no:'Не установлено',yes:'Да'},'no')+'</div>'+answerBox+
   '<p class="note">Сутки здесь равны 1 440 минутам. Календарь и установление момента начала срока остаются за пределами модели. Часть 4 требует отдельно установить уклонение. Длительности самой по себе недостаточно.</p>';
  draw=()=>{
   const t=$('#minute517').valueAsNumber,ev=$('#evasion').value==='yes';
   const text={noDelay:'Нет задержки',warning:'Предупреждение',ten:'10 МРП',fifteen:'15 МРП',boundary:'Нет подходящего интервала',needEvasion:'Требуется уклонение',fourth:'25 МРП или административное выдворение'};
   const a=tardy(t,false,ev),b=tardy(t,true,ev);
   return '<div class="outbox'+(a!==b?' flag':'')+'">'+split('Строго до','Включая границу',text[a],text[b])+'</div><p>Прошло полных суток · '+format(Math.floor(t/1440))+', ещё '+format(t%1440)+' мин. Ответы расходятся только в точках 7 200 и 14 400 минут.</p>';
  };
 }else if(key==='44'){
  content='<p>Сравните общий предел для физического лица в статье 44 и специальный предел статьи 66. Возраст считаем в полных годах на момент деяния.</p><div class="controls">'+numField('age44','Возраст',17,150)+numField('fine44','Фиксированная сумма, МРП',11,100000000,1)+'</div>'+answerBox+
   '<p>Процентные штрафы не учитываем. По статье 66 отдельно проверяется наличие имущества у несовершеннолетнего. Возраст сам по себе не определяет, на кого наложат штраф.</p>';
  draw=()=>{
   const c=ageCap($('#age44').valueAsNumber),v=$('#fine44').valueAsNumber;
   return '<div class="outbox">'+(c==='?'?'До 16 лет эта модель предела не применяется.':'Предел '+c+' МРП. Введённая сумма '+(v>+c?'выше предела.':'в пределах ограничения.'))+'</div>';
  };
 }else if(key==='402'){
  content='<p>В русской копии части 4 для физического лица указана сумма 50 МРП. В этой фразе нет слова «штраф». В казахской копии есть «айыппұл». Проверьте обе редакции и даты под заголовком.</p><div class="outbox flag">Вид взыскания для физического лица оставлен открытым.</div>';
 }else if(key==='56'){
  content='<p>Для каждой из 903 конечных границ лишения свободы сравнили нижнюю границу, если она напечатана, с долями верхней. В 209 случаях минимум выше половины максимума, в 17 из этих случаев он выше трёх четвертей.</p><p>Это способ найти диапазоны для проверки. Части 2 и 3 относятся к приготовлению и покушению. Ещё нужно установить их применимость, определить основной вид наказания и учесть статьи 55 и 56, включая ч. 4. Пожизненное лишение свободы не заменяем числом лет. Альтернативы одной статьи могут давать несколько строк.</p>';
 }else if(key==='179'){
  content='<p>В статьях 179 и 293 УК фраза «от трех до семи тысяч» при автоматическом разборе может дать 3–7 000. В казахском тексте «мың» стоит у обоих чисел. В модели выбраны 3 000–7 000 МРП. Даты копий различаются.</p>';
 }else{
  content='<p>Безбилетный провоз пассажиров. В одной вводной строке нет готового ответа. Выберите ветвь, чтобы сверить текст.</p>'+
   ids.map(i=>row('penalty/'+i,report.sanctions[i].path,report.sanctions[i].condition.split('\n').at(-1),'КоАП · статья 623',report.sanctions[i].bands[0][5]+' МРП')).join('');
 }
 panel.innerHTML=back('sanctions','Условия и санкции')+'<section class="detail daybox periodBox"><div class="cap">'+codeNames[act]+' · '+refs.join(' / ')+' · RU '+esc(catalog[act][2])+' · ҚАЗ '+esc(catalog[act][3])+'</div><h2>'+title+'</h2>'+content+
 '<details'+(['402','179'].includes(key)?' open':'')+'><summary>Сверить русский и казахский тексты</summary>'+lines+'</details><p>'+linked+' &nbsp; '+actURL(act)+'</p><small>KzLaw.SanctionCases · '+lemmas+'</small></section>'+caseLinks();
 if(draw)liveSanction(draw);
}

const gatePositions=new Map(),gateVersions=new Map(report.gateChanges.map(x=>[+x.row,x]));
const gateKey=r=>[r.act,r.article,r.index].join('@');
report.gates.forEach((r,i)=>{
 const key=gateKey(r);
 if(!gatePositions.has(key))gatePositions.set(key,[]);
 gatePositions.get(key).push(i);
});
const localNames={given:'При условии',excepted:'Исключение',present:'При наличии',absent:'При отсутствии',fallback:'Если иное не установлено',either:'Два источника исключения'};
const treatyNames={differ:'Различие правил',priority:'Приоритет',direct:'Прямое применение',both:'Приоритет и применение',selectDirect:'Выбор и применение',selectExcept:'Выбор с исключением',prioritySelect:'Приоритет и выбор',combined:'Все три вопроса'};
const gateNames={...localNames,...treatyNames};
const eOptions={'?':'Неизвестно',y:'Да',n:'Нет','!':'Сведения расходятся'};
const eCodes='?yn!';
const eFlip=x=>eCodes[(eCodes.indexOf(x)>>1)|((eCodes.indexOf(x)&1)<<1)];
const eAnd=(...xs)=>xs.reduce((x,y)=>eCodes[(eCodes.indexOf(x)&eCodes.indexOf(y)&1)|((eCodes.indexOf(x)|eCodes.indexOf(y))&2)]);
const eOr=(...xs)=>eFlip(eAnd(...xs.map(eFlip)));
function eOp(kind,key){
 const [s,x,y,z,t,c,d]=key;
 if(kind==='assignment')return eAnd(s,eFlip(x),eFlip(y),eOr(eFlip(eOr(z,t,c)),d));
 if(kind==='debt')return eAnd(s,x);
 if(kind==='notice')return eAnd(s,eFlip(x))+eAnd(s,eFlip(x),y)+eAnd(s,eFlip(z));
 if(Object.hasOwn(localNames,kind)){
  const fact=kind==='either'?eFlip(eOr(x,y)):['given','present'].includes(kind)?x:eFlip(x);
  return eAnd(s,fact);
 }
 const valid=eAnd(s,x,y),pick=eAnd(valid,z),apply=eAnd(valid,eFlip(t));
 return {priority:valid+'--',differ:'-'+pick+'-',direct:'--'+apply,both:valid+'-'+apply,selectDirect:'-'+pick+apply,
         selectExcept:'-'+eAnd(pick,eFlip(t))+'-',prioritySelect:valid+pick+'-',combined:valid+pick+apply}[kind];
}
const eCaption=(tag,t,f)=>({y:t,n:f,'?':'Недостаточно данных','!':'Есть доводы в обе стороны','-':'В этой строке нет такого вывода'})[tag];
function eCard(title,x,yes,no){
 return '<div class="judgment ev'+eCodes.indexOf(x)+'"><small>'+title+'</small><b>'+eCaption(x,yes,no)+'</b></div>';
}
function eTreatyCards(xs){
 return '<div class="eGrid">'+eCard('Приоритет перед законом',xs[0],'Указан приоритет','Условия не выполнены')+
 eCard('Выбор нормы договора',xs[1],'Сработало правило выбора','Эта ветвь не сработала')+
 eCard('Применение напрямую',xs[2],'Условия выполнены','Эта ветвь не сработала')+'</div>';
}
const eChoice=(k,title,def='?')=>inputChoice(k,title,eOptions,def);
const eValues=(...ids)=>ids.map(k=>$('#'+k).value).join('');
const gateNav=()=>'<div class="miniLinks"><a href="#contract">Смена кредитора ↗</a><a href="#treaties">Три вопроса о договорах ↗</a><a href="#gateEdits/1012">Восемь изменений ↗</a><a href="#gates">Все условия ↗</a></div>';
const eBack=()=>back('gates','Все условия и исключения');
const gateHelp='<p class="note">Учитывается только указанное основание. Если оно отпало, из этого ещё не следует противоположный вывод. При ответе «Неизвестно» нет сведений ни в одну сторону. «Сведения расходятся» означает, что есть и подтверждение, и опровержение. Независимое препятствие может снять вопрос в обоих случаях.</p>';
function eQuotes(items){
 const quote=r=>'<div lang="'+r.lang+'"><small>'+external(archive+r.file+'#L'+r.line,(r.lang==='ru'?'RU':'ҚАЗ')+' · '+place(r.article,r.path.replace(/b$/,''))+' · '+r.line)+'</small><blockquote>'+esc(r.body)+'</blockquote></div>';
 return '<details><summary>Сопоставить русские и казахские строки</summary>'+
  items.filter(r=>r.lang==='ru').map(r=>'<h3>'+esc(srcLabel(r.act))+'</h3><p class="cap">RU '+esc(catalog[r.act][2])+' · ҚАЗ '+esc(catalog[r.act][3])+'</p><div class="split">'+quote(r)+quote(items.find(q=>q.lang==='kk'&&q.act===r.act&&q.article===r.article&&q.path===r.path))+'</div>').join('')+'</details>';
}
function eLive(draw){
 for(const el of panel.querySelectorAll('input,select'))el.oninput=draw;
 draw();
}
function briefClause(s){return s.length<=195?s:s.slice(0,192)+'…'}
let lastGateCode='';
function gateList(arg){
 const id=Object.hasOwn(catalog,arg)?arg:'';
 lastGateCode=id;
 const data=[];
 report.gates.forEach((r,i)=>{
  if(id&&r.act!==id)return;
  const family=Object.hasOwn(treatyNames,r.kind)?'treaty':'local';
  data.push({r,i,f:[[family,r.kind],r.match,gateVersions.has(i)?'yes':'no'],s:full([r.act,srcLabel(r.act),r.article,r.path,r.body,gateNames[r.kind]].join(' '))});
 });
 const intro=(id?eBack():'')+'<h2>Условия и исключения</h2>'+(id?'<p>'+esc(srcLabel(id))+'</p>':'')+
 '<p>В 276 актах выделено 3 735 фрагментов. Каждый можно проверить отдельно. У 3 598 строк есть точное совпадение в том же номере статьи во втором архиве. Для восьми других удалось воспроизвести новую формулировку по поправке.</p>'+gateNav();
 list('gates/'+id,data,[[{local:'Все местные условия',treaty:'Международные договоры',...gateNames},'Все виды'],
  [{matched:'Точное совпадение',different:'Нет точного совпадения',notIndexed:'Нет второй копии'},'Любая сверка'],[{yes:'С текстом поправки',no:'Без разбора поправки'},'Все редакции']],
 'Закон, номер статьи или фраза',({r,i})=>row('gate/'+i,place(r.article,r.path),briefClause(r.body),
  srcLabel(r.act)+' · строка '+r.line+(gateVersions.has(i)?' · Есть поправка':''),gateNames[r.kind]),intro);
}
function treatyInputs(){
 return '<div class="controls">'+eChoice('gScope','Отношения входят в область нормы?','y')+
 eChoice('gRat','Договор ратифицирован?','y')+eChoice('gLive','Договор действует?','y')+
 eChoice('gDiff','Правила различаются?','y')+eChoice('gLaw','Сам договор требует издания акта?','y')+'</div>';
}
const treatyArgs=()=>eValues('gScope','gRat','gLive','gDiff','gLaw');
const treatyLimit='<p class="note">Ратификацию, действие договора, охват отношений и применимость редакции проверяем как исходные условия. Там, где исключение касается прямого применения, модель оставляет его в этой части фразы. Отличие двух текстов не устанавливает юридический конфликт. Сама модель не проверяет конкретный договор или наличие изданного акта.</p>';
function gateDetail(i){
 const r=report.gates[i],treat=Object.hasOwn(treatyNames,r.kind),route=lastGateCode===r.act?'/'+r.act:'';
 const link=external(archive+r.file+'#L'+r.line,'LawCodex · '+r.line)+' · '+
    (r.match==='matched'?external(lexURL(r.second)+'#L'+r.secondLine,'Lexifina · '+r.secondLine):r.match==='notIndexed'?'Нет второй копии':'Нет полного совпадения строки');
 const related=gatePositions.get(gateKey(r)).filter(j=>j!==i);
 const clip=(a,b)=>Array.from(r.body).slice(a,b).join('');
 let controls;
 if(treat)controls=treatyInputs();
 else{
   const opposite=['absent','excepted','fallback','either'].includes(r.kind);
   const ask={absent:'Названное обстоятельство присутствует?',present:'Названное обстоятельство присутствует?',excepted:'Случай входит в исключение?',fallback:'Действует иное правило из оговорки?',either:'Иное задано первым источником?',given:'Условие выполнено буквально?'};
   const marked=r.kind==='either'?esc(clip(r.left,r.split))+'<b>или</b>'+esc(clip(r.split+3,r.right)):esc(clip(r.left,r.right));
   controls='<div class="split"><div><h3>'+esc(clip(r.cue,r.after))+'</h3><p>'+marked+'</p></div><div><h3>Проверяемая часть</h3><p>'+esc(clip(r.first,r.last))+'</p></div></div>'+
     '<p class="note">Проверяем '+(opposite?'отсутствие исключающего факта':'выполнение условия')+'. Уточните по контексту, к какой именно части относится оговорка.</p>'+
     '<div class="controls">'+eChoice('gScope','Редакция, область и прочие условия подходят?')+eChoice('gTest',ask[r.kind])+
     (r.kind==='either'?eChoice('gOther','Иное задано вторым источником?'):'')+'</div>';
 }
 panel.innerHTML=back('gates'+route,'Условия и исключения')+'<section class="detail periodBox gateDetail"><div class="cap">'+place(r.article,r.path)+' · '+esc(catalog[r.act][2])+'</div>'+
 '<h2>'+gateNames[r.kind]+'</h2><p>'+esc(srcLabel(r.act))+'</p>'+
 (gateVersions.has(i)?'<p><a href="#gateEdits/'+i+'">Есть поправка. Сверить обе формулировки ↗</a></p>':'')+
 '<blockquote class="sourceGate">'+esc(r.body)+'</blockquote><p>'+link+'</p>'+controls+'<div id="gAnswer" aria-live="polite"></div>'+
 (treat?treatyLimit:gateHelp)+(related.length?'<p>Ещё в этой позиции · '+related.map(j=>'<a href="#gate/'+j+'">'+gateNames[report.gates[j].kind]+' · '+report.gates[j].line+'</a>').join(' · ')+'</p>':'')+
 '<p><a href="#atlas/'+r.act+'">Карта акта</a> · '+actURL(r.act)+'</p><small>KzLaw.Exceptions.'+r.module+'.entries['+r.offset+'] · SHA-256 '+r.sha256+'</small></section>'+gateNav();
 eLive(()=>{
  const answer=eOp(r.kind,treat?treatyArgs():eValues('gScope','gTest')+($('#gOther')?.value||'?'));
  $('#gAnswer').innerHTML=treat?eTreatyCards(answer):eCard('Локальный вывод',answer,'Условия этой ветви выполнены','Ветвь не сработала');
 });
}
function assignmentCase(){
 const edits=report.gateSources.filter(x=>x.lang==='edit'),wording=report.gateCases.wording;
 const url='https://www.gov.kz/org/energo/documents/details/14084?lang=ru';
 panel.innerHTML=eBack()+'<section class="detail periodBox caseFile"><div class="cap">Гражданский кодекс · 339–348 · RU 08.09.2026</div>'+
 '<h2>Что меняется при смене кредитора?</h2><p>Уступка требования, исполнение после перехода права и перевод долга дают три разных вопроса. В первом разделе меняется кредитор, в третьем — должник.</p>'+
 '<h3>1. Уступка требования по сделке</h3><p>Статья 339 допускает исключения из общего правила о согласии должника. В статье 345 отдельно названы обязательства, для которых личность кредитора имеет существенное значение. Попробуйте изменить только это условие.</p>'+
 '<div class="controls">'+eChoice('as0','Проверены область и специальные правила, требование не регрессное?','y')+
 eChoice('as1','Право неразрывно связано с личностью кредитора?','n')+eChoice('as2','Есть самостоятельный запрет закона или договора?','n')+
 eChoice('as3','Личность кредитора существенна для должника?','y')+eChoice('as4','Другое правило закона требует согласия?','n')+
 eChoice('as5','Договор требует согласия?','n')+eChoice('as6','Должник согласился?','n')+'</div><div id="consentAnswer" aria-live="polite"></div>'+
 '<p class="note">В статье 340 важна природа самого права. Согласие не устраняет запрет его передачи. Отдельно проверяются форма сделки, действительность и специальные требования. <a href="#gate/1530">Пункт 2 статьи 339 ↗</a></p>'+
 '<h3>2. Переход уже состоялся</h3><p>Отдельная ситуация. Проверяем момент исполнения. Письменное уведомление и предъявление доказательств могут быть в одном документе. Модель раздельно проверяет каждый факт.</p>'+
 '<div class="controls">'+eChoice('nt0','Переход состоялся, остальные условия проверены?','y')+eChoice('nt1','Должник письменно уведомлён?','y')+
 eChoice('nt2','Исполнено прежнему кредитору?','n')+eChoice('nt3','Доказательства перехода представлены?','n')+'</div><div id="noticeAnswer" class="eGrid" aria-live="polite"></div>'+
 '<p class="note">Вторая карточка проверяет только основание из пункта 3 статьи 339. Отсутствие этого основания не устанавливает результат по другим правилам. <a href="#gate/1531">Проверить строку ↗</a></p>'+
 '<h3>3. Должник переводит свой долг на другое лицо</h3><div class="controls">'+eChoice('de0','Применим пункт 1 статьи 348?','y')+eChoice('de1','Кредитор согласился?','n')+'</div><div id="debtAnswer" aria-live="polite"></div>'+gateHelp+
 '<details><summary>Откуда в статье 339 взялись разные слова</summary><p>'+external(url,'Публикация на gov.kz')+'</p><blockquote>'+esc(wording[0])+'</blockquote><p>В русской копии от 8 сентября 2026 года</p><blockquote>'+esc(wording[1])+'</blockquote><p>Замена воспроизводится по подпункту 1 пункта 1 статьи 1 закона № 306-VIII. Дата для этой замены в модели — 1 июля 2026 года. Само различие слов не даёт ответа по конкретному договору.</p><p>'+
 edits.map(r=>external(archive+r.file+'#L'+r.line,r.act+' · '+r.line)).join(' · ')+'</p></details>'+
 eQuotes(report.gateSources.filter(r=>r.act==='K940001000_'&&r.lang!=='edit'))+'<p>'+actURL('K940001000_')+'</p><small>KzLaw.GateCases · without_consent · consent_alone · old_payment · debt</small></section>'+gateNav();
 eLive(()=>{
  const values=(prefix,n)=>eValues(...Array.from({length:n},(_,i)=>prefix+i));
  const q=values('as',7),ans=eOp('assignment',q),need=eOr(q[3],q[4],q[5]);
  $('#consentAnswer').innerHTML='<div class="eGrid">'+eCard('Основание запросить согласие',need,'Есть такое условие','Среди заданных условий нет')+
   eCard('Проверка уступки по выбранным условиям',ans,'Препятствий в этой проверке нет','Хотя бы одно условие не выполнено')+'</div>';
  const [risk,paid,delay]=eOp('notice',values('nt',4));
  $('#noticeAnswer').innerHTML=eCard('Ст. 339 п. 3 · риск неуведомления',risk,'Несёт новый кредитор','Основание не сработало')+
    eCard('Исполнение прежнему кредитору',paid,'Признаётся надлежащим по этому пункту','Основание не сработало')+
    eCard('Ст. 342 п. 1 · до предъявления доказательств',delay,'Есть право пока не исполнять новому кредитору','Основание не сработало');
  $('#debtAnswer').innerHTML=eCard('Необходимое согласие кредитора',eOp('debt',values('de',2)),'Условие выполнено','Условие не выполнено или вне области');
 });
}

function treatyCase(){
 const items=report.gateSources.filter(r=>r.act!=='K940001000_'&&r.lang!=='edit');
 panel.innerHTML=eBack()+'<section class="detail periodBox caseFile"><div class="cap">238 фрагментов · 235 актов · 8 формулировок в модели</div>'+
 '<h2>Какое правило выбрать и можно ли применить его сразу?</h2><p>Пункт 3 статьи 5 Конституции отсылает к законам. В статье 6 закона о правовых актах и в статье 20-1 закона о международных договорах упомянуты и приоритет, и непосредственное применение. Последнее имеет оговорку об издании закона.</p>'+
 '<p>Сравните текст при одинаковых исходных данных. Сначала выключите требование об издании акта. Затем проверьте случай, когда правила совпадают.</p>'+treatyInputs()+'<div id="treatyAnswer" aria-live="polite"></div>'+
 '<p>В Трудовом кодексе две фразы принадлежат одному пункту. Закон о правах ребёнка помещает оговорку прямо в предложение о выборе правила. Это разные области регулирования. Здесь мы сравниваем строение фраз.</p>'+treatyLimit+eQuotes(items)+
 '<p>'+actURL('Z1600000480')+' · '+actURL('Z050000054_')+'</p><small>KzLaw.GateCases · treaties · labour · same_input</small></section>'+gateNav();
 eLive(()=>{
  const data=[['both','Общие положения законов', [3415,2807]],['selectDirect','Трудовой кодекс · ст. 2 п. 3',[607,608]],
    ['selectExcept','О правах ребёнка · ст. 3 п. 2',[2503]],['combined','КоАП · ст. 1 ч. 4',[410]]];
  $('#treatyAnswer').innerHTML=data.map(([type,label,ids])=>'<div class="judgmentHead"><b>'+label+'</b> '+
   ids.map(i=>'<a href="#gate/'+i+'">Строка '+report.gates[i].line+' ↗</a>').join(' · ')+'</div>'+eTreatyCards(eOp(type,treatyArgs()))).join('');
 });
}
const eDate=s=>s.split('-').reverse().join('.');
function gateRevision(arg){
 const v=report.gateChanges.find(r=>r.row===arg)||report.gateChanges[0],r=report.gates[+v.row];
 const root=v.origin==='lex'?lexURL(v.file):archive+v.file,rule=v.origin==='lex'?lexURL(v.intro):archive+v.intro;
 const same=v.earlier===v.later;
 panel.innerHTML=eBack()+'<section class="detail periodBox caseFile"><div class="cap">Два архива · 8 воспроизведённых замен · 4 закона</div>'+
 '<h2>Когда изменилась формулировка?</h2><p>Для пяти несовпадающих строк о международных договорах и трёх других условий удалось получить текст из второго архива по инструкции о поправке. Переключите дату, чтобы сравнить две формулировки.</p>'+
 '<div class="controls">'+inputChoice('editGate','Акт и адрес',Object.fromEntries(report.gateChanges.map(u=>[u.row,srcLabel(u.act)+' · '+place(u.article,u.path)])),v.row)+
 '<label>Сравниваемая дата<input required type="date" id="gateAsOf" min="2026-01-01" max="2026-12-31" value="'+v.start+'"></label></div>'+
 '<div class="miniLinks"><button id="previousGate">За день до</button><button id="openGate">С даты изменения</button><button id="snapGate">На дату снимка</button></div>'+
 '<div id="editJudgment" aria-live="polite"></div>'+
 '<div class="split"><div id="oldWords"><h3>До поправки</h3><blockquote>'+esc(r.body)+'</blockquote>'+external(archive+r.file+'#L'+r.line,'LawCodex · '+eDate(v.captured))+'</div>'+
 '<div id="newWords"><h3>Текст по поправке</h3><blockquote>'+esc(v.updated)+'</blockquote>'+external(lexURL(v.second)+'#L'+v.secondLine,'Lexifina · точное совпадение')+'</div></div>'+
 '<h3>Закон № '+v.law.slice(-3)+'-VIII · статья 1 · '+v.unit+'</h3><p>'+(same?'Заменены слова «'+esc(v.old)+'» на «'+esc(v.new)+'». Способ проверки оговорки не изменился. Состав источников права требует отдельной оценки.':'Раньше текст прямо предписывал выбрать правила договора при различии. В новой строке приоритет сформулирован отдельно. Правила непосредственного применения нужно проверять по другим положениям.')+'</p>'+
 '<p>Первая публикация в метаданных · '+eDate(v.published)+'<br>Дата для этой поправки · '+eDate(v.start)+'</p><p>'+
 external(root+'#L'+v.heading,'Заголовок')+' · '+external(root+'#L'+v.begin+'-L'+v.command,'Указание о замене')+' · '+external(rule+'#L'+v.first+'-L'+v.last,'Порядок введения')+' · '+external(lexURL(v.metadata)+'#L5','Дата публикации')+'</p>'+
 (v.captured>=v.start?'<div class="outbox flag">В снимке от 16 июля остались прежние слова. Это на 15 дней позже расчётной даты 1 июля. Дата снимка не гарантирует актуальность текста.</div>':'')+
 '<p class="note">Сравниваются две версии одного фрагмента. Модель не исключает иных изменений, переходных правил или специальных оснований. Все даты относятся к 2026 году.</p>'+
 '<p><a href="#gate/'+v.row+'">Проверить исходное условие ↗</a> · '+actURL(v.law)+'</p><small>KzLaw.GateEdits · openings · timings · switches</small></section>'+gateNav();
 const input=$('#gateAsOf');
 const draw=()=>{
  const valid=input.checkValidity(),now=input.value>=v.start;
  $('#oldWords').classList.toggle('chosenText',valid&&!now);
  $('#newWords').classList.toggle('chosenText',valid&&now);
  $('#editJudgment').textContent=valid?eDate(input.value)+' · '+(now?'С даты поправки':'До поправки')+' · '+gateNames[now?v.later:v.earlier]:'Укажите дату в 2026 году.';
 };
 input.oninput=draw;
 $('#editGate').onchange=e=>location.hash='gateEdits/'+e.target.value;
 const go=d=>{input.value=d;draw()};
 $('#previousGate').onclick=()=>go(new Date(Date.parse(v.start+'T00:00:00Z')-86400000).toISOString().slice(0,10));
 $('#openGate').onclick=()=>go(v.start);
 $('#snapGate').onclick=()=>go(v.captured);
 draw();
}

// Rule and definition IDs share the register order. All text is escaped before rendering.
const subjectTypes={natural:'Физическое лицо',corporate:'Юридическое лицо',person:'Физическое или юридическое лицо',named:'Другая категория'};
const subjectMap=new Map(report.subjects.map(x=>[x[0],x]));
const sLinks={pairs:'Один термин в двух актах',sport:'Спортсмен-ветеран',gas:'10 млн м³',buyer:'Кто потребитель?',service:'Заём и услуги',taxi:'Места в такси',moves:'Перестановки',subjects:'Все определения с условиями'};
const sNav=()=>'<div class="miniLinks">'+Object.entries(sLinks).map(([key,t])=>'<a href="#'+key+'">'+t+' ↗</a>').join('')+'</div>';
const specialTerm=i=>{
 for(const [route,ids] of Object.entries({sport:[5123,5150,5198],gas:[4591,4597,4598,4608,4610,4615,4616],buyer:[3737,3741,3742,4171],service:[1844,3461,4522,3134,6020,6719],taxi:[2713,2724,2733]}))
   if(ids.includes(i))return '<p><a href="#'+route+'">Разобрать пример «'+sLinks[route]+'» ↗</a></p>';
 return '';
};
function sCalc(k,key){
 const [a,b,c,d,e,f,g,h]=key;
 if(Object.hasOwn(subjectTypes,k))return eAnd(a,({natural:b,corporate:c,person:eOr(b,c),named:d})[k],e);
 if(k==='chain'||k==='exchange')return eAnd(...key);
 if(k==='volume')return BigInt(key)>=10000000000n?'y':'n';
 if(k==='seats')return BigInt(key)<=8n?'y':'n';
 if(k==='taxi'){const car=eAnd(a,b,c),taxi=eAnd(car,d);return car+taxi+eAnd(taxi,e)}
 if(k==='sport'){const high=eAnd(a,c,d,e);return high+eAnd(high,b)}
 if(k==='investor')return eAnd(a,eOr(eAnd(b,c,d),e));
 if(k==='station')return eAnd(a,b,eOr(c,d));
 if(k==='gas'){
   const vol=eAnd(a,b),large=eAnd(vol,c,eFlip(eOr(d,e)));
   return vol+large+eOr(large,d,e,f);
 }
 if(k==='consumer')return eAnd(eOr(a,b),c)+eAnd(a,eOr(c,d,e),f);
 if(k==='loan')return eAnd(b,c)+eAnd(b,d)+eAnd(eOr(a,b),e);
 if(k==='utilities')return eAnd(eOr(a,b),c)+eAnd(eOr(a,b),eOr(d,e))+eAnd(eOr(a,b),f,eOr(g,h));
 throw Error('Unknown case');
}
function pairsDemo(arg){
 const ps=report.subjectPairs;
 const i=/^\d+$/.test(arg)&&ps[Number(arg)]?Number(arg):ps.findIndex(r=>r.left==='3742'&&r.right==='4171');
 const pair=ps[i],opts=Object.fromEntries(ps.map((v,j)=>[String(j),(j+1)+'. '+v.term+' · '+srcLabel(v.act)+' / '+srcLabel(v.other)]));
 const preview=(side,id)=>{
   const [a,n,p,,,term,body,f,line]=report.termsView[id];
   return '<div><div class="cap">'+esc(term)+' · '+place(n,p)+'</div><h3>'+esc(srcLabel(a))+'</h3>'+
   '<blockquote><mark>'+esc(subjectMap.get(+id)[2])+'</mark>, '+esc(subjectMap.get(+id)[3])+'</blockquote>'+
   '<small>'+external(archive+f+'#L'+line,'Источник · '+catalog[a][2])+' · <a href="#role/'+id+'">Все условия ↗</a></small><div class="eGrid" id="'+side+'"></div></div>';
 };
 panel.innerHTML=back('subjects','Определения')+'<section class="detail periodBox caseFile"><div class="cap">4 названия · 15 пар · 286 определений с типом лица</div>'+
  '<h2>Слово одно. Кого оно обозначает?</h2><p>Сравните, допускает ли каждый текст такой тип лица. Для каждого закона отдельно предполагаем выполнение всех остальных условий, включая область действия. Результат показывает, почему нельзя скопировать определение по одному совпадению слова.</p>'+
  '<div class="controls">'+inputChoice('whichPair','Пара из разных актов',opts,String(i))+
  inputChoice('pairActor','Тип лица',{yn:'Физическое лицо',ny:'Юридическое лицо'},pair.witness==='natural'?'yn':'ny')+'</div>'+
  '<div class="split">'+preview('pairLeft',pair.left)+preview('pairRight',pair.right)+'</div><div class="outbox" id="pairVerdict" aria-live="polite"></div>'+
  '<p>Два закона могут регулировать разные отношения. Эта проверка не устанавливает коллизию, правоспособность конкретного лица или его право на возврат товара.</p>'+
  specialTerm(+pair.left)+'<small>KzLaw.PersonPairs · witnesses</small></section>'+sNav();
 const draw=()=>{
   const result=id=>sCalc(subjectMap.get(+id)[1],'y'+sv('pairActor')+'?y');
   const a=result(pair.left),b=result(pair.right);
   $('#pairLeft').innerHTML=sCard('Только тип лица',a,'Подходит','Не подходит');
   $('#pairRight').innerHTML=sCard('Только тип лица',b,'Подходит','Не подходит');
   $('#pairVerdict').textContent=a===b?'По этому признаку результаты совпали. Переключите тип лица.':'Только одно определение допускает этот тип лица.';
 };
 $('#whichPair').onchange=e=>location.hash='pairs/'+e.target.value;
 $('#pairActor').oninput=draw;
 draw();
}

function subjectList(){
 const data=report.subjects.map(([i,k,b,t,p,m])=>{
   const [a,n,path,,,term]=report.termsView[i],len=p<0?1:(subjectMap.get(p)?.[4]??-1)<0?2:3;
   return {i,k,b,a,n,path,term,f:[k,len===3?['linked','three']:len===2?['linked']:['one'],m],
    s:full([term,a,catalog[a][0],n,path,b,t].join(' '))};
 });
 list('subjects',data,[[subjectTypes,'Любая категория'],[{linked:'Есть следующее определение',three:'Цепочка из трёх',one:'Без продолжения'},'Любая длина'],
   [{matched:'Точное совпадение',different:'Строка различается',notIndexed:'Нет второго кода'},'Любая сверка']],
   'Термин, условие, название или код акта',
   x=>row('role/'+x.i,place(x.n,x.path),x.term,catalog[x.a][0],x.b),
   '<section class="atlas">'+sNav()+'<h2>Что нужно для определения?</h2><p>В '+format(report.subjects.length)+' фрагментах из '+report.subjectStats.acts+
   ' актов выделены категория и дополнительное условие. В '+report.subjectStats.linked+' случаях название категории совпало с отдельным определением в том же акте. Выберите строку, чтобы проверить каждое звено.</p>'+
   '<p class="note">Распознавание по форме фразы может ошибаться. Смысл, связь с последующими абзацами и применимость к ситуации требуют проверки. <a href="#glossary">Ко всем 6 893 определениям ↗</a></p></section>');
}
function sRole(i){
 let j=i;const steps=[];
 while(subjectMap.has(j)){
   const r=subjectMap.get(j);steps.push(r);j=r[4];
 }
 const [a,,,,,name]=report.termsView[i],last=steps.at(-1),kind=last[1];
 const root=kind==='named'?eChoice('baseRole','Подходит исходная категория «'+last[2]+'»?'):personFields('?','?');
 panel.innerHTML=back('subjects','Все определения с условиями')+'<section class="detail periodBox caseFile">'+
  '<div class="cap">'+esc(catalog[a][0])+' · '+catalog[a][2]+'</div><h2>'+esc(name)+'</h2>'+specialTerm(i)+
  '<p>Проверяйте один объект на одну дату. Подтвердите смысл связи и область применения для каждой строки. В расчёт входят все показанные звенья.</p>'+
  steps.map(([idx,mode,base,test,p,m,file,line],k)=>{
    const [,n,path,,,word,body,f,loc]=report.termsView[idx];
    return '<h3>'+(k+1)+'. '+esc(word)+'</h3><p class="sText"><mark>'+esc(base)+'</mark>, '+esc(test)+'</p><small>'+
     external(archive+f+'#L'+loc,place(n,path)+' · RU '+loc)+' · '+(m==='matched'?external(lexURL(file)+'#L'+line,'Вторая копия'):m==='different'?'В той же статье строка не найдена':'Во втором архиве нет кода акта')+
     ' · <a href="#sense/'+idx+'">Исходная запись</a></small>'+
     '<div class="controls">'+eChoice('sc'+k,'Область и привязка условия подтверждены?')+
     eChoice('st'+k,'Выполнено условие после выделенной части?')+'</div>';
  }).join('')+'<h3>Исходная категория</h3>'+(j>=0?'<p>Дальше автоматический разбор остановился. <a href="#sense/'+j+'">Сверить полное определение ↗</a></p>':'')+
  '<div class="controls">'+root+'</div><div id="rolesAnswer" class="eGrid" aria-live="polite"></div>'+gateHelp+
  '<small>KzLaw.Subjects · requires_both · all_steps · R'+Math.floor(i/100)+'/'+i%100+'</small></section>'+sNav();
 eLive(()=>{
   const [n,c]=kind==='named'?'??':personKey();
   let leaf=kind==='named'?sv('baseRole'):'?',cards='';
   for(let k=steps.length-1;k>=0;k--){
     const [idx,op]=steps[k];
     const base=sv('sc'+k)+n+c+leaf+sv('st'+k);
     leaf=sCalc(k===steps.length-1?op:'named',base);
     cards=sCard(esc(report.termsView[idx][5]),leaf)+cards;
   }
   $('#rolesAnswer').innerHTML=cards;
 });
}
const sv=k=>$('#'+k).value;
const sFields=(prefix,labels,values)=>labels.map((l,i)=>eChoice(prefix+i,l,values[i])).join('');
const sKey=(prefix,n)=>Array.from({length:n},(_,i)=>sv(prefix+i)).join('');
const personFields=(n='n',c='y')=>inputChoice('identity','Кого проверяем?',{ny:'Юридическое лицо',yn:'Физическое лицо','??':'Нет данных','!!':'Сведения расходятся'},n+c);
const personKey=()=>sv('identity');
const sCard=(title,code,yes='Условие выполнено',no='Условие не выполнено')=>eCard(title,code,yes,no);
function sCites(ids){
 const lines=report.subjectSources.filter(x=>ids.map(String).includes(x.termId));
 return eQuotes(lines)+'<details><summary>Проверить совпадение со вторым архивом</summary>'+
 lines.filter(r=>r.lang==='lex').map(r=>'<p>'+external(lexURL(r.file)+'#L'+r.line,srcLabel(r.act)+' · '+place(r.article,r.path))+'</p>').join('')+
 '<p>Русские строки найдены дословно по одному разу внутри тех же статей. Эквивалентность перевода отдельно не устанавливалась.</p></details>';
}
function sPanel(title,cap,body,refs,proof,label=''){
 panel.innerHTML=back('subjects','Определения и примеры')+'<section class="detail periodBox caseFile"><div class="cap">'+esc(cap)+'</div><h2>'+title+'</h2>'+
 body+label+gateHelp+sCites(refs)+'<small>KzLaw.SubjectCases · '+proof+'</small></section>'+sNav();
}
function sSport(){
 const labels=['Занимается выбранным видом спорта?','Выступает на соревнованиях?','Входит в национальную команду РК по этому виду?'];
 const period=(k,t,d)=>'<div><h3>'+t+'</h3><div class="controls">'+sFields(k,labels,d)+'</div></div>';
 sPanel('Когда спортсмен стал ветераном?','Физическая культура и спорт · ст. 1 · пп. 1, 18, 47',
 '<p>Определение спортсмена-ветерана отсылает к статусу спортсмена высокого класса. В цепочке появляются членство в команде и выступления на соревнованиях. На какую дату их проверять?</p>'+
 '<p><a href="#role/5123">Посмотреть три определения по порядку ↗</a></p>'+
 '<div class="controls">'+eChoice('career','Карьера завершена к моменту проверки?','y')+'</div>'+
 '<div class="split">'+period('past','В один момент до завершения','yyy')+period('now','На дату проверки','ynn')+'</div>'+
 '<div id="sportResult" class="eGrid" aria-live="polite"></div><div class="outbox" id="sportDiff"></div>'+
 '<p>Рассматриваем физическое лицо. В первом прочтении достаточно подтвердить статус в один момент до завершения карьеры. Пример проверяет один выбранный момент, другие даты остаются открытыми. Во втором требуется текущий статус. Завершение карьеры не означает автоматически прекращения выступлений.</p>',
 [5123,5150,5198],'veteran_iff · cannot_splice · two_readings');
 eLive(()=>{
  const old=sCalc('sport','y'+sv('career')+sKey('past',3)),now=sCalc('sport','y'+sv('career')+sKey('now',3));
  $('#sportResult').innerHTML=sCard('Статус в выбранную дату до завершения',old[1],'Есть основание','Этот момент не подходит')+
    sCard('Статус на текущую дату',now[1],'Есть основание','Основание не сработало');
  $('#sportDiff').textContent=old[1]===now[1]?'Оба расчёта дали одинаковый ответ для этих данных.':
   'Выбор даты меняет ответ. Чтобы выбрать юридически верное прочтение, нужно обосновать момент проверки.';
 });
}
function sTaxi(){
 sPanel('Девять мест вместе с водителем','Автомобильный транспорт · статья 1 · 11, 25, 17-2',
 '<p>В определении легкового автомобиля водитель не входит в предел восьми мест. Сравните салон на девять и на десять человек. Каждый следующий термин использует предыдущий.</p>'+
 '<div class="controls"><label>Всего мест, включая одно водительское<input type="number" min="1" max="999" step="1" id="vehicleSeats" required value="9"></label>'+
 sFields('tx',['Автотранспортное средство?','Предназначено для перевозки пассажиров и багажа?','Оборудовано по правилам перевозок?','Предназначено для перевозки лиц с инвалидностью?'],'yyyy')+'</div>'+
 '<div id="taxiResult" class="eGrid" aria-live="polite"></div><p>Проверяем только определения. <a href="#role/2724">Открыть цепочку ↗</a></p>',
 [2713,2733,2724],'accessible · driver_not_counted');
 eLive(()=>{
  const x=$('#vehicleSeats');
  if(!x.checkValidity()){$('#taxiResult').textContent='Введите целое число от 1 до 999.';return}
  const cap=x.valueAsNumber-1,code=sCalc('seats',String(cap)),[a,b,c,d]=sKey('tx',4),ans=sCalc('taxi',a+b+code+c+d);
  $('#taxiResult').innerHTML=sCard('Пассажирских мест · '+cap,code,'В пределах восьми','Больше восьми')+
   ['Легковой автомобиль','Такси','Инватакси'].map((t,i)=>sCard(t,ans[i])).join('');
 });
}

function annualVolume(text){
 const m=/^([0-9]{1,24})(?:[,.](\d{1,3}))?$/.exec(text.trim().replace(/[\u00a0\u202f ]/g,''));
 if(!m)return null;
 return BigInt(m[1])*1000n+BigInt((m[2]||'').padEnd(3,'0'));
}
function sGas(){
 sPanel('Достаточно ли купить 10 млн м³ газа?','Закон о газе и газоснабжении · статьи 1 и 8',
 '<p>Пункт 4-1 статьи 8 задаёт годовой порог независимо от количества оборудования. Подпункт 42-1 статьи 1 добавляет цель приобретения и два исключения. Сначала проверьте расчёт для электростанции, затем выключите её присутствие в перечне.</p>'+
 '<div class="controls"><label>Товарный газ за год, м³<input id="annual" type="text" inputmode="decimal" value="10 000 000"></label>'+
 eChoice('firm','Покупатель — юридическое лицо?','y')+eChoice('ownGas','Для использования в своей деятельности?','y')+'</div>'+
 '<div class="miniLinks"><button id="gasLess">На 0,001 м³ меньше</button><button id="gasAt">Ровно 10 млн</button><button id="gasMore">На 0,001 м³ больше</button></div>'+
 '<div class="split"><div><h3>Электростанция · пп. 44</h3><div class="controls">'+
 sFields('pow',['Покупатель включён в перечень по закону об электроэнергетике?','Уже использует товарный газ как топливо для производства электроэнергии?','Будет использовать для этой цели?'],'yny')+
 '</div></div><div><h3>Промышленный потребитель-инвестор · пп. 30-1</h3><div class="controls">'+
 sFields('inv',['Товарный газ как топливо или сырьё в промышленном производстве?','Для инвестиционного проекта нефтегазохимии?','Включён в утверждённый перечень инвесторов?','Или газ куплен для производства компримированного либо сжиженного природного газа для дальнейшей реализации потребителям?'],'nnnn')+
 '</div></div></div><div class="controls">'+eChoice('anotherGas','Есть иное основание по пп. 39 (бытовое, коммунально-бытовое, промышленное потребление или цифровой майнинг)?','n')+'</div>'+
 '<div class="outbox" id="gasSummary" aria-live="polite"></div><div id="gasResult" class="eGrid"></div>'+
 '<p>Для примера берём один год и один неповторяющийся объём покупок. Точность ввода до 0,001 м³. Порядок учёта, подтверждение статуса и цена газа здесь не определяются.</p>',
 [4591,4597,4598,4608,4610,4615,4616,'threshold'],'volume_gap · equipment · station_example');
 const draw=()=>{
   const v=annualVolume(sv('annual')),company=sv('firm');
   if(v===null){$('#gasSummary').textContent='Введите неотрицательный объём с точностью до трёх знаков после запятой.';$('#gasResult').innerHTML='';return}
   const station=sCalc('station',company+sKey('pow',3)),inv=sCalc('investor',company+sKey('inv',4));
   const [raw,big,consumer]=sCalc('gas',company+sCalc('volume',String(v))+sv('ownGas')+inv+station+sv('anotherGas'));
   $('#gasSummary').textContent=raw==='y'&&big==='n'?'Критерий статьи 8 выполнен. При совместном чтении со статьёй 1 категория не подтверждается.':
    raw==='y'&&big!=='y'?'Годовой порог пройден, но для итогового вывода нужны дополнительные сведения.':
    big==='y'?'Все выбранные условия категории выполнены.':raw==='n'?'Не выполнено условие статьи 8 по лицу или годовому объёму.':'Сверьте статус покупателя и факты по исключениям.';
   $('#gasResult').innerHTML=sCard('Юрлицо и объём · статья 8',raw)+sCard('Из перечня электростанций',station)+sCard('Потребитель-инвестор',inv)+
    sCard('Крупный коммерческий · статья 1',big)+sCard('Потребитель по пп. 39',consumer);
 };
 eLive(draw);
 for(const [id,x] of [['gasLess','9 999 999,999'],['gasAt','10 000 000'],['gasMore','10 000 000,001']])$('#'+id).onclick=()=>{$('#annual').value=x;draw()};
}
function sBuyer(){
 sPanel('Компания купила игрушки. Она потребитель?','Безопасность игрушек · Защита прав потребителей',
 '<p>Сравните два определения для одной покупки. Берём товар для детской игры, который подпадает под оба закона по предмету. В законе о безопасности игрушек отдельно названы тот, кто приобретает, и тот, кто играет.</p>'+
 '<div class="controls">'+personFields()+sFields('buy',['Проверяемое лицо приобрело товар?','Есть намерение заказать, приобрести или уже сделан заказ?','Само непосредственно использует игрушку?','Только для личных, семейных или иных целей, не связанных с предпринимательством?'],'ynnn')+
 '</div><div id="customer" class="eGrid" aria-live="polite"></div><h3>Связь с обменом товара</h3><p>Дополнительно проверяем выбранное основание статьи 30 для розничной покупки. Сроки и прочие условия должны быть сверены отдельно.</p>'+
 '<div class="controls">'+['Прочие условия этой покупки, включая сроки, выполнены?','Товар вне шести исключений?','Покупка у этого продавца подтверждена?','Товар непродовольственный, надлежащего качества, не использовался, вид, свойства, пломбы и ярлыки сохранены?'].map((s,i)=>inputChoice('extra'+i,s,{'?':'Неизвестно',y:'Да',n:'Нет'},'y')).join('')+
 '</div><div id="returnCustomer" class="eGrid"></div><p><a href="#exchange">Проверить сроки и исключения по статьям 14 и 30 ↗</a></p>'+
 '<p>Вывод касается указанного основания. Договор и другие права сторон здесь не исследуются. Для целей, не связанных с личным использованием, отдельно проверьте применимое регулирование.</p>',
 [3737,3741,3742,4171],'company_buys · intention · exchange_iff');
 eLive(()=>{
   const buyer=personKey(),data=sKey('buy',4),x=sCalc('consumer',buyer+data);
   $('#customer').innerHTML=sCard('Потребитель · безопасность игрушек',x[0])+sCard('Пользователь игрушки',eAnd(eOr(...buyer),data[2]))+
    sCard('Потребитель · защита прав потребителей',x[1]);
   $('#returnCustomer').innerHTML=sCard('Выбранное основание обмена или возврата',sCalc('exchange',x[1]+data[0]+sKey('extra',4)));
 });
}
function sService(){
 sPanel('Один заёмщик, три разных определения','Финансирование · энергия · регулируемые услуги',
 '<p>Условия каждой сделки задаются отдельно. Тип лица общий для всех примеров. Измените тип лица и посмотрите, для каких актов это существенно.</p>'+
 '<div class="controls">'+personFields('y','n')+'</div>'+
 '<h3>Заёмщик</h3><div class="controls">'+sFields('loan',['Получен заём от Банка Развития?','Предоставляется заём в рамках синдицированного финансирования?','Заключён договор о предоставлении микрокредита с организацией, осуществляющей микрофинансовую деятельность?'],'nny')+
 '</div><div id="loanResults" class="eGrid"></div><h3>Потребитель</h3><div class="controls">'+
 sFields('energy',['Потребляет электроэнергию на основе договора?','Пользуется регулируемой услугой?','Намерен пользоваться регулируемой услугой?','Покупает тепловую энергию в рамках закона?','Для собственного потребления?','Для дальнейшей продажи субпотребителю?'],'ynyyny')+
 '</div><div id="energyResults" class="eGrid" aria-live="polite"></div>',
 [1844,3461,4522,3134,6020,6719],'borrower · heat_resale');
 eLive(()=>{
   const loan=sCalc('loan',personKey()+sKey('loan',3)),u=sCalc('utilities',personKey()+sKey('energy',6));
   $('#loanResults').innerHTML=['Банк Развития','Синдицированное финансирование','Микрофинансовая деятельность'].map((s,i)=>sCard(s,loan[i])).join('');
   $('#energyResults').innerHTML=['Электроэнергетика','Естественные монополии','Теплоэнергетика'].map((s,i)=>sCard(s,u[i])).join('');
 });
}

function moveDemo(id){
 const data=report.moves,wanted=data.find(r=>r.parsed===id)||data.find(r=>r.reason==='split_word'),single=wanted.reason==='split_word';
 const parts=Array.from(wanted.before),a=+wanted.a,b=+wanted.b,c=+wanted.c;
 const slice=(i,j)=>esc(parts.slice(i,j).join('')),one='<mark class="blockOne">'+slice(a,b)+'</mark>',two='<mark class="blockTwo">'+slice(b,c)+'</mark>';
 const joined=x=>slice(0,a)+x+slice(c),opts=Object.fromEntries(data.map(r=>[r.parsed,srcLabel(r.act)+' · '+place(r.article,r.path)+' · '+r.line]));
 const first=data.find(r=>r.reason!=='split_word');
 panel.innerHTML=back('subjects','Все примеры')+'<section class="detail periodBox caseFile"><div class="cap">Два архива · 30 перестановок · 19 статей</div><h2>Поправка или разорванное слово?</h2>'+
 '<p>В 29 строках закон № 306-VIII переставил слово «столицы». В одной строке о жилище фрагмент слова оказался внутри другого слова. Порядок архивов в сравнении не определяет, какой из них новее.</p>'+
 '<div class="controls">'+inputChoice('moveSelect','Акт, адрес и строка первой копии',opts,wanted.parsed)+'</div>'+
 '<div class="miniLinks"><a href="#moves">Статья 22 · жилище ↗</a><a href="#moves/'+first.parsed+'">Пример поправки ↗</a></div>'+
 '<div class="split"><div><h3>LawCodex · '+esc(wanted.snapshot)+'</h3><blockquote id="moveFirst">'+joined(one+two)+'</blockquote>'+external(wanted.source,'Исходная строка '+wanted.line)+'</div>'+
 '<div><h3>Lexifina</h3><blockquote id="moveSecond">'+joined(two+one)+'</blockquote>'+external(wanted.target,'Вторая строка '+wanted.secondLine)+'</div></div>'+
 '<div class="outbox">'+(single?'14 символов смещены на 177 позиций. Обратная перестановка в точности восстанавливает строку. В остальных трёх абзацах статьи копии совпадают.':
 'Всю вторую строку можно воспроизвести по указанию из статьи 1, пункт '+esc(wanted.point)+'. '+external(wanted.amendment,'Указание о замене'))+'</div>'+
 (single?'<p>Слова «пользоваться жилищем» и «допускается» видны в '+external('https://www.gov.kz/uploads/2025/1/22/ab1624d5f6d16d0c864a5192309c7886_original.659830.pdf#page=33','публикации на gov.kz')+'. Где возникло смещение, по этим копиям установить нельзя.</p><small>KzLaw.Housing22 · exact_difference · permutation</small>':
 '<p>В семи из 29 исходных строк метаданные указывают дату позже 1 июля. Дата копии не гарантирует актуальность редакции. <a href="#gateEdits/1012">Сравнить ещё восемь поправок ↗</a></p>')+
 '<details><summary>Границы проверки</summary><p>Для '+format(report.moveStats.compared)+' строк найдены тексты в том же акте под тем же номером статьи. Дословное совпадение есть у '+format(report.moveStats.exact)+'. В '+format(report.moveStats.unresolved)+' случаях этот тест не установил причину отличий. Порядок совпадающих символов проверяется с сохранением пробелов. Строки из разных статей не склеиваются.</p><p>У текущей пары '+wanted.length+' символов. Меняются местами участки ['+a+', '+b+') и ['+b+', '+c+'). Первая позиция имеет номер 0.</p></details></section>'+sNav();
 $('#moveSelect').onchange=e=>location.hash='moves/'+e.target.value;
}

// Rows come from tools/ExportGrounds.lean. Client code selects a row.
function incomeGrounds(){
 const d=report.insolvency,[mrp,limit,notice]=d.params;
 const act='Z2200000178',url='https://adilet.zan.kz/',gov='https://www.gov.kz/org/kgd/press/article/details/236736?lang=ru';
 const link=(s,t)=>external(url+'rus/docs/'+s,t);
 const cite=(a,b,t)=>external(archive+'ru/zakony/2022/'+act+'.md#L'+a+'-L'+b,t);
 const money=x=>format(x)+' ₸';
 const check=(id,label,on=false)=>'<label><input type="checkbox" id="'+id+'" '+(on?'checked':'')+'>'+label+'</label>';
 const steps={publish:'Разместить сведения',refuse:'Уведомить об отказе',unresolved:'Нет вывода по пп. 3 и 4'};
 const label=(t,x)=>'<div><small>'+t+'</small><b>'+x+'</b></div>';
 panel.innerHTML=`<section id="grounds">
 <div class="cap">Закон № 178-VII · Статьи 5, 6 и 16–18 · Сценарий на 2026 год</div>
 <h2>Что меняют 200 тенге?</h2>
 <p>Обычный порог для внесудебного банкротства равен 1 600 МРП. В одном разъяснении КГД указана другая сумма. Меняйте долг и сравнивайте только условие о размере.</p>
 <div class="gTop">
 <section><label for="sum">Обязательства из статьи 1, подп. 11, в целых тенге</label>
 <input type="text" inputmode="numeric" id="sum" value="6 920 001" autocomplete="off">
 <div class="gButtons">${[limit-1,limit,limit+1,notice,notice+1].map(n=>'<button data-money="'+n+'">'+format(n)+'</button>').join('')}</div>
 <p id="edge" aria-live="polite"></p></section>
 <div class="gBench"><div>${link('Z2500000239','Ст. 7 бюджета')} · 1 600 × ${format(mrp)}<b>${money(limit)}</b><span id="byLaw"></span></div>
 <div>${external(gov,'Публикация КГД')} · 2026<b>${money(notice)}</b><span id="byNotice"></span></div></div></div>
 <p class="note">Сравнение зафиксированных текстов. Заявление, публикация сведений и завершение процедуры — разные события. Проверка личного дела здесь не проводится.</p>
 <div class="gCases"><section><h3>Какие факты известны?</h3>
 <p>В примере неплатёжеспособный гражданин РК без регистрации ИП. Отмеченный факт считается подтверждённым, снятая отметка означает «нет».</p>
 ${check('other','Есть долг перед иным кредитором')}
 ${check('property','Есть имущество в собственности, в том числе общей')}
 ${check('quiet','По каждому договору нет погашения 12 месяцев подряд',true)}
 ${check('aid','Адресная социальная помощь все шесть предыдущих месяцев')}
 ${check('settled','Меры урегулирования или взыскания проведены вовремя либо не требуются',true)}
 ${check('seven','За семь лет не применялось судебное или внесудебное банкротство',true)}
 ${check('past','Срок неисполнения строго больше пяти лет')}
 <div id="othersOnly" hidden>${check('otherQuiet','У иного кредитора тоже нет погашения 12 месяцев',true)}</div>
 <details><summary>Как читать условия</summary>
 <p>По платежу сравнивают сумму с МРП на дату платежа. Платёж ровно в один МРП не превышает порог. Для договоров, переданных коллектору, важны дата уступки и подтверждённый срок. Введите уже проверенный итог по всем договорам.</p>
 <p>Урегулирование или взыскание проверяется в пределах 12 месяцев с возникновения просрочки. Есть исключения для договоров до 1 января 2025 года и обязательств по части второй подпункта 11 статьи 1.</p>
 <p>Смешанные долги оставлены за пределами внесудебного примера. У иного кредитора в модели нет отдельного требования о мерах по банковскому займу. Статья 6 п. 1 о восстановлении платёжеспособности здесь не оценивается.</p></details>
 </section>
 <section id="groundsOut"><h3>Основания для подачи</h3><div id="decide" aria-live="polite"></div>
 <p id="debtNote"></p>
 <p>${cite(103,127,'Статья 5')} · ${cite(131,153,'Статья 6')} · ${external(gov,'Как КГД читает список')}</p>
 <details><summary>Как соединены подпункты?</summary>
 <p>В ст. 5 п. 1 нужны все четыре условия плюс порог долга. Пункт 2 снимает только проверку погашения. Пункт 3 проверяется отдельно от всего пункта 1.</p>
 <p>Для судебной процедуры подпункты 1 и 2 приняты как альтернативы по разъяснению КГД. Имущество снимает порог суммы по подпункту 1. Остальные условия продолжают проверяться. Для сравнения показано и чтение, при котором требуются обе группы кредиторов.</p>
 <a href="#list/${findGroup(act,'5','1')}">Все четыре подпункта ↗</a> · <a href="#list/${findGroup(act,'6','2')}">Пять подпунктов ↗</a></details></section></div>
 <div class="gCases"><section><div class="cap">Статья 16 · Пункты 3 и 4</div><h3>Что происходит, если ответ «да» только один?</h3>
 <p>Пункт 3 говорит о выполнении условий и наличии согласия супруга. Пункт 4 соединяет два отрицания союзом «и». Для примера с супругом попробуйте поменять согласие.</p>
 <label>Согласие по статье 16 <select id="spouse"><option value="2">Есть</option><option value="1">Нет</option><option value="0">Супруга нет</option></select></label>
 <div id="dTable"></div><p id="step"></p>
 <p class="note">При отсутствии супруга модель опускает проверку его согласия. Таблица показывает все случаи для заявителя в браке. В обоих пунктах указан срок 15 рабочих дней.</p></section>
 <section><div class="cap">Приказ № 218 · Приложение 1 · Строка 9</div><h3>Согласие на доступ к данным</h3>
 <p>Правила услуги отдельно перечисляют несоответствие требованиям и отсутствие согласия на доступ к персональным данным. Согласие на процедуру и доступ к данным заданы разными переменными.</p>
 ${check('ownData','Заявитель дал доступ к данным',true)}<div id="needAccess">${check('partnerData','Супруг дал доступ к данным',true)}</div>
 <p id="ground"></p><p>Для сравнения соответствие требованиям услуги приравнено к результату статьи 5, документы приняты как надлежащие. Другие основания, заслушивание и итоговое решение здесь не моделируются.</p>
 <p>${cite(443,453,'Исходная статья')} · ${link('V2300031976','Правила услуги')}</p></section></div>
 <div class="gCases"><section><div class="cap">Статья 17 · Срок от публикации</div><h3>Один месяц или шесть?</h3>
 <p>Короткая процедура добавлена поправкой № 259-VIII. В казахском архивном снимке от 10 декабря 2025 года этой поправки ещё нет. В проверенных страницах «Әділет» на двух языках она присутствует.</p>
 <div id="months"></div><p>${link('Z2600000259','Поправка')} · ${external(url+'kaz/docs/'+act,'Қазақша')}</p></section>
 <section><div class="cap">Статья 18 · Прекращение</div><h3>Подпункт 1 и подпункт 1-1</h3>
 <p>Отдельный сценарий. Процедура уже началась. Исключение для применивших пункт 3 статьи 5 перечисляет подпункты 1, 2 и 4. Номер 1-1 в нём отсутствует.</p>
 ${check('basis','Применён пункт 3 статьи 5',true)}
 ${check('stop1','1. Должник подал заявление о прекращении',true)}
 ${check('stop11','1-1. Изменение положения позволяет исполнить более 30% обязательств')}
 ${check('stop2','2. Выявлены факты сокрытия')}
 ${check('stop3','3. Смерть или соответствующее решение суда')}
 ${check('stop4','4. Выявлено исходное несоответствие')}
 <p id="stopResult" aria-live="polite"></p><p>${cite(483,505,'Статья 18')} · ${link('Z2500000205','Поправка № 205')}</p>
 </section></div>
 <p class="note">1 536 комбинаций для статей 5 и 6, 64 для прекращения. Используются результаты из KzLaw.PersonalInsolvency.lean. Исходные копии могут отражать разные редакции.</p>
 </section>`;
 const f=id=>+$('#'+id).checked;
 const put=(id,msg)=>{$('#'+id).textContent=msg};
 const yn=b=>b?'Да':'Нет',step=(ok,c)=>d.outcome[3*ok+c];
 function run(){
  const raw=$('#sum').value.replace(/[ \u00a0\u202f]/g,''),x=Number(raw);
  const valid=/^[0-9]{1,13}$/.test(raw)&&Number.isSafeInteger(x);
  $('#sum').setAttribute('aria-invalid',String(!valid));
  const flag=['basis','stop1','stop11','stop2','stop3','stop4'].reduce((a,k,j)=>a+f(k)*2**j,0);
  put('stopResult',d.end[flag]==='1'?'Сработало хотя бы одно основание.':'Ни одно из выбранных оснований не сработало.');
  put('edge',!valid?'Введите сумму от 0 до 9 999 999 999 999 без дробной части.':x>limit&&x<=notice?'Разные ответы. В этот интервал входят ровно 200 целых сумм.':x===0?'Нет обязательств указанного типа.':'На этой сумме обе проверки порога совпадают.');
  put('byLaw',valid?'В пределах суммы? '+yn(x<=limit):'—');put('byNotice',valid?'В пределах суммы? '+yn(x<=notice):'—');
  for(const b of panel.querySelectorAll('[data-money]'))b.setAttribute('aria-pressed',String(valid&&+b.dataset.money===x));
  $('#othersOnly').hidden=!f('other');
  const c=+$('#spouse').value;$('#needAccess').hidden=c===0;
  if(!valid){for(const id of ['decide','debtNote','months','step','ground','dTable'])put(id,'');return}
  const mask=['other','property','quiet','aid','settled','seven','past','otherQuiet'].reduce((a,k,j)=>a+f(k)*2**(j+1),1);
  const [ok,court,joint]=d.stage[3*mask+(x===0?0:x<=limit?1:2)].split('').map(Number);
  $('#decide').innerHTML=label('Ст. 5 · Внесудебное',yn(ok))+label('Ст. 6 п. 2 · Подпункты 1 или 2',yn(court))+label('Ст. 6 п. 2 · Если требовать оба',yn(joint));
  put('debtNote',f('other')?'Сценарий с иным кредитором исключён из внесудебного примера.':ok&&court?'При таком чтении оба пути дают «да». Это совместимость оснований, она не разрешает проводить процедуры одновременно.':f('past')?'Условие «свыше пяти лет» проверяется отдельно.':f('aid')?'Адресная помощь снимает только требование о сроке без погашения.':'Обычная проверка без исключений пунктов 2 и 3.');
  $('#dTable').innerHTML='<table><thead><tr><th>Ст. 5</th><th>Согласие</th><th>Буквальное чтение</th></tr></thead><tbody>'+[1,0].flatMap(a=>[2,1].map(b=>'<tr class="'+(ok===a&&b===c?'here':'')+'"><td>'+yn(a)+'</td><td>'+yn(b===2)+'</td><td>'+steps[step(a,b)]+'</td></tr>')).join('')+'</tbody></table>';
  put('step',steps[step(ok,c)]+'. Результат только двух проверяемых пунктов.');
  put('ground',d.service[6*ok+2*(c?1+f('partnerData'):0)+f('ownData')]==='1'?'В модели услуги есть основание для отказа.':'Проверенные основания отказа по услуге не сработали.');
  const n=d.months[1+2*(x>limit)+4*f('past')];
  $('#months').innerHTML=label('До поправки','6 месяцев')+label('С поправкой',ok&&step(ok,c)==='publish'?(n==='1'?'1 месяц':'6 месяцев'):'Публикация в этом примере не установлена');
 }
 for(const b of panel.querySelectorAll('[data-money]'))b.onclick=()=>{$('#sum').value=format(+b.dataset.money);run()};
 for(const input of panel.querySelectorAll('select,input'))input.oninput=run;
 run();
}

function secondaryList(id,data,intro){
 const files=report.secondary[id];
 const src=data.map(([k,path])=>{
   const [num,copies,lines,removed,lang,marks]=files[k];
   const state=copies>1?'dup':removed?'gone':marks.length?'body':'title';
   return {k,num,copies,marks,removed,lang,path,f:[state],s:full('статья '+num+' '+path)};
 }).sort((x,y)=>x.num.localeCompare(y.num,'ru',{numeric:true})||x.k.localeCompare(y.k,'ru',{numeric:true}));
 list('source/'+id,src,[[{dup:'Одинаковые номера',gone:'Пометка об исключении',body:'Есть нумерация',title:'Без нумерации внутри'},'Все заголовки']],'Номер статьи или имя файла',
 e=>row('page/'+id+':'+e.k,e.lang==='kk'?'КК':'РУ','Статья '+e.num,e.path+' · строк с номером '+e.marks.length,
   e.copies>1?'Файлов с этим номером '+e.copies:e.removed?'Есть пометка':'К тексту',e.copies>1||!!e.removed),intro);
}
function secondaryDetail(path){
 const [id,k]=path.split(':');
 if(!Object.hasOwn(report.secondary,id)||!Object.hasOwn(report.secondary[id],k)){
   panel.innerHTML=back('sources','К списку актов');return
 }
 const pages=report.secondary[id], [n,copies,lines,gone,lang,marks]=pages[k];
 const source=report.sources[id], base=source[3].slice(0,-9);
 const file=base+report.extra[id].find(x=>x[0]===k)[1];
 const siblings=Object.keys(pages).filter(x=>pages[x][0]===n);
 const note=['Одно совпадение','Нужно выбрать статью','Статья с пометкой','Номер повторяется','Строка без текста','Пометка об исключении','Проверить родительский пункт'];
 let intro=back('source/'+id,'К статьям документа')+`<section class="detail"><div class="cap">${esc(id)} · ${lang==='ru'?'Русский':'Казахский'} · Архив Lexifina</div>
 <h2>Статья ${n}</h2><p>${esc(srcLabel(id))}</p><p>${external(lexURL(file),file.split('/').pop())} · Строк в файле ${format(lines)} · Нумерованных строк ${format(marks.length)}</p>`;
 if(copies>1)intro+=`<div class="statusNote"><b>Под номером ${n} нашлось файлов — ${copies}.</b>
 <p>Ключ файла и номер статьи могут отличаться. Выберите нужный фрагмент по источнику. Автоматическая ссылка на одну статью здесь неоднозначна.</p>
 <div class="pageChoices">${siblings.map(x=>x===k?'<b>Файл '+x+'</b>':'<a href="#page/'+id+':'+x+'">Файл '+x+'</a>').join('')}</div></div>`;
 if(k!==n){
   const actual=Object.keys(pages).filter(x=>pages[x][0]===k);
   intro+='<div class="keyWarning"><b>У файла ключ '+k+', но внутри напечатано «Статья '+n+'».</b>'+
    (actual.length?'<p>Заголовок «Статья '+k+'» найден в других файлах. Выберите источник для сравнения.</p><div class="pageChoices">'+actual.map(x=>'<a href="#page/'+id+':'+x+'">Файл '+x+'</a>').join('')+'</div>':'<p>В этом указателе заголовок «Статья '+k+'» не найден.</p>')+'</div>';
 }
 if(gone)intro+='<p class="statusNote">В заголовке есть пометка об исключении.</p>';
 if(source[2])intro+='<p class="statusNote">'+esc(source[2])+'</p>';
 intro+='<p>Разбираются обозначения в начале строки. Подпункт привязан к последнему найденному пункту. В цитатах, приложениях и примечаниях возможна собственная нумерация. Пустая строка с номером может продолжаться ниже. Для вывода о действии нормы нужна отдельная проверка.</p></section>';
 if(!marks.length){panel.innerHTML=intro;return}
 const data=marks.map(([line,p,s,state,body])=>{
  const label=[p?'Пункт '+p:'',s?'Подпункт '+s:''].filter(Boolean).join(' · ');
  return {line,p,s,state,body,label,f:[state?'warn':'one'],s:full(label+' '+line+' '+(p||'0')+'/'+s)};
 });
 list('page/'+path,data,[[{one:'Одно совпадение',warn:'Требуют проверки'},'Все отметки']],'Пункт, подпункт или строка',
 e=>`<a class="row" rel="noreferrer" target="_blank" href="${esc(lexURL(file))}#L${e.line}"><code>L${e.line}</code>
 <div><b>${e.label}</b><small>${['Текст в строке','В начале текста отметка об исключении','В строке виден только номер'][e.body]}</small></div>
 <span class="${e.state?'bad':'tag'}">${note[e.state]} ↗</span></a>`,intro);
}

function constitution(){
 const d=report.constitution;
 const links=report.constitutionSources;
 const evidence=(r,title)=>external((r.archive==='lex'?lexURL(r.file):archive+r.file)+'#L'+r.first+'-L'+r.last,title);
 const cite=(file,first,title)=>evidence(links.find(r=>r.file.endsWith(file)&&+r.first===first),title);
 const old=links.find(r=>r.file==='конституция/1995/статья-039.md');
 const names={0:'Вводная строка',101:'Новый год',308:'Женский день',315:'День Конституции',321:'Наурыз',501:'День единства',507:'День защитника Отечества',509:'День Победы',706:'День столицы',830:'День Конституции',1216:'День Независимости'};
 const dates={0:'',101:'1–2 янв.',308:'8 марта',315:'15 марта',321:'21–23 марта',501:'1 мая',507:'7 мая',509:'9 мая',706:'6 июля',830:'30 авг.',1216:'16 дек.'};
 const table=(list)=>list.map((v,i)=>`<div class="lawLine${v===706||v===315?' keep':v===830?' lost':''}"><small>${i+1}</small><span>${names[v]}</span><b>${dates[v]}</b></div>`).join('');
 const namesOfTopics=['Выдача гражданина','Правосубъектность','Равенство перед законом','Право на жизнь','Личная свобода','Достоинство','Национальная принадлежность','Свобода совести','Собственность и наследование'];
 panel.innerHTML=`<section id="constitutionTest"><div class="cap">Закон № 306-VIII · Статья 1, пункт 26 · Поправка с 1 июля 2026 года</div>
 <h2>Какой праздник исчезнет?</h2>
 <p>День Конституции перенесли с 30 августа на 15 марта. В статью 3 нужно вставить новый абзац под номером 4 и исключить абзац 9. Какую нумерацию взять для удаления?</p>
 <div class="pickCut"><button type="button" data-order="2">После вставки</button><button type="button" data-order="1">До вставки</button></div>
 <div class="cGrid"><div><h3>Текст до поправки</h3>${table(d.list[0])}</div><div><h3 id="cutHead"></h3><div id="cutLines"></div></div></div>
 <div id="cutResult" role="status"></div>
 <p>${cite('Z010000267_.md',42,'Исходная статья')} · ${cite('Z2600000306.md',1585,'Две команды')} · ${cite('Z2600000306.md',3379,'Срок')} · ${evidence(links.find(r=>r.archive==='lex'&&r.file.endsWith('статья-003.md')),'Русский текст после поправки')} · ${cite('Z010000267_.md',38,'Қазақша')}</p>
 <p>Копия от 10 июля ещё содержит 30 августа и примечания о поправке. Все десять абзацев результата по старой нумерации совпадают с русской статьёй из второго архива. Даты и порядок совпали с казахской версией. Ошибка в примере возникает при обработке поправки программой.</p>
 <details><summary>Что получается на границе двух редакций?</summary><p>Применим каждую редакцию только к датам её периода. В 2026 году 15 марта было до перехода, а 30 августа оказалось после него. Таблица проверяет только название праздника на саму дату. Выходные, переносы и другие акты здесь не учитываются.</p>
 <div class="cGrid">${[3,8].map(m=>'<div>'+d.date.filter(x=>x[1]===m).map(([y,m,k,on])=>'<p>'+k+' '+(m===3?'марта':'августа')+' '+y+' · <b>'+(on?'указано':'не указано')+'</b></p>').join('')+'</div>').join('')}</div></details>
 <div class="detail" id="rights"><div class="cap">Конституции 1995 и 2026 годов · Пределы ограничения прав</div>
 <h2>Какие права прямо названы в перечне?</h2>
 <p>Сравниваем ${evidence(old,'статью 39, пункт 3')} и ${cite('K2600000000.md',386,'статью 41, пункт 3')} · ${cite('K2600000000.md',385,'Қазақша')}. В старом перечне названы семь статей и два отдельных пункта. В новом перечислены семь статей. Темы сопоставлены вручную. Формулировки могут отличаться.</p>
 <div class="compareRights"><b>Тема</b><b>1995</b><b>2026</b>${d.topic.map(([a,p,b,q,was,now],i)=>
 '<span>'+namesOfTopics[i]+'</span><a href="#page/K950001000_:'+a+'">Ст. '+a+' п. '+p+' · '+(was?'да':'нет')+'</a><span class="'+(now?'':'bad')+'">'+evidence(links.find(r=>r.archive==='ru'&&+r.first===[172,154,192,198,206,228,242,268,296][i]),'Ст. '+b+' п. '+q+' · '+(now?'да':'нет'))+'</span>').join('')}</div>
 <p>В строках показано, охватывает ли ссылка выбранный пункт. Например, статья 18 п. 1 о личной свободе сохранилась в тексте. Отсутствие прямой ссылки в перечне само по себе не разрешает ограничение.</p>
 <h3>Проверить другие условия статьи 41</h3>
 <div class="rightsFacts">${['Речь об ограничении права','Человек — гражданин Казахстана','Мотив политический','Есть основание в законе','Мера не выходит за пределы необходимого','Цель входит в перечень пункта 1','Действие способно нарушить межэтническое и межконфессиональное согласие','Право прямо названо в пункте 3'].map((t,i)=>'<label><input type="checkbox" id="rf'+i+'" '+([0,1,2,3,4,5].includes(i)?'checked':'')+'> '+t+'</label>').join('')}</div>
 <p id="barResult" role="status"></p><small>Все 256 сочетаний рассчитаны в Lean. Факты и оценку необходимости задаёт читатель. Для юридической оценки нужны и другие нормы.</small>
 </div><div class="caseLinks"><a href="#source/K950001000_">Статьи Конституции 1995 года ↗</a><a href="#page/K930001000_:1-2">Почему файл 1-2 содержит статью 1 ↗</a><a href="#sources">Индекс архивов ↗</a></div></section>`;
 function choose(n){
   for(const b of panel.querySelectorAll('[data-order]'))b.setAttribute('aria-pressed',String(+b.dataset.order===n));
   $('#cutHead').textContent=n===1?'Удаляем исходный абзац 9':'Удаляем новый абзац 9';
   $('#cutLines').innerHTML=table(d.list[n]);
   const match=d.list[n].every((v,i)=>v===d.list[3][i]);
   $('#cutResult').className=match?'correct':'incorrect';
   $('#cutResult').textContent=match?'Совпало с итоговой статьёй. День столицы остался, для Дня Конституции указано только 15 марта.':'День столицы исчез. Две даты Дня Конституции остались. После вставки прежний девятый абзац стал десятым.';
 }
 function rights(){
  const i=Array.from({length:8},(_,j)=>$('#rf'+j).checked?1<<j:0).reduce((x,y)=>x+y,0);
  $('#barResult').textContent=d.test[i]?'Сработал хотя бы один запрет в модели статьи 41.':'Эти проверки не выявили запрет. Разрешение из этого не следует.';
 }
 for(const b of panel.querySelectorAll('[data-order]'))b.onclick=()=>choose(+b.dataset.order);
 for(const b of panel.querySelectorAll('.rightsFacts input'))b.onchange=rights;
 choose(2);rights();
}

const powerModes={accord:'Соответствие',basis:'Основание',procedure:'Порядок',terms:'Условия',agree:'Согласование',joint:'Совместное действие',request:'Представление',approve:'Утверждение',setBy:'Установление'};
const powerTargets={regulator:'Уполномоченный орган',government:'Правительство',president:'Президент',bank:'Национальный банк',state:'Государственный орган',minister:'Министр',council:'Коллегиальный орган',court:'Суд',localGov:'Местный орган',management:'Руководство',constitution:'Конституция',present:'Этот акт',laws:'Закон',code:'Кодекс',legislation:'Законодательство',regulation:'Правовой акт',rules:'Правила',treaty:'Международный договор',contract:'Договор',judgment:'Судебный акт',decision:'Решение',pin:'Внутренняя ссылка'};
const answerText={missing:'Неизвестно',yes:'Да',no:'Нет'};
function powerSelect(id,label,options,init){
 return '<label>'+esc(label)+'<select id="'+id+'">'+Object.entries(options).map(([v,t])=>'<option value="'+esc(v)+'" '+(v===init?'selected':'')+'>'+esc(t)+'</option>').join('')+'</select></label>';
}
function powerList(id){
 if(!Object.hasOwn(report.depPaths,id))id='';
 const entries=[];
 report.dependencies.forEach(([a,n,p,,line,m,t,w],i)=>{
   if(!id||a===id)entries.push({i,a,n,p,w,m,t,line,s:full([a,catalog[a][0],n,p,line,powerModes[m],powerTargets[t],w].join(' ')),f:[m,t]});
 });
 list('powers/'+id,entries,[[powerModes,'Все связи'],[powerTargets,'Все источники и органы']],'Акт, слова из текста или номер статьи',
   e=>row('power/'+e.i,place(e.n,e.p),e.w,catalog[e.a][0]+' · строка '+e.line,powerModes[e.m]),
   '<h2>От чего зависит применение нормы?</h2><p>'+(id?esc(catalog[id][0])+' · '+back('powers','Все акты'):'В 299 актах найдены 22 621 связь в 9 771 статье. В списке видны начало ссылки и тип источника. Конкретный адрес, действующую редакцию и применимость нужно подтвердить отдельно.')+'</p><p><a href="#teachers">Зачем нужны два органа для утверждения правил оплаты педагогов ↗</a></p>');
}
function powerDetail(arg){
 if(!/^\d+$/.test(arg)||!report.dependencies[arg])return powerList();
 const [a,n,p,k,line,m,t,w,mod,offset,start,end]=report.dependencies[arg];
 const siblings=[];
 report.dependencies.forEach(([aa,nn,,kk,l,,,phrase],i)=>{if(aa===a&&nn===n&&kk===k&&l===line&&i!==Number(arg))siblings.push('<a href="#power/'+i+'">'+esc(phrase)+'</a>')});
 const labels={outside:'Ситуация вне области действия.',checkScope:'Уточните, распространяется ли норма на ситуацию.',checkTarget:'Установите точный источник или орган.',checkSource:'Нужно проверить редакцию акта или компетенцию органа.',needEvidence:'Не хватает сведений о выполнении условия.',unmet:'Это условие не выполнено.',supported:'Это условие подтверждено. Остальные условия проверяются отдельно.'};
 panel.innerHTML=back('powers/'+a,'Все связи акта')+' · <a href="#atlas/'+a+'">Покрытие</a><h2>'+esc(catalog[a][0])+'</h2><p>'+place(n,p)+' · '+esc(powerModes[m])+' · '+esc(powerTargets[t])+'</p><h3>«'+esc(w)+'…»</h3><p>'+external(archive+report.depPaths[a]+'#L'+line,'Полный текст · строка '+line)+' · '+actURL(a)+'</p><small>KzLaw.Powers.'+mod+'.entries['+offset+'] · символы ['+start+', '+end+') в разобранной строке</small>'+
 (siblings.length?'<p>В той же строке · '+siblings.join(' · ')+'</p>':'')+
 (a==='Z1900000293'&&line==='179'?'<p><a href="#teachers">Объединить два условия и открыть пример ↗</a></p>':'')+
 '<h3>Проверить одну связь</h3><p>Укажите факты для этой ситуации. Отсутствие сведений не считается нарушением.</p><div class="powerTest">'+
 ['Применима ли норма?','Точный адрес или орган установлен?','Есть нужная редакция или полномочие?','Есть подтверждение для условия «'+powerModes[m]+'»?'].map((v,i)=>powerSelect('evidence'+i,v,answerText)).join('')+'</div><output class="powerResult"></output>';
 const update=()=>{$('.powerResult').textContent=labels[report.powerCases.ask[[m,...[0,1,2,3].map(i=>$('#evidence'+i).value)].join(',')]]};
 panel.querySelectorAll('.powerTest select').forEach(s=>s.onchange=update);update();
}
function teacherDemo(){
 const r=report.powerCases;
 const teachers=report.dependencies.map((e,i)=>[e,i]).filter(([e])=>e[0]==='Z1900000293'&&e[4]==='179');
 const roles={secondary:'Среднее образование',additional:'Дополнительное образование детей',technical:'Техническое и профессиональное',specialized:'Специализированная организация',preschool:'Дошкольное образование',youthSports:'Детский и юношеский спорт',boardingEducator:'Воспитатель интерната',specialEducator:'Воспитатель специальной организации'};
 panel.innerHTML=back('powers','Ссылки и полномочия')+'<h2>Как рассчитать оплату замещения педагога?</h2><p>Для государственной организации. '+external(urls('Z1900000293'),'Статья 8 закона о статусе педагога')+' задаёт нагрузку, '+external(urls('V2000020622'),'приказ № 191, пункты 9, 13 и 35')+' описывает расчёт.</p>'+
 '<h3>Кто участвует в принятии правил?</h3><p>'+teachers.map(([e,i])=>'<a href="#power/'+i+'">'+esc(e[7])+'</a>').join(' · ')+'</p><div class="powerTest">'+powerSelect('education','Орган образования утвердил правила?',answerText)+powerSelect('labour','Орган по труду согласовал их?',answerText)+'</div><output id="both" class="powerResult"></output><p>Это проверка введённых фактов. Архив не доказывает прохождение всех процедур.</p>'+
 '<h3>Временное замещение по основному месту работы</h3><div class="powerTest">'+powerSelect('duration','Продолжительность подряд',{short:'До двух месяцев включительно',long:'Свыше двух месяцев',missing:'Не установлена'})+'</div><output id="method" class="powerResult"></output>'+
 '<h3>Пример месячного расчёта</h3><p>Отдельный пример при ставке 240 000 ₸ и фактической нагрузке 18 часов в неделю, если все условия соответствующего пункта соблюдены. Без иных начислений, удержаний и округления.</p><div class="powerTest">'+powerSelect('rolePicker','Категория по статье 8',roles)+'</div><output id="rate" class="powerResult"></output><p>Для пункта 13 выбрана обычная учительская должность вне исключений. Пункт 35 касается педагогов дополнительного образования детей с установленной нормативной нагрузкой. Отдельные строки с одинаковым числом часов могут подчиняться разным правилам.</p><small>KzLaw.Teachers · данные из таблиц Lean</small>';
 const update=()=>{
   $('#both').textContent={yes:'Оба условия подтверждены.',no:'Хотя бы одно условие не выполнено.',missing:'Для вывода о двух условиях данных недостаточно.'}[r.teachers[$('#education').value+','+$('#labour').value]];
   $('#method').textContent={short:'Почасовая оплата. Зарплату по норме с учётом квалификации делят на среднемесячное число рабочих часов по замещаемой должности и умножают на фактически отработанные учебные часы. Если в каникулы занятий нет, за этот период начисления нет.',long:'Пересчёт с первого дня замещения за всю фактическую нагрузку по пункту 13. Нужны данные за весь период.',missing:'Уточните, превышены ли два месяца подряд. Граница не заменяется 60 днями.'}[$('#duration').value];
   const [hours,pay]=r.role[$('#rolePicker').value];
   $('#rate').textContent='Норма в неделю — '+hours+' ч. '+(pay==='-'?'Для этой категории в примере нет формулы.':'240 000 × 18 / '+hours+' = '+format(+pay)+' ₸');
 };
 panel.querySelectorAll('select').forEach(s=>s.onchange=update);update();
}
const paperNames={ru:'Казахстанская правда',kk:'Егемен Қазақстан',bank:'Электронный банк'};
const publicationDate=s=>s?s.split('-').reverse().join('.'):'Нет однозначной даты';
const pubDifference=p=>new Set(p.slice(11,14).filter(Boolean)).size>1;
function publicationList(){
 const groups=new Map();
 for(const r of report.printConflicts){
   const id=[r.outlet,r.issue,r.serial].join('/');
   if(!groups.has(id))groups.set(id,[]);
   groups.get(id).push(r);
 }
 const table=Array.from(groups.values()).sort((a,b)=>Number(b[0].serial==='28460')-Number(a[0].serial==='28460')).map(g=>{
   const r=g[0];
   return '<details '+(r.serial==='28460'?'open':'')+'><summary>'+esc(paperNames[r.outlet])+' № '+esc(r.issue)+' ('+esc(r.serial)+') · разброс в днях — '+r.spread+'</summary>'+
    g.map(x=>'<p><b>'+publicationDate(x.day)+'</b> · <a href="#imprint/'+x.act+'">'+x.act+' · '+esc(srcLabel(x.act))+'</a> · '+external(urls(x.act)+'/info','Карточка')+'</p>').join('')+'</details>';
 }).join('');
 const filters={different:'Газеты расходятся',before:'Раньше даты акта',conflict:'Выпуск с разными датами',change:'Расчёт меняется',shift:'Доступен расчёт',equal:'Даты газет совпали',partial:'Нет пары дат',absent:'Нет строки о публикации'};
 const involved=new Set(report.printConflicts.map(r=>r.act));
 const items=report.publication.map(p=>{
   const [id,,h,r,k,b,state,before]=p;
   const f=[state];if(before)f.unshift('before');if(involved.has(id))f.push('conflict');
   if(p.slice(11).some(Boolean))f.push('shift');if(pubDifference(p))f.push('change');
   return {id,h,r,k,b,s:full([id,srcLabel(id),h,r,k,b,...[h,r,k,b].map(publicationDate)].join(' ')),f:[f]};
 }).sort((a,b)=>Number(!!b.f[0].includes('before'))-Number(!!a.f[0].includes('before')));
 const stats=report.publicationStats;
 list('publications',items,[[filters,'Все карточки']],'Номер акта, название или дата',e=>row('imprint/'+e.id,e.id,srcLabel(e.id),
   'Газеты · '+publicationDate(e.r)+' / '+publicationDate(e.k),filters[e.f[0][0]],['different','before'].includes(e.f[0][0])),
   '<h2>Один выпуск газеты, две даты</h2><p>В карточке закона № 257 для «Егемен Қазақстан» № 237 (28460) указано 3 декабря 2014 года. Для № 259 стоит 25 ноября, за три дня до даты самого закона. Между записями восемь дней. Чтобы установить дату выхода, нужен экземпляр газеты.</p>'+
   '<div class="issueGrid">'+table+'</div><p>Совпадение проверяется по изданию, номеру выпуска и сквозному номеру. В восьми таких группах даты расходятся. Это повод проверить реквизиты.</p>'+
   '<h3>Все '+format(stats.sources)+' карточек второго архива</h3><p>У '+format(stats.states.equal)+' актов обе газеты датированы одним днём, у '+stats.states.different+' даты различаются. В '+stats.before+' карточках хотя бы одна дата раньше даты акта. Группы пересекаются.</p><p>В '+stats.shifts+' случаях можно проверить условный срок. Для '+stats.change+' из них результат зависит от того, какую публикацию принять за отправную точку. Электронная и газетная даты сами по себе не устанавливают первую официальную публикацию.</p>');
}
function imprintDetail(id){
 const p=report.publication.find(x=>x[0]===id);
 if(!p)return publicationList();
 const [,line,h,,,,,before,kind,qual,shift]=p;
 const file=report.sources[id][3],same=report.printConflicts.filter(x=>x.act===id);
 const boxes=Object.entries(paperNames).map(([key,label],i)=>{
   const d=p[i+3],start=p[11+i];
   return '<div><small>'+label+'</small><b>'+publicationDate(d)+'</b>'+
     (before.split(',').includes(key)?'<strong class="bad">Раньше даты акта. Из расчёта исключено.</strong>':start?'<small>Если считать от этой даты</small><b>'+publicationDate(start)+'</b>':'')+'</div>';
 }).join('');
 panel.innerHTML=back('publications','Все карточки')+'<h2>'+esc(srcLabel(id))+'</h2><p>'+id+' · дата акта по заголовку — '+publicationDate(h)+'</p>'+
  '<div class="paperDates">'+boxes+'</div>'+
  (id==='Z2500000152'?'<p>В архиве стоит «110.01.2025». День 110 отклонён, автоматической замены нет.</p>':'')+
  (same.length?'<p>'+same.map(r=>'№ '+r.issue+' ('+r.serial+') · разница в днях между записями — '+r.spread).join('<br>')+'</p>':'')+
  (shift!==''?'<p>Общее правило из другого архива · '+(kind==='publication'?'со дня публикации':'после '+(+shift-1)+' полных календарных дней, сдвиг на '+shift+' дн.')+'. '+(qual==='1'?'Есть специальные оговорки. ':'')+(pubDifference(p)?'Выбор даты меняет результат.':'')+'</p>':'<p>Для такого основания условный срок в этом разделе не рассчитывается.</p>')+
  '<p>Расчёт условный. Нужно сверить редакцию и исключения, установить первую официальную публикацию. Проверка одновременности по статье 37 закона 2016 года здесь автоматически не применяется.</p>'+
  '<p>'+external(urls(id)+'/info','Реквизиты в Әділет')+' · '+external(lexURL(file)+(line==='0'?'':'#L'+line),'Запись в архиве')+' · <a href="#source/'+id+'">Источники</a>'+(catalog[id]?' · <a href="#act/'+id+'">Карточка акта</a>':'')+'</p><small>KzLaw.Publication · '+(same.some(r=>r.serial==='28460')?'issue237 · ':'')+'CheckPublication</small>';
}
window.addEventListener('hashchange',render);render();
