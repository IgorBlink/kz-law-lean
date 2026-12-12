"""Reproduce ordered amounts, transition passages and the chapter boundaries
of the former banking law. Compare numbered headings by identity, not row.
Adilet pages are optional and never bundled with the release."""
import csv,html,json,re,sys
from collections import Counter,defaultdict
from pathlib import Path
from catalog import LAW,LEX,verify,write
from age_sources import norm
from percentage_sources import blocks
from rules import digest

OLD='Z950002444_'
NEW='Z2600000258'
MIC='Z1200000056'
TAX='K2500000214'
CUS='K1700000123'
EVIDENCE=Path('tools/priority_evidence.json')
# ID, article, parent, rule, pinned RU and KK lines, mirror line,
# Adilet RU and KK blocks, length. Each block includes the lead.
SPANS=[
 (OLD,'34','7-1','oldBank',2459,2457,58,1141,1146,8),
 (OLD,'34','7-1','oldLate',2475,2473,66,1149,1154,8),
 (OLD,'34-1','10','oldMortgage',2589,2587,24,1203,1208,9),
 (NEW,'58','20','newBank',2667,0,53,1332,1361,8),
 (MIC,'6','1-1','micro',393,399,3,180,181,8),
 (CUS,'120','','customsDebt',3553,3515,2,1705,1705,3),
 (TAX,'62','10','taxDebt',2059,2055,30,1014,1013,4),
 (NEW,'135','1','start',5855,0,2,2937,2996,5),
 (NEW,'135','5','contracts',5913,0,31,2966,3025,3),
 (NEW,'135','6','end',5939,0,44,2979,3038,3),
 (NEW,'58','18','charges',2657,0,48,1327,1356,5),
 (NEW,'60','3','mortgage',2731,0,13,1364,1394,1)]
ORDERS={
 'oldBank':'overduePrincipal overdueInterest penalty principal interest overdueFees costs',
 'oldLate':'overduePrincipal overdueInterest principal interest penalty fees costs',
 'oldMortgage':'overdueInterest overdueFees penalty interest fees costs overduePrincipal principal',
 'newBank':'overduePrincipal overdueInterest penalty principal interest overdueFees costs',
 'micro':'overduePrincipal overdueInterest penalty principal interest costs',
 'taxDebt':'tax lateCharge fine',
 'customsDebt':'customs lateCharge'}
TERMS={
 'overduePrincipal':('задолженность по основному долгу','негізгі борыш'),
 'overdueInterest':('задолженность по вознаграждению','сыйақы'),
 'penalty':('неустойка','тұрақсыздық'),
 'principal':('основного долга за текущий','негізгі борыш'),
 'interest':('начисленное за текущий','сыйақы'),
 'overdueFees':('задолженность по комиссиям','комиссия'),
 'fees':('комиссии и иные платежи','комиссия'),
 'costs':('издержки','шығасы'),
 'tax':('недоимки','бересі'),
 'lateCharge':('пени','өсімпұл'),
 'fine':('штрафов','айыппұл'),
 'customs':('таможенных платежей','кедендік')}
CUTS={'march':'2026-03-19','july':'2026-07-01','january':'2027-01-01','mixed':'','excluded':''}

def stop(ch,n,p,status):
    if status!='in-force':return 'excluded'
    if ch in ('6-1','7-2','8') or n in ('17-2','31-1','48-1'):return 'july'
    if n in ('40-1','40-2','40-3','40-4'):return 'january'
    if (n,p) in [('16','2'),('50','4')] or (not p and n in ('16','16-3','17','50')):return 'mixed'
    if n=='50' and p=='7-2':return 'january'
    for art,points in {'16':['2/1','2/1-1','3'],'16-3':['2','3'],'17':['2','4'],'50':['4/6']}.items():
        if n==art and any(p==q or p.startswith(q+'/') for q in points):return 'july'
    return 'march'

def run(law,lex,pages=None,record=False):
    verify(law,LAW);verify(lex,LEX)
    known={} if record else json.loads(EVIDENCE.read_text())
    pins={};cache={};physical={};proof=[];ranked=[]
    ids={OLD,NEW,MIC,TAX,CUS}
    paths={(p.stem,l):p for l in ('ru','kk') for p in (law/l).rglob('*.md') if p.stem in ids}
    with open('results/source_index.csv') as f:
        folders={r['act']:lex/Path(r['file']).parent for r in csv.DictReader(f) if r['act'] in ids}
    def line(f,i):
        if f not in physical:physical[f]=f.read_text().splitlines()
        return norm(physical[f][i-1].lstrip('# '))
    def check(a,l,i,t=None):
        key=f'{a}/{l}/{i}'
        if pages:
            if (a,l) not in cache:cache[a,l]=list(blocks(pages,a,l))
            _,anchor,text=cache[a,l][i]
            raw=norm(text)
            if t is not None:assert raw==t,(key,raw[:53],t[:53])
            sha=digest(raw)
        else:
            anchor,sha=known[key]
            if t is not None:assert digest(t)==sha,key
        assert key not in pins
        pins[key]=[anchor,sha]
        return anchor,sha
    # Connect a source line to an occurrence, including the repeated old
    # points 1 through 6. Matching just the printed number would lose this.
    ix=json.load(open('build/indices.json'));by=defaultdict(list)
    for j,(s,k) in enumerate(zip(open('build/lines.jsonl'),ix,strict=True),1):
        a,n,p,t=json.loads(s)
        if a in ids:by[a,n,p,t].append((j,k))
    for a,n,p,r,q,u,m,x,y,count in SPANS:
        mirror=folders[a]/('статья-'+n.split('-')[0].zfill(3)+('-1' if n=='34-1' else '')+'.md')
        amounts=ORDERS.get(r,'').split()
        for j in range(count):
            ru=line(paths[a,'ru'],q+2*j)
            assert line(mirror,m+j)==ru,(r,j,q+2*j)
            kk=line(paths[a,'kk'],u+2*j) if u else None
            ar,sr=check(a,'rus',x+j,ru)
            ak,sk=check(a,'kaz',y+j,kk)
            if pages:kk=norm(cache[a,'kaz'][y+j][2])
            bucket=amounts[j-1] if 0<j<=len(amounts) else ''
            if bucket:
                label=re.match(r'^([\d-]+)\)',ru)[1]
                tr,tk=TERMS[bucket]
                assert tr in ru.lower(),(r,j,ru[:42])
                if kk:
                    assert kk.startswith(label+')') and tk in kk.lower(),(r,j,kk[:102])
                path=(p or '0')+'/'+label
            elif r in ('start','contracts','end') and j:path=p+'/'+str(j)
            elif r=='charges' and j>2:path='19'
            else:path=p
            loc=by[a,n,path,ru]
            if len(loc)==1:parsed,index=loc[0]
            else:
                assert r in ('oldBank','oldLate') and len(loc)==2,(r,j,loc)
                parsed,index=loc[int(r=='oldLate')]
            row=dict(rule=r,act=a,article=n,path=path,index=index,parsed=parsed,offset=j,
                bucket=bucket,line=q+2*j,kazLine=u+2*j if u else '',mirrorLine=m+j,block=x+j,
                anchor=ar,sha256=sr,kazBlock=y+j,kazAnchor=ak,kazHash=sk)
            proof.append(row)
            if bucket:ranked.append(row)
            if r=='oldLate' and j==0:assert 'девяноста последовательных календарных дней' in ru
            if r=='micro' and j==7:assert 'ломбардом' in ru
            if r=='start' and j==0:assert 'шестидесяти календарных дней' in ru
            if r=='end' and j==1:assert 'глав 6-1, 7-2 и 8' in ru and 'с 1 июля 2026 года' in ru
            if r=='end' and j==2:assert '40-1, 40-2, 40-3, 40-4' in ru and 'с 1 января 2027 года' in ru
            if r=='contracts' and j==2:assert 'возникшие после введения' in ru
    with open('results/imprints.csv') as f:
        days={r['outlet']:r['day'] for r in csv.DictReader(f) if r['act']==NEW}
    assert days=={'ru':'2026-01-17','kk':'2026-01-17','bank':'2026-01-21'}
    if pages:
        info=[norm(html.unescape(v)) for v in re.sub('<[^>]*>',' ',(pages/'info.html').read_text()).splitlines() if '30640-30641' in v]
        assert len(info)==1 and info[0].count('17.01.2026')==2 and '21.01.2026' in info[0]
        pins['info']=digest(info[0])
    else:pins['info']=known['info']
    arts=next(a['arts'] for a in json.load(open('build/acts.json')) if a['id']==OLD)
    assert len(arts)==150
    for l,limits in [('rus',[2239,2282,2394,2564,2632]),('kaz',[2252,2297,2409,2579,2647])]:
        if pages:
            found=[]
            for i,(_,h,t) in enumerate(cache[OLD,l]):
                z=re.match(r'^(?:Статья (\d+(?:-\d+)*)\.|(\d+(?:-\d+)*) *-бап\.)',t)
                if z:found.append((z[1] or z[2],i))
            assert len(found)==len(dict(found))==len(arts)
            pins[l]=dict(found)
        else:pins[l]=known[l]
        for i,ch in zip(limits,['6-1','7','7-2','8','9'],strict=True):
            check(OLD,l,i)
            if pages:assert ('Глава '+ch+'.' if l=='rus' else ch+'-тарау.') in cache[OLD,l][i][2]
        for b in arts:
            i=pins[l][b['num']]
            check(OLD,l,i)
            inside=limits[0]<i<limits[1] or limits[2]<i<limits[4]
            assert inside==(b['chapter'] in ('6-1','7-2','8'))
    assert len(proof)==65 and len(ranked)==40 and len(pins)==443
    if record:
        assert pages and not EVIDENCE.exists()
        EVIDENCE.write_text(json.dumps(pins,sort_keys=True,indent=1)+'\n')
    assert pins==json.loads(EVIDENCE.read_text())
    write('priority_sources',proof)
    emit(arts,pins,proof,ranked)

def emit(arts,pins,proof,ranked):
    records=[];roll=[];schedule=[];cases=[]
    for b in arts:
        n=b['num'];ch=b['chapter'];code=0
        for i,(p,st,_) in enumerate([('',b['status'],0)]+b['units'],-1):
            tag=stop(ch,n,p,st if b['status']=='in-force' else 'excluded')
            if i<0:whole=tag
            else:code+=(['march','july','january','mixed','excluded'].index(tag)+1)*8**i
            records.append(dict(article=n,chapter=ch,path=p,index=i,tag=tag,repeal=CUTS[tag],
                ruHeading=pins['rus'][n],kkHeading=pins['kaz'][n]))
        roll.append(f'  ("{n}", .{whole}, {code})')
    # Index denominators reflect the captured law. The calendar is a
    # separate lookup so earlier contracts still have source addresses.
    totals={'articles':Counter(r['tag'] for r in records if r['index']==-1),
            'positions':Counter(r['tag'] for r in records if r['index']>=0),
            'orders':{k:v.split() for k,v in ORDERS.items()}}
    write('bank_repeal',records)
    Path('results/priority.json').write_text(json.dumps(totals,sort_keys=True,indent=1)+'\n')
    def loc(row):
        ix='none' if row['index']<0 else 'some '+str(row['index'])
        return f'⟨Acts.{row["act"]}.«a{row["article"]}», "{row["path"]}", {ix}⟩'
    for r in ORDERS:
        items=[x for x in ranked if x['rule']==r]
        values=',\n    '.join(f'⟨{loc(x)}, .{x["bucket"]}, {x["line"]}, 0x{x["sha256"]}, 0x{x["kazHash"]}⟩' for x in items)
        lead=next(x for x in proof if x['rule']==r)
        schedule.append(f'  ⟨.{r}, {loc(lead)}, {lead["line"]}, [\n    {values}]⟩')
    for r in proof:
        if r['rule'] not in ORDERS or r['rule']=='micro' and r['offset']==7:
            cases.append(f'  ({loc(r)}, {r["line"]}, 0x{r["sha256"]}, 0x{r["kazHash"]})')
    header=['import KzLaw.Kernel.Priority','import KzLaw.Acts.'+OLD]
    header+=['import KzLaw.Acts.'+a+'.S0' for a in (NEW,MIC,TAX,CUS)]
    Path('KzLaw/PriorityData.lean').write_text('\n'.join(header)+"""

/-! Generated from the pinned positions and bilingual evidence.
The least significant digit in base eight marks the first numbered position.
The heading dates and order are independently classified in Lean. -/
namespace KzLaw.PriorityData
open KzLaw.Priority
set_option maxRecDepth 15000
set_option maxHeartbeats 18000000

def records : List (String × EndDate × Nat) := [
"""+',\n'.join(roll)+"""]

theorem all_dates : Acts.Z950002444_.act.arts.map record = records := by decide +kernel

structure Entry where
  site : Loc
  category : Bucket
  line : Nat
  ru : Nat
  kk : Nat

structure Schedule where
  rule : Rule
  lead : Loc
  first : Nat
  entries : List Entry

def Schedule.valid (s : Schedule) : Bool :=
  s.lead.inForce && (s.entries.map (·.category) == order s.rule) &&
  (s.entries.map (·.category)).eraseDups.length == s.entries.length &&
  s.entries.zipIdx.all fun (e,i) =>
    e.site.inForce && e.site.art.act == s.lead.art.act && e.site.art.num == s.lead.art.num &&
    e.line == s.first + 2 * (i+1) && e.ru != 0 && e.kk != 0

noncomputable def schedules : List Schedule := [
"""+',\n'.join(schedule)+"""]

noncomputable def context : List (Loc × Nat × Nat × Nat) := [
"""+',\n'.join(cases)+"""]

theorem bound : schedules.all Schedule.valid = true ∧
    schedules.map (·.rule) = [.oldBank,.oldLate,.oldMortgage,.newBank,.micro,.taxDebt,.customsDebt] ∧
    context.all (fun (site,line,ru,kk) => site.inForce && line > 0 && ru != 0 && kk != 0) = true := by
  decide +kernel

end KzLaw.PriorityData
""")
    print('Priority schedules',len(ORDERS),'buckets',len(ranked),'Adilet blocks',len(pins)-3,totals['articles'],totals['positions'])

if __name__=='__main__':
    run(Path(sys.argv[1]),Path(sys.argv[2]),Path(sys.argv[3]) if len(sys.argv)>3 else None,'--record' in sys.argv)
