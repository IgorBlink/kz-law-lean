"""Signed procedural predicates in numbered provisions. A whole-clause
reading includes the full qualifiers and requires independent confirmation."""
from collections import Counter,defaultdict
from pathlib import Path
import re,sys,json
from catalog import verify,write,LAW
from rules import physical,digest
from ballot_rules import address
from parallel import indexed
from carveouts import parens

# Keep distinct actions separate even if they often occur in one transaction.
WORDS={
    'apply':'применяется применяются распространяется распространяются',
    'requirement':'требуется требуются',
    'admissible':'допускается допускаются разрешается разрешаются',
    'perform':'осуществляется осуществляются производится производятся',
    'conduct':'проводится проводятся',
    'determine':'определяется определяются',
    'set':'устанавливается устанавливаются',
    'approve':'утверждается утверждаются',
    'issue':'выдается выдаются выдаётся',
    'file':'подается подаются подаётся',
    'submit':'представляется представляются',
    'provide':'предоставляется предоставляются',
    'register':'регистрируется регистрируются',
    'send':'направляется направляются высылается высылаются',
    'review':'рассматривается рассматриваются',
    'adopt':'принимается принимаются',
    'sign':'подписывается подписываются',
    'notify':'уведомляется уведомляются извещается извещаются',
    'record':'фиксируется фиксируются',
    'indicate':'указывается указываются',
    'compile':'составляется составляются',
    'formalize':'оформляется оформляются',
    'publish':'публикуется публикуются опубликовывается опубликовываются',
    'enter':'вносится вносятся',
    'include':'включается включаются',
    'exclude':'исключается исключаются',
    'pay':'выплачивается выплачиваются уплачивается уплачиваются',
    'returnItem':'возвращается возвращаются',
    'reimburse':'возмещается возмещаются',
    'charge':'взимается взимаются',
    'assess':'начисляется начисляются',
    'calculate':'исчисляется исчисляются рассчитывается рассчитываются',
    'retain':'удерживается удерживаются',
    'credit':'засчитывается засчитываются',
    'account':'учитывается учитываются',
    'suspend':'приостанавливается приостанавливаются',
    'resume':'возобновляется возобновляются',
    'extend':'продлевается продлеваются',
    'terminate':'прекращается прекращаются',
    'cancel':'отменяется отменяются аннулируется аннулируются'}
VERBS={w:k for k,s in WORDS.items() for w in s.split()}
TRIGGER=re.compile(r'\b(?:(не) )?('+'|'.join(VERBS)+r')\b',re.I)
POINT=re.compile(r'^\d+(?:-\d+)*[.)]\s+')
SPLIT=re.compile(r'(?<=[.;]) +(?=[А-ЯЁ])')
LIMIT=re.compile(r'\bне (?:чаще|реже|ранее|позднее|более|менее|позже|раньше)\b',re.I)
COMPLEX=re.compile(r'\b(?:если|когда|либо|котор[а-яё]*|чтобы|поскольку|при условии|за исключением|кроме|в случае если|несмотря на|при отсутствии|при наличии|в случаях|если только|исключая|независимо от|в зависимости от)\b',re.I)
OTHER=re.compile(r'\b(?:должен|должн[оыа]|вправе|может|могут|обязан[оыа]?|необходимо|надлежит|запрещено|явля[ею]тся|подлеж[иа]т|предусмотрено|име[ею]т|[а-яё-]{3,}(?:[аеуюяи]тся|ает|яют|яет|ают|ует|уют|ходит|влечет))\b',re.I)
PREFIX=re.compile(r'(?:(?:в случае,? )?если |при условии, что )',re.I)
SUFFIX=re.compile(r', (?:(?:в случае,? )?если |при условии, что |за исключением |кроме )',re.I)
HIDDEN=re.compile(r'\b(?:что|ли|то есть|изложить|считать|установить|дополнить|в редакции|в следующей редакции|следующего содержания|вместо|вопрос о том)\b',re.I)
STOP=re.compile(r'\b(?:и|или|либо|а|также|но|не|как|что|для|от|при|во?|на|к|из|с|по|включая|без|за|только|кроме|чем|со)$',re.I)

def parse(t,m):
    if len(t)>3000:return 'length'
    h=POINT.match(t)
    first=h.end() if h else 0
    ranges=[(q.start(),q.end()) for q in SPLIT.finditer(t,first)]
    a=max([first]+[v for u,v in ranges if v<=m.start()])
    b=min([len(t)]+[u for u,v in ranges if u>m.end()])
    if a>m.start() or t[b-1] not in '.;':return 'unfinished'
    b-=1
    if len(t[a:b])>800:return 'length'
    s=t[a:b];structure=parens(s)
    if not structure:return 'unbalanced'
    _,mask=structure
    if not mask[m.start()-a:m.end()-a].strip():return 'embedded'
    if re.search(r'[;:!?«»"<>]|(?<!\d)\.|\.(?!\d)',s):return 'punctuation'
    if len(list(TRIGGER.finditer(s)))!=1:return 'several'
    # Keep operands intact. Only explicit boundaries may introduce a test.
    l,r=a,b
    u=v=0;mode='context'
    pref=PREFIX.match(mask)
    suff=list(SUFFIX.finditer(mask))
    if pref:
        cuts=[c for c in re.compile(', ').finditer(mask,pref.end()) if c.start()<m.start()-a]
        if len(cuts)!=1 or suff:return 'ambiguousGuard'
        u=a+pref.end();v=a+cuts[0].start();l=v+2
        if t[l:l+3].lower()=='то ':l+=3
        mode='when'
    elif len(suff)==1 and a+suff[0].start()>m.end():
        g=suff[0];u=a+g.end();v=b;r=a+g.start()
        mode='unless' if g[0].lower() in [', кроме ',', за исключением '] else 'when'
    elif suff:return 'ambiguousGuard'
    if mode!='context':
        if ',' in mask[u-a:v-a] or COMPLEX.search(mask[u-a:v-a]) or v-u<4:return 'ambiguousGuard'
    body=mask[l-a:r-a]
    if COMPLEX.search(body) or HIDDEN.search(body) or OTHER.search(mask,m.end()-a,r-a) or OTHER.search(mask,l-a,m.start()-a):return 'scope'
    if LIMIT.search(body):
        if mode!='context' or len(LIMIT.findall(body))!=1:return 'ambiguousGuard'
        mode='limit'
    left=t[l:m.start()].strip();right=t[m.end():r].strip()
    if not left and not right:return 'missing'
    if left and (t[m.start()-1]!=' ' or STOP.search(left)):return 'modifier'
    if right and (t[m.end()]!=' ' or re.match(r'^(?:не только|не в|не на|не по|ли|что|либо|и|а|или|но)\b',right,re.I)):return 'modifier'
    if left.endswith(',') and not (left.count(',')==2 and re.search(r', [а-яё-]+(?:щ[а-яё]+|нн[а-яё]+) ',left,re.I)):return 'interrupted'
    if not re.search('[А-Яа-яЁё]',left+right) or STOP.search(t[l:r]) or re.search(r'\b(?:либо|но|однако|хотя|не только)\b',body,re.I):return 'coordination'
    if re.search(r'\bне +$',t[l:m.start()],re.I) or re.search(r'\bне\s+(?!чаще|реже|ранее|позднее|более|менее|позже|раньше)',mask[m.end()-a:r-a],re.I):return 'negation'
    if len(left+right)<4 or ' - ' in body or ' – ' in body or body.endswith((',',':','-','–')):return 'boundary'
    return mode,a,b,l,r,u,v


# These forms mark comparable finite verbs. Subject, date, legal object
# and scope of negation still have to be compared for every such pair.
STEMS={
 'apply':'қолданыл|тарал','requirement':'талап етіл','admissible':'жол беріл|рұқсат етіл',
 'perform':'жүзеге асырыл|жүргізіл','conduct':'жүргізіл|өткізіл','determine':'айқындал|анықтал',
 'set':'белгілен','approve':'бекітіл','issue':'беріл','file':'беріл','submit':'ұсыныл|беріл',
 'provide':'беріл|ұсыныл','register':'тіркел','send':'жіберіл|жолдан','review':'қарал',
 'adopt':'қабылдан','sign':'қол қойыл','notify':'хабарлан','record':'тіркел','indicate':'көрсетіл',
 'compile':'жасал','formalize':'ресімдел','publish':'жариялан','enter':'енгізіл',
 'include':'енгізіл|қосыл','exclude':'алып тастал','pay':'төлен','returnItem':'қайтарыл',
 'reimburse':'өтел','charge':'алын','assess':'есептел','calculate':'есептел','retain':'ұстал',
 'credit':'есепке алын','account':'ескеріл|есепке алын','suspend':'тоқтатыла тұр','resume':'қайта бастал',
 'extend':'ұзартыл','terminate':'тоқтатыл','cancel':'күші жойыл'}
KK={k:re.compile(r'\b(?:'+stems+r')((?:ады|еді)|[мпб](?:айды|ейді))\b',re.I) for k,stems in STEMS.items()}
def pair(verb,t):
    ms=list(KK[verb].finditer(t.replace('i','і')))
    if len(ms)!=1:return '',0,0
    m=ms[0]
    return ('negative' if len(m[1])==5 else 'positive'),m.start(),m.end()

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
            if k<0 or x['status']!='in-force' or x['units'][k][1]!='in-force' or not TRIGGER.search(t):continue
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
            for m in TRIGGER.finditer(t):
                kind=VERBS[m[2].lower()];sign='negative' if m[1] else 'positive'
                base=dict(act=a,article=n,path=p,index=k,parsed=i,line=line,cue=m.start(),after=m.end(),kind=kind,sign=sign)
                parsed='repeated' if repeated else 'unlocated' if not line else parse(t,m)
                if isinstance(parsed,str):
                    held.append(dict(**base,reason=parsed))
                    continue
                guard,first,last,lo,end,u,v=parsed
                ks,ka,kb=pair(kind,other) if len(list(TRIGGER.finditer(t)))==1 else ('',0,0)
                base.update(guard=guard,first=first,last=last,lo=lo,end=end,start=u,stop=v,
                  sha256=digest(t),clauseHash=digest(t[lo:end]),testHash=digest(t[u:v]) if v else '',
                  kkLine=q,kkHash=digest(other) if q else '',kkSign=ks,kkStart=ka,kkEnd=kb,shard=shard)
                key=digest('|'.join(map(str,base.values())))
                rules.append(dict(id=len(rules),key=key,**base))
    assert len({r['key'] for r in rules})==len(rules)
    write('procedures',rules);write('procedure_review',held);write('procedure_files',paths)
    print('Predicates',len(rules),'deferred',len(held),'acts',len({r['act'] for r in rules}),
      'positions',len({(r['act'],r['article'],r['index']) for r in rules}),'paired',sum(bool(r['kkSign']) for r in rules))
    print(Counter(r['guard'] for r in rules),Counter(r['sign'] for r in rules),Counter(r['reason'] for r in held))
    return rules

def emit(records):
    batches=[];imports=[]
    for part,i in enumerate(range(0,len(records),450)):
        rows=records[i:i+450]
        name=f'P{part}'
        imports.append('import KzLaw.Procedures.'+name)
        acts=sorted({(r['act'],r['shard']) for r in rows})
        body=['-- Generated by tools/procedures.py','import KzLaw.Kernel.Procedure']
        body.extend(f'import KzLaw.Acts.{a}.S{j}' for a,j in acts)
        body+=['',f'namespace KzLaw.Procedures.{name}','open KzLaw.Procedure','set_option maxHeartbeats 5500000']
        for j,k in enumerate(range(0,len(rows),45)):
            sub=rows[k:k+45];batch=f'b{j}'
            body.append('def '+batch+' : List Entry := [')
            body.append(',\n'.join('  ⟨"{act}", "{article}", "{path}", {index}, 0x{key}, {line}, {first}, {last}, {lo}, {end}, {cue}, {after}, {start}, {stop}, .«{kind}», .{sign}, .«{guard}»⟩'.format(**r) for r in sub)+']')
            body.append(f'theorem ok{j} : aligned {batch}')
            body.append('    (['+',\n      '.join('⟨KzLaw.Acts.{act}.«a{article}», "{path}", some {index}⟩'.format(**r) for r in sub)+
                    '] : List Loc) = true := by decide +kernel')
            batches.append(name+'.'+batch)
        body+=[f'end KzLaw.Procedures.{name}','']
        f=Path('KzLaw/Procedures',name+'.lean')
        f.parent.mkdir(exist_ok=True)
        f.write_text('\n'.join(body))
    Path('KzLaw/Procedures.lean').write_text('\n'.join(imports+['','namespace KzLaw.Procedures',
        'def clauses : List Procedure.Entry := [\n  '+',\n  '.join(batches)+'].flatten',
        'end KzLaw.Procedures','']))
    print('Batches',len(batches))


if __name__=='__main__':
    law=Path(sys.argv[1]);verify(law,LAW)
    emit(scan(law))
