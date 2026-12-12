"""Recognise explicit age thresholds in the Russian snapshot.
An expression tests age only. Keep syntactic negation and ambiguous
upper endpoints visible. A pending match cannot add coverage."""
from collections import Counter,defaultdict
from pathlib import Path
import csv,json,re,sys
from catalog import LAW,LEX,verify,write
from rules import digest,physical,locate
from ballot_rules import address
from percentages import RNUM
from occurrences import mirror

NUM={k:v*12 for k,v in RNUM.items() if v}
NUM['полутора']=18
for tens,v in RNUM.items():
    if v<20 or v>90:continue
    for unit,u in RNUM.items():
        if 0<u<10:NUM[tens+' '+unit]=12*(v+u)
ORD={}
for k,v in NUM.items():
    if ' ' in k:
        x,y=k.split()
        if not x.endswith(('и','а')):continue
        name=x+('одно' if y=='одного' else y)
    else:name=k
    ORD[name+'летнего возраста']=v
ORD['однолетнего возраста']=12
for k in range(1,101):
    NUM[str(k)]=12*k
    NUM[str(k)+',5']=12*k+6
    ORD[str(k)+'-летнего возраста']=12*k

# Match the unit before assigning a number. No accidental suffix matches
# inside a longer numeral, a date or a duration.
N=r'(?:[а-я]+(?: (?!лет\b|года?\b)[а-я]+)?|\d{1,3}(?:,5)?)'
UNIT=r'(?:лет|год[а]?)'
PERSON=r'(?:(?:им|ими|ею|лицом|лицами|ребенком|ребенка|детей|ребенку|гражданином|работником|женщиной|старшим ребенком|младшим ребенком) )?'
AGE=r'(?:(?:возраста? )?(?P<num>'+N+') '+UNIT+r'|(?P<adj>(?:[а-я]+|\d{1,3}-)летнего возраста))'
REACH=r'достиг(?:ш(?:ий|ая|ее|ие|его|ему|ей|ую|их|им|ими|ем)|л[аио]?|нут|нет|нуты|ла|ли)?'
RULES=[
 ('range',r'в возрасте от (?P<lo>'+N+r')(?: '+UNIT+r')?(?P<half> шести месяцев)? до (?P<num>'+N+r') '+UNIT+r'(?P<inclusive> включительно)?'),
 ('below',r'(?:до достижения|не '+REACH+r') '+PERSON+AGE),
 ('below',r'в возрасте до (?P<num>'+N+r') '+UNIT+r'(?P<inclusive> включительно)?'),
 ('below',r'моложе (?P<num>'+N+r') '+UNIT),
 ('atLeast',r'не моложе (?P<num>'+N+r') '+UNIT),
 ('atLeast',r'(?:по достижении|с момента достижения|со дня достижения|'+REACH+r') '+PERSON+AGE),
 ('atLeast',r'в возрасте (?P<num>'+N+r') (?:и свыше '+UNIT+'|'+UNIT+r' и старше)'),
 ('atLeast',r'в возрасте от (?P<num>'+N+r') '+UNIT+r'(?! до\b)'),
 ('below',r'до (?P<adj>(?:[а-я]+|\d{1,3}-)летнего возраста)'),
 ('older',r'старше (?P<num>'+N+r') '+UNIT)]
PATTERNS=[(op,re.compile(r'\b'+part+r'\b')) for op,part in RULES]
SCAN=re.compile(r'\b(?:возраст\w*|достиг\w*|достижени\w*|младше|старше|моложе|исполни\w*)\b')
YEAR=re.compile(r'\b(?:лет|года?)\b|летн\w* возраст\w*')
def normal(t):return t.lower().replace('ё','е')
def candidates(t):
    t=normal(t)
    if not SCAN.search(t) or not YEAR.search(t):return []
    results=[]
    for order,(op,pattern_) in enumerate(PATTERNS):
        for m in pattern_.finditer(t):results.append((m.start(),order,-m.end(),op,m))
    stop=0;spans=[]
    for start,_,negend,op,m in sorted(results):
        if start<stop:continue
        g=m.groupdict()
        value=ORD.get(g['adj']) if g.get('adj') else NUM.get(g['num'])
        if value is None:continue
        low=NUM.get(g.get('lo',''),0)
        if low and g.get('half'):low+=6
        if op=='range' and not 0<low<value:continue
        if g.get('inclusive'):op='through' if op=='range' else 'inclusive'
        prior=t[:start]
        if re.search(r'\b(?:не|ни|до|недо|ранее|не позднее|не ранее) $',prior):continue
        if re.match(r' (?:до|и (?:менее|более)|включительно|или старше|(?:[а-я]+|\d+) месяц[а-я]*)\b',t[m.end():]):continue
        if op=='older' and re.search(r' (?:на|более чем на) $',prior):continue
        stop=-negend
        spans.append((start,stop,op,low,value))
    return spans


def collect(law,lex):
    verify(law,LAW);verify(lex,LEX)
    with open('results/source_index.csv') as f:
        folders={r['act']:Path(r['file']).parent for r in csv.DictReader(f) if r['file']}
    paths={p.stem:p for p in (law/'ru').rglob('*.md')}
    arts={(a['id'],art['num']):(i//300,art,Counter(q for q,s,_ in art['units'] if s=='in-force'))
          for a in json.load(open('build/acts.json')) if a['status']=='in-force'
          for i,art in enumerate(a['arts'])}
    lines=defaultdict(list);todo=[];skips=[]
    with open('build/lines.jsonl') as f:
        for j,(s,idx) in enumerate(zip(f,json.load(open('build/indices.json')),strict=True),1):
            a,n,p,t=json.loads(s)
            lines[a,n].append((j,t))
            text=normal(t)
            if not SCAN.search(text) or not YEAR.search(text):continue
            shard,art,counts=arts[a,n]
            if art['status']!='in-force' or (idx>=0 and art['units'][idx][1]!='in-force'):continue
            spans=candidates(t)
            if not spans or (idx>=0 and counts[p]!=1):
                skips.append(dict(act=a,article=n,path=p,index=idx,parsed=j,sha256=digest(t),
                                  reason='repeated' if idx>=0 and counts[p]!=1 else 'noRule'))
                continue
            todo.append((a,n,p,idx,j,t,shard,spans))
    previous=None;last=None;rows=[]
    for a,n,p,idx,j,t,shard,spans in todo:
        if previous!=a:src=physical(paths[a]);previous=a
        if last!=(a,n):
            last=a,n;seq=lines[a,n]
            path,second=mirror(lex,folders,a,n)
        try:line=address(src,seq,j)
        except ValueError:
            # An act with top-level article numbers but no article heading.
            if a!='Z940005000_' or p:raise
            line,=locate(src,[n+'. '+t])
        matched=[i for i,v in enumerate(second,1) if v==t]
        status='noArticle' if not path else 'different' if not matched else 'several' if len(matched)>1 else 'same'
        for start,end,op,lo,hi in spans:
            mod,off=divmod(len(rows),80)
            rows.append(dict(id=len(rows),act=a,article=n,path=p,index=idx,parsed=j,line=line,
                 first=start,stop=end,op=op,low=lo,months=hi,phrase=t[start:end],sha256=digest(t),
                 file=paths[a].relative_to(law).as_posix(),comparison=status,mirror=path or '',
                 mirrorLine=matched[0] if len(matched)==1 else '',module='A'+str(mod),offset=off,shard=shard))
    stats=dict(tests=len(rows),lines=len(todo),positions=len({(r['act'],r['article'],r['index']) for r in rows if r['index']>=0}),
          acts=len({r['act'] for r in rows}),ops=Counter(r['op'] for r in rows),comparison=Counter(r['comparison'] for r in rows),
          skipped=Counter(r['reason'] for r in skips))
    for name,values in [('ages',rows),('age_review',skips)]:write(name,values)
    Path('results/ages.json').write_text(json.dumps(stats,sort_keys=True,indent=1)+'\n')
    print(stats)
    return rows


def emit(rows):
    folder=Path('KzLaw/AgeData')
    folder.mkdir(exist_ok=True)
    modules=[]
    for start in range(0,len(rows),80):
        batch=rows[start:start+80];m=batch[0]['module'];modules.append(m)
        imports=sorted({f"import KzLaw.Acts.{x['act']}.S{x['shard']}" for x in batch})
        ls=['-- Generated by tools/ages.py','import KzLaw.Kernel.Age',*imports,'',
            'namespace KzLaw.AgeData.'+m,'open KzLaw.Age','set_option maxHeartbeats 7000000',
            'noncomputable def entries : List Entry := [']
        vals=[];rules=[]
        for j,x in enumerate(batch):
            assert x['module']==m and j==x['offset']
            idx='none' if x['index']==-1 else 'some '+str(x['index'])
            site=f"""⟨KzLaw.Acts.{x['act']}.«a{x['article']}», "{x['path']}", {idx}⟩"""
            r=f"""⟨.{x['op']}, {x['low']}, {x['months']}⟩"""
            vals.append(f"""  ⟨{site}, {x['parsed']}, {x['line']}, 0x{x['sha256']}, {x['first']}, {x['stop']}, {r}⟩""")
            rules.append('  '+r)
        ls += [',\n'.join(vals)+']','','def rules : List Rule := [',',\n'.join(rules)+']','',
           'theorem checked : entries.all Entry.valid = true ∧ entries.map Entry.rule = rules := by decide +kernel',
           '','end KzLaw.AgeData.'+m]
        (folder/(m+'.lean')).write_text('\n'.join(ls)+'\n')
    ls=['-- Generated by tools/ages.py',*['import KzLaw.AgeData.'+m for m in modules],
        '','namespace KzLaw.AgeData','open KzLaw.Age','set_option maxRecDepth 5000',
        'def allRules : List Rule := ['+', '.join(m+'.rules' for m in modules)+'].flatten',
        'theorem total : allRules.length = 740 := by decide +kernel','','end KzLaw.AgeData']
    folder.with_suffix('.lean').write_text('\n'.join(ls)+'\n')

if __name__=='__main__':emit(collect(*map(Path,sys.argv[1:])))
