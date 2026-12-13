"""Interpret one limb of an enumeration, retaining the whole lead as a condition.
Only uncovered positions in the preceding layers are candidates. No closed-world inference.
"""
from pathlib import Path
import sys,re,json,csv
from collections import Counter,defaultdict
from rules import physical,locate,digest,text
from catalog import verify,LAW,write
from definitions import split

# The marker selects which question the item is able to answer. It does
# not decide independence, applicability, enactment or the item's truth.
ROLES={
'definition':r'(?:понятия|термины|определения)(?: и (?:их )?определения)?$',
'exception':r'за исключением|исключени[ея] составля|кроме следующих',
'forbidden':r'запреща(?:ется|ются)|не допуска(?:ется|ются)|не (?:вправе|имеет права|имеют права)',
'outside':r'не (?:явля[ею]тся|призна[ею]тся|относятся|распространя[ею]тся|применя[ею]тся|включа[ею]тся|подлежат|облага[ею]тся|учитыва[ею]тся)|освобожда[ею]тся от',
'mandatory':r'обязан(?:а|ы|о)?|долж(?:ен|ны|на|но)|требуется|необходимо|подлеж(?:ит|ат)',
'permitted':r'вправе|име(?:ет|ют) право|допуска(?:ется|ются)|разреша(?:ется|ются)',
'power':r'[кв] (?:исключительной |своей )?компетенци[ию]|(?:следующие |осуществля[ею]т )полномочия|полномочиями|в (?:его |ее |их )?компетенцию|к (?:его |ее |их )?ведению',
'grounds':r'основани(?:ем|ями|я|й|е)|при наличии|в (?:следующих|таких) случаях|случа(?:е|ях)$|услови(?:я|ях|й|ям|ем|ями)|критери(?:и|ям|ев)|если$',
'qualification':r'совершенн(?:ые|ое|ая|ой|ых|ого)|повлекш(?:ие|ее|ая|ую)|выразивш(?:ееся|иеся|аяся)',
'purpose':r'цел(?:ью|ях|и|ей|ями|ям)|задач(?:и|ами|ам)|принцип(?:ы|ами|ов|ах)|направлени(?:ям|я|ями|й|ях)|приоритет(?:ы|ами|ов)',
'content':r'содерж(?:ит|ат|ать|атся|ится)|указыва(?:ет|ют|ется|ются)|сведени(?:я|й)|информаци(?:я|ю)|прилага(?:ется|ются)|представля(?:ются|ется|ет|ют)|документ(?:ы|ов|ация|ацию)|отража(?:ются|ется)|вносятся|предоставля(?:ет|ют|ются|ется)',
'method':r'путем|способ(?:ом|ами|ы|ов)|посредством|форма(?:х|ми|м)|метод(?:ы|ами|ов)|в виде|за счет|в порядке',
'member':r'явля[ею]тся|призна[ею]тся|счита[ею]тся|относя?тся|относится|вход(?:ит|ят)|состо(?:ит|ят) из|включа(?:ет|ют|ется|ются)|подразделя[ею]тся|распространя[ею]тся|предусматрива(?:ет|ются|ется|ют)|в том числе|вид(?:ы|ам|ов)|категори(?:и|ям|й)|перечень|следующи(?:е|х|м|ми)',
'activity':r'осуществля(?:ется|ются|ет|ют)|обеспечива(?:ет|ют|ется|ются)|провод(?:ит|ят|ятся|ится)|организу(?:ет|ют)|определя(?:ет|ют|ется|ются)|выполня(?:ются|ется|ет|ют)|устанавлива(?:ет|ют|ются|ется)|контроль|контроля',
}
PATS={k:re.compile(r'\b(?:'+v+r')\b') for k,v in ROLES.items()}
VERB=re.compile(r'^(?:\d+(?:-\d+)*\) )?(?:разрабатывает|утверждает|устанавливает|определяет|осуществляет|обеспечивает|вносит|принимает|участвует|согласовывает|организует|ведет|выдает|формирует|проводит|представляет|координирует|рассматривает|направляет|создает|контролирует|регистрирует|заключает|оказывает|размещает|предоставляет|наделяет|взаимодействует|составляет|утверждают|принимают|осуществляют|обеспечивают|организуют|содействует|издает|выполняет|назначает|направляют|рассматривают|разрабатывают|определяют|участвуют|вносит|устанавливают)\b')
def classify(lead,item):
    s=text(lead[:-1])
    if not lead.endswith(':') or ':' in s or 'редакции' in s or s.startswith(('сноска','примечание','>','|')):return 'context'
    matches={k:m for k,pat in PATS.items() if (m:=pat.search(s))}
    if 'definition' in matches:
        pair=split(item)
        if not pair:return 'split'
        return 'definition',digest(pair[0]),digest(pair[1])
    if 'exception' in matches and not re.search(r'(?:за исключением|кроме следующих)(?: [а-я-]+){0,2}$',s):
        return 'attachment'
    if 'forbidden' in matches:matches.pop('permitted',None)
    if re.search(r'\bне\b',s) and not {'outside','forbidden'}&matches.keys():return 'negative'
    if 'не только' in s or 'не может' in s or 'не могут' in s:return 'negative'
    if len(matches.keys()&{'forbidden','outside','mandatory','permitted'})>1:return 'mixed'
    if 'exception' not in matches and re.search(r'\b(?:прекраща[ею]тся при|в следующих случаях|в случае|при наличии|при условии|если)$',s):
        return 'grounds',digest(lead),digest(item)
    if 'grounds' in matches and not re.search(r'\b(?:основани\w+|если|критери\w+|услови\w+|случаях)$|\b(?:основаниями|основанием|при наличии)\b',s):
        del matches['grounds']
    if re.search(r'\b(?:в (?:целях|связи)|для целей|для выполнения) ',s) and not re.search(r'\b(?:целям|целях|целью|задачами|задачи|направлениям|принципах)$',s):
        matches.pop('purpose',None)
    if matches:role=next(iter(matches))
    elif VERB.match(text(item)):role='activity'
    else:return 'predicate'
    return role,digest(lead),digest(item)

def scan(law,todo):
    verify(law,LAW)
    files={p.stem:p for p in (law/'ru').rglob('*.md')}
    art={(a['id'],x['num']):(j//300,x,Counter(p for p,s,_ in x['units'] if s=='in-force'))
        for a in json.load(open('build/acts.json')) for j,x in enumerate(a['arts'])}
    data=defaultdict(list)
    for i,(v,k) in enumerate(zip(open('build/lines.jsonl'),json.load(open('build/indices.json')),strict=True),1):
        a,n,p,s=json.loads(v);data[a,n].append((p,k,s,i))
    rules=[];held=[];prev=None
    for (a,n),lines in data.items():
        if a!=prev:src=physical(files[a]);prev=a
        shard,x,count=art[a,n]
        uses=Counter(k for p,k,t,i in lines)
        head=None
        for j,(p,k,t,i) in enumerate(lines):
            if '/' not in p:
                head=j
                continue
            if (a,n,k) not in todo:continue
            todo.remove((a,n,k))
            base=dict(act=a,article=n,path=p,index=k,parsed=i)
            def hold(why):held.append(dict(**base,reason=why))
            if head is None or p.count('/')!=1:hold('noHead');continue
            par,idx,lead,anchor=lines[head]
            if (par or '0')!=p.split('/')[0] or (idx>=0 and (x['units'][idx][1]!='in-force' or count[par]!=1)):
                hold('parent');continue
            if uses[k]!=1 or not t.startswith(p.split('/')[1]+') ') or not t.endswith((';','.')) or len(t)<7:
                hold('continuation');continue
            if not all(q.startswith((par or '0')+'/') and q.count('/')==1 and z==k-j+h
                       for h,(q,z,v,b) in enumerate(lines[head+1:j+1],head+1)):
                hold('sequence');continue
            result=classify(lead,t)
            if isinstance(result,str):hold(result);continue
            found=locate(src,[r[2] for r in lines[head:j+1]])
            if not found:hold('source');continue
            role,lhs,rhs=result
            base.update(parent=par,parentIndex=idx,lead=anchor,headLine=found[0],line=found[-1],role=role,
                lhs=lhs,rhs=rhs,headHash=digest(lead),itemHash=digest(t),shard=shard)
            rules.append(dict(id=len(rules),key=digest('|'.join(map(str,base.values()))),**base))
    assert not todo
    write('enumeration_files',[dict(act=a,ru=files[a].relative_to(law).as_posix()) for a in sorted({r['act'] for r in rules})])
    write('enumerations',rules);write('enumeration_review',held)
    print(len(rules),Counter(r['role'] for r in rules),len({r['act'] for r in rules}))
    print(len(held),Counter(r['reason'] for r in held))
    return rules

def emit(records):
    batches=[];imports=[]
    out=Path('KzLaw/Enumerations');out.mkdir(exist_ok=True)
    for part,i in enumerate(range(0,len(records),480)):
        rows=records[i:i+480]
        name=f'E{part}'
        imports.append('import KzLaw.Enumerations.'+name)
        acts=sorted({(r['act'],r['shard']) for r in rows})
        body=['-- Generated by tools/enumerations.py','import KzLaw.Kernel.Enumeration']
        body.extend(f'import KzLaw.Acts.{a}.S{j}' for a,j in acts)
        body+=['',f'namespace KzLaw.Enumerations.{name}','open KzLaw.Enumeration','set_option maxHeartbeats 9000000']
        for j,k in enumerate(range(0,len(rows),40)):
            sub=rows[k:k+40];batch=f'b{j}'
            body.append('def '+batch+' : List Entry := [')
            body.append(',\n'.join('  ⟨"{act}", "{article}", "{parent}", {slot}, "{path}", {index}, 0x{key}, {headLine}, {line}, .«{role}», 0x{lhs}, 0x{rhs}⟩'.format(
              **r,slot='none' if r['parentIndex']==-1 else 'some '+str(r['parentIndex'])) for r in sub)+']')
            body.append(f'theorem ok{j} : aligned {batch}')
            body.append('    ['+',\n      '.join('KzLaw.Acts.{act}.«a{article}»'.format(**r) for r in sub)+
                    '] = true := by decide +kernel')
            batches.append(name+'.'+batch)
        body+=[f'end KzLaw.Enumerations.{name}','']
        (out/(name+'.lean')).write_text('\n'.join(body))
    Path('KzLaw/Enumerations.lean').write_text('\n'.join(imports+['','namespace KzLaw.Enumerations',
        'def rows : List Enumeration.Entry := [\n  '+',\n  '.join(batches)+'].flatten',
        'end KzLaw.Enumerations','']))

if __name__=='__main__':
    import coverage
    emit(scan(Path(sys.argv[1]),coverage.main(base=True)))
