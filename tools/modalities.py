"""Numbered local modal predicates. Keep full operands tied to the source
line and withhold any legal reading until scope and force are confirmed."""
from collections import Counter,defaultdict
from pathlib import Path
import re,sys,json
from rules import physical,digest
from catalog import verify,write,LAW
from ballot_rules import address
from parallel import indexed
from age_sources import open_rows

# Both negation positions matter. A space between the modal and the
# infinitive is mandatory. Leading and trailing limits stay with the text.
CUE=re.compile(r'\b(?P<before>не\s+)?(?:может|могут)(?P<after>\s+не\b)?\b',re.I)
MARK=re.compile(r'^\d+(?:-\d+)*[.)]\s+')
END=re.compile(r'[.!?;](?=\s+[А-ЯЁA-Z]|$)')
INF=re.compile(r'(?:также |быть также )?([а-яё]+(?:ть|ти|чь)(?:ся|сь)?)\b',re.I)
EXTRA=re.compile(r'\b(?:вправе|должен|должн[аоы]|обязан[аоы]?|необходимо|надлежит|следует|(?:не )?допуска(?:ет|ют)ся|запрещ(?:ено|ены|ается|аются)|име(?:ет|ют) право|подлеж[аи]т|обязу(?:ется|ются))\b',re.I)
SUBORD=re.compile(r'\b(?:котор\w+|способн\w+|что|чтобы|как|поскольку|хотя|когда|если|пока|так что|вследствие чего|отчего|почему|насколько|на случай|кто|кем|где|чем|чей|иначе|лишь бы|так как)\b',re.I)
RISK=re.compile(r'\b(?:повлечь|повлиять|привести|причинить|создать угрозу|нанести|возникнуть|оказать влияние|сказаться|препятствовать|отразиться|угрожать|затронуть|пострадать|оказаться|иметь значение|иметь место|стать причиной|служить причиной|вызвать|произойти|поступить вред)\b',re.I)
BOUND=re.compile(r'\b(?:только|исключительно|лишь|не более|не менее|не ранее|не позднее|не реже|не чаще|не выше|не ниже|не свыше|не больше|не меньше|не дольше|не иначе|не всегда|не во всех|отнюдь не|далеко не)\b',re.I)
OTHER=re.compile(r'\b(?:не только|никто|ничто|никогда|никак\w*|ни одно\w*|ни един\w*|единственн\w*|не все|никак не|ни при каких)\b',re.I)
# Detect only a few surface forms in the companion edition. No inference of
# legal force or result is made from a Kazakh suffix or from absence of a match.
K_NEG=re.compile(r'\b(?:алмайды|болмайды|мүмкін емес|жол берілмейді|тыйым салынады)\b')
K_POS=re.compile(r'\b(?:мүмкін|алады|құқылы)\b')
K_DUTY=re.compile(r'\b(?:міндетті|тиіс|керек)\b')

def companion(s):
    if not s:return 'noPair'
    t=s.lower().replace('i','і')
    tags=[k for k,r in [('negative',K_NEG),('positive',K_POS),('duty',K_DUTY)] if r.search(t)]
    return 'mixed' if len(tags)>1 else tags[0] if tags else 'none'

def role(m):
    return {(False,False):'mayAct',(True,False):'barAct',
            (False,True):'mayOmit',(True,True):'barOmit'}[bool(m['before']),bool(m['after'])]

def predicate(t,m):
    """Require a delimited local sentence, one main modal and a following
    infinitive. The left operand retains qualifications. No syntactic subject
    or missing verb is reconstructed from a neighboring sentence."""
    a=(MARK.match(t).end() if MARK.match(t) else 0)
    b=None
    for close in END.finditer(t,a):
        if close.start()>=m.end():
            b=close.start()
            break
        a=close.end()+1
    if b is None or b<=m.end():return 'incomplete'
    if t[b]!='.' or m.start()<=a or not t[a].isupper():return 'boundary'
    s=t[a:b]
    if len(s)>1100 or re.search(r'[.!?;"«»<>:…]',s):return 'punctuation'
    if not re.fullmatch(r'(?:[^()]|\([^()]*\))*',s):return 'parentheses'
    # Local rules cannot be extracted from parenthetical speech.
    if t[a:m.start()].count('(')!=t[a:m.start()].count(')'):return 'parentheses'
    if len(list(CUE.finditer(s)))!=1 or EXTRA.search(s):return 'several'
    lead=t[a:m.start()].strip()
    if len(lead)<2 or not lead[0].isalpha():return 'boundary'
    if SUBORD.search(lead) or re.search(r'\b(?:не|и|либо|но|или|ни|а|что|кто|то)\s*$',lead,re.I):return 'dependent'
    if OTHER.search(s):return 'scope'
    if BOUND.search(s):return 'qualified'
    if t[m.end()]!=' ':return 'infinitive'
    v=INF.match(t,m.end()+1,b)
    if not v or v[1].lower() in ('часть','область','деятельность','возможность','сеть','власть','треть','смерть','стоимость'):return 'infinitive'
    if v[1].lower()=='быть' and v.end()>=b:return 'incomplete'
    if RISK.match(t,m.end()+1,b):return 'factual'
    if re.match(r'(?i)(?:в случае|при |в случаях|в зависимости|по причине|при условии|в целях)',lead) and lead.endswith(','):return 'dependent'
    # Scope of a later negative or second contrast needs a separate analysis.
    if re.search(r'\b(?:но|однако|либо же|а не|за исключением|кроме|помимо)\b',s,re.I):return 'scope'
    if re.match(r'(?:также |быть )не\b',t[m.end()+1:b],re.I):return 'scope'
    return a,b,v.start(1),v.end(1),role(m)

def scan(law):
    files={(lang,p.stem):p for lang in ('ru','kk') for p in (law/lang).rglob('*.md')}
    arts={(a['id'],x['num']):(j//300,x,Counter(p for p,s,_ in x['units'] if s=='in-force'))
          for a in json.load(open('build/acts.json')) if a['status']=='in-force'
          for j,x in enumerate(a['arts'])}
    context=defaultdict(list);active=defaultdict(list)
    with open('build/lines.jsonl') as f:
        for i,(line,k) in enumerate(zip(f,json.load(open('build/indices.json')),strict=True),1):
            a,n,p,t=json.loads(line)
            shard,art,counts=arts[a,n]
            context[a,n].append((i,t))
            if k<0 or art['status']!='in-force' or art['units'][k][1]!='in-force' or not CUE.search(t):continue
            assert art['units'][k][0]==p
            active[a].append((n,p,k,i,shard,t,counts[p]>1))
    records=[];held=[];pairs=[];markers=Counter()
    for a,rows in active.items():
        ru=indexed(files['ru',a],'ru')
        kk=indexed(files['kk',a],'kk') if ('kk',a) in files else {}
        src=physical(files['ru',a])
        for n,p,k,i,shard,t,repeated in rows:
            exact=ru.get((n,p),[None,''])[1]==t
            try:l=ru[n,p][0] if exact else address(src,context[a,n],i)
            except ValueError:l=0
            q,u=kk.get((n,p),(0,'')) if exact and not repeated else (0,'')
            side=companion(u)
            if q:pairs.append((a,n,p,l,q,t,u))
            for m in CUE.finditer(t):
                markers[role(m)]+=1
                base=dict(act=a,article=n,path=p,index=k,parsed=i,line=l,cue=m.start(),after=m.end(),
                          force=role(m),kkLine=q,kkForm=side,sha256=digest(t),kkHash=digest(u) if q else '')
                test='repeated' if repeated else 'unlocated' if not l else predicate(t,m)
                if isinstance(test,str):
                    held.append(dict(**base,reason=test));continue
                lo,hi,v,w,force=test
                base.update(start=lo,end=hi,inf=v,stop=w,word=t[v:w],shard=shard,
                   sentenceHash=digest(t[lo:hi]),leadHash=digest(t[lo:m.start()].strip()),
                   actionHash=digest(t[m.end()+1:hi]))
                key=digest('|'.join(map(str,base.values())))
                records.append(dict(id=len(records),key=key,**base))
    assert len({r['key'] for r in records})==len(records)
    assert len(records)+len(held)==sum(markers.values())
    write('modal_predicates',records);write('modal_review',held)
    write('modal_files',[dict(act=a,ru=files['ru',a].relative_to(law).as_posix(),
          kk=files['kk',a].relative_to(law).as_posix() if ('kk',a) in files else '')
          for a in sorted(active)])
    print('Cues',markers,'paired lines',len(pairs),'held',Counter(r['reason'] for r in held))
    print('Predicates',len(records),'acts',len({r['act'] for r in records}),
          'positions',len({(r['act'],r['article'],r['index']) for r in records}),
          Counter(r['force'] for r in records),'paired',sum(bool(r['kkLine']) for r in records))
    return records

def emit(records):
    batches=[];imports=[]
    for part,i in enumerate(range(0,len(records),450)):
        rows=records[i:i+450]
        name=f'M{part}'
        imports.append('import KzLaw.Modalities.'+name)
        acts=sorted({(r['act'],r['shard']) for r in rows})
        body=['-- Generated by tools/modalities.py','import KzLaw.Kernel.Modal']
        body.extend(f'import KzLaw.Acts.{a}.S{j}' for a,j in acts)
        body+=['',f'namespace KzLaw.Modalities.{name}','open KzLaw.Modal','set_option maxHeartbeats 5500000']
        for j,k in enumerate(range(0,len(rows),45)):
            sub=rows[k:k+45];batch=f'b{j}'
            body.append('def '+batch+' : List Entry := [')
            body.append(',\n'.join('  ⟨"{act}", "{article}", "{path}", {index}, 0x{key}, {line}, {start}, {cue}, {after}, {inf}, {stop}, {end}, .{force}⟩'.format(**r) for r in sub)+']')
            body.append(f'theorem ok{j} : aligned {batch}')
            body.append('    (['+',\n      '.join('⟨KzLaw.Acts.{act}.«a{article}», "{path}", some {index}⟩'.format(**r) for r in sub)+
                    '] : List Loc) = true := by decide +kernel')
            batches.append(name+'.'+batch)
        body+=[f'end KzLaw.Modalities.{name}','']
        f=Path('KzLaw/Modalities',name+'.lean')
        f.parent.mkdir(exist_ok=True)
        f.write_text('\n'.join(body))
    Path('KzLaw/Modalities.lean').write_text('\n'.join(imports+['','namespace KzLaw.Modalities',
        'def predicates : List Modal.Entry := [\n  '+',\n  '.join(batches)+'].flatten',
        'end KzLaw.Modalities','']))
    print('Batches',len(batches))

if __name__=='__main__':
    law=Path(sys.argv[1]);verify(law,LAW)
    emit(scan(law))
