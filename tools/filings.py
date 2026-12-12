"""Reconcile documentary lists with the edition and numbered positions.
A match supplies a test of the list only. Each item requires its own evidence
and applicability assessment. No conclusion about a right or official act."""
from collections import Counter,defaultdict
from pathlib import Path
import csv,json,re,sys
from rules import check_run,physical,POINT,digest
from catalog import write,verify,LAW

ONE=re.compile(r'\b(?:од(?:ин|ного|ному|ним)|люб(?:ой|ого|ому|ым)) из следующих документов$')
BLOCK=re.compile(r'\b(?:не|за исключением|кроме|может|могут|вправе|допускается|имеет право|по желанию|в частности|либо|или|например|в том числе|по выбору|порядок|в случаях|в зависимости|только|исключительно|следующей редакции|иные|другие)\b|[«»";:?!]')
DOC=re.compile(r'\b(?:документ|заявлени|ходатайств|заявк|жалоб|иск[уеа]?\b|возражени|протокол|постановлени|решени|определени|приговор|уведомлени|реестр|кадастр|регистр[аеу]?\b|декларац|описях|опись|справк|свидетельств|талон|лицензи|сертификат|отчет|обращени|разрешени|извещени|соглашени|договор|контракт|распоряжени|заключени|предписани|предложени|сообщени|представлени|акт[аеуы]?\b|запрос|удостоверени|письм|паспорт|объявлени|инструкци|расписк|план[аеыу]?\b|квитанци|сведени|информац|данны[ех]|список|перечень|требовани[еию]\b|требования кредиторов|для участия в конкурсе|для вступления|для регистрации|для получения|справочники|для государственной регистрации|к ходатайству|к уведомлению|журнал|обвинени|записк|резолютивн|мотивировочн|описательн|вводн|доказательств|устав|рекомендаци|обосновани|доверенност|предупреждени|повестк|предложени|проект|задани|программ|материал|бюллетен|рапорт|реквизит|показани|проспект|реклам|сообщени|отзыв)')
TAIL=r'(?: (?:следующ(?:ие|ую) )?(?:данные|сведения|информацию|информация|положения|условия|документы|материалы|реквизиты|сведения о|информацию о|информация о|копии|доказательства|пункты|сведения и документы))?'
END={
 'attach':r'(?:прилагаются|прилагается|прилагает|прилагают|должны быть приложены|должен приложить|обязан приложить)(?: документы, подтверждающие)?',
 'contents':r'(?:содержит|содержат|долж(?:ен|на|но|ны) содержать|должно содержаться|должны содержаться|содержатся|включает в себя|включают в себя)',
 'state':r'(?:указываются|указывается|указывает|указывают|должны быть указаны|должно быть указано|отражаются|приводятся|излагаются|вносятся|фиксируются)',
 'submit':r'(?:представляет|представляются|представляют|предоставляются|предоставляет|подает|подаются|направляет|направляются|обязан представить|должен представить)',
 'publish':r'(?:размещается|размещаются|размещает|публикуется|публикуются|раскрывает|раскрывается|сообщает|опубликовывает)'}
PRED=re.compile(r'\b(?:'+'|'.join('(?P<'+k+'>'+v+')' for k,v in END.items())+')'+TAIL+'$')
# Some inverted clauses list recipients, declarants or methods instead
# of fields. Their last verb alone cannot determine the operation.
INVERTED=re.compile(r'^(?:сведения об отце|заключения, указанные|сведения, (?:содержащие|составляющие)|декларацию о(?:б)? |обязательные сообщения публикуются)|как правило|по согласованию с министерством иностранных дел')
def classify(lead):
    if not lead.endswith(':'):return 'other'
    s=POINT.sub('',lead)[:-1].lower().replace('ё','е')
    if INVERTED.search(s):return 'role'
    m=ONE.search(s)
    if not m:m=PRED.search(s)
    if not m:
        if s.endswith('следующие документы') and re.search(r'\b(?:необходимы|предъявляются|представля(?:ет|ют|ются)|должны быть приложены|прилагаются)\b',s):
            if BLOCK.search(s) or len(s)>310:return 'scope'
            return dict(kind='submit',mode='all',cue=lead[-len('следующие документы:'):-1])
        return 'other'
    if not m.start() or len(s)>340 or BLOCK.search(s):return 'scope'
    if m.re==ONE:
        if not re.search(r'\b(?:на основании|представляет|представляется|представляются|представить|представлен|прилагается|прилагает|подает|подается|предоставляет|предъявляет|предоставить) $',s[:m.start()]):return 'basis'
        kind,mode='basis','any'
    else:
        if not DOC.search(s):return 'target'
        kind,mode=m.lastgroup,'all'
    return dict(kind=kind,mode=mode,cue=lead[-1-len(m[0]):-1])

def collect(root):
    verify(root,LAW)
    paths={p.stem:p for p in (root/'ru').rglob('*.md')}
    ix=json.loads(Path('build/indices.json').read_text())
    by=defaultdict(list)
    for pos,v in enumerate(open('build/lines.jsonl'),1):
        a,n,p,t=json.loads(v)
        by[a,n].append((p,ix[pos-1],t,pos))
    arts={(a['id'],ar['num']):(j//300,ar) for a in json.loads(Path('build/acts.json').read_text())
          for j,ar in enumerate(a['arts']) if a['status']==ar['status']=='in-force'}
    groups=[];items=[];deferred=[]
    module=size=0;prev=None
    with open('results/scope_review.csv') as f:pending=list(csv.DictReader(f))
    for r in pending:
        a,n,at=r['act'],r['article'],int(r['parsed'])
        shard,art=arts[a,n];lines=by[a,n]
        i=next(k for k,y in enumerate(lines) if y[3]==at)
        p,j,t,_=lines[i]
        assert (p,j)==(r['parent'],int(r['index']))
        info=classify(t)
        if not isinstance(info,str):
            if prev!=a:src=physical(paths[a]);prev=a
            result=check_run(art,lines,i,src)
            if isinstance(result,str):info=result
        if isinstance(info,str):
            deferred.append(dict(r,reason=info))
            continue
        places,rows=result
        live=[(row,raw) for row,raw in zip(rows,places[1:],strict=True) if row[-1]=='in-force']
        num=len(groups)
        if size and size+len(live)>96:module+=1;size=0
        off=groups[-1]['offset']+1 if size else 0
        size+=len(live)
        groups.append(dict(group=num,act=a,article=n,parent=p,index=j,parsed=at,line=places[0],
                          lead=t,**info,live=len(live),excluded=len(rows)-len(live),
                          file=paths[a].relative_to(root).as_posix(),module='F'+str(module),
                          offset=off,sha256=digest(t),shard=shard))
        for (q,k,v,z,_),raw in live:
            items.append(dict(group=num,act=a,article=n,path=q,index=k,parsed=z,line=raw,
                              body=v,sha256=digest(t+'\n'+v)))
    # Names are navigation aids. Refuse to apply a reviewed name or
    # quantifier if any source text, item order or parent has changed.
    titles=json.loads(Path('tools/filing_titles.json').read_text())
    hashes=defaultdict(list)
    for x in items:hashes[x['group']].append(x['sha256'])
    for g in groups:
        key=' '.join(str(g[c]) for c in ['act','article','parsed'])
        title,mode,pin=titles.pop(key)
        assert (mode,pin)==(g['mode'],digest(''.join(hashes[g['group']]))),key
        g['title']=title
    assert not titles,titles.keys()
    stats=dict(groups=len(groups),items=len(items),acts=len({g['act'] for g in groups}),
               modes=Counter(g['mode'] for g in groups),kinds=Counter(g['kind'] for g in groups),
               taxItems=sum(x['act']=='K2500000214' for x in items),
               skipped=len(deferred),reasons=Counter(x['reason'] for x in deferred),
               batches=1+module,excluded=sum(g['excluded'] for g in groups))
    for name,rows in [('filings',groups),('filing_items',items),('filing_review',deferred)]:write(name,rows)
    Path('results/filings.json').write_text(json.dumps(stats,sort_keys=True,indent=1)+'\n')
    print(stats)
    return groups,items

def frame(g,items):
    index='none' if int(g['index'])<0 else 'some '+str(g['index'])
    loc=f"⟨KzLaw.Acts.{g['act']}.«a{g['article']}», \"{g['parent']}\", {index}⟩"
    rows=',\n'.join(f'    ⟨"{r["path"].split("/")[-1]}", {r["index"]}, {r["line"]}, true, 0x{r["sha256"]}⟩' for r in items)
    return (f"  ⟨{loc}, {g['line']}, 0x{g['sha256']}, .{g['kind']}, .{g['mode']}, "
            f"[\n{rows}]⟩")

def render(groups,items):
    directory=Path('KzLaw/FilingData')
    directory.mkdir(exist_ok=True)
    modules=defaultdict(list);kids=defaultdict(list)
    for x in items:kids[int(x['group'])].append(x)
    for g in groups:modules[g['module']].append(g)
    root=[]
    for key,gs in modules.items():
        mod='KzLaw.FilingData.'+key
        imports=sorted({f"import KzLaw.Acts.{g['act']}.S{g['shard']}" for g in gs})
        head=['-- Generated by tools/filings.py','import KzLaw.Kernel.Filing',*imports,
              '',f'namespace {mod}','open KzLaw.Filing','set_option maxHeartbeats 6000000',
              'set_option maxRecDepth 4000','noncomputable def data : List Frame := [']
        body=[frame(g,kids[int(g['group'])]) for g in gs]
        tail=[f'theorem checked : data.all Frame.valid = true ∧ data.length = {len(gs)} ∧',
              f"    (data.map (·.items.length)).sum = {sum(int(g['live']) for g in gs)} := by decide +kernel",
              f'end {mod}','']
        (directory/(key+'.lean')).write_text('\n'.join(head+[',\n'.join(body)+']']+tail))
        root.append('import '+mod)
    Path('KzLaw/FilingData.lean').write_text('\n'.join(root)+'\n')

if __name__=='__main__':render(*collect(Path(sys.argv[1])))
