"""A third, signed reading of explicit list heads. Each item is one opaque
predicate, including all exceptions and continuations. The caller has to
confirm independence, the target and remaining scope for each use."""
from collections import Counter,defaultdict
from pathlib import Path
import csv,json,re,sys
from rules import check_run,physical,POINT,digest
from catalog import write,verify,LAW

VERBS={
 'status':r'явля[ею]тся|призна[ею]тся|счита[ею]тся|рассматрива[ею]тся',
 'member':r'относ(?:и|я)тся|вход(?:и|я)т|включа[ею]тся',
 'application':r'распространя[ею]тся|применя[ею]тся',
 'subject':r'подлеж(?:и|а)т',
 'accounted':r'учитыва[ею]тся',
 'charged':r'облага[ею]тся|взима[ею]тся',
 'relief':r'освобожда[ею]тся'}
PRED=re.compile(r'\b(?P<neg>не )?(?:'+'|'.join('(?P<'+k+'>'+v+')' for k,v in VERBS.items())+r')\b',re.I)
BLOCK=re.compile(r'\b(?:если|либо|или|и \(или\)|может|могут|долж(?:ен|ны|на|но)|вправе|обязан[ыао]?|только|за исключением|кроме|одновременн\w*|совокупност\w+|не менее|не более|котор\w+|являющ\w+|когда|услови\w+|при наличии|в зависимости|при соблюдении|одн\w* из|посредством|путем|следующей редакции|требовани\w*|не только|в том числе)\b|[;!?"«»]',re.I)
TAIL=re.compile(r'\b(?:путем|методом|после|перед|между|с учетом|исходя из|на основании|посредством|для|согласно|на основе|в результате|на условиях|в следующем порядке|что|за счет|сроки|в течение|по|в размере|при|от|с|в|из|к)$',re.I)

def classify(lead):
    ms=list(PRED.finditer(lead))
    if len(ms)!=1:return 'multiple' if ms else 'other'
    m=ms[0]
    s=POINT.sub('',lead)[:-1].lower().replace('ё','е')
    if not lead.endswith(':') or ':' in s or len(s)>250 or BLOCK.search(s):return 'scope'
    if re.search(r'\bне\b',lead[:m.start()]+' '+lead[m.end():],re.I):return 'negation'
    if re.search(r'\b(?:кроме|не только|если|когда|чем|но|а также|то есть|подлежит ли)\b',s):return 'scope'
    if TAIL.search(s) or re.search(r'\b(?:значени\w+|поняти\w+|термин\w+|определени[яй]ми)\b',s):return 'attachment'
    # Reject a predicate inside a relative or introductory clause. Preserve
    # the whole lead even when its predicate is inverted or at the start.
    before=POINT.sub('',lead[:m.start()]).strip()
    after=lead[m.end():-1].strip()
    if ',' in before or ',' in after or '.' in s or before.endswith((' и',' но')):return 'clause'
    if not before and not after:return 'no-target'
    if before.lower().startswith(('при наличии ','в случае ','в случаях ','при условии ')):return 'scope'
    if after and re.search(r'\b(?:следующим|следующей|таким|такими|такие|в виде|в отношении|в случае|в связи|виды|способами|основаниям|порядке|документы|причинам|способов)\b',after,re.I):return 'attachment'
    if re.search(r'\b(?:признается|является|считается|рассматривается)\b',m[0],re.I) and after and before:return 'singular'
    if m['relief'] and not re.search(r'\bот\b',s):return 'relief-target'
    return dict(kind=next(k for k in VERBS if m[k]),negative=int(bool(m['neg'])),verb=m[0],
                start=m.start(),stop=m.end())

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
    with open('results/remaining_lists.csv') as f:pending=list(csv.DictReader(f))
    for r in pending:
        a,n,at=r['act'],r['article'],int(r['parsed'])
        shard,art=arts[a,n];lines=by[a,n]
        i=next(k for k,y in enumerate(lines) if y[3]==at)
        p,j,t,_=lines[i]
        assert (p,j)==(r['parent'],int(r['index']))
        info=classify(t) if r['reason']=='syntax' else r['reason']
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
                          file=paths[a].relative_to(root).as_posix(),module='S'+str(module),
                          offset=off,sha256=digest(t),shard=shard))
        for (q,k,v,z,_),raw in live:
            items.append(dict(group=num,act=a,article=n,path=q,index=k,parsed=z,line=raw,
                              body=v,sha256=digest(t+'\n'+v)))
    stats=dict(groups=len(groups),items=len(items),acts=len({g['act'] for g in groups}),
               negative=sum(g['negative'] for g in groups),kinds=Counter(g['kind'] for g in groups),
               taxItems=sum(x['act']=='K2500000214' for x in items),
               skipped=len(deferred),reasons=Counter(x['reason'] for x in deferred),
               batches=1+module,excluded=sum(g['excluded'] for g in groups))
    for name,rows in [('scope_lists',groups),('scope_items',items),('scope_review',deferred)]:write(name,rows)
    Path('results/scope_lists.json').write_text(json.dumps(stats,sort_keys=True,indent=1)+'\n')
    print(stats)
    return groups,items

def frame(g,items):
    index='none' if int(g['index'])<0 else 'some '+str(g['index'])
    loc=f"⟨KzLaw.Acts.{g['act']}.«a{g['article']}», \"{g['parent']}\", {index}⟩"
    rows=',\n'.join(f'    ⟨"{r["path"].split("/")[-1]}", {r["index"]}, {r["line"]}, true, 0x{r["sha256"]}⟩' for r in items)
    neg=str(bool(int(g['negative']))).lower()
    return (f"  ⟨{loc}, {g['line']}, 0x{g['sha256']}, .{g['kind']}, {neg}, "
            f"{g['start']}, {g['stop']}, {len(g['lead'])}, [\n{rows}]⟩")

def render(groups,items):
    directory=Path('KzLaw/ScopeData')
    directory.mkdir(exist_ok=True)
    modules=defaultdict(list);kids=defaultdict(list)
    for x in items:kids[int(x['group'])].append(x)
    for g in groups:modules[g['module']].append(g)
    root=[]
    for key,gs in modules.items():
        mod='KzLaw.ScopeData.'+key
        imports=sorted({f"import KzLaw.Acts.{g['act']}.S{g['shard']}" for g in gs})
        head=['-- Generated by tools/scope_lists.py','import KzLaw.Kernel.ScopeList',*imports,
              '',f'namespace {mod}','open KzLaw.ScopeList','set_option maxHeartbeats 6000000',
              'set_option maxRecDepth 4000','noncomputable def data : List Frame := [']
        body=[frame(g,kids[int(g['group'])]) for g in gs]
        tail=[f'theorem checked : data.all Frame.valid = true ∧ data.length = {len(gs)} ∧',
              f"    (data.map (·.items.length)).sum = {sum(int(g['live']) for g in gs)} := by decide +kernel",
              f'end {mod}','']
        (directory/(key+'.lean')).write_text('\n'.join(head+[',\n'.join(body)+']']+tail))
        root.append('import '+mod)
    Path('KzLaw/ScopeData.lean').write_text('\n'.join(root)+'\n')

if __name__=='__main__':render(*collect(Path(sys.argv[1])))
