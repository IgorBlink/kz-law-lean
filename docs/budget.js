'use strict';
const B=window.budgets, $=s=>document.querySelector(s);
const esc=x=>String(x).replace(/[&<>"']/g,c=>'&#'+c.charCodeAt(0)+';');
const fmt=n=>String(n).replace('-','−').replace(/\B(?=(\d{3})+(?!\d))/g,'\u202f');
const signed=n=>(n>0?'+':'')+fmt(n);
const money=n=>fmt(n)+' ₸';
const dense=n=>n%1000000000===0?fmt(n/1000000000)+' млрд ₸':n%1000000===0?fmt(n/1000000)+' млн ₸':money(n);
const names={income:'Доходы',costs:'Затраты',net:'Чистое бюджетное кредитование',balance:'Дефицит',nonOil:'Ненефтяной дефицит',assets:'Сальдо по финансовым активам',funding:'Финансирование дефицита',bank:'Кредиты Нацбанка',debt:'Займы с учётом погашения',tax:'Налоговые поступления',nonTax:'Неналоговые поступления',capitalSale:'Продажа основного капитала',special:'Специальные поступления',transfers:'Трансферты',operating:'Операционное сальдо',loans:'Кредиты',recovery:'Погашение',purchase:'Приобретение активов',sale:'Продажа активов',receipts:'Поступления',outlays:'Расходы'};
function external(url,title){return '<a target="_blank" rel="noreferrer" href="'+esc(url)+'">'+esc(title)+' ↗</a>'}
const base='https://github.com/LawCodex/kz/blob/'+B.rev+'/';
const source=(y,l,i,label,end=i)=>external(base+B.meta[y][l+'File']+'#L'+i+(end!==i?'-L'+end:''),label);
const official=(id,l,label)=>external('https://adilet.zan.kz/'+(l==='ru'?'rus':'kaz')+'/docs/'+id,label);
const lab=l=>l==='ru'?'RU':'ҚАЗ';
const shortYear=r=>r.year+Math.max(0,r.part-1);
const part=r=>r.part?'приложение '+r.part:'статья 1';
const where=r=>shortYear(r)+' · '+part(r)+' · '+(r.year>=2009?'закон на '+r.year+'–'+(r.year+2)+' годы':'закон на '+r.year+' год');
function linkGroup(r){return '<div class="links">'+['ru','kk'].map(l=>official(B.meta[r.year].act,l,'Әділет · '+lab(l))).join('')+'<a href="#year/'+r.year+'/'+r.part+'">Сводные суммы за '+shortYear(r)+' →</a></div>'}
function table(cols,body,nums=[]){return '<div class="table"><table><thead><tr>'+cols.map((s,i)=>'<th'+(nums.includes(i)?' class="num"':'')+'>'+s+'</th>').join('')+'</tr></thead><tbody>'+body+'</tbody></table></div>'}
const cell=(n,highlight=false)=>'<td class="num'+(highlight?' neg':'')+'">'+n+'</td>';
const totals=(y,p)=>B.top.find(r=>r.year===y&&r.part===p);
const named={
  7578:['МЧС · 2012','Два способа проверить сумму для МЧС. Из итога группы вычитаем два других ведомства. Затем отдельно складываем девять программ министерства.'],
  2359:['Спортобъекты · 2009','В обоих текстах у ведомства 44 119 734 тыс. тенге на 11 программ. Только одна строка различается. Проверим её по остальным десяти.'],
  1999:['Доходы · 1999','В статье 1 указаны разные доходы. Какое значение даёт указанный предельный дефицит при тех же трансфертах, погашениях, расходах и кредитовании?'],
  2006:['Единицы · 2006','В обоих текстах одни цифры. Первая статья по-русски указывает тысячи тенге, по-казахски — тенге. Для сравнения все суммы ниже приведены к одной единице.']
};
const front=[{id:1999,year:1999,field:'income',part:0,label:'Доходы республиканского бюджета',other:'Республикалық бюджеттің кірістері'},
             {id:2006,year:2006,field:'operating',part:0,label:'Операционное сальдо · тысяч тенге',other:'Операциялық сальдо · теңге'}];
for(const r of front){
 const x=totals(r.year,0).rows[r.field];r.a=x.ru[0];r.b=x.kk[0];r.ru={line:x.ru[1]};r.kk={line:x.kk[1]};r.fit='ru';
}
const cases=[B.flags[0],B.flags[1],...front,...B.flags.slice(2)];
function figure(r,l){return (l==='ru'?r.a:r.b)*(r.part?1000:1)}
const caption=r=>r.part&&r.path?' · код '+r.path:'';
function side(r,l){
 const meta=B.meta[r.year],val=figure(r,l),other=figure(r,l==='ru'?'kk':'ru');
 const w=Math.max(0.05,100*Math.abs(val)/Math.max(Math.abs(val),Math.abs(other)));
 const h=r[l],ok=r.fit===l;
 return '<div class="side'+(r.fit&&!ok?' bad':'')+'"><div class="row"><strong>'+(l==='ru'?'Русский текст':'Қазақша')+'</strong><span>Снимок '+meta[l].split('-').reverse().join('.')+'</span></div>'+
  '<div class="val">'+fmt(val)+' <small>₸</small></div><svg aria-hidden="true" viewBox="0 0 1000 10" preserveAspectRatio="none"><rect class="track" width="1000" height="10" rx="4"/><rect class="value" width="'+(w*10)+'" height="10" rx="4"/></svg>'+
  '<p lang="'+l+'">'+esc(l==='ru'?r.label:r.other)+'</p><div class="row"><span class="tag">'+(r.fit?(ok?'Сходится':'Не сходится'):'Требует сверки')+'</span>'+source(r.year,l,h.line,'Строка '+fmt(h.line))+'</div></div>';
}
function equations(r,l){
 const v=figure(r,l);
 if(r.id===1999){
   const x=v+39651699000+2033332000-325687514000-28335763000;
   return [x+67048821000,'Расчётный дефицит составляет '+money(Math.abs(x))+'. В законе указано '+money(67048821000)+'.'];
 }
 if(r.id===2006){
   const x=1510292399000-1518760614000;
   return [v-x,'Доходы минус затраты дают '+money(x)+'. Проверяем разницу с напечатанным сальдо.'];
 }
 const h=r.ru,p=h.parent,o=h.own;
 const known=p.terms.reduce((s,[id,c,v])=>id===h.line?s:s+v,0);
 const implied=p.total-known;
 const line='Из общего итога остаётся '+money(implied*1000)+'.'+(o?(r.id===7578?' Итог девяти программ — ':' Сумма по детализации — ')+money((o.total-o.delta)*1000)+'.':'');
 return [v-implied*1000,line];
}
function experiment(r){
 if(!r.fit)return '<p class="note">Нет однозначного выбора. Возможны отличия кодов, состава подразделов или нескольких сумм. Проверьте обе исходные таблицы.</p>';
 return '<div class="test"><div><div class="cap">Проверка по соседним строкам</div><h2>Какую сумму подставить?</h2><div class="chips"><button data-lang="ru">Русскую</button><button data-lang="kk">Казахскую</button></div></div><div class="result" aria-live="polite"></div></div>';
}
function change(r,l){
 if(!r.fit)return;
 const [d,text]=equations(r,l);
 for(const btn of document.querySelectorAll('[data-lang]'))btn.setAttribute('aria-pressed',btn.dataset.lang===l);
 $('.result').innerHTML='<strong class="'+(d?'diff':'')+'">'+(d?'Отклонение '+signed(d)+' ₸':'Сумма сходится')+'</strong><p>'+text+'</p>';
}
function termTable(y,l,e,focus){
 if(!e)return '';
 return table(['Код','Тысяч ₸','Строка'], e.terms.map(([i,c,v])=>'<tr class="'+(i===focus?'focus':'')+'"><td>'+esc(c)+'</td>'+cell(fmt(v))+'<td>'+source(y,l,i,i)+'</td></tr>').join('')+
 '<tr><td>Сумма строк</td>'+cell(fmt(e.total-e.delta))+'<td></td></tr><tr><td>Итог в тексте</td>'+cell(fmt(e.total))+'<td>'+source(y,l,e.line,e.line)+'</td></tr>',[1]);
}
function trace(r){
 let s='';
 if(r.id===1999)s='<p>Закон № 359 заменил исходную цифру на 247 548 663 тыс. тенге. В поправке № 406 она заменена на 245 289 425 тыс. тенге на обоих языках. В обоих приложениях также указано 245 289 425. В казахском основном тексте стоит третье число — 247 289 425.</p><div class="links">'+external(base+'kk/zandar/1999/Z990000359_.md#L36','№ 359 · ҚАЗ')+external(base+'kk/zandar/1999/Z990000406_.md#L48','№ 406 · ҚАЗ')+source(1999,'kk',510,'Приложение · ҚАЗ')+'</div>';
 if(r.id===2006)s='<p>Поправка № 159 меняет цифры в подпункте 3. Вопрос о единице решается отдельно. В обеих таблицах приложений указаны тысячи тенге. Если дописать «мың» мысленно, оба расчёта дают одинаковое сальдо.</p><div class="links">'+external(base+'kk/zandar/2006/Z060000159_.md#L44','№ 159 · ҚАЗ')+source(2006,'kk',496,'Заголовок таблицы')+source(2006,'kk',3026,'Операционное сальдо')+'</div>';
 if(r.id===2359)s='<p>Два разных числа есть и в законе о поправках № 198. Повторение в сводном тексте и поправке нельзя считать двумя независимыми подтверждениями.</p><div class="links">'+external(base+'ru/zakony/2009/Z090000198_.md#L610-L623','№ 198 · RU')+external(base+'kk/zandar/2009/Z090000198_.md#L613-L626','№ 198 · ҚАЗ')+'</div>';
 if(r.id===7578)s='<p>Приложение 2 к закону на 2011–2013 годы закрепляло план на 2012 год. Сумма в казахской строке даже больше итога всей группы на 187 476 629 000 ₸. Это сравнение двух записей плана. О фактических расходах оно ничего не говорит.</p>';
 if(r.part){
  s+='<div class="two">'+['ru','kk'].map(l=>'<article><h3>'+lab(l)+' · общий итог</h3>'+termTable(r.year,l,r[l].parent,r[l].line)+
     (r[l].own?'<h3>Из чего складывается строка</h3>'+termTable(r.year,l,r[l].own,0):'')+'</article>').join('')+'</div>';
 }
 const proof=r.part?'KzLaw.Fiscal.fit'+r.id+' · '+r.proof:'KzLaw.Budget.audit'+r.year;
 return '<details id="calc"><summary>Показать расчёт и источники</summary>'+s+linkGroup(r)+'<code>'+esc(proof)+'</code></details>';
}
function comparisons(id){
 const r=cases.find(t=>t.id===+id)||cases[0],pos=cases.indexOf(r);
 const options=cases.map((v,i)=>'<option value="'+v.id+'" '+(r===v?'selected':'')+'>'+(i+1)+' / '+cases.length+' · '+esc(named[v.id]?.[0]||shortYear(v)+' · '+v.label)+'</option>').join('');
 const title=dense(Math.abs(figure(r,'ru')-figure(r,'kk')));
 const explanation=named[r.id]?.[1]||'Сопоставлены строки одного приложения по положению в таблице и кодам. Суммы в приложении указаны в тысячах тенге.';
 $('#panel').innerHTML='<div class="head"><div><div class="cap">'+where(r)+caption(r)+'</div><h1>Разница в '+title+'</h1></div><div class="controls"><button id="prev" aria-label="Предыдущая пара">←</button><select id="match" aria-label="Выбрать расхождение">'+options+'</select><button id="next" aria-label="Следующая пара">→</button></div></div>'+
  '<p class="lead">'+explanation+'</p><div class="compare">'+side(r,'ru')+side(r,'kk')+'</div>'+experiment(r)+
  '<p class="small">Сравниваются суммы в опубликованных текстах. Арифметика не определяет юридическую силу редакции и не показывает, сколько потратили.</p>'+trace(r)+
  '<section class="scroller"><div class="row"><h2>Все 44 расхождения</h2><select id="filter" aria-label="Фильтр по результату"><option value="all">Все результаты</option><option value="ru">Сходится RU</option><option value="kk">Сходится ҚАЗ</option><option value="open">Требуют сверки</option></select></div><div id="grid"></div></section>';
 $('#match').onchange=e=>location.hash='pair/'+e.target.value;
 $('#prev').onclick=()=>location.hash='pair/'+cases[(pos+cases.length-1)%cases.length].id;
 $('#next').onclick=()=>location.hash='pair/'+cases[(pos+1)%cases.length].id;
 const fill=()=>{
  const f=$('#filter').value;
  $('#grid').innerHTML=table(['Год','Строка','Разница, ₸','Сходится'],cases.filter(v=>f==='all'||f===(v.fit||'open')).map(v=>
  '<tr class="'+(v===r?'focus':'')+'"><td>'+shortYear(v)+'</td><td class="wide"><a href="#pair/'+v.id+'">'+esc(v.label)+'</a><br><small>'+part(v)+caption(v)+'</small></td>'+
  cell(fmt(Math.abs(figure(v,'ru')-figure(v,'kk'))))+'<td>'+(v.fit?lab(v.fit):'Открыто')+'</td></tr>').join(''),[2]);
 };
 $('#filter').onchange=fill;fill();
 if(r.fit){change(r,r.fit);for(const btn of document.querySelectorAll('[data-lang]'))btn.onclick=()=>change(r,btn.dataset.lang)}
}

function years(year,partNo){
 const r=totals(+year,+partNo)||totals(2026,0);
 const y=r.year,meta=B.meta[y],leaves=B.top.filter(t=>t.year===y);
 const text=Object.keys(B.meta).reverse().map(t=>'<option value="'+t+'" '+(+t===y?'selected':'')+'>'+t+'</option>').join('');
 const nav=leaves.map(t=>'<option value="'+t.part+'" '+(t===r?'selected':'')+'>'+part(t)+' · '+shortYear(t)+'</option>').join('');
 let s='<div class="row"><div class="cap">Принятые законы и планы · 30 актов</div><div class="controls"><select aria-label="Первый год закона" id="yr">'+text+'</select><select aria-label="Часть закона" id="pt">'+nav+'</select></div></div>'+
 '<h1>Бюджет на '+shortYear(r)+' год</h1><p class="lead">'+where(r)+'. Суммы в тенге. Дефицит показан со знаком минус. Выберите сумму, чтобы увидеть её в источнике.</p>';
 s+=table(['Показатель','Русский текст, ₸','Қазақша, ₸','RU минус ҚАЗ, ₸'],Object.entries(r.rows).map(([k,x])=>{
  const diff=x.ru[0]-x.kk[0];
  return '<tr class="'+(diff?'focus':'')+'"><td>'+names[k]+'</td>'+['ru','kk'].map(l=>cell(source(y,l,x[l][1],fmt(x[l][0]),x[l][2]))).join('')+cell(diff?'<a href="#pair/'+y+'">'+signed(diff)+'</a>':'0')+'</tr>';
 }).join(''),[1,2,3]);
 s+='<div class="links">'+['ru','kk'].map(l=>official(meta.act,l,'Әділет · '+lab(l))).join('')+'</div>';
 if(Object.values(r.rows).some(x=>['ru','kk'].some(l=>x[l][4]==='inferred')))s+='<p class="note">Вблизи начала таблицы единица измерения не указана. Для сопоставления с первой статьёй приняты тысячи тенге.</p>';
 if(y>=2005)s+='<p class="note">Баланс равен доходам за вычетом затрат, чистого кредитования и сальдо финансовых активов. Если отдельной строки продажи активов в статье нет, в этом расчёте она принята равной нулю. Для ненефтяного дефицита сверено только напечатанное значение на двух языках.</p>';
 if(shortYear(r)===2026)s+='<div class="tally"><h3>Почему 2 трлн и 2,77 трлн не противоречат друг другу</h3><p>В '+external(base+'ru/zakony/2024/Z2400000140.md#L31','старом плане')+' на 2026 год закладывали 2 трлн ₸ гарантированного трансферта. В '+source(2026,'ru',77,'статье 6 нового бюджета')+' стоит 2,77 трлн ₸. Статьи '+source(2026,'ru',315,'34 и 35',317)+' с 1 января 2026 года отменяют закон об этом плане. Разница 770 млрд ₸ объясняется сменой закона.</p></div>';
 s+='<h2>Планы на один год в разных законах</h2><p class="hint">Показываем русские тексты приложений. Каждая строка ведёт к соответствующей таблице. Изменение планов между годами ожидаемо.</p>';
 const group=B.top.filter(t=>t.part&&shortYear(t)===shortYear(r));
 s+=table(['Начало периода','Доходы, ₸','Дефицит, ₸'],group.map(t=>'<tr><td><a href="#year/'+t.year+'/'+t.part+'">'+t.year+' · '+part(t)+'</a></td>'+cell(fmt(t.rows.income.ru[0]))+cell(fmt(t.rows.balance.ru[0]))+'</tr>').join(''),[1,2]);
 $('#panel').innerHTML=s;
 $('#yr').onchange=e=>location.hash='year/'+e.target.value+'/0';
 $('#pt').onchange=e=>location.hash='year/'+y+'/'+e.target.value;
}
function sums(id){
 const r=B.sums.find(x=>x.id===+id)||B.sums.find(x=>x.year===2009&&x.eq.line===789);
 const e=r.eq;
 $('#panel').innerHTML='<div class="cap">'+where(r)+' · '+lab(r.lang)+caption(r)+'</div><h1>Проверка итогов</h1><p class="lead">В 72 из 13 868 расчётов итог отличается от суммы строк. Здесь могут быть пропуски и ошибки восстановления структуры. Разница сама по себе ничего не говорит об исполнении бюджета.</p>'+
 '<h2>'+esc(names[r.label]||r.label)+'</h2><p class="hint">Напечатанный итог минус расчёт даёт '+signed(e.delta*1000)+' ₸. '+(r.path?'':'Сравнивается итог раздела. ')+'Если вычитается второе слагаемое, перед ним стоит минус.</p>'+
 termTable(r.year,r.lang,e,0)+'<p class="small mono">'+esc(r.proof)+'</p>'+linkGroup(r)+
 '<section class="scroller"><h2>Открыть другой расчёт</h2>'+table(['Год','Язык','Строка','Итог минус расчёт, ₸'],B.sums.map(t=>'<tr class="'+(r===t?'focus':'')+'"><td>'+shortYear(t)+'</td><td>'+lab(t.lang)+'</td><td class="wide"><a href="#sums/'+t.id+'">'+esc(names[t.label]||t.label)+'</a><br><small>'+part(t)+caption(t)+'</small></td>'+cell(signed(t.diff*1000))+'</tr>').join(''),[3])+'</section>';
}
function skips(){
 const why={columns:'Неясно, где проходят три столбца с кодами',bands:'Не найдены два отдельных блока для вычитания',merged:'Код отсутствует или в строке несколько кодов',duplicate:'Один адрес встречается несколько раз','skipped-level':'Нет промежуточного уровня',numeric:'В колонке суммы есть буквы',code:'В коде есть буквы'};
 $('#panel').innerHTML='<div class="cap">Границы проверки</div><h1>50 разделов отложены</h1><p class="lead">Распределение по программам проверялось с закона на 2008 год. Если таблицу нельзя однозначно разложить на три уровня, раздел пропускается целиком. Сводные суммы проверяются отдельно.</p>'+
 table(['Год','Язык','Раздел','Причина'],B.skipped.map(t=>'<tr><td>'+shortYear(t)+'</td><td>'+lab(t.lang)+'</td><td>'+source(t.year,t.lang,t.line,names[t.section])+'<br><small>'+part(t)+'</small></td><td>'+why[t.why]+'</td></tr>').join(''));
}
function render(){
 const [page,id,p]=location.hash.slice(1).split('/');
 const mode=['sums','skips','year'].includes(page)?page:'pair';
 for(const a of document.querySelectorAll('nav a'))if(a.hash.startsWith('#'+mode))a.setAttribute('aria-current','page');else a.removeAttribute('aria-current');
 if(mode==='sums')sums(id);else if(mode==='skips')skips();else if(mode==='year')years(id,p);else comparisons(id);
 window.scrollTo(0,0);
}
window.addEventListener('hashchange',render);render();
