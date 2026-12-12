"""Bound exception phrases to a source line, without inferring their legal scope."""
from collections import Counter,defaultdict
from pathlib import Path
import re,sys,json
from catalog import verify,write,LAW
from rules import physical,digest
from ballot_rules import address
from parallel import indexed

CUE=re.compile(r'\b(?:за исключением|кроме|исключая)\b',re.I)
POINT=re.compile(r'^\d+(?:-\d+)*[.)]\s+')
# A closing parenthesis in a numbered citation is not a grouping delimiter.
LABEL=re.compile(r'\b\d+(?:-\d+)*$')
BRIDGE=re.compile(r'^(?:котор\w+|указанн\w*|предусмотренн\w*|установленн\w*|определенн\w*|связанн\w*|осуществляющ\w*|являющ\w*|относящ\w*|содержащ\w*|зарегистрированн\w*|подлежащ\w*|предоставля\w*|расположенн\w*|действующ\w*|производим\w*|производящ\w*|находящ\w*|приведен\w*|в том числе|когда|где|если|за которые|предназначенн\w*)\b',re.I)
VERB=re.compile(r'\b(?:вправе|может|могут|должен|должн[аоы]|обязан[аоы]?|запрещено|необходимо|надлежит|подлеж[иа]т|[а-яё]{3,}(?:[ауяюе]тся|[аи]тся|[яаеую]т|ют|ут))\b',re.I)
COORD=re.compile(r'^(?:а|и|с|или|либо|но|также|то есть|а также|а равно|включая|равно как|за исключением|кроме|исключая)\b',re.I)
OTHER=re.compile(r'^(?:того|этого|как|тех же|помимо этого)\b',re.I)
# The exact nested class occurs inside the overmarking test in Article 43.
LOCAL='голосования при выборах членов иных, кроме маслихатов, органов местного самоуправления'

def parens(t):
    """Return matching pairs and a mask with quoted titles and parentheses removed."""
    stack=[];pairs={};q='';blank=list(t)
    for i,ch in enumerate(t):
        if q:
            blank[i]=' '
            if ch==q:q=''
            continue
        if ch in '"«':
            q='"' if ch=='"' else '»'
            blank[i]=' ';continue
        if ch=='(':
            stack.append(i)
        elif ch==')' and not LABEL.search(t[max(0,i-14):i]):
            if not stack:return None
            pairs[stack.pop()]=i;blank[i]=' '
        if stack:blank[i]=' '
    return None if stack or q else (pairs,''.join(blank))

def read(t,m):
    after=m.end()
    start=after+1
    point=POINT.match(t)
    lo=point.end() if point else 0
    if t[after:start]!=' ' or not t[start:].strip():return 'unfinished'
    if OTHER.match(t[start:]):return 'discourse'
    if len(t)>2500:return 'length'
    structure=parens(t)
    if not structure:return 'unbalanced'
    pairs,blank=structure
    left=m.start()
    if left-1 in pairs:
        # Take the complete parenthetical, including its subordinate clauses.
        a,b=left-1,pairs[left-1]
        if CUE.search(t,start,b):return 'compound'
        if not t[lo:a].strip():return 'head'
        return 'bracket',lo,a,start,b,b+1,len(t),0,0
    if blank[left]==' ':return 'embedded'
    if t[max(0,left-2):left]!=', ':return 'placement'
    # Only delimiters outside quoted titles and parentheses are structural.
    breaks=list(re.finditer(r'(?<!\d)[.;]\s+(?=[А-ЯЁ])',blank[lo:left]))
    if breaks:lo+=breaks[-1].end()
    end=next((r.start() for r in re.compile(r'[.;:](?=\s|$)').finditer(blank,start)),len(t))
    if end==len(t) or end<=start or not t[lo:left-2].strip():return 'unfinished'
    if t[start:end].lower()==LOCAL:
        nested=t.index('кроме маслихатов',start,end)+len('кроме ')
        return 'nested',lo,left-2,start,end,end,end,nested,nested+len('маслихатов')
    if CUE.search(blank,lo,left) or CUE.search(blank,start,end):return 'compound'
    commas=[m.start() for m in re.compile(r', ').finditer(blank,start,end)]
    if not commas:
        if VERB.search(blank,start,end) and not re.match(r'^(?:случа[яе]\w*|когда)\b',t[start:end],re.I):
            return 'possiblePredicate'
        return 'tail',lo,left-2,start,end,end,end,0,0
    if len(commas)>1:return 'manyCuts'
    j=commas[0]
    continuation=blank[j+2:end]
    if BRIDGE.match(continuation):
        if VERB.search(continuation) and not re.match(r'^(?:когда|котор\w+|если)\b',continuation,re.I):
            return 'uncertainEnd'
        return 'expanded',lo,left-2,start,end,end,end,0,0
    if COORD.match(continuation) or not VERB.search(continuation):return 'uncertainEnd'
    if VERB.search(blank,start,j):return 'possiblePredicate'
    return 'middle',lo,left-2,start,j,j+2,end,0,0

def parse(t,m):
    part=read(t,m)
    if isinstance(part,str):return part
    kind,l,h,a,b,c,d,x,y=part
    root=t[l:h].strip()
    if len(root)<2 or root.endswith((',',':','-','–','(')):return 'root'
    if b<=a or not t[a:b].strip() or t[a:b].endswith((',','-','–',':')):return 'unfinished'
    if re.search(r'\b(?:за|из|для|от|по|и|или|либо|кроме|при|без|у|к|до|с|в|на)\s*$',t[a:b],re.I):return 'unfinished'
    return part

def scan(law):
    files={(lang,p.stem):p for lang in ('ru','kk') for p in (law/lang).rglob('*.md')}
    arts={(a['id'],x['num']):(j//300,x,Counter(p for p,s,_ in x['units'] if s=='in-force'))
          for a in json.load(open('build/acts.json')) if a['status']=='in-force'
          for j,x in enumerate(a['arts'])}
    context=defaultdict(list);candidates=defaultdict(list)
    with open('build/lines.jsonl') as f:
        for i,(line,k) in enumerate(zip(f,json.load(open('build/indices.json')),strict=True),1):
            a,n,p,t=json.loads(line)
            shard,art,counts=arts[a,n]
            context[a,n].append((i,t))
            if k<0 or art['status']!='in-force' or art['units'][k][1]!='in-force' or not CUE.search(t):continue
            assert p==art['units'][k][0]
            candidates[a].append((n,p,k,i,shard,t,counts[p]>1))
    rules=[];hold=[]
    for a,items in candidates.items():
        f=files['ru',a];src=physical(f)
        ru=indexed(f,'ru')
        kk=indexed(files['kk',a],'kk') if ('kk',a) in files else {}
        for n,p,k,i,shard,t,repeated in items:
            exact=ru.get((n,p),[None,''])[1]==t
            try:l=ru[n,p][0] if exact else address(src,context[a,n],i)
            except ValueError:l=0
            q,u=kk.get((n,p),(0,'')) if exact and not repeated else (0,'')
            for m in CUE.finditer(t):
                base=dict(act=a,article=n,path=p,index=k,parsed=i,line=l,cue=m.start(),after=m.end(),
                    kkLine=q,sha256=digest(t),kkHash=digest(u) if q else '')
                item='repeated' if repeated else 'unlocated' if not l else parse(t,m)
                if isinstance(item,str):
                    hold.append(dict(**base,reason=item));continue
                kind,lo,end,start,stop,r,s,x,y=item
                base.update(kind=kind,lo=lo,end=end,start=start,stop=stop,right=r,last=s,inner=x,until=y,
                   exclusionHash=digest(t[start:stop]),surroundHash=digest(t[lo:end]+'|'+t[r:s]),
                   shard=shard)
                key=digest('|'.join(map(str,base.values())))
                rules.append(dict(id=len(rules),key=key,**base))
    assert len({r['key'] for r in rules})==len(rules)
    write('carveouts',rules);write('carveout_review',hold)
    write('carveout_files',[dict(act=a,ru=files['ru',a].relative_to(law).as_posix(),
        kk=files['kk',a].relative_to(law).as_posix() if ('kk',a) in files else '')
        for a in sorted(candidates)])
    print('Scope',len(candidates),'accepted',len(rules),'held',len(hold),'acts',len({r['act'] for r in rules}),
          'sites',len({(r['act'],r['article'],r['index']) for r in rules}),
          'paired',sum(bool(r['kkLine']) for r in rules),Counter(r['kind'] for r in rules))
    print('Deferred',Counter(r['reason'] for r in hold))
    return rules

def emit(records):
    batches=[];imports=[]
    for part,i in enumerate(range(0,len(records),450)):
        rows=records[i:i+450]
        name=f'C{part}'
        imports.append('import KzLaw.Carveouts.'+name)
        acts=sorted({(r['act'],r['shard']) for r in rows})
        body=['-- Generated by tools/carveouts.py','import KzLaw.Kernel.Carveout']
        body.extend(f'import KzLaw.Acts.{a}.S{j}' for a,j in acts)
        body+=['',f'namespace KzLaw.Carveouts.{name}','open KzLaw.Carveout','set_option maxHeartbeats 5500000']
        for j,k in enumerate(range(0,len(rows),45)):
            sub=rows[k:k+45];batch=f'b{j}'
            body.append('def '+batch+' : List Entry := [')
            body.append(',\n'.join('  ⟨"{act}", "{article}", "{path}", {index}, 0x{key}, {line}, {lo}, {end}, {cue}, {after}, {start}, {stop}, {right}, {last}, {inner}, {until}, .{kind}⟩'.format(**r) for r in sub)+']')
            body.append(f'theorem ok{j} : aligned {batch}')
            body.append('    (['+',\n      '.join('⟨KzLaw.Acts.{act}.«a{article}», "{path}", some {index}⟩'.format(**r) for r in sub)+
                    '] : List Loc) = true := by decide +kernel')
            batches.append(name+'.'+batch)
        body+=[f'end KzLaw.Carveouts.{name}','']
        f=Path('KzLaw/Carveouts',name+'.lean')
        f.parent.mkdir(exist_ok=True)
        f.write_text('\n'.join(body))
    Path('KzLaw/Carveouts.lean').write_text('\n'.join(imports+['','namespace KzLaw.Carveouts',
        'def clauses : List Carveout.Entry := [\n  '+',\n  '.join(batches)+'].flatten',
        'end KzLaw.Carveouts','']))
    print('Batches',len(batches))

if __name__=='__main__':
    law=Path(sys.argv[1]);verify(law,LAW)
    emit(scan(law))
