"""A second pass over deferred lists, and anchored local qualifications.
Do not silently discard difficult siblings, assume exclusivity, or infer a
duty from the name of an authority. A lead is kept as a single scoped key.
"""
import csv,json,re,sys
from collections import Counter,defaultdict
from pathlib import Path
from rules import POINT,SUB,CUE,text,check_run,digest,save,physical

HEADER=re.compile(r'^(?:компетенция|компетенции|полномочия|функции|задачи и функции|задачи и полномочия|основные функции|основные полномочия|компетенция и функции)\b')
OFFICE=re.compile(r'^(?:уполномоченн\w+ (?:государственн\w+ )?орган\w*|правительство республики казахстан|местны[ей] (?:исполнительны[ей]|представительны[ей]) орган\w*|президент республики(?: казахстан)?|аким\w*|министерство \w+|национальный банк республики казахстан|маслихат\w*)\b')
NOT_SUBJECT=re.compile(r'^(?:в |наряду |при |к |на |для |по |под |если |с |за |один |каждый из )|\b(?:долж\w*|обязан\w*|вправе|следующ\w*|осуществля\w*|име\w*|явля\w*|котор\w*|относ\w*|кроме|исключением|не|могу\w*|может|возлага\w*|предусмотр\w*|также|случаях|случае)\b|[.;:!?"]')
# An actor alone is not enough. Require a finite action in the same checked list.
FINITE=re.compile(r'^(?:осуществля|утвержда|принима|разрабатыва|определя|устанавлива|созда|обеспечива|участву|формиру|организу|координиру|согласовыва|оказыва|выда|рассматрива|выполня|реализу|предоставля|взаимодейству|назнача|представля|контролиру|направля|реша|содейству|заключа|изда|запрашива|заслушива|образу|размеща|вед|да)(?:ет|ют|ут) |^(?:проводит|проводят|вносит|вносят|информирует|информируют) ')
UNSAFE=re.compile(r'\b(?:не|только|следующей редакции|одновременн\w*|одного из|один из|люб\w+ из|либо|кроме|за исключением|если|может|могут|вправе|как правило|когда)\b|[.;:!?"]')

# Positive matches are for the *role* of the child in a particular printed
# construction. No presumption that the list is exhaustive or disjunctive.
def role(s):
    if not s or re.search(r'[.!?;:]|\bв следующей редакции\b',s):return
    if re.search(r'\b(?:за исключением(?: следующих)?(?: случаев|лиц|видов|категорий|объектов|товаров|работ|доходов)?|кроме(?: следующих)?(?: случаев|лиц)?|за исключением случаев, (?:если|когда))$',s):
        return 'carveout'
    if re.search(r'\b(?:не распространя(?:ется|ются) на|не применя(?:ется|ются) (?:к|в отношении)|не относятся к|не включаются в состав)(?: следующ\w+ (?:случаи|лиц|виды|объекты))?$',s):
        return 'carveout'
    if re.search(r'\b(?:одно из следующих (?:мотивированных )?решений(?: о)?|один из следующих способов|одну из следующих мер)$',s) and not re.search(r'\b(?:более|менее|не|несколько|либо|или|хотя бы)\b',s):
        return 'oneChoice'
    if re.search(r'\b(?:одн\w+ или нескольк\w+|одн\w+ и более|хотя бы одн\w+) из следующ\w+ (?:оснований|условий|критериев|признаков|способов|случаев|документов|действий|мер|обстоятельств)$',s):
        return 'oneOrMore'
    if re.search(r'\b(?:по (?:следующим )?основаниям|при наличии (?:следующих )?оснований|по основаниям, предусмотренным настоящей статьей)$',s):
        return 'ground'
    if re.search(r'\b(?:в (?:следующих )?случаях(?:, (?:если|когда))?|в случае(?:, если)?|при (?:наступлении|наличии|отсутствии|соблюдении|выполнении|несоблюдении) (?:следующих )?(?:обстоятельств|условий|критериев|признаков|требований)|при условии, что|если)$',s) and not re.fullmatch(r'в случаях, если',s):
        return 'caseOf'
    if re.search(r'\b(?:в состав .{2,140} входят|(?:включает|включают) в себя|(?:состоит|состоят) из|(?:включает|включают) следующие (?:элементы|разделы|мероприятия|сведения|виды работ)|(?:включает|включают))$',s) and not re.search(r'\b(?:не|может|могут|только|лишь|кроме|за исключением)\b',s):
        return 'partOf'
    if re.search(r'\b(?:осуществляется|осуществляются|реализуется|реализуются|проводится|проводятся|обеспечивается|обеспечиваются|производится|производятся|достигается|достигаются) (?:путем|посредством|в следующих формах|следующими способами)$',s):
        return 'means'
    if re.search(r'\b(?:следующие документы(?: и сведения)?|следующие документы и материалы|следующих документов|следующие сведения|следующая информация)$',s) and re.search(r'\b(?:представ\w+|предостав\w+|прилага\w+|прикладыва\w+|направ\w+|перечень|наличии|содерж\w+|указыва\w+|требу\w+|подаю\w+|подает)\b',s) and not re.search(r'\b(?:не|вправе|од\w* из|люб\w* из|кроме|за исключением)\b',s):
        return 'evidence'
    if re.fullmatch(r'к (?:компетенции|полномочиям|функциям) .+ (?:также )?относ(?:ится|ятся)',s) or re.fullmatch(r'.+ (?:выполняет|выполняют|осуществляет|осуществляют) (?:следующие )?(?:функции|полномочия)',s):
        if not re.search(r'\b(?:не|кроме|за исключением)\b',s):return 'power'
    if re.fullmatch(r'[^,]+ (?:являются|является|считаются|считается|признаются|признается)',s) and not re.search(r'\b(?:не|может|могут|кроме|если|только|за исключением|либо|или)\b',s):
        return 'designation'

def classify(lead,heading):
    t=text(POINT.sub('',lead))
    if not t.endswith(':') or len(t)>360:return
    s=t[:-1]
    if (HEADER.search(text(heading)) or OFFICE.search(s)) and not NOT_SUBJECT.search(s):
        return 'functionOf'
    if UNSAFE.search(s):return role(s)
    if re.fullmatch(r'основани(?:ем|ями) (?:для )?.+ явля(?:ется|ются)',s):return 'ground'
    if re.fullmatch(r'(?:в|во) [^,]+ (?:обязательно )?(?:указываются|отражаются|содержатся|приводятся|предусматриваются)(?: следующие (?:сведения|данные|условия|положения|реквизиты))?',s):
        return 'field'
    if re.fullmatch(r'(?:к|ко) [^,]+ (?:дополнительно )?(?:прилагаются|прикладываются)(?: следующие документы)?',s):return 'attachment'
    if re.fullmatch(r'.+ (?:подразделяются|подразделяется|делятся|делится|классифицируются) на(?: следующие (?:виды|категории|группы|типы|классы))?',s):return 'category'
    if re.fullmatch(r'(?:основными )?(?:принципами) .+ являются|.+ (?:основывается|основываются|базируется) на (?:следующих )?принципах',s):return 'principle'
    if re.fullmatch(r'(?:основными )?(?:задачами|целями) .+ являются',s):return 'purpose'
    if re.fullmatch(r'.+ в (?:следующих )?случаях',s):return 'caseOf'

    return role(s)

# Whole terminal clause or leading circumstance before a dash. Deliberately
# decline nested, coordinated, quoted, parenthetical and interrupted guards.
TOKEN=re.compile(r'\b(?:если|кроме|за исключением|при условии|в случае)\b',re.I)
TAIL=re.compile(r',\s+(если|за исключением|кроме|при условии|в случае)\s+([^,;:!?.()«»"\n]+)[.;]$',re.I)
START=re.compile(r'^(в случае|при условии|при|если)\s+([^,;:!?.()«»"\n]+?)\s+[–—-]\s+(.+)[.;]$',re.I)
MULTIPLE=re.compile(r'\b(?:или|либо|иначе|при этом|однако|в том числе|за исключением|кроме|если|котор\w*)\b| [–—-] ',re.I)
def qualifier(body):
    sub=SUB.fullmatch(body)
    if not sub:return
    s=sub[2]
    m=TAIL.search(s)
    if m:
        main=s[:m.start()]
    else:
        m=START.fullmatch(s)
        if not m:return
        main=m[3]
    if len(main.strip())<5 or TOKEN.search(main) or re.search(r'[.;:!?"«»]|\b(?:либо|или|кроме|иначе)\b',main,re.I):return
    if re.search(r'\b(?:а также|то есть|при этом|в том числе|с учетом)$',main,re.I):return
    if not 4<=len(m[2])<=230 or MULTIPLE.search(m[2]) or TOKEN.search(m[2]):return
    if m[2].endswith((' –',' -',' —')):return
    sign='unless' if text(m[1]) in ('за исключением','кроме') else 'onlyIf'
    first=sub.start(2)+m.start(1)
    stop=sub.start(2)+m.end(2)
    return dict(sign=sign,first=first,stop=stop,length=len(body),words=body[first:stop],
                conditionHash=digest(body[first:stop]))

def read(name):
    with open('results/'+name+'.csv') as fp:return list(csv.DictReader(fp))

def collect(root):
    paths={p.stem:p for p in (root/'ru').rglob('*.md')}
    by=defaultdict(list);indices=json.loads(Path('build/indices.json').read_text())
    for line,v in enumerate(open('build/lines.jsonl'),1):
        a,n,p,t=json.loads(v)
        by[a,n].append((p,indices[line-1],t,line))
    arts={(a['id'],ar['num']):(j//300,ar) for a in json.loads(Path('build/acts.json').read_text())
          for j,ar in enumerate(a['arts']) if a['status']==ar['status']=='in-force'}
    groups=[];entries=[];skips=[];guards=[]
    source=None;module=size=0
    from recovered import order,check
    for r in order(read('list_deferred'),'relations'):
        act,n,at=r['act'],r['article'],int(r['parsed'])
        shard,art=arts[act,n];lines=by[act,n]
        i=next(i for i,x in enumerate(lines) if x[3]==at)
        p,k,t,_=lines[i]
        assert (p,str(k))==(r['parent'],r['index'])
        kind=classify(t,art['heading'])
        reason=r['reason']
        if kind and reason=='syntax':
            if act!=source:src=physical(paths[act]);source=act
            match=check_run(art,lines,i,src)
            if isinstance(match,str):reason=match
            else:
                places,rs=match
                live=[(row,raw) for row,raw in zip(rs,places[1:]) if row[-1]=='in-force']
                if kind=='functionOf' and not any(FINITE.search(text(SUB.fullmatch(v.split('\n')[0])[2])) for (_,_,v,_,_),_ in live):
                    reason='no-action'
                else:
                    group=len(groups)
                    if size+len(live)>115:module+=1;size=0
                    offset=0 if not size else groups[-1]['offset']+1
                    size+=len(live)
                    groups.append(dict(group=group,act=act,article=n,parent=p,index=k,parsed=at,line=places[0],
                        kind=kind,lead=t,heading=art['heading'],live=len(live),excluded=len(rs)-len(live),
                        file=paths[act].relative_to(root).as_posix(),module='C'+str(module),
                        offset=offset,sha256=digest(t),shard=shard))
                    for (q,j,v,z,_),raw in live:
                        entries.append(dict(group=group,act=act,article=n,path=q,index=j,parsed=z,line=raw,
                            guarded=int('\n' in v or bool(CUE.search(text(t+' '+v)))),body=v,sha256=digest(t+'\n'+v)))
                    continue
        skips.append(dict(act=act,article=n,parent=p,index=k,parsed=at,reason=reason))
    check(groups,'relations')
    for origin,heads,items in [('lists',read('lists'),read('list_items')),('relations',groups,entries)]:
        offset=Counter()
        for row in items:
            j=int(row['group']);g=heads[j]
            child=offset[j];offset[j]+=1
            if g['kind'] in ('someOf','every'):continue
            q=qualifier(row['body'])
            if q:
                guards.append(dict(origin=origin,group=j,child=child,module=g['module'],offset=g['offset'],
                    act=row['act'],article=row['article'],path=row['path'],index=row['index'],
                    line=row['line'],sha256=row['sha256'],**q))
    for name,seq in [('relations',groups),('relation_items',entries),('conditions',guards),('remaining_lists',skips)]:
        save(name,' '.join(seq[0]),(r.values() for r in seq))
    kinds=Counter(groups[x['group']]['kind'] for x in entries)
    counts=dict(groups=len(groups),items=len(entries),acts=len(set(g['act'] for g in groups)),kinds=dict(kinds),
                skipped=len(skips),reasons=dict(Counter(s['reason'] for s in skips)),
                excluded=sum(g['excluded'] for g in groups),tests=len(guards),
                signs=dict(Counter(q['sign'] for q in guards)),origins=dict(Counter(q['origin'] for q in guards)))
    Path('results/conditions.json').write_text(json.dumps(counts,indent=1)+'\n')
    print(counts)
    return groups,entries,guards

def test(q):
    return f"⟨.{q['sign']}, {q['first']}, {q['stop']}, {q['length']}, 0x{q['conditionHash']}⟩"

def render(groups,entries,guards):
    out=Path('KzLaw/Conditions');out.mkdir(exist_ok=True)
    modules=defaultdict(list);children=defaultdict(list)
    for g in groups:modules[g['module']].append(g)
    for e in entries:children[e['group']].append(e)
    new={(q['group'],q['child']):q for q in guards if q['origin']=='relations'}
    old=[q for q in guards if q['origin']=='lists']
    head=['-- Generated by tools/conditions.py. See results/conditions.csv and results/relation*.csv.',
          'import KzLaw.Kernel.Conditions']
    opts=['open KzLaw.Conditions','set_option maxHeartbeats 5000000','set_option maxRecDepth 6000']
    for name,gs in modules.items():
        mod='KzLaw.Conditions.'+name
        imports=sorted({f"import KzLaw.Acts.{g['act']}.S{g['shard']}" for g in gs})
        parts=head+imports+['','namespace '+mod]+opts+['noncomputable def data : List Batch := [']
        values=[]
        for g in gs:
            assert g['offset']==len(values)
            idx='none' if g['index']==-1 else 'some '+str(g['index'])
            loc=f'⟨KzLaw.Acts.{g["act"]}.«a{g["article"]}», "{g["parent"]}", {idx}⟩'
            sub=[]
            for j,x in enumerate(children[g['group']]):
                q=new.get((g['group'],j))
                tag='some '+test(q) if q else 'none'
                label=x['path'].split('/')[-1]
                cue='true' if x['guarded'] else 'false'
                sub.append(f'    ⟨⟨"{label}", {x["index"]}, {x["line"]}, {cue}, 0x{x["sha256"]}⟩, {tag}⟩')
            values.append(f'  ⟨{loc}, {g["line"]}, 0x{g["sha256"]}, .{g["kind"]}, [\n'+',\n'.join(sub)+']⟩')
        parts+=[',\n'.join(values)+']','theorem checked : data.all Batch.valid = true := by decide +kernel',
                'end '+mod,'']
        (out/(name+'.lean')).write_text('\n'.join(parts))
    pre=head+sorted({'import KzLaw.Lists.'+q['module'] for q in old})+['import KzLaw.Conditions.'+n for n in modules]
    parts=pre+['','namespace KzLaw.Conditions']+opts+[
        'noncomputable def refined : List Refinement := [',
        ',\n'.join(f"  ⟨KzLaw.Lists.{q['module']}.groups, {q['offset']}, {q['child']}, 0x{q['sha256']}, {test(q)}⟩" for q in old)+']',
        'theorem refined_checked : refined.all Refinement.valid = true := by decide +kernel',
        'noncomputable def batches := ['+', '.join(n+'.data' for n in modules)+']',
        'theorem checked : batches.all (fun bs => bs.all Batch.valid) = true := by',
        '  simp only [batches, List.all_cons, List.all_nil, Bool.and_self, '+', '.join(n+'.checked' for n in modules)+']',
        'theorem totals : (batches.map List.length).sum = '+str(len(groups))+' ∧',
        '    (batches.map fun bs => (bs.map (·.rows.length)).sum).sum = '+str(len(entries))+' ∧',
        '    refined.length = '+str(len(old))+' ∧',
        '    (batches.map fun bs => (bs.map fun b => b.rows.countP (·.test.isSome)).sum).sum = '+str(len(new))+' := by decide +kernel',
        'end KzLaw.Conditions','']
    Path('KzLaw/Conditions.lean').write_text('\n'.join(parts))

if __name__=='__main__':render(*collect(Path(sys.argv[1])))
