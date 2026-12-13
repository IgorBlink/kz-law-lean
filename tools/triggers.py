"""Bind a local trigger to the complete source sentence.
The object of the trigger, the remaining facts and the attachment of the
phrase must be confirmed before evaluating it. No legal advice follows.
"""
from collections import Counter,defaultdict
from pathlib import Path
import re,sys,json
from catalog import verify,write,LAW
from rules import physical,digest
from ballot_rules import address
from parallel import indexed
from carveouts import parens

# Labels describe required evidence, never a conclusion about the whole act.
CUES={}
def add(subject,polarity,phrases,form='plain'):
    for phrase in phrases.split('|'):
        assert phrase not in CUES
        CUES[phrase]=(subject,polarity,form)
add('consent','positive','с согласия|с его согласия|с ее согласия|с их согласия|при наличии согласия|при получении согласия|при условии получения согласия')
add('consent','positive','с письменного согласия|с его письменного согласия|с ее письменного согласия|с их письменного согласия|при наличии письменного согласия|при получении письменного согласия','written')
add('consent','positive','с предварительного согласия|при наличии предварительного согласия','prior')
add('consent','positive','с предварительного письменного согласия|с письменного предварительного согласия|при наличии предварительного письменного согласия','priorWritten')
add('consent','absent','при отсутствии согласия|в отсутствие согласия|в случае отсутствия согласия')
add('consent','absent','при отсутствии письменного согласия','written')
add('consent','optional','без согласия|без его согласия|без ее согласия|без их согласия|без получения согласия')
add('consent','optional','без письменного согласия|без получения письменного согласия','written')
add('consent','dispensed','не требует согласия|не требуют согласия|не требуется согласия')
add('approval','positive','по согласованию с|с одобрения|при наличии разрешения|с разрешения|по разрешению')
add('approval','positive','с письменного разрешения|по письменному согласованию с','written')
add('approval','optional','без согласования с|без разрешения|без получения разрешения')
add('request','positive','по запросу|по просьбе|по требованию|по обращению')
add('request','positive','по письменному запросу|по письменному требованию|по письменному обращению','written')
add('application','positive','по заявлению|по ходатайству|на основании заявления|на основании ходатайства')
add('application','positive','по письменному заявлению|на основании письменного заявления|по письменному ходатайству','written')
add('initiative','positive','по инициативе|по предложению|по представлению')
add('decision','positive','по решению|по поручению|на основании решения|на основании постановления|на основании определения')
add('basis','positive','на основании|на основе')
add('participation','positive','с участием|при участии|в присутствии')
add('participation','optional','без участия')
add('presence','positive','при наличии|в случае наличия')
add('presence','absent','при отсутствии|в случае отсутствия|в отсутствие')
add('receipt','positive','при получении|после получения|при поступлении')
add('compliance','positive','при соблюдении|с соблюдением|при условии соблюдения|при выполнении|при условии выполнения')
add('limits','positive','в пределах|в рамках полномочий')
add('terms','positive','на условиях|при условии')
add('consideration','positive','с учетом')
add('consideration','optional','без учета')
add('participation','absent','в случае неявки|при неявке')
TRIGGER=re.compile(r'\b(?:'+'|'.join(re.escape(x) for x in sorted(CUES,key=len,reverse=True))+r')\b',re.I)
LABEL=re.compile(r'^\d+(?:-\d+)*[.)] ')
BREAK=re.compile(r'[.;!?](?= |$)')
NEG=re.compile(r'(?:^| )(?:не|ни|за исключением|кроме|а не|независимо от|исключая) $')
FORWARD=re.compile(r'^(?:и|или|либо|но|а|за исключением|в том числе|при этом|из них|также)(?: |$)')
TIME=re.compile(r'переходн|приостановить действие|ввод[ия]тся в действие|заключительные положения|порядок введения в действие')
UNCERTAIN=re.compile(r'^(?:котор\w*|чего|чь\w*|этого|указанн\w* выше|которого|чем)(?: |$)')

def normal(s):return s.lower().replace('ё','е')

def parse(t,m):
    """Bound the containing sentence and a nonempty complement window.
    Offsets describe the cue and context only. They never assert that the
    grammatical object extends to the end of that window."""
    if len(t)>3000:return 'length'
    label=LABEL.match(t)
    first=label.end() if label else 0
    body=parens(t)
    if not body:return 'punctuation'
    _,mask=body
    a,b=m.span()
    if mask[a:b]!=t[a:b]:return 'embedded'
    stop=None
    for j in BREAK.finditer(mask,first):
        if j.start()<a:first=j.end()+1
        elif j.start()>=b:stop=j.start();break
    if stop is None:return 'incomplete'
    if first>a or not t[first:stop].strip():return 'sentence'
    front=normal(t[first:a])
    if NEG.search(front):return 'negation'
    if a>first and t[a-1]!=' ':return 'spacing'
    if TIME.search(normal(mask[first:stop])):return 'transition'
    if t[b:b+1]!=' ':return 'complement'
    start=b+1
    end=next((k for k in range(start,stop) if mask[k] in ',:;!?–—'),stop)
    while end>start and t[end-1]==' ':end-=1
    complement=normal(t[start:end])
    if not re.search('[а-я]{2}',complement) or FORWARD.match(complement):return 'complement'
    if UNCERTAIN.match(complement):return 'indirect'
    kind,sign,form=CUES[normal(m[0])]
    if kind=='terms' and complement.startswith('что '):return 'conditional'
    if sign=='optional' and re.search(r'\b(?:не допуска\w*|нельзя|запрещ\w*|не вправе|не может|не могут)\b',normal(t[first:stop])):
        return 'negativeScope'
    # Never treat a pronoun after the cue as a new party. The complete
    # reviewed sentence must identify the party and the relevant event.
    if not front.strip() and end==stop and len(complement.split())<3:return 'context'
    if len(complement)<3 or complement.endswith((' и',' или',' либо',' а')):return 'tail'
    return first,stop,start,end


def scan(law):
    files={(l,p.stem):p for l in ('ru','kk') for p in (law/l).rglob('*.md')}
    articles={(a['id'],x['num']):(j//300,x,Counter(p for p,s,_ in x['units'] if s=='in-force'))
       for a in json.load(open('build/acts.json')) if a['status']=='in-force'
       for j,x in enumerate(a['arts'])}
    context=defaultdict(list);byAct=defaultdict(list)
    with open('build/lines.jsonl') as lines:
        for i,(s,k) in enumerate(zip(lines,json.load(open('build/indices.json')),strict=True),1):
            a,n,p,t=json.loads(s);shard,x,count=articles[a,n]
            context[a,n].append((i,t))
            if k<0 or x['status']!='in-force' or x['units'][k][1]!='in-force' or not TRIGGER.search(normal(t)):continue
            assert x['units'][k][0]==p
            byAct[a].append((n,p,k,i,shard,t,count[p]>1))
    rules=[];held=[];paths=[]
    for a,items in byAct.items():
        f=files['ru',a];src=physical(f);ru=indexed(f,'ru')
        kk=indexed(files['kk',a],'kk') if ('kk',a) in files else {}
        paths.append(dict(act=a,ru=f.relative_to(law).as_posix(),kk=files['kk',a].relative_to(law).as_posix() if ('kk',a) in files else ''))
        for n,p,k,i,shard,t,repeated in items:
            exact=ru.get((n,p),[0,''])[1]==t
            try:line=ru[n,p][0] if exact else address(src,context[a,n],i)
            except ValueError:line=0
            q,other=kk.get((n,p),(0,'')) if exact and not repeated else (0,'')
            for m in TRIGGER.finditer(normal(t)):
                kind,sign,form=CUES[m[0]]
                base=dict(act=a,article=n,path=p,index=k,parsed=i,line=line,cue=m.start(),after=m.end(),kind=kind,sign=sign,form=form)
                parsed='repeated' if repeated else 'unlocated' if not line else parse(t,m)
                if isinstance(parsed,str):
                    held.append(dict(**base,reason=parsed))
                    continue
                first,last,start,stop=parsed
                base.update(first=first,last=last,start=start,stop=stop,
                  sha256=digest(t),sentenceHash=digest(t[first:last]),testHash=digest(t[m.start():stop]),
                  kkLine=q,kkHash=digest(other) if q else '',shard=shard)
                key=digest('|'.join(map(str,base.values())))
                rules.append(dict(id=len(rules),key=key,**base))
    assert len({r['key'] for r in rules})==len(rules)
    write('triggers',rules);write('trigger_review',held);write('trigger_files',paths)
    print('Predicates',len(rules),'deferred',len(held),'acts',len({r['act'] for r in rules}),
      'positions',len({(r['act'],r['article'],r['index']) for r in rules}),'paired',sum(bool(r['kkLine']) for r in rules))
    print(Counter(r['kind'] for r in rules),Counter(r['sign'] for r in rules),Counter(r['reason'] for r in held))
    return rules

def emit(records):
    batches=[];imports=[]
    for part,i in enumerate(range(0,len(records),450)):
        rows=records[i:i+450]
        name=f'T{part}'
        imports.append('import KzLaw.Triggers.'+name)
        acts=sorted({(r['act'],r['shard']) for r in rows})
        body=['-- Generated by tools/triggers.py','import KzLaw.Kernel.Trigger']
        body.extend(f'import KzLaw.Acts.{a}.S{j}' for a,j in acts)
        body+=['',f'namespace KzLaw.Triggers.{name}','open KzLaw.Trigger','set_option maxHeartbeats 5500000']
        for j,k in enumerate(range(0,len(rows),45)):
            sub=rows[k:k+45];batch=f'b{j}'
            body.append('def '+batch+' : List Entry := [')
            body.append(',\n'.join('  ⟨"{act}", "{article}", "{path}", {index}, 0x{key}, {line}, {first}, {last}, {cue}, {after}, {start}, {stop}, .«{kind}», .«{sign}», .«{form}»⟩'.format(**r) for r in sub)+']')
            body.append(f'theorem ok{j} : aligned {batch}')
            body.append('    (['+',\n      '.join('⟨KzLaw.Acts.{act}.«a{article}», "{path}", some {index}⟩'.format(**r) for r in sub)+
                    '] : List Loc) = true := by decide +kernel')
            batches.append(name+'.'+batch)
        body+=[f'end KzLaw.Triggers.{name}','']
        f=Path('KzLaw/Triggers',name+'.lean')
        f.parent.mkdir(exist_ok=True)
        f.write_text('\n'.join(body))
    Path('KzLaw/Triggers.lean').write_text('\n'.join(imports+['','namespace KzLaw.Triggers',
        'def conditions : List Trigger.Entry := [\n  '+',\n  '.join(batches)+'].flatten',
        'end KzLaw.Triggers','']))
    print('Batches',len(batches))


if __name__=='__main__':
    law=Path(sys.argv[1]);verify(law,LAW)
    emit(scan(law))
