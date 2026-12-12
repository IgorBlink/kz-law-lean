"""Partial, source-bound consequences of two special parts. A provision's
entire premise remains a fact to establish, never an inference about a person.
Ranges are projections of the printed alternatives, not sentencing advice."""
import csv,json,re,sys
from pathlib import Path
from collections import Counter,defaultdict
from rules import physical,digest,save
from deadlines import WORDS
from clock_sources import segments

A='K1400000235'
C='K1400000226'
SECTIONS={A:(73,681),C:(99,466)}
# The two article-specific sets have an independent result per subpoint.
SPLIT={(A,'517','3'),(A,'623','')}
TAG=re.compile(r'\b(?:влекут|влеч[её]т|наказыва(?:ется|ются))\s+',re.I)
HEAD={
 'fine':r'штраф(?:ом)?\b','warning':r'предупреждение\b',
 'custody':r'(?:лишением свободы|пожизненным лишением свободы)\b',
 'restriction':r'ограничением свободы\b','correction':r'исправительными работами\b',
 'arrest':r'административный арест\b','service':r'привлечени(?:е|ем) к\b',
 'deprivation':r'лишение\b','suspension':r'приостановление\b',
 'prohibition':r'запрещение\b','expulsion':r'административное выдворение\b'}
MONEY=r'месячн(?:ых расчетных показателей|ого расчетного показателя)'
def clean(s):return s.lower().replace('ё','е').replace('−','–')
SMALL={k:v for k,v in WORDS.items() if v<100 and ' ' not in k}
BIG={'ста':100,'сто':100,'двухсот':200,'двести':200,'трехсот':300,'триста':300,
     'шестьсот':600,'четырехсот':400,'пятисот':500,'шестисот':600,'семисот':700,'восьмисот':800,'девятисот':900}
def number(s):
    if s.isdecimal():return int(s)
    w=s.split()
    def small(ws):
        if not ws:return None
        h=BIG.get(ws[0],0)
        if h:ws=ws[1:]
        if not ws:return h
        if len(ws)==1 and ws[0] in SMALL:return h+SMALL[ws[0]]
        if len(ws)==2 and 20<=SMALL.get(ws[0],0)<=90 and SMALL[ws[0]]%10==0 and 1<=SMALL.get(ws[1],0)<10:
            return h+SMALL[ws[0]]+SMALL[ws[1]]
    th=[i for i,x in enumerate(w) if x in ('тысяч','тысячи','тысячу','тысяча')]
    if not th:return small(w)
    if len(th)>1:return None
    i=th[0]
    m=small(w[:i]) if i else 1
    n=small(w[i+1:]) if i+1<len(w) else 0
    if not m or n is None:return None
    return m*1000+n

WORD=r'(?:'+'|'.join(sorted(set(SMALL)|set(BIG)|{'тысяч','тысячи','тысячу','тысяча'},key=lambda k:(-len(k),k)))+')'
CARD=r'(?:[1-9][0-9]{0,5}|(?:'+WORD+r' ){0,5}'+WORD+')'
SCALE=re.compile(r'в размере (?:[–-] )?(?P<num>'+CARD+r')(?:(?: (?P<unit>'+MONEY+r'))|(?=, (?:(?:а )?на |должностных лиц |среднего предпринимательства |субъектов крупного предпринимательства )))')
ACTORS={
 'person':['физических лиц','физическое лицо','физические лица'],
 'officer':['должностных лиц','должностное лицо','должностные лица'],
 'small':['субъектов малого предпринимательства','субъекты малого предпринимательства'],
 'medium':['среднего предпринимательства','субъектов среднего предпринимательства','субъекты среднего предпринимательства'],
 'large':['субъектов крупного предпринимательства','субъекты крупного предпринимательства'],
 'joined':['субъектов малого предпринимательства или некоммерческие организации',
           'должностных лиц, субъектов малого предпринимательства или некоммерческие организации',
           'должностных лиц, субъектов малого предпринимательства',
           'субъектов малого предпринимательства, некоммерческие организации',
           'субъектов малого предпринимательства и некоммерческие организации'],
 'nonprofit':['некоммерческие организации','некоммерческих организаций'],
 'corporate':['юридических лиц','юридическое лицо','юридические лица']}
def actor(s):
    s=s.strip().rstrip('–- ').strip()
    if not s:return 'general'
    return next((k for k,ls in ACTORS.items() if s in ls),'asWritten')

def admin(text):
    if 'штраф' not in text:return
    if text.startswith('влечет штраф на должностное лицо двадцати пяти месячных расчетных показателей'):
        yield ('fine','officer','должностное лицо','exact',25,25,text.index('двадцати'),text.index('показателей')+11,'direct')
        return
    # Only inherit the final MRP unit through an uninterrupted series.
    # In a mixed percentage clause keep only explicit MRP amounts.
    mixed=bool(re.search(r'процент|кратн',text))
    prev=0
    ms=list(SCALE.finditer(text))
    for j,m in enumerate(ms):
        v=number(m['num'])
        if not v:continue
        if not m['unit']:
            if mixed:continue
            scope=ms[j+1:]
            if not any(u['unit'] for u in scope):continue
            # A following clause might be suspension rather than a fine.
            if any(re.search(r'\b(?:лишени[ея]|месяцев|суток|приостановление)\b',text[w.end():u.start()])
                   for w,u in zip(ms[j:],scope)):continue
        lead=text[prev:m.start()]
        prev=m.end()
        if not j:
            if 'штраф' not in lead:continue
            lead=lead.split('штраф',1)[1].strip()
            lead=re.sub('^на ','',lead)
        else:
            last=list(re.finditer(r', (?:а )?на ',lead))
            if last:lead=lead[last[-1].end():]
            elif lead.startswith(', при превышении от ') and ' тонн' in lead and ' на физических лиц ' in lead:
                lead='физических лиц'
            elif lead.startswith(', ') and actor(lead[2:])!='asWritten':lead=lead[2:]
            else:continue
        if lead.startswith('при превышении допустимых весовых параметров от одного до пяти тонн на физических лиц'):
            lead='физических лиц'
        label=lead.strip().rstrip('–- ').strip()
        yield ('fine',actor(label),label,'exact',v,v,m.start('num'),m.end(), 'direct' if m['unit'] else 'shared')

KIND={r'штрафом':'fine',r'исправительными работами':'correction',
      r'(?:привлечением к )?общественным работам':'service',r'арестом':'arrest',
      r'ограничением свободы':'restriction',r'лишением свободы':'custody'}
TERM_UNIT={'fine':MONEY,'correction':MONEY,'service':r'час(?:ов|а)?','arrest':r'сут(?:ок|ки)',
           'restriction':r'(?:лет|года?)','custody':r'(?:лет|года?)'}
FORM=re.compile('|'.join('(?P<'+v+'>'+k+r')\b' for k,v in KIND.items()))
LIMITS={k:re.compile(r' (?:(?:на срок|сроком|в размере) )?(?:от (?P<lo>'+CARD+r') )?до (?P<hi>'+CARD+r') '+u+r'\b')
        for k,u in TERM_UNIT.items()}
def criminal(text,bilingual=False):
    seen={}
    for m in FORM.finditer(text):
        k=m.lastgroup
        if k=='custody' and text[:m.start()].endswith('пожизненным '):continue
        rel='direct'
        echo={'correction':('fine',' в том же размере'),'custody':('restriction',' на тот же срок')}.get(k)
        if echo and text.startswith(echo[1],m.end()):
            if echo[0] not in seen:continue
            low,high=seen[echo[0]]
            end=m.end()+len(echo[1]);rel='same'
        elif k=='restriction' and text.startswith(' на один год ',m.end()):
            end=m.end()+len(' на один год');low=high=1
        elif k=='fine' and text.startswith(' в размере двухсот месячных расчетных показателей ',m.end()):
            end=m.end()+len(' в размере двухсот месячных расчетных показателей');low=high=200
        else:
            match=LIMITS[k].match(text,m.end())
            if not match:continue
            end=match.end()
            high=number(match['hi'])
            low=number(match['lo']) if match['lo'] else 0
            if not high or low is None or low>high:continue
            # "от трех до семи тысяч" has an implicit multiplier. Leave
            # the whole alternative open unless we have a reviewed second language anchor.
            if 0<low<100 and high>=1000 and k in ('fine','correction'):
                if not bilingual or (low,high)!=(3,7000) or k!='fine':continue
                low=3000;rel='bilingual'
        seen[k]=(low,high)
        yield (k,'general','','exact' if low==high else 'range' if low else 'ceiling',low,high,m.start(),end,rel)

def extract(code,s,bilingual=False):
    t=clean(s)
    assert len(t)==len(s)
    word=TAG.match(t)
    pred=next((k for k,v in HEAD.items() if re.match(v,t[word.end():])),None)
    if not pred:
        assert t[word.end():].startswith('на физических лиц в размере')
        pred='unstated'
    return pred, list(admin(t) if code==A else criminal(t,bilingual))

def locate(law):
    arts={(a['id'],x['num']):(j//300,x) for a in json.load(open('build/acts.json'))
          if a['id'] in SECTIONS for j,x in enumerate(a['arts'])}
    indices=json.load(open('build/indices.json'))
    data=defaultdict(list);previous=None
    with open('build/lines.jsonl') as lines:
        for i,(idx,l) in enumerate(zip(indices,lines,strict=True),1):
            a,n,p,t=json.loads(l)
            if a not in SECTIONS:continue
            if previous!=a:
                path=Path('ru/kodeksy')/(a+'.md')
                where,raw=physical(law/path);previous=a;last=-1
            last=next(j for j in where[t] if j>last)
            lo,hi=SECTIONS[a]
            if not n[0].isdigit() or not lo<=int(n.split('-')[0])<=hi:continue
            part,x=arts[a,n]
            if x['status']!='in-force':continue
            data[a,n].append((i,p,idx,t,raw[last][0]))
    live={k for k,(_,x) in arts.items() if x['status']=='in-force' and k[1][0].isdigit() and
          SECTIONS[k[0]][0]<=int(k[1].split('-')[0])<=SECTIONS[k[0]][1]}
    assert set(data)==live
    for (a,n),rows in data.items():
        shard,x=arts[a,n];found=0
        for j,(i,p,idx,t,line) in enumerate(rows):
            for m in TAG.finditer(t):
                if m.start()>0 and not (a==A and t[m.end():].startswith('штраф')):continue
                real=p;ix=idx;start=j
                head=None
                if (a,n,p) in SPLIT:
                    head=next(k for k,z in enumerate(rows) if z[2]==idx and z[1]==p)
                    start=j-1;_,real,ix,_,_=rows[start]
                    assert real.startswith((p or '0')+'/')
                else:
                    # Part 3 of art. 92-1 attaches the consequence to the
                    # final listed phrase; the condition starts at its parent.
                    if '/' in p:
                        assert (a,n,p)==(A,'92-1','3/2')
                        real='3';ix=next(z[2] for z in rows if z[1]==real)
                    start=next(k for k,z in enumerate(rows) if z[2]==ix and z[1]==real)
                omitted=[z[4] for z in rows[start:j] if z[2]>=0 and x['units'][z[2]][1]=='excluded']
                prefix=[z[3] for z in rows[start:j] if z[4] not in omitted]+[t[:m.start()]]
                if head is not None:prefix.insert(0,rows[head][3])
                guard='\n'.join(prefix).rstrip().rstrip('–−- ').strip()
                assert guard and (ix<0 or x['units'][ix][:2]==[real,'in-force'] and
                         sum(1 for path,status,_ in x['units'] if path==real and status=='in-force')==1)
                result=t[m.start():]
                linked=(a,n,real,line) in ((C,'179','4',3331),(C,'293','2',5787))
                if linked:
                    kk=(law/'kk/kodekster'/f'{C}.md').read_text().splitlines()
                    z=3265 if n=='179' else 5685
                    assert 'от трех до семи тысяч месячных' in result and kk[z-1].startswith('үш мыңнан жеті мың айлық')
                action,bands=extract(a,result,linked)
                found+=1
                yield dict(act=a,article=n,path=real,index=ix,parsed=i,first=rows[start][0],
                    line=line,fromLine=rows[start][4],intro=0 if head is None else rows[head][4],column=m.start(),omitted=" ".join(map(str,omitted)),condition=guard,body=result,
                    sha256=digest(guard+'\n'+result),primary=action,life=int('пожизненным лишением свободы' in result),
                    shard=shard),bands
        assert found,(a,n)

CAP={'person':200,'small':750,'nonprofit':750,'officer':750,'joined':750,'medium':1000,'large':2000}
WIDTH=80

def metrics(block):
    bs=[b for r,x in block for b in x]
    return [len(block),len(bs),sum(b[1] in CAP for b in bs),
        sum(b[0]=='custody' and b[4]*2>b[5] for b in bs),
        sum(b[0]=='custody' and b[4]*4>b[5]*3 for b in bs)]

def entry(r,bs):
    ix=int(r['index'])
    loc=f"""⟨KzLaw.Acts.{r['act']}.«a{r['article']}», "{r['path']}", {f'some {ix}' if ix>=0 else 'none'}⟩"""
    parts=', '.join(f'⟨.{k}, .{a}, .{bound}, {low}, {high}, {start}, {stop}, .{origin}⟩'
                    for k,a,label,bound,low,high,start,stop,origin in bs)
    life='true' if int(r['life']) else 'false'
    return f"""  ⟨{loc}, {r['line']}, 0x{r['sha256']}, {len(r['body'])}, .{r['primary']}, {life}, [{parts}]⟩"""

def render(rows):
    root=Path('KzLaw/Sanctions');root.mkdir(exist_ok=True)
    names=[];stats=[]
    for i in range(0,len(rows),WIDTH):
        block=rows[i:i+WIDTH];name='S'+str(i//WIDTH)
        names.append(name);stats.append(metrics(block))
        imports=sorted({f"import KzLaw.Acts.{r['act']}.S{r['shard']}" for r,x in block})
        code=['import KzLaw.Kernel.Sanctions',*imports,'','namespace KzLaw.Sanctions.'+name,
            'set_option maxHeartbeats 7000000','noncomputable def rules : List Rule := [',
            ',\n'.join(entry(r,x) for r,x in block)+']',
            'theorem checked : rules.all Rule.valid = true := by decide +kernel',
            f'theorem counts : metrics rules = {stats[-1]} := by decide +kernel',
            'end KzLaw.Sanctions.'+name,'']
        (root/(name+'.lean')).write_text('\n'.join(code))
    code=['import KzLaw.Sanctions.'+k for k in names]+['','namespace KzLaw.Sanctions','set_option maxRecDepth 6000',
          'noncomputable def groups := ['+', '.join(k+'.rules' for k in names)+']',
          'theorem verified : groups.all (fun xs => xs.all Rule.valid) = true := by',
          '  simp only [groups,List.all_nil,List.all_cons,Bool.and_self,'+', '.join(k+'.checked' for k in names)+']',
          'def sumStats (xs : List (List Nat)) := (List.range 5).map fun j => (xs.map fun v => v[j]?.getD 0).sum',
          f'theorem totals : sumStats (groups.map metrics) = {metrics(rows)} := by',
          '  simp only [groups,List.map_cons,List.map_nil,'+', '.join(k+'.counts' for k in names)+']',
          '  decide +kernel','end KzLaw.Sanctions','']
    Path('KzLaw/Sanctions.lean').write_text('\n'.join(code))

def match(rows,lex):
    with open('results/source_index.csv') as f:files={r['act']:r['file'] for r in csv.DictReader(f)}
    assert not files[A]
    folder=(lex/files[C]).parent
    by=defaultdict(list)
    for f in sorted(folder.glob('*.md')):
        for n,start,_,ls in segments(f):
            by[n].append((f.relative_to(lex).as_posix(),start,ls))
    for r,b in rows:
        key='notIndexed' if r['act']==A else 'absent'
        file=ix=''
        if r['act']==C:
            hits=[]
            guard=r['condition'].split('\n')
            for path,first,ls in by[r['article']]:
                key='unmatched'
                for j,t in enumerate(ls):
                    if t!=r['body']:continue
                    sub=ls[max(j-len(guard),0):j]
                    pair=bool(sub) and sub[:-1]==guard[:-1] and sub[-1].rstrip().rstrip('–−- ').strip()==guard[-1]
                    hits.append((path,first+j,pair))
            strong=[v for v in hits if v[2]]
            if len(strong)==1:
                file,ix,_=strong[0];key='both'
            elif len(hits)==1:
                file,ix,_=hits[0];key='resultOnly'
            elif hits:key='ambiguous'
        r.update(match=key,second=file,secondLine=ix)

def main(law,lex):
    rows=list(locate(law));match(rows,lex)
    assert len({(r['act'],r['article'],r['index']) for r,x in rows})==len(rows)
    flat=[]
    for i,(r,x) in enumerate(rows):
        r.update(module='S'+str(i//WIDTH),offset=i%WIDTH)
        for j,t in enumerate(x):
            k,a,label,bound,l,h,begin,end,origin=t
            flat.append([i,j,*t,CAP.get(a,''),r['body'][begin:end]])
    save('sanctions',' '.join(rows[0][0]),(r.values() for r,x in rows))
    save('penalties','rule slot kind actor label bound low high start stop origin cap words',flat)
    render(rows)
    stats={'metrics':metrics(rows),'alternatives':dict(Counter(t[2] for t in flat)),
           'articleCount':len({(r['act'],r['article']) for r,x in rows}),
           'byCode':dict(Counter(r['act'] for r,x in rows)),
           'matching':dict(Counter(r['match'] for r,x in rows)),
           'numbered':sum(r['index']>=0 for r,x in rows),
           'numeric':sum(bool(x) for r,x in rows)}
    print(stats)
    Path('results/sanctions.json').write_text(json.dumps(stats,indent=1)+'\n')

if __name__=='__main__':main(*map(Path,sys.argv[1:]))
