"""Rebuild the remaining 35 standalone article readings from pinned sources."""
from pathlib import Path
import csv,json,re,sys
sys.path.insert(0,'tools')
from catalog import LAW,verify
from rules import digest
from age_sources import open_rows

base=Path(__file__).resolve().parent
law=Path(sys.argv[1]);verify(law,LAW)
hdr={(r['act'],r['article']):r for r in open_rows('heading_sources')}
acts={a['id']:a for a in json.load(open('build/acts.json'))}
todo={k for k,v in hdr.items() if v['status']=='sentence' and k[0] in
      ['Z910004400_','Z930002200_','Z930005000_','Z950002676_']}
assert len(todo)==35
def source(k):
    a,n=k
    row=hdr[k]
    t,=[x['heading'] for x in acts[a]['arts'] if x['num']==n]
    raw=(law/row['file']).read_text().splitlines()[int(row['line'])-1].replace('\\','').replace('&quot;','"')
    assert t in raw and digest(t)==row['sha256']
    return t

def money(k):
    return [int(s.replace(' ','')) for s in re.findall(r'(?<!\d)(\d{1,3}(?: \d{3})+) тыс\. *рублей',source(k))]

def array(xs):return '['+', '.join(xs)+']'
def string(s):return json.dumps(s,ensure_ascii=False)
records=list(csv.reader((base/'heading_rules.tsv').read_text().splitlines(),delimiter='\t'))
assert {(a,n) for a,n,*_ in records}==todo
out=['import KzLaw.Kernel.Exceptions']+['import KzLaw.Acts.'+a for a in sorted({a for a,_ in todo})]
out.append('import KzLaw.Kernel.Heading\n\nnamespace KzLaw.HeadingReadings')
amounts={}
table=[]
for i,(a,n,kind,expr,effect) in enumerate(records):
    k=a,n;row=hdr[k]
    assert source(k)
    amount='none'
    if kind=='amount':
        v,=money(k)
        amounts[n]=i
        amount='some '+str(v)
    choices=array(array(string(f) for f in e.split()) for e in expr.split('|'))
    out.append(f'def c{i} : Clause := ⟨"{a}","{n}","{kind}",{string(effect)},0x{row["sha256"]},{choices},{amount}⟩')
    out.append(f'theorem address{i} : verified c{i} ⟨KzLaw.Acts.{a}.«a{n}»,"",none⟩ = true := by decide +kernel')
    table.append([i,a,n,kind,expr,effect,amount.removeprefix('some ') if amount!='none' else '',row['line'],row['sha256'],
     'https://github.com/LawCodex/kz/blob/'+LAW+'/'+row['file']+'#L'+row['line']])
budget='Z930005000_'
revenue,expense,limit=money((budget,'1'))
assert expense-revenue==limit==money((budget,'40'))[0]
out.extend(['theorem budget_source : (Loc.mk KzLaw.Acts.Z930005000_.«a1» "" none).inForce = true := by decide +kernel',
            f'def revenue : Nat := {revenue}',f'def expense : Nat := {expense}',f'def limit : Nat := {limit}',
            f'theorem balanced : expense = revenue + limit ∧ c{amounts["40"]}.thousands = some limit ∧',
            '    limit * 1000 = 429627245000 := by decide +kernel',
            'end KzLaw.HeadingReadings',''])
lean=Path('KzLaw/HeadingReadings.lean')
lean.write_text('\n'.join(out))
with Path('results/heading_readings.csv').open('w',newline='') as f:
    w=csv.writer(f,lineterminator='\n');w.writerow('id act article kind condition reading thousandRubles line sha256 source'.split());w.writerows(table)

print('Verified',len(todo),'headings',len(records),'branches','budget',revenue,expense,limit)
