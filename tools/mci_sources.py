"""Read 22 budget schedules and the vehicle and residence examples in both languages.
Use --record with previously downloaded Adilet pages to regenerate the source pins."""
import json,re,sys
from fractions import Fraction
from pathlib import Path
from age_sources import norm,open_rows
from catalog import LAW,verify,write
from percentage_sources import blocks
from rules import digest

TAX='K2500000214'
SOC='Z920003600_'
PIN=Path('tools/mci_evidence.json')
MONTHS={'января':1,'апреля':4,'июля':7,'қаңтардан':1,'сәуірден':4,'шілдеден':7}
UNIT=r'(?:месячн\w+ расчетн\w+ показател|айлық есепт\w+ көрсетк\w+)'

def schedules(year,raw):
    for i,t in enumerate(raw[:350]):
        if not re.search(UNIT,t.lower().replace('i','і')):continue
        amount=re.findall(r'(\d+(?: \d{3})*) (?:теңге|тенге)',t)
        if not amount:continue
        n,=amount
        for j in range(i-1,i-11,-1):
            s=raw[j].lower().replace('i','і')
            m=re.search(r'\b1 ('+'|'.join(MONTHS)+r')\b',s)
            if m and str(year) in s:break
        else:raise ValueError((year,t))
        month=MONTHS[m[1]]
        socialOnly=year==2022 and month==4
        if month!=1:
            assert re.search('социальн|әлеумет',t)
            assert bool(re.search('штраф|айыппұл',t))==bool(re.search('налог|салық',t))==bool(not socialOnly)
        yield j+1,i+1,month,int(n.replace(' ','')),socialOnly

def plate(t):
    m=re.search(r'(\d+(?:,\d+)?) (?:МРП|АЕК)',t)
    assert m
    codes=re.findall(r'\b\d{3}\b',t[:m.start()])
    assert len(set(codes))==len(codes) and '000' not in codes
    v=10*Fraction(m[1].replace(',','.'))
    assert v.denominator==1
    return sorted(codes),int(v)

def zone(t,k):
    t=t.replace('двух месячных','2 месячных').replace('одного месячного','1 месячного')
    if k>=21:
        n,=re.findall(r'\b\d+\b',t)
        return [int(n)]
    if 1<=k<=5:
        assert re.findall(r'\b\d{4}\b',t)==(['1949','1990'] if k==5 else ['1949','1965','1966','1990'])
    vals=[100*Fraction(x.replace(',','.')) for x in re.findall(r'\b(\d+(?:,\d+)?) (?:месячн|айлық)',t)]
    assert all(v.denominator==1 for v in vals) and len(vals)==(2 if k<5 else 1),(k,t,vals)
    return list(map(int,vals))*(2 if k==5 else 1)

def collect(law,pages=None,record=False):
    verify(law,LAW)
    saved={} if record else json.loads(PIN.read_text())
    pins={};sources=[];rates=[];fees=[];zones=[]
    budgets={int(r['year']):r['act'] for r in open_rows('budget_figures') if int(r['year'])>=2005}
    assert sorted(budgets)==list(range(2005,2027))
    for lang,short in [('rus','ru'),('kaz','kk')]:
        files={p.stem:p for p in (law/short).rglob('*.md')}
        for year,a in sorted(budgets.items())+[(0,TAX),(0,SOC)]:
            path=files[a];rel=path.relative_to(law).as_posix()
            raw=[norm(t) for t in path.read_text().splitlines()]
            checked=year in (0,2009,2020,2022,2026)
            web=list(blocks(pages,a,lang)) if pages and checked else []
            def source(k,line,block=None):
                t=raw[line-1];key=f'{short}/{a}/{k}'
                assert key not in pins and t
                if checked:
                    if web:
                        if block is None:
                            block,=[j for j,(_,_,v) in enumerate(web) if t.lstrip('# ') in norm(v)]
                        _,anchor,body=web[block]
                        assert norm(body)==t if year==0 else t.lstrip('# ') in norm(body),(key,t,body)
                    else:block,anchor=saved[key][2:]
                else:block,anchor='',''
                pins[key]=[line,digest(t),block,anchor]
                sources.append(dict(act=a,language=short,key=k,line=line,file=rel,sha256=digest(t),
                                    block=block,anchor=anchor))
                return t
            if year:
                for j,i,m,v,social in schedules(year,raw):
                    key=f'{year}-{m:02d}'
                    source(key+'-start',j);source(key,i)
                    rates.append(dict(year=year,month=m,tenge=v,socialOnly=int(social),language=short,
                                      act=a,file=rel,line=i,startLine=j))
            elif a==TAX:
                for k in range(13):
                    t=source(k,(22879 if short=='ru' else 22867)+2*k,(14513 if short=='ru' else 14508)+k)
                    codes,rate=plate(t)
                    fees.append(dict(row=k,language=short,tenths=rate,codes=' '.join(codes)))
            else:
                for k in range(26):
                    if k in (8,19):continue  # heading, repealed item
                    t=source(k,(149 if short=='ru' else 148)+2*k+2*(k>8),(64 if short=='ru' else 62)+k)
                    if k in (1,2,3,4,5,10,11,14,15,16,17,18,21,22,23,24,25):
                        v=zone(t,k)
                        zones.append(dict(row=k,language=short,first=v[0],second=v[1] if len(v)==2 else ''))
    for name,rows,n,fields in [('mci_rates',rates,25,['year','month','tenge','socialOnly']),
                               ('plate_fees',fees,13,['row','tenths','codes']),
                               ('zone_rates',zones,17,['row','first','second'])]:
        assert len(rows)==2*n
        for ru,kk in zip(rows[:n],rows[n:],strict=True):
            assert all(ru[k]==kk[k] for k in fields),(ru,kk)
        write(name,rows)
    assert len(sources)==174
    if record:
        assert pages
        PIN.write_text(json.dumps(pins,sort_keys=True,indent=1)+'\n')
    else:assert pins==saved
    write('mci_sources',sources)
    print(f'{len(sources)} source lines, {sum(r["block"]!="" for r in sources)} matched against Adilet')
    emit(rates[:25],fees[:13],zones[:17])

def emit(rates,fees,zones):
    out=['-- Generated by tools/mci_sources.py','import KzLaw.Kernel.Mci','','namespace KzLaw.MciTables','']
    def nums(name,vals):
        out.append(f'def {name} : List Nat := '+str(list(vals)))
    nums('january',(r['tenge'] for r in rates if r['month']==1))
    out.append('def changes : List (Nat × Nat × Nat × Bool) := ['+', '.join(
        '(%d, %d, %d, %s)'%(r['year'],r['month'],r['tenge'],str(bool(r['socialOnly'])).lower())
        for r in rates if r['month']!=1)+']')
    nums('tenths',(f['tenths'] for f in fees))
    for i,f in enumerate(fees[3:],3):nums('codes'+str(i),map(int,f['codes'].split()))
    for name,rows,key in [('early',range(1,6),'first'),('late',range(1,6),'second'),('pension',[10,11],'first'),
                          ('pay',range(14,19),'first'),('leave',range(21,26),'first')]:
        nums(name,(z[key] for z in zones if z['row'] in rows))
    out+=['','end KzLaw.MciTables','']
    Path('KzLaw/MciTables.lean').write_text('\n'.join(out))

if __name__=='__main__':
    args=sys.argv[1:]
    collect(Path(args[0]),Path(args[1]) if len(args)>1 else None,'--record' in args)
