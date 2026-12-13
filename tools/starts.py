"""Bind opening clauses to the original article structures. Date computations
are conditional. Never assign a date to an entire act from a special provision."""
import json,re,sys
from pathlib import Path
from collections import Counter,defaultdict
from datetime import date
from catalog import LAW,verify,write
from age_sources import norm,open_rows
from rules import digest
from effects import read

N=r'\d+(?:-\d+)*'
SEP=r'(?:,\s+|\s+и\s+)'
def listing(num):return rf'{num}(?:{SEP}{num})*'
NUMS=listing(N)
KIDS=listing(N+r'\)')
GROUP=rf'(?:(?:подпункта|подпунктов)\s+{KIDS}(?: пункта {N})?|(?:пункта|пунктов) {NUMS})'
PART=re.compile(rf'(?P<groups>(?:{GROUP}{SEP})*{GROUP}) статьи (?P<article>{N})|'
                rf'(?P<form>статьи|статей|главы|глав)\s+(?P<articles>{NUMS}(?: [–—] {N})?)')
SPECIAL=re.compile(r'(.+?), котор(?:ая|ый|ые|ое) ввод(?:ит|ят)ся в действие (.+)')
START=re.compile(r'^(?:\d+\. )?(?:настоящий (?:конституционный )?закон|конституция республики казахстан, принятая на республиканском референдуме,) вступает в силу (.+)')
EXTRA='Z070000310_'
SPLIT='Z970000201_'
HEAD='Z060000113_'

def scope(text,chapters):
    """Reject a whole selector if any token, unit hierarchy or range is unsupported."""
    rest=re.sub(r' настоящего (?:закона|кодекса)$','',text.lower())
    targets=[]
    while rest:
        m=PART.match(rest)
        if not m:return []
        if m['article']:
            a=m['article']
            for g in re.finditer(GROUP,m['groups']):
                v=g[0]
                if v.startswith('под'):
                    parent=re.search(rf' пункта ({N})$',v)
                    targets.extend((a,(parent[1] if parent else '0')+'/'+q) for q in re.findall(rf'({N})\)',v))
                else:targets.extend((a,p) for p in re.findall(N,v))
        else:
            nums=re.findall(N,m['articles'])
            if re.search('[–—]',m['articles']):
                if not all(v.isdigit() for v in nums):return []
                a,b=map(int,nums[-2:])
                if not a<b<=a+100:return []
                nums=nums[:-2]+[str(i) for i in range(a,b+1)]
            for n in nums:
                if m['form'].startswith('гл'):
                    if not chapters.get(n):return []
                    targets.extend((a,'') for a in chapters[n])
                else:targets.append((n,''))
        rest=rest[m.end():]
        if rest:
            sep=re.match(SEP,rest)
            if not sep or sep.end()==len(rest):return []
            rest=rest[sep.end():]
    return targets if len(set(targets))==len(targets) else []

def explicit(text,chapters):
    text=re.sub(r'^\d+(?:-\d+)*\)\s+','',text.lower().replace('ё','е'))
    m=SPECIAL.fullmatch(text)
    if not m:return 'wording',None
    rule=read(m[2])
    if not rule or rule[2] not in ('.',';') or rule[0]=='signing':return 'timing',None
    ns=scope(m[1],chapters)
    if not ns:return 'selector',None
    return '',(rule[0],rule[1],ns)

def collect(law):
    verify(law,LAW)
    acts={a['id']:a for a in json.loads(Path('build/acts.json').read_text()) if a['status']=='in-force'}
    clauses={x['act']:x for x in open_rows('commencement')}
    paths={p.stem:p for p in (law/'ru').rglob('*.md') if p.stem in acts}
    allrows=defaultdict(list)
    with open('build/lines.jsonl') as f:
        for j,(line,i) in enumerate(zip(f,json.loads(Path('build/indices.json').read_text()),strict=True),1):
            a,n,p,t=json.loads(line)
            if a in acts:allrows[a].append((n,p,i,j,norm(t)))
    rows=[];inventory=[];deferred=[]
    # Keep existing public rule IDs stable. A paragraph originally indexed as 25(2)
    # also contains item 3 and Article 26. Verify that span before admitting the rule.
    merged='Z000000134_'
    for a in sorted(acts,key=lambda x:(x==merged,x)):
        arts={x['num']:x for x in acts[a]['arts'] if x['status']=='in-force'}
        chapters=defaultdict(list)
        for n,x in arts.items():
            if x['chapter']:chapters[x['chapter']].append(n)
        def locate(n,p):
            if n not in arts:return None
            if not p:return -1
            ns=[i for i,(q,s,_) in enumerate(arts[n]['units']) if s=='in-force' and q==p]
            return ns[0] if len(ns)==1 else None
        c=clauses[a];raw=[norm(t.lstrip('# ')) for t in paths[a].read_text().splitlines()]
        form='';general=''
        if c['status']=='candidate':
            number=int(c['line']);body=raw[number-1]
            if a==HEAD:
                assert body=='Статья 22. '+arts['22']['heading']
                loc=('22','',-1,0,body)
            else:loc,=[x for x in allrows[a] if x[-1]==body]
            kind,arg,qualified=c['kind'],c['argument'],int(c['qualified'])
            form='catalog';general=c['proof']
        elif a==merged:
            from clemency_sources import split_tail
            pin,=[r for r in open_rows('clemency_sources') if r['act']==a and r['language']=='ru' and r['article']=='26']
            number=int(pin['line'])
            body=raw[number-1]
            lo,hi=split_tail(body)[26,0]
            assert (lo,hi)==(int(pin['first']),int(pin['last']))
            assert digest(body[lo:hi])==pin['textHash']
            assert body[lo:hi]=='Статья 26. Настоящий Закон вводится в действие со дня опубликования.'
            loc,=[x for x in allrows[a] if x[0:2]==('25','0/2') and x[-1]==body]
            form='embedded';kind,arg,qualified='publication','',0
        elif a==SPLIT:
            number=int(c['line']);body=raw[number-1]+' '+raw[number+1]
            assert not raw[number] and body=='Статья 43. Настоящий Закон вводится в действие с 1 января 1998 года.'
            assert raw[number-1]=='Статья 43. '+arts['43']['heading']
            loc=('43','',-1,0,body);form='split';kind,arg,qualified='fixed','1998-01-01',0
        else:
            more=[]
            for entry in allrows[a]:
                t=entry[-1].lower()
                m=START.match(t)
                if m:
                    r=read(m[1])
                    if r:more.append((entry,r,'entry'))
                if a==EXTRA and t=='1. настоящий закон вводится в действие по истечении десяти календарных дней после его официального опубликования.':
                    more.append((entry,('afterDays','10','.'),'after'))
            if more:
                (loc,(kind,arg,suffix),form),=more
                body=loc[-1]
                if a=='Z940005000_':
                    assert loc[0]=='15' and raw[78]=='15. '+body
                    number=79
                else:number,=[j for j,t in enumerate(raw,1) if t==body]
                qualified=int(suffix!='.')
            else:
                inventory.append(dict(act=a,form='fromDateReview' if c['status']=='unparsed' else 'unmatched',
                                      general='',qualified='',special=0,unresolved=0))
                continue
        def add(pos,line,k,val,part=None):
            n,p,idx,j,t=pos
            assert locate(n,p)==idx,(a,n,p,idx)
            target,path,dst=part or ('','','')
            key=digest(json.dumps([a,n,p,idx,line,t,k,val,qualified,target,path,dst],ensure_ascii=False))
            rows.append(dict(id=len(rows),act=a,article=n,path=p,index=idx,parsed=j,file=paths[a].relative_to(law),
                             line=line,sha256=digest(t),kind=k,argument=val,qualified=qualified,form='exception' if part else form,
                             target=target,targetPath=path,targetIndex=dst,key=key,proof='' if part else general,
                             offset=c['offset'] if not part and general else ''))
        first=len(rows);before=len(deferred)
        add(loc,number,kind,arg)
        w=body.lower()
        if 'за исключением' in w:
            tail=body[w.index('за исключением')+len('за исключением'):].strip()
            pieces=[]
            if tail==':':
                line=number
                for other in allrows[a]:
                    n,p,idx,j,t=other
                    if j<=loc[3]:continue
                    if n!=loc[0] or re.match(r'^\d+(?:-\d+)*\.\s',t) or t.startswith('|'):break
                    if re.match(r'^(?:президент|глава |раздел )',t.lower()):break
                    if locate(n,p)!=idx:continue
                    match=next((i for i in range(line,len(raw)) if raw[i]==t),None)
                    if match is None:
                        deferred.append(dict(act=a,article=n,path=p,parsed=j,reason='line',sha256=digest(t)))
                        continue
                    line=match+1
                    pieces.append((other,line,t))
            elif tail:pieces.append((loc,number,tail))
            else:pieces=[]
            for pos,line,selection in pieces:
                reason,rule=explicit(selection,chapters)
                if rule:
                    k,val,ns=rule
                    qs=[(n,p,locate(n,p)) for n,p in ns]
                    if any(idx is None for n,p,idx in qs):reason='address'
                    else:
                        for target in qs:add(pos,line,k,val,target)
                if reason:deferred.append(dict(act=a,article=pos[0],path=pos[1],parsed=pos[3],
                                                reason=reason,sha256=digest(pos[4])))
        inventory.append(dict(act=a,form=form,general=first,qualified=qualified,special=len(rows)-first-1,
                              unresolved=len(deferred)-before))
    assert len({r['key'] for r in rows})==len(rows)
    print('Opening forms',Counter(x['form'] for x in inventory),'targets',Counter(x['kind'] for x in rows if x['target']),
          'review',Counter(x['reason'] for x in deferred))
    return rows,sorted(inventory,key=lambda r:r["act"]),deferred


def hierarchy(law):
    """Compare the legacy chapter carry-over against explicit section headings."""
    acts={a['id']:a for a in json.loads(Path('build/acts.json').read_text()) if a['status']=='in-force'}
    paths={p.stem:p for p in (law/'ru').rglob('*.md') if p.stem in acts}
    out=[]
    for a in sorted(acts):
        current='';reset=None
        units={x['num']:x['chapter'] for x in acts[a]['arts']}
        saved=set()
        for i,t in enumerate(paths[a].read_text().splitlines(),1):
            ch=re.match(r'^#+\s*Глава\s+(\d+(?:-\d+)*)',t)
            sec=re.match(r'^#+\s*Раздел\s+(\d+(?:-\d+)*)\.',t,re.I)
            if ch:current=ch[1];reset=None
            if sec and current:reset=(i,sec[1],digest(t))
            n=re.match(r'^(?:#+\s*)?[СC]татья\s+(\d+(?:-\d+)*)\.',t)
            if reset and n and n[1] in units and n[1] not in saved:
                if units[n[1]]:continue
                saved.add(n[1])
                out.append(dict(act=a,article=n[1],before=current,section=reset[1],file=paths[a].relative_to(law),
                                sectionLine=reset[0],articleLine=i,sectionHash=reset[2],articleHash=digest(t)))
    return out

def trigger(k,v):
    if k=='fixed':
        d=date.fromisoformat(v)
        return f'.fixed ⟨{d.year},{d.month},{d.day}⟩'
    return '.'+k+(' '+v if v else '')

def location(a,n,p,idx):
    return f'⟨Acts.{a}.«a{n}», "{p}", '+('none' if idx<0 else 'some '+str(idx))+'⟩'

def generate(rows):
    modules=sorted({r['act'] for r in rows})
    lines=['-- Generated by tools/starts.py. See results/starts.csv for source hashes.',
           'import KzLaw.Kernel.Starts','import KzLaw.Commencement',*['import KzLaw.Acts.'+a for a in modules],'',
           'namespace KzLaw.StartData','open Starts','set_option maxRecDepth 10000','set_option maxHeartbeats 14000000','']
    for r in rows:
        a,n,p,i=[r[k] for k in ('act','article','path','index')]
        special=bool(r['target'])
        marker='true' if special else 'false'
        q='true' if r['qualified'] else 'false'
        d='r'+str(r['id'])
        lines.append(f'def {d} : Rule := ⟨0x{r["key"]}, "{a}", "{n}", "{p}", {r["line"]}, '+
                     f'{trigger(r["kind"],r["argument"])}, {q}, {marker}, "{r["target"]}", "{r["targetPath"]}"⟩')
    lines+=['','def rules : List Rule := [',',\n'.join('  r'+str(r['id']) for r in rows)+']','']
    for i in range(0,len(rows),14):
        tests=[]
        for r in rows[i:i+14]:
            a=r['act']
            src=location(a,r['article'],r['path'],r['index'])
            dst='(some '+location(a,r['target'],r['targetPath'],r['targetIndex'])+')' if r['target'] else 'none'
            key='r'+str(r['id'])
            check=f'{key}.bound {src} {dst}'
            if r['proof']:
                ref='Commencement.batch'+r['proof'].split('checked')[1]+'['+r['offset']+']?'
                tests.append(f'  ({ref}.isSome && {check} {ref})')
            else:tests.append('  '+check+' none')
        lines.extend([f'theorem links{i//14} : (',' &&\n'.join(tests)+') = true := by decide +kernel',''])
    lines.append('end KzLaw.StartData')
    Path('KzLaw/StartData.lean').write_text('\n'.join(lines)+'\n')

def main(law):
    rows,inventory,deferred=collect(law)
    sections=hierarchy(law)
    assert len(rows)==459 and len(inventory)==313 and len(deferred)==72
    targets=[(x['act'],x['target'],x['targetPath']) for x in rows if x['target']]
    assert len(targets)==len(set(targets))==239
    generate(rows)
    for name,rs in [('starts',rows),('start_inventory',inventory),('start_review',deferred),('section_resets',sections)]:
        write(name,rs)
    print('Opening rows',len(rows),'section resets',len(sections))

if __name__=='__main__':main(Path(sys.argv[1]))
