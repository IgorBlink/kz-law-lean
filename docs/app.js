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
const tabs={refs:['Ссылки',hits.length],tax:['Ставки НК',334],links:['Связи',edges.length],lab:['Трудовой кодекс',questions.length],acts:['Каталог',S.catalog],ops:['Фрагменты',phrases.length],method:['Методика','']};
const panel=$('#panel');
function list(key,entries,filters,placeholder,draw,blurb=''){
  const st=remember[key]??={text:'',page:0,filters:[]};
  panel.innerHTML=blurb+'<div class="bar"><input id="query" type="search" placeholder="'+esc(placeholder)+'" aria-label="Поиск">'+filters.map(([f,label])=>'<select aria-label="'+esc(label)+'">'+opts(f,label)+'</select>').join('')+'</div><div class="count" aria-live="polite"></div><div id="items"></div><div class="pages"><button id="prev">← Назад</button><small></small><button id="next">Дальше →</button></div>';
  const search=$('#query'),sels=[...panel.querySelectorAll('select')];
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
    data=entries.filter(e=>st.filters.every((v,i)=>!v||e.f[i]===v)&&tokens.every(t=>e.s.includes(t)));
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
 if(!data.length){panel.innerHTML=intro+(state==='catalogue'?'<p>'+(verb?'Формула в начале документа — «'+esc(verb)+'».':'Вводная формула не распознана.')+'</p>':'')+'<p>Отдельные статьи этого документа не включены в основную модель.</p>';return}
 const c=direct[id]||{},incoming=edges.filter(e=>e[4]===id).length,outgoing=edges.filter(e=>e[0]===id).length;
 intro+='<p>Нумерованные позиции · частичная модель '+format(c['manual-partial']||0)+' · только фраза '+format(c.fragment||0)+' · повтор номера '+format(c['ambiguous-path']||0)+' · без модели '+format(c.unmodelled||0)+' · исключено '+format(c.excluded||0)+'</p>';
 if(incoming+outgoing)intro+='<p><a href="#links/'+id+'">Ссылки между актами · входят '+incoming+' · выходят '+outgoing+' ↗</a></p>';
 list(id,data,[[{'1':'В структуре','0':'Исключённые'},'Все статусы']],'Номер или заголовок статьи',e=>'<div class="row"><code>'+place(e.n,'')+'</code><div>'+esc(e.t||'Без заголовка')+'</div><span>'+(e.f[0]==='1'?e.count+' пунктов и подпунктов':'Исключена')+'</span></div>',intro)
}
// Executable illustration of KzLaw.Tables. Use integer arithmetic throughout.
// The client is tested against Lean examples; it is not a proof checker.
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
function render(){
 const [key,arg]=location.hash.slice(1).split('/'),mode=key||'refs';
 const active=({ref:'refs',q:'lab',act:'acts'})[mode]||mode;
 $('#nav').innerHTML=Object.entries(tabs).map(([k,[t,n]])=>'<a '+(active===k?'aria-current="page"':'')+' href="#'+k+'">'+t+' <small>'+(n?format(n):'')+'</small></a>').join('');
 if(mode==='refs') list(mode,refs,[[kinds,'Все виды'],[{yes:'Оба текста совпали',no:'Остальные случаи'},'Любая сверка']],'Поиск по закону, статье, цитате',({h})=>row('ref/'+h.index,h.index,h.citing_title,'Ст. '+h.citing_article+' → '+(h.cited_act===h.citing_act?'':h.cited_title+' · ')+'ст. '+h.cited_article+(h.cited_unit?' / '+h.cited_unit:'')+(matched(h)?' · Два совпадения':''),kinds[h.verdict],true));
 else if(mode==='ref'&&hits.find(h=>h.index===arg))reference(hits.find(h=>h.index===arg));
 else if(mode==='lab') list(mode,lab,[[status,'Любой результат'],[{many:'Два и более',one:'Одно правило'},'Число правил']],'Тема, номер статьи или правило',({q})=>row('q/'+q.id,'ТК',q.about,'Ст. '+[...new Set(q.provs.map(r=>r[0]))].join(', ')+' · Правил '+q.provs.length,status[q.status],rank(q)<2),'<p>Выберите вопрос, чтобы изменить условия и увидеть применимые правила. Статус относится к вопросу в целом.</p>');
 else if(mode==='q'&&questions.some(q=>q.id===arg))question(questions.find(q=>q.id===arg));
 else if(mode==='acts') list(mode,reg.map(([id,[t,state,date,kk]])=>({id,t,date,kk,s:full(id+' '+t),f:[state,kk?'kk':'ru']})),[[scope,'Весь каталог'],[{kk:'Есть снимок KK',ru:'Только RU'},'Любой язык']],'Название или идентификатор акта',e=>row('act/'+e.id,'§',e.t,e.id+' · RU '+e.date+(e.kk?' · KK '+e.kk:''),scope[e.f[0]]));
 else if(mode==='act'&&Object.hasOwn(catalog,arg))browse(arg);
 else if(mode==='ops') list(mode,phrases.map(r=>({r,s:full(r.join(' ')+' '+catalog[r[0]][0]),f:[r[4]]})),[[names,'Любой оператор']],'Закон, номер статьи или фрагмент',({r})=>'<div class="row"><div><b>'+esc(r[3])+' · '+names[r[4]]+'</b>'+esc(catalog[r[0]][0])+' · '+place(r[1],r[2])+'<small>'+esc(r[8])+'['+esc(r[9])+'] · '+esc(r[0])+'</small></div>'+actURL(r[0])+'</div>','<p>Автоматическая разметка выражений. Субъект, действие, условия и исключения остаются открытыми. Каждый фрагмент требует чтения статьи целиком.</p>');
 else if(mode==='tax')taxDemo();
 else if(mode==='links')connections(arg);
 else if(mode==='method')panel.innerHTML='<div class="detail"><h2>Что проверено</h2><p>В структуре '+format(S.articles)+' статей, '+S.appendices+' приложения и '+S.bodies+' текста без нумерованных статей. Отдельно отмечены '+S.verdicts['ambiguous-target']+' ссылок с неоднозначной целью. Они не включены в число доказанных.</p><p>Для '+format(S.coverage['manual-partial'])+' нумерованных позиций смоделирована хотя бы часть правила. В '+format(S.coverage.fragment)+' отмечены только фразы. У '+format(S.coverage['ambiguous-path'])+' повторяется номер. У '+format(S.coverage.unmodelled)+' нет прямой модели.</p><p>Отдельная сверка нашла '+format(S.bilingual.match)+' строк таблиц с совпадающими числовыми записями внутри соответствующих ячеек двух языков. Проверка ограничена распознанными строками с номером в первой колонке.</p><h3>1. Источник</h3><p>В каталоге '+format(S.catalog)+' русских документов и '+format(S.kk)+' казахских копий из '+external('https://github.com/LawCodex/kz/tree/9f09e0847651bbee25e5ffb88db2cc112ab3c5d4','LawCodex')+'. Структура построена для '+S.acts_in_force+' актов, отобранных по заголовкам и статусу. Снимки разных дат. Здесь нет полной базы подзаконных актов или проверки эквивалентности языков.</p><h3>2. Ссылки</h3><p>В Lean проверены '+format(S.references_proved_exact)+' точных ссылок и ещё '+S.references_proved_at_article+' до уровня статьи. У '+hits.length+' других ссылок есть структурные расхождения. В '+S.both+' случаях цитата и целевой текст после удаления пунктуации, пробелов и различий регистра встречаются во втором архиве Lexifina. Оба архива опираются на «Әділет».</p><h3>3. Логика</h3><p>В ТК есть '+T.questions+' вопросов и '+T.rules+' правил и фактов. У '+T.single_rule_questions+' вопросов только одно правило. Представлены все '+T.articles_cited+' статьи снимка, напрямую указаны '+T.directly_cited_units+' из '+format(T.units)+' действующих пунктов и подпунктов. Покрытие статьи одной ссылкой не означает перевода всех её условий.</p><p>Lean проверяет совместимость сочетаний записанных условий для одного вопроса. Разметка текста, правовая иерархия и допустимость реальных обстоятельств требуют отдельной проверки. Если поменять смысл «до», вывод о пробеле на границе тоже может поменяться.</p><h3>4. Частичные правила</h3><p>Найдены '+format(S.modal)+' модальных выражений и '+format(S.bounds)+' числовых границ. Для них проверена привязка к структурным единицам. Определение роли и области действия по словам остаётся гипотезой.</p><h3>5. Что ещё не разобрано</h3><p>Из '+format(S.units-S.units_excluded)+' действующих в снимках пунктов и подпунктов у '+format(S.coverage["manual-partial"])+' есть ручное правило или проверка, у '+format(S.coverage.fragment)+' только автоматически размеченные фрагменты. Для '+format(S.coverage["ambiguous-path"])+' путь неоднозначен. У '+format(S.coverage.unmodelled)+' нет прямой формализации. В эти числа не включены ненумерованные абзацы.</p></div>';
 else panel.innerHTML=back('refs','Вернуться к отчёту');
 if(key)scrollPanel();
}
window.addEventListener('hashchange',render);render();
