"""Reproduce two calendar scenarios and check Lean against independent date arithmetic."""
from collections import Counter
import csv,json,re,sys,subprocess
from pathlib import Path
from datetime import date,timedelta
from insolvency import paras
from rules import digest,save
from catalog import verify,LAW

DATES=[date(2026,1,1)+timedelta(days=i) for i in range(365)]
URL='https://www.gov.kz/org/enbek/documents/details/932608?lang=ru'
def code(d):return d.month*100+d.day
def rows(name):
    with Path('results',name+'.csv').open() as f:return list(csv.DictReader(f))

def pin(page):
    ps=paras(page.read_text())
    def clean(i):return re.sub(r'(?<=\d) (?=\d)','',ps[i])
    def day(s):
        d,m=s.strip(' ;.').split()
        return 100*['','января','февраля','марта','апреля','мая','июня','июля','августа',
                    'сентября','октября','ноября','декабря'].index(m)+int(d)
    def shifted(a,b):
        return [[day(q) for q in clean(i)[2:].split(' на ')] for i in range(a,b+1)]
    assert '30 августа' in ps[32] and '27 мая' in ps[50]
    assert '246 дней' in ps[54] and '298 дней' in ps[58]
    return dict(url=URL,source='Ministry of Labour, production calendar for 2026',
        paragraphs=[dict(first=a,last=b,sha256=digest('\n'.join(ps[a:b+1]))) for a,b in
        [(19,33),(34,46),(47,50),(54,58)]],rest=[107,527],constitution=830,
        transfers=dict(five=shifted(36,41),six=shifted(43,46)),totals=dict(five=246,six=298))

def trace(root):
    verify(root,LAW)
    sources=[]
    for lang,folder in [('ru','kodeksy'),('kk','kodekster')]:
        for a,ns in [('K1500000414',[13,61,84,113]),('Z010000267_',[2,3,5])]:
            path=next((root/lang).rglob(a+'.md'))
            lines=path.read_text().splitlines()
            for n in ns:
                i=next(i for i,s in enumerate(lines) if re.match(r'^#+ (?:Статья '+str(n)+r'\.|'+str(n)+r'-бап\b)',s))
                j=next(j for j in range(i+1,len(lines)) if lines[j].startswith('#'))
                sources.append([a,n,lang,path.relative_to(root).as_posix(),i+1,j,digest('\n'.join(lines[i:j]))])
    save('work_sources','act article lang file first last sha256',sources)
    edit=(root/'ru/zakony/2026/Z2600000306.md').read_text().splitlines()
    assert '15 марта' in edit[1592] and '1 июля 2026 года' in edit[3380]
    assert not re.search(r'\b26\b',' '.join(edit[3382:3389]))

def schedule(plan,version,week):
    holidays={101,102,308,321,322,323,501,507,509,706,1025,1216}
    if version=='published':holidays.add(plan['constitution'])
    days={code(x):x for x in DATES}
    weekend={n for n,x in days.items() if x.weekday()>=(5 if week=='five' else 6)}
    religious=set(plan['rest'])
    moved={}
    for n in sorted(holidays&weekend):
        candidate=next(j for j in days if j>n and j not in weekend|holidays|religious|set(moved.values()))
        moved[n]=candidate
    if version=='published':assert list(map(list,moved.items()))==plan['transfers'][week]
    out=['both' if n in holidays&weekend else 'weekend' if n in weekend else 'holiday' if n in holidays
        else 'religious' if n in religious else 'moved' if n in moved.values() else 'work' for n in days]
    if version=='published':assert out.count('work')==plan['totals'][week]
    return out

def run(root,page=None):
    plan=json.loads(Path('tools/production_plan.json').read_text())
    if page:assert pin(page)==plan
    trace(root)
    spans=[(i,r) for i,r in enumerate(rows('deadlines')) if r['scale']=='work' and r['relation']=='upper']
    qty=sorted({int(r['qty']) for i,r in spans})
    data=subprocess.check_output(['lake','env','lean','--run','tools/ExportWorkDays.lean',*map(str,qty)],text=True)
    it=iter(csv.reader(data.splitlines()))
    days=[];bykey={};variants={}
    for v in ['published','july']:
        for w in ['five','six']:
            key=v+'-'+w;states=schedule(plan,v,w);variants[key]=states
            working=[k for k,t in enumerate(states) if t=='work']
            bounds=[]
            for i,d in enumerate(DATES):
                version,week,stamp,state,previous,*ends=next(it)
                assert (version,week,int(stamp),state)==(v,w,code(d),states[i])
                possible=[k for k in working if k>i]
                last=max([k for k in working if k<=i],default=None)
                assert previous==('-' if last is None else str(last))
                assert ends==[str(possible[n-1]) if n<=len(possible) else '-' for n in qty]
                bounds.append(ends)
                days.append([v,w,d.isoformat(),state,DATES[last].isoformat() if last!=None else ''])
            bykey[key]=bounds
    assert next(it,None)==None
    save('work_days','version week day state previousOrSame',days)
    impacts={};totals={}
    for w in ['five','six']:
        left=bykey['published-'+w];right=bykey['july-'+w]
        flags=[d.isoformat() for d,a,b in zip(DATES,variants['published-'+w],variants['july-'+w],strict=True) if (a=='work')!=(b=='work')]
        assert flags==['2026-08-31']
        for j,n in enumerate(qty):
            pairs=[(a[j],b[j]) for a,b in zip(left,right,strict=True)]
            diff=[i for i,(l,r) in enumerate(pairs) if l!=r and '-' not in (l,r)]
            assert all(int(pairs[i][1])<int(pairs[i][0]) for i in diff)
            impacts[w,n]=[len(diff),sum('-' in p for p in pairs),max([int(pairs[i][0])-int(pairs[i][1]) for i in diff],default=0)]
        totals[w]=sum(impacts[w,int(r['qty'])][0] for _,r in spans)
    audit=[]
    for i,r in spans:
        n=int(r['qty'])
        audit.append([i,r['act'],r['article'],r['path'],r['line'],r['anchor'],n,*impacts['five',n],*impacts['six',n],r['module'],r['offset']])
    save('work_windows','interval act article path line anchor days changed5 outside5 largest5 changed6 outside6 largest6 module offset',audit)
    stats=dict(plan=plan['url'],days=[d.isoformat() for d in DATES],states=variants,
        totals={k:s.count('work') for k,s in variants.items()},upper=len(audit),acts=len(set(r[1] for r in audit)),
        lengths=qty,changed=totals,comparisons=2*len(audit)*len(DATES))
    Path('results/work_calendar.json').write_text(json.dumps(stats,indent=1)+'\n')
    print('Checked',len(days),'calendar rows,',len(days)*len(qty),'offsets,',len(audit),'workday clauses',totals)
if __name__=='__main__':
    if not __debug__:raise RuntimeError('Enable assertions')
    run(*map(Path,sys.argv[1:]))
