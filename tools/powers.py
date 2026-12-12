"""Trace an explicit local dependence on an act or decision maker.
This extracts an operator and the head of a named source, not the complete
noun phrase. Scope and whether several roles refer to the same matter
must be assessed independently. No implied exclusivity or priority.
"""
import csv,json,re,sys
from pathlib import Path
from collections import Counter,defaultdict
from rules import physical,locate,digest,save,NUM
OPS=[
 ('accord',r'в соответствии со?'),
 ('basis',r'на основании'),
 ('procedure',r'в порядке, (?:установленном|устанавливаемом|определенном|определяемом|предусмотренном|утвержденном|утверждаемом)'),
 ('terms',r'в (?:сроки|случаях|пределах|размерах|соответствии с требованиями), (?:установленных|устанавливаемых|определенных|определяемых|предусмотренных)'),
 ('agree',r'по согласованию со?'),
 ('joint',r'совместно со?'),
 ('request',r'по представлению'),
 ('approve',r'утвержда(?:ется|ются)|утвержден[аоы]?'),
 ('setBy',r'(?:устанавлива|определя)(?:ется|ются)')
]
# Alternative names are place holders, never globally identified parties.
PARTY=[
 ('regulator',r'(?:(?:центральн|местн|специальн)\w+ )?уполномоченн\w+ (?:государственн\w+ )?орган(?:ом|ами|а|ов|у)?'),
 ('government',r'правительств(?:ом|а) республики казахстан'),
 ('president',r'президент(?:ом|а) республики казахстан'),
 ('bank',r'национальн(?:ым|ого) банк(?:ом|а) республики казахстан'),
 ('state',r'(?:(?:центральн|местн|иным|соответствующ|заинтересованн)\w* )?(?:государственн\w+ |исполнительн\w+ |представительн\w+ |компетентн\w+ )орган(?:ом|ами|а|ов)'),
 ('minister',r'министр(?:ом|а) [а-я-]+(?: [а-я-]+){0,2} республики казахстан'),
 ('council',r'совет(?:ом|а) директоров|общим собранием (?:акционеров|участников)'),
 ('court',r'судом|суда|верховн(?:ым|ого) суд(?:ом|а) республики казахстан'),
 ('localGov',r'аким(?:ом|ами|а|ов)|маслихат(?:ом|ами|а|ов)|акимат(?:ом|ами|а|ов)'),
 ('management',r'работодател(?:ем|я)|руководител(?:ем|я) (?:организации|государственного органа)|перв(?:ым|ого) руководител(?:ем|я)')
]
SOURCES=[
 ('constitution',r'конституци(?:ей|и) республики казахстан'),
 ('present',r'настоящ(?:им|его) (?:конституционн(?:ым|ого) )?(?:закон(?:ом|а)|кодекс(?:ом|а))|настоящ(?:ей|им|его) (?:статьей|статьи|пунктом|пункта|главой|главы)'),
 ('laws',r'(?:(?:иными|иных|другими|других) )?(?:конституционн\w+ )?(?:закон(?:ом|ами|а|ов)|законодательн\w+ акт(?:ом|ами|а|ов)) республики казахстан'),
 ('code',r'(?:налогов|гражданск|предпринимательск|трудов|бюджетн|земельн|социальн|водн|лесн|экологическ|банковск|уголовн|уголовно-процессуальн|гражданск\w*-процессуальн|административн\w*-процедурн\w*-процессуальн|цифров|строительн)(?:ым|им|ого) кодекс(?:ом|а) республики казахстан'),
 ('legislation',r'(?:[а-я-]+(?:ым|им|ого) )?законодательств(?:ом|а) республики казахстан'),
 ('regulation',r'(?:иными |иных )?(?:подзаконн\w+ )?нормативн\w+ правов\w+ акт(?:ом|ами|а|ов)'),
 ('rules',r'(?:типовыми |типовых )?правил(?:ами|ом|а|ам)?'),
 ('treaty',r'международн\w+ договор(?:ом|ами|а|ов)'),
 ('contract',r'(?:трудовым |коллективным |трудового |коллективного )?договор(?:ом|ами|а|ов)'),
 ('judgment',r'(?:вступивш\w+ в законную силу )?(?:решени(?:я|ем)|определени(?:я|ем)|постановлени(?:я|ем)|приговора|приговором) суда'),
 ('decision',r'(?:решени(?:я|ем)|постановлени(?:я|ем)|указ(?:ом|а)|приказ(?:ом|а)) (?:правительства|президента|уполномоченного органа|маслихата|акима(?:та)?|национального банка|министра|руководителя|совета директоров)'),
 ('pin',r'(?:подпункт(?:ом|ами|а|ов)|пункт(?:ом|ами|а|ов)|стать(?:ей|ями|и)|частью|части|глав(?:ой|ы)|раздел(?:ом|а)) \d+(?:-\d+)*\)?')
]
def expr(groups):
    return re.compile(r'\b(?:'+'|'.join('(?P<'+k+'>'+v+')' for k,v in groups)+r')(?![\w-])')
OP=expr(OPS)
TARGET=expr(SOURCES+PARTY)
PARTIES={k for k,_ in PARTY}
def extract(body):
    t=body.lower().replace('ё','е')
    if len(body)>4800 or len(t)!=len(body) or t.startswith(('>','примечание','сноска')):return
    for m in OP.finditer(t):
        trigger=m.lastgroup
        if re.search(r'\b(не|не только|не обязательно|либо не|или не|не могут быть|не может быть)\s+$',t[:m.start()]):continue
        q=TARGET.match(t,m.end()+1)
        if not q or t[m.end():q.start()]!=' ':continue
        role=q.lastgroup;actor=role in PARTIES
        if trigger in ('agree','joint','request') and not actor:continue
        if actor:
            word=q[0].split()[0]
            if trigger=='request':
                if not word.endswith(('а','я','ов','ей','их','ых','его','ого')):continue
            elif not word.endswith(('ом','ем','ым','им','ыми','ими','ами','ями')):continue
        if trigger in ('accord','basis') and actor:continue
        if trigger=='approve' and not actor and role not in ('decision','regulation','rules','present','laws'):continue
        if trigger in ('approve','setBy') and m.start()==0:continue
        if trigger=='basis' and role=='rules' and q[0]=='правила':continue
        if role=='pin' and re.search(r'\d$',q[0]) and t[q.end():q.end()+1]=='-':continue
        yield (trigger,role,m.start(),m.end(),q.start(),q.end())

def collect(law):
    files={p.stem:p for p in (law/'ru').rglob('*.md')}
    ix=json.load(open('build/indices.json'));bodies=defaultdict(list)
    for i,s in enumerate(open('build/lines.jsonl'),1):
        a,n,p,t=json.loads(s)
        if OP.search(t.lower().replace('ё','е')):bodies[a,n,ix[i-1]].append((i,p,t))
    records=[];skips=Counter();positions=Counter()
    for act in json.load(open('build/acts.json')):
        a=act['id']
        if act['status']!='in-force':continue
        src=physical(files[a])
        for j,art in enumerate(act['arts']):
            n=art['num']
            if art['status']!='in-force' or not re.fullmatch(NUM,n):continue
            units=art['units'];count=Counter(p for p,s,_ in units if s=='in-force')
            for k,(p,s,_) in enumerate([('',art['status'],0)]+units,-1):
                if s!='in-force':continue
                for i,q,t in bodies[a,n,k]:
                    assert p==q
                    links=list(extract(t))
                    if not links:skips['outsideGrammar']+=1;continue
                    if count[p]>1:skips['ambiguous']+=1;continue
                    loc=locate(src,[t])
                    if not loc:skips['duplicateOrMissing']+=1;continue
                    for op,target,lo,mid,r,end in links:
                        mod,offset=divmod(len(records),130)
                        records.append(dict(act=a,article=n,path=p,index=k,parsed=i,line=loc[0],
                            mode=op,target=target,first=lo,stop=mid,at=r,end=end,words=t[lo:end],
                            length=len(t),sha256=digest(t),file=files[a].relative_to(law).as_posix(),
                            module='P'+str(mod),offset=offset,shard=j//300))
                        positions[a,n,k]+=1
    from recovered import assign
    assign(records,'dependencies','P',130)
    groups=Counter(x['mode'] for x in records)
    counts=dict(rows=len(records),acts=len({r['act'] for r in records}),articles=len({(r['act'],r['article']) for r in records}),
        modes=dict(groups),targets=dict(Counter(x['target'] for x in records)),
        lines=len(set(x['parsed'] for x in records)),positions=len(positions),
        numbered=sum(k>=0 for a,n,k in positions),multi=sum(v>1 for v in positions.values()),skips=dict(skips))
    save('dependencies',' '.join(records[0]),(x.values() for x in records))
    Path('results/dependencies.json').write_text(json.dumps(counts,indent=1)+'\n')
    print(counts)
    return records

def render(rows):
    dest=Path('KzLaw/Powers');dest.mkdir(exist_ok=True)
    batch=defaultdict(list)
    for row in rows:batch[row['module']].append(row)
    imports=[]
    for name,part in batch.items():
        ns='KzLaw.Powers.'+name;imports.append('import '+ns)
        headers=sorted({f"import KzLaw.Acts.{r['act']}.S{r['shard']}" for r in part})
        lines=['import KzLaw.Kernel.Powers',*headers,'namespace '+ns,'set_option maxHeartbeats 8000000',
               'noncomputable def entries : List Entry := [']
        vals=[]
        for j,r in enumerate(part):
            assert r['offset']==j
            idx='some '+str(r['index']) if r['index']>=0 else 'none'
            loc=f"""⟨KzLaw.Acts.{r['act']}.«a{r['article']}», "{r['path']}", {idx}⟩"""
            fields=', '.join(str(r[k]) for k in ['length','first','stop','at','end'])
            vals.append(f"  ⟨{loc}, {r['line']}, 0x{r['sha256']}, .{r['mode']}, .{r['target']}, {fields}⟩")
        lines+=[',\n'.join(vals)+']',
                'theorem anchored : entries.all Entry.valid = true := by decide +kernel',
                'theorem size : entries.length = '+str(len(part))+' := by decide +kernel','end '+ns,'']
        (dest/(name+'.lean')).write_text('\n'.join(lines))
    assert set(batch)=={f.stem for f in dest.glob('P*.lean')}
    lines=imports+['namespace KzLaw.Powers','set_option maxRecDepth 10000','set_option maxHeartbeats 15000000',
       'noncomputable def registry := ['+', '.join(k+'.entries' for k in batch)+']',
       'theorem anchored_all : registry.all (fun xs => xs.all Entry.valid) = true := by',
       '  simp only [registry,List.all_cons,List.all_nil,Bool.and_self,'+', '.join(k+'.anchored' for k in batch)+']',
       'theorem size : (registry.map List.length).sum = '+str(len(rows))+' := by',
       '  simp only [registry,List.map_cons,List.map_nil,List.sum_cons,List.sum_nil,'+', '.join(k+'.size' for k in batch)+']',
       '  <;> decide +kernel','end KzLaw.Powers','']
    Path('KzLaw/Powers.lean').write_text('\n'.join(lines))

if __name__=='__main__':
    if not __debug__:raise RuntimeError('Enable assertions')
    render(collect(Path(sys.argv[1])))
