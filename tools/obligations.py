"""Enumerate express allocation clauses and conditions in article text.
Reject uncertain scope and keep every unaccepted occurrence for inspection.
"""
from pathlib import Path
from collections import Counter,defaultdict
import re,json,sys
from catalog import LAW,verify,write
from rules import physical,digest
from ballot_rules import address
from parallel import indexed
from carveouts import parens
from triggers import normal,TRIGGER,CUES,parse as parse_condition

# Read the longest applicable phrase once. Avoid names of corporate forms,
# mentions of possible sanctions and context-free nouns.
PATTERNS={
 'noLiability':r'не (?:несет|несут) (?:имущественную |материальную |гражданско-правовую )?ответственност[ьи]|не отвечает по обязательствам|не отвечают по обязательствам',
 'joint':r'(?:несет|несут) солидарную ответственность|(?:отвечают солидарно|солидарно отвечают)',
 'secondary':r'(?:несет|несут) субсидиарную ответственность',
 'liability':r'(?:несет|несут) (?:(?:материальную|имущественную|гражданско-правовую|персональную|дисциплинарную|уголовную|административную|финансовую) )?ответственность|(?:влечет|влекут) (?:за собой )?(?:административную |уголовную )?ответственность|(?:отвечает|отвечают) по (?:своим )?обязательствам|подлеж(?:ит|ат) (?:уголовной |административной )?ответственности',
 'noRelease':r'не освобожда(?:ет|ют|ется|ются) (?:[^,;:."()]{1,78} )?от (?:[^,;:."()]{1,40} )?ответственности',
 'release':r'освобожда(?:ется|ются) от (?:уголовной |административной |материальной |гражданско-правовой )?ответственности',
 'noRefund':r'не подлеж(?:ит|ат) (?:возмещению|компенсации)|не возмеща(?:ется|ются)|возмещению не подлеж(?:ит|ат)',
 'refund':r'подлеж(?:ит|ат) (?:возмещению|компенсации)|возмеща(?:ется|ются)|обязан(?:а|ы|о)? возместить|долж(?:ен|на|ны|но) возместить|возмещает|возмещают',
 'free':r'без взимания (?:платы|государственной пошлины|вознаграждения|комиссии|сбора)|на (?:безвозмездной|бесплатной) основе|бесплатно|безвозмездно|плата не взимается|государственная пошлина не взимается|не взимается плата',
 'paid':r'на (?:платной|возмездной) основе|за плату|взимается плата|взимается государственная пошлина',
 'self':r'за (?:свой|собственный) счет|за счет собственных средств|за счет своих средств',
 'budget':r'за счет (?:средств )?(?:государственного|местного|республиканского|областного) бюджета|за счет бюджетных средств|за счет средств бюджета',
 'funded':r'за счет',
}
SCAN=re.compile(r'\b(?:'+'|'.join('(?P<'+k+'>'+v+')' for k,v in PATTERNS.items())+r')\b')
SKIP=re.compile(r'\b(?:если иное|за исключением|кроме|а не|не|ни|не только|может|должен|могут|запрещается|не допускается|не вправе) $')
UNSUPPORTED=re.compile(r'\b(?:может|могут|запреща\w+|не допуска\w+|не вправе|не может|нельзя|допуска\w+ только|ввод[ия]тся в действие|утративш\w+ силу)\b')
STOPS=re.compile(r'[.;!?](?= |$)')
LABEL=re.compile(r'^\d+(?:-\d+)*[.)] ')

def allocation(t,m):
    if len(t)>2800:return 'length'
    shape=parens(t)
    if not shape:return 'punctuation'
    _,mask=shape;mask=normal(mask)
    a,b=m.span()
    if mask[a:b]!=m[0]:return 'embedded'
    label=LABEL.match(t);start=label.end() if label else 0
    for z in STOPS.finditer(mask,start):
        if z.start()<a:start=z.end()+1
        elif z.start()>=b:
            stop=z.start();break
    else:return 'incomplete'
    if start>a or (start<a and t[a-1]!=' '):return 'boundary'
    if SKIP.search(mask[start:a]) or UNSUPPORTED.search(mask[start:stop]):return 'scope'
    if len(list(SCAN.finditer(mask,start,stop)))!=1:return 'multiple'
    if not re.search(r'[а-я]{2}',mask[start:a]):return 'subject'
    if m.lastgroup=='funded':
        if not re.match(r' [а-я]{2}',mask[b:stop]):return 'funding'
        if re.match(r' (?:увеличения|снижения|уменьшения|сокращения|повышения|изменения|применения|улучшения|развития|перераспределения|использования|того|чего|внедрения|роста|превышения)\b',mask[b:stop]):return 'method'
        if not re.search(r'\b(?:средств\w*|расход\w*|финансир\w*|затрат\w*|доход\w*|капитал\w*|актив\w*|бюджет\w*|платеж\w*|взнос\w*|оплат\w*|уплат\w*|имуществ\w*|финанс\w*|фонда|выплат\w*|стоимост\w*|денег|прибыл\w*|пошлин\w*|вознагражден\w*)\b',mask[start:stop]):
            return 'funding'
    if m.lastgroup in ('paid','free','self','budget','funded') and re.search(r'\b(?:не|кроме|вместо|за исключением|без права)\b',mask[start:a]):
        return 'negativeContext'
    if m.lastgroup in ('noRelease','release') and re.search(r'\b(?:или|либо|также|но|если)\b',m[0]):return 'compound'
    return start,stop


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
            if x['status']!='in-force' or (k>=0 and x['units'][k][1]!='in-force'):continue
            if not (SCAN.search(normal(t)) or (k<0 and TRIGGER.search(normal(t)))):continue
            assert (not p if k<0 else x['units'][k][0]==p)
            byAct[a].append((n,p,k,i,shard,t,count[p]>1))
    rules=[];held=[];paths=[]
    for a,items in byAct.items():
        f=files['ru',a];src=physical(f);ru=indexed(f,'ru')
        kk=indexed(files['kk',a],'kk') if ('kk',a) in files else {}
        paths.append(dict(act=a,ru=f.relative_to(law).as_posix(),kk=files['kk',a].relative_to(law).as_posix() if ('kk',a) in files else ''))
        stripped={}
        if a=='Z940005000_':
            for j,s in enumerate(f.read_text().splitlines(),1):
                h=re.match(r'^(\d+)\. (.+)',s.replace('\\','').strip())
                if h:stripped[h[1],h[2]]=j
        for n,p,k,i,shard,t,repeated in items:
            exact=ru.get((n,p),[0,''])[1]==t
            try:line=ru[n,p][0] if exact else address(src,context[a,n],i)
            except ValueError:line=0
            if k<0 and not line:line=stripped.get((n,t),0)
            q,other=kk.get((n,p),(0,'')) if exact and not repeated else (0,'')
            for scan in ([TRIGGER,SCAN] if k<0 else [SCAN]):
                for m in scan.finditer(normal(t)):
                    if scan==TRIGGER:
                        kind,sign,form=CUES[m[0]]
                        action='condition'
                    else:
                        kind,sign,form='','',''
                        action=m.lastgroup
                    base=dict(act=a,article=n,path=p,index=k,parsed=i,line=line,cue=m.start(),after=m.end(),
                        action=action,kind=kind,sign=sign,form=form)
                    if repeated:result='repeated'
                    elif not line:result='unlocated'
                    elif t.startswith(('Сноска.','Примечание ИЗПИ','Примечание РЦПИ','|','>')):result='editorial'
                    elif scan==TRIGGER:result=parse_condition(t,m)
                    else:result=allocation(t,m)
                    if isinstance(result,str):
                        held.append(dict(**base,reason=result));continue
                    first,last=result[:2]
                    start,stop=result[2:] if scan==TRIGGER else (0,0)
                    base.update(note=int(t.startswith('Примечание.')),first=first,last=last,start=start,stop=stop,sha256=digest(t),
                        sentenceHash=digest(t[first:last]),windowHash=digest(t[m.start():stop or m.end()]),
                        kkLine=q,kkHash=digest(other) if q else '',shard=shard)
                    key=digest('|'.join(map(str,base.values())))
                    rules.append(dict(id=len(rules),key=key,**base))
    assert len({r['key'] for r in rules})==len(rules)
    write('obligations',rules);write('obligation_review',held);write('obligation_files',paths)
    print('Entries',len(rules),'deferred',len(held),'acts',len({r['act'] for r in rules}),
        'positions',len({(r['act'],r['article'],r['index']) for r in rules}),'paired',sum(bool(r['kkLine']) for r in rules))
    print(Counter(r['action'] for r in rules),Counter(r['reason'] for r in held))
    return rules

def emit(records):
    for r in records:
        r['idx']='none' if r['index']<0 else 'some '+str(r['index'])
        r['op']=('.condition .«{kind}» .«{sign}» .«{form}»'.format(**r)
                 if r['action']=='condition' else '.declaration .«{action}»'.format(**r))
    batches=[];imports=[]
    for part,i in enumerate(range(0,len(records),450)):
        rows=records[i:i+450]
        name=f'O{part}'
        imports.append('import KzLaw.Obligations.'+name)
        acts=sorted({(r['act'],r['shard']) for r in rows})
        body=['-- Generated by tools/obligations.py','import KzLaw.Kernel.Obligation']
        body.extend(f'import KzLaw.Acts.{a}.S{j}' for a,j in acts)
        body+=['',f'namespace KzLaw.Obligations.{name}','open KzLaw.Obligation','set_option maxHeartbeats 5500000']
        for j,k in enumerate(range(0,len(rows),45)):
            sub=rows[k:k+45];batch=f'b{j}'
            body.append('def '+batch+' : List Entry := [')
            body.append(',\n'.join('  ⟨"{act}", "{article}", "{path}", {idx}, 0x{key}, {line}, {first}, {last}, {cue}, {after}, {start}, {stop}, {op}⟩'.format(**r) for r in sub)+']')
            body.append(f'theorem ok{j} : aligned {batch}')
            body.append('    (['+',\n      '.join('⟨KzLaw.Acts.{act}.«a{article}», "{path}", {idx}⟩'.format(**r) for r in sub)+
                    '] : List Loc) = true := by decide +kernel')
            batches.append(name+'.'+batch)
        body+=[f'end KzLaw.Obligations.{name}','']
        f=Path('KzLaw/Obligations',name+'.lean')
        f.parent.mkdir(exist_ok=True)
        f.write_text('\n'.join(body))
    Path('KzLaw/Obligations.lean').write_text('\n'.join(imports+['','namespace KzLaw.Obligations',
        'def entries : List Obligation.Entry := [\n  '+',\n  '.join(batches)+'].flatten',
        'end KzLaw.Obligations','']))
    print('Batches',len(batches))


if __name__=='__main__':
    law=Path(sys.argv[1]);verify(law,LAW)
    emit(scan(law))
