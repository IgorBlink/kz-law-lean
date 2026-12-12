"""Compare dated imprints, not legal findings of a first official publication.
Keep an undated, malformed or compound imprint out of date arithmetic.
Never replace a newspaper's date by that of another publication."""
from pathlib import Path
from datetime import date,timedelta
from collections import Counter,defaultdict
import csv,json,re,sys
from rules import digest
from catalog import write,LEX,verify
from effects import MONTHS

KZ='қаңтар ақпан наурыз сәуір мамыр маусым шілде тамыз қыркүйек қазан қараша желтоқсан'.split()
HEAD=re.compile(r'Казахстанская правда|Егемен Қазақстан|Эталонный контрольный банк|Ведомости|Бюллетень|Официальная газета|Собрание актов|Юридическая газета|Заң газеті|ИС [«"]?Әділет',re.I)
PAPER={'казахстанская правда':'ru','егемен қазақстан':'kk','эталонный контрольный банк':'bank'}
TITLE=re.compile(r'^(?:(?:конституционный )?закон|кодекс|[А-Яа-яЁё-]+ кодекс) Республики Казахстан от (\d{1,2}) ('+'|'.join(MONTHS)+r') (\d{4})\b',re.I)
DMY=re.compile(r'(?<![\d.])(\d{1,3})\.(\d\d?)\.(\d{4})\b')
YMD=re.compile(r'\b(\d{4})\.(\d\d?)\.(\d\d?)\b')
RU=re.compile(r'\b(\d{1,2}) ('+'|'.join(MONTHS)+r') (\d{4})\b',re.I)
KK=re.compile(r'\b(\d{4})\s*ж(?:ыл(?:ғы)?)?\.?,?\s+(\d{1,2})\s+('+'|'.join(KZ)+r')(?:дағы|дегі|ғы|гі|да|де|та|те|ы|і)?\b',re.I)
NUM=re.compile(r'(?:№|N)\s*(\d+(?:\s*[-–]\s*\d+)?)\s*\((\d{4,6}(?:\s*[-–]\s*\d+)?)\)',re.I)

def stamp(s):
    candidates=[]
    for rule in (DMY,YMD,RU,KK):
        for m in rule.finditer(s):
            a,b,c=m[1],m[2],m[3]
            if rule==RU:b=str(1+MONTHS.index(b.lower()))
            if rule==KK:a,b,c=b,str(1+KZ.index(c.lower())),a
            if rule==YMD:a,c=c,a
            try:
                value=date(int(c),int(b),int(a)) if len(a)<=2 and 1900<=int(c)<=2100 else None
            except ValueError:value=None
            candidates.append((m[0],value))
    if len(candidates)!=1:return ('multiple' if candidates else 'undated','','')
    raw,d=candidates[0]
    return ('parsed' if d else 'invalid',raw,d.isoformat() if d else '')

def imprints(pub):
    heads=list(HEAD.finditer(pub))
    for i,h in enumerate(heads):
        outlet=PAPER.get(h[0].lower())
        if not outlet:continue
        end=heads[i+1].start() if i+1<len(heads) else len(pub)
        cut=pub[h.start():end].split(';')[0].rstrip(' ,"«»')
        state,raw,ymd=stamp(cut)
        codes=NUM.findall(cut) if outlet!='bank' else []
        num,serial=[re.sub(r'\s+','',x).replace('–','-') for x in codes[0]] if len(codes)==1 else ('','')
        yield dict(outlet=outlet,status=state,raw=raw,day=ymd,issue=num,serial=serial,first=h.start(),stop=h.start()+len(cut))

def rows(key):
    with open('results/'+key+'.csv') as f:return list(csv.DictReader(f))
def ordinal(day):return date.fromisoformat(day).toordinal() if day else 0

def collect(root):
    verify(root,LEX)
    records=[];overview=[];byIssue=defaultdict(list);states=Counter();stamps=Counter()
    opening={r['act']:r for r in rows('commencement') if r['status']=='candidate'}
    for rec in rows('source_index'):
        if not rec['file']:continue
        a=rec['act']
        raw=(root/rec['file']).read_bytes().decode()
        assert digest(raw)==rec['sha256']
        lines=raw.splitlines();title=lines[2]
        day=''
        m=TITLE.match(title)
        if m:
            day=date(int(m[3]),1+MONTHS.index(m[2].lower()),int(m[1])).isoformat()
        candidates=[(i,t) for i,t in enumerate(lines,1) if t.startswith('Опубликование:')]
        assert len(candidates)<=1
        line,pub=candidates[0] if candidates else (0,'')
        named=defaultdict(list)
        for cut in imprints(pub):
            row=dict(act=a,header=day,line=line,**cut)
            named[row['outlet']].append(row);records.append(row)
            if row['day'] and row['issue'] and row['serial']:
                byIssue[row['outlet'],row['issue'],row['serial']].append(row)
            stamps[row['status']]+=1
        def one(out):
            return named[out][0]['day'] if len(named[out])==1 else ''
        ru,kk,bank=map(one,['ru','kk','bank'])
        status='absent' if not line else 'partial' if not ru or not kk else 'equal' if ru==kk else 'different'
        before=','.join(o for o,v in [('ru',ru),('kk',kk),('bank',bank)] if day and v and v<day)
        states[status]+=1
        clause=opening.get(a,{})
        typ=clause.get('kind','');qual=clause.get('qualified','')
        delay=int(clause['argument'])+1 if typ=='afterDays' else 0 if typ=='publication' else None
        # Values below are hypothetical. Keep all source inputs separate.
        def hypothetical(x):
            if not x or delay is None or (day and x<day):return ''
            return (date.fromisoformat(x)+timedelta(days=delay)).isoformat()
        overview.append(dict(act=a,line=line,header=day,ru=ru,kk=kk,bank=bank,state=status,
            before=before,kind=typ,qualified=qual,shift=delay if delay is not None else '',
            ifRussian=hypothetical(ru),ifKazakh=hypothetical(kk),ifElectronic=hypothetical(bank),
            sha256=rec['sha256']))
    conflicts=[]
    for (outlet,num,serial),rs in byIssue.items():
        days={r['day'] for r in rs}
        if len(days)<2:continue
        conflicts.extend(dict(outlet=outlet,issue=num,serial=serial,act=r['act'],header=r['header'],
             day=r['day'],spread=ordinal(max(days))-ordinal(min(days))) for r in rs)
    stats=dict(sources=len(overview),records=len(records),states=dict(states),mentions=dict(stamps),
       before=sum(bool(r['before']) for r in overview),issues=len(set((r['outlet'],r['issue'],r['serial']) for r in conflicts)),
       conflictingRows=len(conflicts),anchors=sum(bool(r['header']) for r in overview),
       shifts=sum(r['shift']!='' and bool(r['ifRussian'] or r['ifKazakh'] or r['ifElectronic']) for r in overview),
       change=sum(len(set([r['ifRussian'],r['ifKazakh'],r['ifElectronic']])-{''})>1 for r in overview))
    write('imprints',records);write('publication',overview);write('print_conflicts',conflicts)
    Path('results/publication.json').write_text(json.dumps(stats,indent=1)+'\n')
    print(stats)
    return overview,conflicts

def validate(overview):
    import subprocess
    opening={r['act']:r for r in rows('commencement') if r['status']=='candidate'}
    s=''
    for r in overview:
        arg=opening.get(r['act'],{}).get('argument','')
        s+='|'.join([r['act'],r['header'],r['ru'],r['kk'],r['bank'],str(r['line']),r['state'],
                     r['before'],r['kind'],arg,r['ifRussian'],r['ifKazakh'],r['ifElectronic']])+'\n'
    out=subprocess.check_output(['lake','env','lean','--run','tools/CheckPublication.lean'],input=s,text=True)
    stats=json.loads(Path('results/publication.json').read_text())
    assert out.strip()==f"{stats['sources']} {stats['shifts']} {stats['change']}",out
    print('Lean publication checks',out.strip())

if __name__=='__main__':
    if not __debug__:raise RuntimeError('Enable assertions')
    if sys.argv[1]=='--check':validate(rows('publication'))
    else:collect(Path(sys.argv[1]))
