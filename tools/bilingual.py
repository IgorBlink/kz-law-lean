"""Match explicit numbered table rows by address. Only numeric tokens are compared.
Different capture dates, row layout and translation conventions can all change them.
"""
import csv,json,re,sys,collections
from pathlib import Path
from schedules import scaled

heading={'ru':re.compile(r'^(?:#+\s*)?[СC]татья\s+(\d+(?:-\d+)*)(?:[. ]|$)'),
         'kk':re.compile(r'^(?:#+\s*)?(\d+(?:-\d+)*)[-– ]бап(?:[. ]|$)',re.I)}
number=re.compile(r'\d+(?: \d{3})*(?:,\d+)?')
point=re.compile(r'^(\d+(?:-\d+)*)\\?\.\s+')
row=re.compile(r'\d+(?:[.-]\d+)*\.?')
end=re.compile(r'^(?:\|\s*\|\s*)?(?:приложение(?:\s+(?:N ?)?[\d-]+)?|(?:[\d-]+[- ]?)?қосымша)(?:<br>|\s*\|?$)',re.I)

def nums(c):
    return sorted(m[0].replace(' ','') for m in number.finditer(c))

def index(path,lang):
    found=collections.defaultdict(list)
    tables=collections.Counter()
    n,p,inside='','',False
    for line,s in enumerate(path.read_text().splitlines(),1):
        s=' '.join(s.split())
        if not s:continue
        if end.match(s) or (s.startswith('| | ') and re.search(r'Заңына(?:<br>| )\d+-қосымша \|$',s)):n=''
        m=heading[lang].match(s)
        if m:n,p=m[1],''
        if not n:
            inside=False
            continue
        if path.stem=='Z030000444_' and lang=='kk' and (n,p)==('16','3'):
            # Printed as plain lines in this copy. Restrict recovery to this one table.
            m=re.fullmatch(r'(\d+) (.+?ай.+) (\d+)',s)
            if m and 1<=int(m[1])<=12:
                found[n,p,1,m[1]].append((line,list(m.groups())))
                continue
        if not s.startswith('|'):
            inside=False
            m=point.match(s)
            if m:p=m[1]
            continue
        if not inside:tables[n,p]+=1
        inside=True
        cols=[c.strip() for c in s.strip('|').split('|')]
        while cols and not cols[-1]:cols.pop()
        if not cols or not row.fullmatch(cols[0]) or cols==list(map(str,range(1,len(cols)+1))):continue
        key=(n,p,tables[n,p],cols[0].rstrip('.'))
        found[key].append((line,cols))
    return found

def compare(a,b):
    if len(a)>1 or len(b)>1:return 'ambiguous'
    if not a or not b:return 'ru-only' if a else 'kk-only'
    pairs=[list(map(nums,x[0][1][1:])) for x in [a,b]]
    if len(pairs[0])!=len(pairs[1]):return 'layout'
    if not any(any(r) for r in pairs):return 'no-digits'
    return 'match' if pairs[0]==pairs[1] else 'check'

def main(root):
    sources={k:{f.stem:f for f in (root/k).rglob('*.md')} for k in heading}
    with open('results/catalog.csv') as f:acts=[r for r in csv.DictReader(f) if r['scope']=='in-force']
    counts=collections.Counter()
    tax='K2500000214'
    aligned={}
    insurance=collections.defaultdict(dict)
    with open('results/bilingual.csv','w',newline='') as f:
        w=csv.writer(f,lineterminator='\n')
        w.writerow(['act','article','point','table','printed_row','ru_date','kk_date','status','ru_line','kk_line','ru_digits','kk_digits'])
        for info in acts:
            a=info['id']
            def read(lang):
                path=sources[lang].get(a)
                if not path:assert not info[lang+'_sha256']
                return index(path,lang) if path else {}
            ru,kk=read('ru'),read('kk')
            for key in sorted(set(ru)|set(kk)):
                l,r=ru.get(key,[]),kk.get(key,[])
                state=compare(l,r)
                counts[state]+=1
                def digits(group):
                    if len(group)!=1:return ''
                    return json.dumps([nums(c) for c in group[0][1][1:]],separators=(',',':'))
                w.writerow([a,*key,info['ru_date'],info['kk_date'],state,
                            *[' '.join(str(v[0]) for v in g) for g in [l,r]],digits(l),digits(r)])
                if a=='Z030000444_' and key[:2] in [('12','4'),('16','3')] and state=='match':
                    n,p,table,k=key
                    assert table==1 and int(k) not in insurance[n]
                    insurance[n][int(k)]=tuple(int(group[0][1][-1]) for group in [l,r])
                if a==tax and key[:2] in [('576','2'),('576','3'),('578','1'),('602','1'),('615','3')] and state=='match':
                    n,p,table,printed=key
                    if n=='615' and not re.fullmatch(r'4\.\d\.\d',printed):continue
                    cells=r[0][1]
                    for j in ([0,3] if n=='578' else [0]):
                        row_id=cells[j].rstrip('.')
                        assert (n,p,row_id) not in aligned
                        aligned[n,p,row_id]=(r[0][0],cells[j+1:j+3])
    print(counts,len(aligned))
    Path('results/bilingual.json').write_text(json.dumps(dict(sorted(counts.items())),indent=1)+'\n')
    with open('results/schedules.csv') as f:schedules=list(csv.DictReader(f))
    needed={(s['article'],s['path'],s['printed_row']) for s in schedules}
    assert needed==set(aligned) and len(schedules)==len(needed)==334
    generate(aligned,schedules,insurance)


def generate(aligned,schedules,insurance):
    """Independently read rates from KK. Prove equality to each RU vector in Lean."""
    series=collections.defaultdict(list)
    with open('results/kk_rates.csv','w',newline='') as f:
        w=csv.writer(f,lineterminator='\n')
        w.writerow(['article','point','printed_row','kk_line','unit','rate'])
        for item in schedules:
            n,p,k=(item[key] for key in ('article','path','printed_row'))
            line,(title,value)=aligned[n,p,k]
            if n=='602':
                # The percentage is the last number, unlike the Russian word order.
                m=re.search(r'([\d,]+) пайыз',value)
                assert m
                price=scaled(m[1])
            else:price=scaled(value)
            name={('576','2'):'steppe',('576','3'):'desert',('578','1'):'industry',
                  ('602','1'):'property.map Band.slope',('615','3'):'(electric ++ ordinary ++ commercial ++ tractor).map AgeBand.fee'}[n,p]
            series[name].append((tuple(map(int,k.split('.'))),price))
            w.writerow([n,p,k,line,item['unit'],price])
    lean=['-- KK snapshot rates by printed row. The RU series are in KzLaw.Schedules.',
          'import KzLaw.Schedules','','namespace KzLaw.Bilingual','open KzLaw.Schedule',
          'set_option maxRecDepth 4096','set_option maxHeartbeats 1500000','',
          '/-- Equality of 334 numerical rates. No equivalence of translations is inferred. -/',
          'theorem rates :']
    pairs=[]
    for expr,vs in series.items():
        vs=[v for k,v in sorted(vs)]
        vec=',\n     '.join(', '.join(map(str,vs[i:i+10])) for i in range(0,len(vs),10))
        pairs.append('    '+expr+' =\n    ['+vec+']')
    lean.extend([' ∧\n'.join(pairs)+' := by decide +kernel',''])
    for n,name in [('12','retained'),('16','shortTerm')]:
        assert sorted(insurance[n])==list(range(1,13))
        for i,lang in enumerate(['Ru','Kk']):
            values=[insurance[n][k][i] for k in range(1,13)]
            lean.append(f'def {name}{lang} : List Nat := {values}')
    lean.extend(['','theorem premiums : retainedRu = retainedKk ∧ shortTermRu = shortTermKk ∧',
                 '    retainedRu = shortTermRu := by decide +kernel','','end KzLaw.Bilingual',''])
    Path('KzLaw/Bilingual.lean').write_text('\n'.join(lean))

if __name__=='__main__':main(Path(sys.argv[1]))
