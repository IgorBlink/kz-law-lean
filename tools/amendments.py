"""Join exception lists to the *numbered instruction*, not just the amending act.
Coordinates are 1-based lines of the pinned Markdown. A join is evidence of
wording, not a claim that no other amendment/suspension applies.
"""
import collections,csv,json,re,sys,hashlib,itertools
from paragraphs import check_sources
from pathlib import Path
from datetime import date
from effects import norm,read,MONTH,MONTHS,render_trigger

def rows(name):
    with open('results/'+name+'.csv') as f:return list(csv.DictReader(f))

def save(name,columns,records):
    with open('results/'+name+'.csv','w',newline='') as f:
        w=csv.writer(f,lineterminator='\n')
        w.writerow(columns.split())
        w.writerows(records)

def clean(line):
    return norm(line.lstrip('# ')).replace('«','"').replace('»','"').replace('–','-').replace('—','-')

def key(s):
    return re.sub(r'[\s"]','',clean(s))

DATE=re.compile(r'(.+?) от (\d{1,2}) ('+MONTH+r') (\d{4}) года\b(.*)')
def identify(text,byday):
    m=DATE.fullmatch(text)
    if not m:return ''
    try:day=date(int(m[4]),MONTHS.index(m[3])+1,int(m[2])).isoformat()
    except ValueError:return ''
    kind=m[1]
    if kind=='закон республики казахстан':form='law'
    elif kind=='конституционный закон республики казахстан':form='constitutional-law'
    elif 'кодекс республики казахстан' in kind:form='code'
    else:return ''
    tail=re.split(r' \((?:ведомости|бюллетень|опубликован)',m[5])[0].strip(' :')
    if form!='code' and not tail.startswith('"'):return ''
    names={key(tail)} if form!='code' else {key(kind),key(tail),key(kind.removeprefix('кодекс республики казахстан '))}
    hits=[a['id'] for a in byday[day] if a['kind']==form and key(a['title']) in names]
    return hits[0] if len(hits)==1 else ''

# A list may qualify only part of a subpoint. Retain that fact even
# though this pass does not assign ordinals to paragraphs (абзацы).
TOKEN=re.compile(r'\b(подпункт(?:а|ов)|пункт(?:а|ов)|абзац(?:а|ев)) ')
def members(body,sub):
    suffix=r'\)' if sub else ''
    atom=r'(\d+)' + suffix
    out=[]
    for part in re.split(r', | и ',body):
        m=re.fullmatch(atom+r'(?: *- *'+atom+r')?',part)
        if not m:return []
        lo=int(m[1]);hi=int(m[2] or lo)
        if not 0<lo<=hi<=999:return []
        out.extend(range(lo,hi+1))
    return out

# Genitive ordinals in the archived exception lists, e.g. 22nd -> двадцать второго.
SMALL=('первого второго третьего четвертого пятого шестого седьмого восьмого девятого десятого '
       'одиннадцатого двенадцатого тринадцатого четырнадцатого пятнадцатого шестнадцатого '
       'семнадцатого восемнадцатого девятнадцатого').split()
TENS='двадцать тридцать сорок пятьдесят шестьдесят семьдесят восемьдесят девяносто'.split()
ROUND=('двадцатого тридцатого сорокового пятидесятого шестидесятого семидесятого '
       'восьмидесятого девяностого').split()
ORD={s:i for i,s in enumerate(SMALL,1)}
for i,(base,word) in enumerate(zip(TENS,ROUND),2):
    ORD[word]=i*10
    for j,s in enumerate(SMALL[:9],1):ORD[base+' '+s]=i*10+j
for base,i in [('сто',100),('двести',200)]:
    ORD.update({base+' '+w:i+n for w,n in ORD.items() if n<100})
ORD.update({'сотого':100,'двухсотого':200})

def paragraphs(value):
    out=set()
    for item in re.split(r', | и ',value):
        bounds=re.split(r' *- *',item)
        if not 1<=len(bounds)<=2 or any(w not in ORD for w in bounds):return ()
        lo,hi=ORD[bounds[0]],ORD[bounds[-1]]
        if lo>hi:return ()
        out.update(range(lo,hi+1))
    return tuple(sorted(out))

def selectors(body):
    """Parse right-to-left, so 'подпункта 5) пункта 1 и пункта 2'
    does not distribute subpoint 5 over both points. Reject leftovers."""
    ts=list(TOKEN.finditer(body))
    if not ts or ts[0].start():return []
    chunks=[]
    for i,m in enumerate(ts):
        end=ts[i+1].start() if i+1<len(ts) else len(body)
        value=re.sub(r'(?:,| и)? $','',body[m.end():end])
        if m[1].startswith('абзац'):
            if not re.fullmatch(r'[а-я][а-я, -]*',value):return []
            chunks.append(('par',paragraphs(value)))
        else:
            sub=m[1].startswith('под')
            ns=members(value,sub)
            if not ns:return []
            chunks.append(('sub' if sub else 'point',ns))
    out=[];point=None
    for i,(tag,ns) in reversed(list(enumerate(chunks))):
        prev=chunks[i-1][0] if i else ''
        parts=chunks[i-1][1] if prev=='par' else None
        if tag=='par':
            if i+1==len(chunks) or chunks[i+1][0]=='par':return []
            if prev=='sub' and chunks[i+1][0]=='point':return []
            continue
        if tag=='point':
            if prev in ('par','sub') and len(ns)>1:return []
            point=ns[0]
            if prev!='sub':out.extend((p,0,parts) for p in ns)
        else:
            if point is None:return []
            if prev=='par' and len(ns)>1:return []
            out.extend((point,s,parts) for s in ns)
    return sorted(set(out),key=lambda x:(x[0],x[1],x[2] is not None,x[2]))

EXCEPT=re.compile(r'(.+?) статьи 1(?: настоящего (?:конституционного )?закона)?,? котор(?:ый|ые|ая|ое) ввод(?:ится|ятся) в действие (.+)')
def exception(line):
    s=re.sub(r'^\d+(?:-\d+)?\) ','',line)
    m=EXCEPT.fullmatch(s)
    if not m:return
    t=read(m[2])
    if not t or t[2] not in ('','.',';',' настоящего закона.',' настоящего закона;'):return
    return m[1],t[:2]

def exceptions(lines,start):
    first=clean(lines[start-1]).partition('за исключением')[2].strip()
    if not first:return
    if first!=':':
        hit=exception(first)
        if hit:yield start,start,*hit
        return
    group='';begin=0
    for n in range(start+1,len(lines)+1):
        if lines[n-1].startswith('>'):continue
        s=clean(lines[n-1])
        if not s:continue
        if not group:begin=n
        if re.match(r'(?:\d+\. |статья |президент |\|)',s):break
        if re.match(r'\d+(?:-\d+)?\) ',s):group='';begin=n
        group=(group+' '+s).strip()
        if group.endswith((';','.')):
            hit=exception(group)
            if hit:yield begin,n,*hit
            group=''
            # A full stop may precede a second subpoint with the same label (269-V).

NUM=r'\d+(?:-\d+)*'
POINT=re.compile(r'^(\d+)\. в (.+)')
SUB=re.compile(r'^(\d+)\) (.+)')
ARTICLE=re.compile(r'(?:(?:главу '+NUM+r' )?дополнить статьей |(?:в |к )?стать(?:е|ю|и) |(?:в )?(?:(?:под)?пункт[аеу]? '+NUM+r'\)? |част[ьи] [а-я ]{1,35} |абзац[ае]? [а-я ]{1,35} |заголов(?:ок|ке) )+статьи )('+NUM+r')(?=[: ,;.]|$)')
def commands(lines,end,byday):
    """Only a command that starts with an explicit article address counts.
    Quoted replacement paragraphs may themselves contain '1)' etc."""
    groups=collections.defaultdict(list)
    point=None;body=False;quoted=False
    for n,raw in enumerate(lines[:end-1],1):
        if not raw or raw.startswith('>'):continue
        s=clean(raw)
        if not body:
            if re.match(r'^(?:статья 1\.? *)?внести .*следующие законодательные акты',s):body=True
            continue
        if quoted or s.startswith('"'):
            quoted=not bool(re.search(r'"[;.]?$',s)) or s=='"'
            continue
        if re.match(r'статья [2-9]\.',s):break
        m=POINT.match(s)
        if m:
            point=(n,identify(m[2],byday),collections.defaultdict(list))
            groups[int(m[1])].append(point)
            continue
        if point is None:continue
        m=SUB.match(s)
        sub=int(m[1]) if m else 0
        cmd=m[2] if m else s
        target=ARTICLE.match(cmd)
        if m or target:point[2][sub].append((n,target[1] if target else ''))
    return {k:v[0] for k,v in groups.items() if len(v)==1}

def target_article(lines,n):
    t=clean(lines[n-1]).lstrip('> ')
    m=re.match(r'(?:сноска\. )?(?:стать[яи]|(?:кодекс|закон) дополнен статьей|глава(?: '+NUM+r')? дополнена статьей|заголовок статьи) ('+NUM+r')\b',t)
    if m:return m[1]
    if not re.match(r'(?:подпункт|пункт|абзац|часть|в пункт|в подпункт|\d+(?:-\d+)*[.)] исключен)',t):return ''
    for prev in reversed(lines[:n-1]):
        m=re.match(r'^#+ статья ('+NUM+r')(?=\.| |$)',norm(prev))
        if m:return m[1]
    return ''

def pin_screening(root,paths):
    src='Z2600000295'
    kk=root/'kk/zandar/2026/Z2600000295.md'
    spans=[(src,paths[src],51,55),(src,paths[src],169,177),(src,paths[src],189,189),
           (src,kk,51,55),(src,kk,169,177),(src,kk,189,189),
           ('K1500000414',paths['K1500000414'],883,885),
           ('K1500000414',paths['K1500000414'],2093,2127),
           ('K2000000360',paths['K2000000360'],4415,4429)]
    checks=[]
    for a,p,lo,hi in spans:
        chunk='\n'.join(p.read_text().splitlines()[lo-1:hi])
        checks.append([a,p.relative_to(root).as_posix(),lo,hi,hashlib.sha256(chunk.encode()).hexdigest()])
    if checks!=json.loads(Path('tools/screening_hashes.json').read_text()):
        raise ValueError('Review Screening.lean and its pinned RU/KK passages before changing the baseline.')
    assert '2027 жылғы 1 қаңтардан' in kk.read_text().splitlines()[188]
    assert '1-баптың 1-тармағының 5) тармақшасын және 2-тармағын' in kk.read_text().splitlines()[188]

def main(root):
    byday=collections.defaultdict(list)
    for a in json.load(open('build/acts.json')):
        if a['status']=='in-force':byday[a['date']].append(a)
    notes=[r for r in rows('notices') if r['comparison']=='qualification']
    bases={r['act']:r for r in rows('commencement')}
    paths={p.stem:p for p in (root/'ru').rglob('*.md')}
    ids={r['act'] for r in notes}|{r['cited'] for r in notes}
    save('amendment_paths','id path',[(a,paths[a].relative_to(root).as_posix()) for a in sorted(ids)])
    pin_screening(root,paths)
    texts={}
    def lines(a):
        if a not in texts:texts[a]=paths[a].read_text().splitlines()
        return texts[a]
    schedules=[];scopes=[];observations=[];matched=[]
    bytrigger=collections.defaultdict(list)
    granules=collections.defaultdict(list)
    for owner in sorted({r['cited'] for r in notes}):
        text=lines(owner);base=bases[owner];start=int(base['line'])
        groups=commands(text,start,byday)
        for lo,hi,spec,(k,v) in exceptions(text,start):
            idx=len(schedules);sel=selectors(spec)
            schedules.append([idx,owner,start,lo,hi,k,v,len(sel)])
            bytrigger[owner,k,v].append(idx)
            for point,sub,parts in sel:
                lineno,act,edits=groups.get(point,(0,'',{}))
                instructions=edits.get(sub,[])
                if not sub:instructions=[z for zs in edits.values() for z in zs]
                if sub and len(instructions)!=1:instructions=[]
                for row,art in instructions or [(0,'')]:
                    scopes.append([idx,point,sub,int(parts is not None),lineno,act,row,art])
                granules[owner,point,sub].append((idx,parts))
    pairs=[]
    for (owner,point,sub),entries in sorted(granules.items()):
        for (i,a),(j,b) in itertools.combinations(entries,2):
            if schedules[i][5:7]==schedules[j][5:7]:continue
            overlap=set(a or ())&set(b or ())
            flag='unknown' if not a or not b else 'overlap' if overlap else 'disjoint'
            fmt=lambda ns:' '.join(map(str,sorted(ns or [])))
            pairs.append([owner,point,sub,i,fmt(a),j,fmt(b),flag,fmt(overlap)])
    save('paragraphs','owner point sub left left_parts right right_parts status overlap',pairs)
    print('Scopes',len(granules),'unparsed ordinal lists',sum(a==() for v in granules.values() for i,a in v),
          'pairs',collections.Counter(r[7] for r in pairs))
    check_sources(paths,root,schedules,pairs,save)
    targets=collections.defaultdict(list)
    for i,s in enumerate(scopes):
        if s[5]:targets[s[0],s[5]].append(i)
    for r in notes:
        owner=r['cited'];a=r['act'];n=int(r['physical_line'])
        ids=bytrigger[owner,r['kind'],r['argument']]
        art=target_article(lines(a),n)
        matches=[i for j in ids for i in targets[j,a]]
        exact=[i for i in matches if art and scopes[i][-1]==art]
        whole=[i for i in exact if not scopes[i][3]]
        status=('article' if whole else 'partial' if exact else 'instrument' if matches else
                'trigger' if ids else 'unresolved')
        chosen=whole or exact or matches
        found=chosen[0] if chosen else None
        idx=scopes[found][0] if found is not None else ids[0] if ids else None
        proof=offset=''
        if whole:
            batch,offset=divmod(len(matched),45)
            proof='KzLaw.Amendments.checked'+str(batch)
            matched.append((r,art,schedules[idx],scopes[found],bases[owner]))
        observations.append([a,n,r['offset'],art,owner,r['kind'],r['argument'],status,idx,found,len(chosen),proof,offset])
    save('exceptions','id owner opening first last kind argument selectors',schedules)
    save('instructions','exception point sub paragraph heading target command article',scopes)
    save('overrides','act line offset article cited kind argument match exception instruction candidates proof index',observations)
    stats=dict(notes=len(notes),owners=len({r['cited'] for r in notes}),exceptions=len(schedules),
               parsed=sum(bool(s[-1]) for s in schedules),labels=dict(collections.Counter(z[7] for z in observations)))
    stats.update(pairs=dict(collections.Counter(r[7] for r in pairs)),
                 addresses=len(granules),multi=len({tuple(r[:3]) for r in pairs}),
                 articles=len({(r[0],r[3]) for r in observations if r[7]=="article"}))
    print(stats)
    Path('results/overrides.json').write_text(json.dumps(stats,indent=1)+'\n')
    generate(matched)

def generate(matched):
    out=['-- Generated by tools/amendments.py. See results/overrides.csv for the reverse index.',
         'import KzLaw.Kernel.Amendment','import KzLaw.Notices','',
         'namespace KzLaw.Amendments','open KzLaw.Amendment',
         'set_option maxHeartbeats 5000000','set_option maxRecDepth 3000']
    batches=[]
    for start in range(0,len(matched),45):
        k=start//45
        batches.append(f'batch{k}')
        out+=['',f'def batch{k} : List Witness := [']
        block=[]
        for r,art,s,c,base in matched[start:start+45]:
            a,b=divmod(int(r['group_id']),60)
            trig=render_trigger(s[5],s[6])[0]
            assert c[4]<c[6]<int(base['line'])<=s[3]
            block.append(f'  ⟨KzLaw.Notices.batch{a}[{b}]?, {r["physical_line"]}, "{r["act"]}", "{art}", '
                         f'"{s[1]}", {s[3]}, ⟨⟨{c[1]},{c[2]},false⟩, {trig}⟩, {c[4]}, {c[6]}, "{c[5]}", "{c[7]}"⟩')
        out+=[',\n'.join(block)+']',
              f'theorem checked{k} : batch{k}.all Witness.valid = true := by decide +kernel']
    out+=['','def batches := ['+', '.join(batches)+']',
          f'theorem count : (batches.map List.length).sum = {len(matched)} := by decide +kernel',
          '','end KzLaw.Amendments','']
    Path('KzLaw/Amendments.lean').write_text('\n'.join(out))

if __name__=='__main__':main(Path(sys.argv[1]))
