"""Rebuild fiscal tables from the two language trees of a pinned LawCodex checkout.

One sheet is a monetary vector, not an entire act. Historical schemas are
explicit. Missing figures, changed headings and units must remain visible.
"""
import csv, hashlib, json, re, sys
from collections import Counter, defaultdict
from pathlib import Path
from catalog import write

LANG=('ru','kk')
MONEY=re.compile(r'(?<!\d)(\d+(?:\s+\d{3})+|\d{5,})\s+((?:тыс\.\s*|тысяч[аи]?\s+|мың\s+)?т[еe][ңн]ге)',re.I)
TAIL=re.compile(r'([–—−-]?)\s*(\d+(?: \d{3})+|\d{5,})$')
ROMAN=('I','II','III','IV','V','VI','VII')
OLD='income transfers recovery costs loans balance'.split()
MAIN='income tax nonTax capitalSale transfers costs net loans recovery assets purchase balance funding'.split()
def schema(year,part):
    if year==1994:return ['income','costs','balance']
    if year==1997:
        base=['income','transfers','costs','net','balance']
        return base+(['funding'] if part else ['bank','debt'])
    if year<=2004:
        if part:return OLD+['funding']
        if year<2003:return OLD
        return 'receipts income transfers recovery outlays costs loans balance'.split()
    if part:
        fields='income costs net assets balance funding'.split()
    else:
        fields=MAIN[:]
        if year<=2016:fields.insert(-2,'sale')
        if year>=2026:fields.insert(4,'special')
    if year<=2008:fields.insert(fields.index('net'),'operating')
    if year>=2019 or year==2018 and part<2:fields.insert(-1,'nonOil')
    return fields

def norm(s):
    return ' '.join(re.sub(r'<[^>]+>',' ',s).replace('|',' ').replace('&_nbsp;',' ').replace('І','I').replace('\\','').split())

def value(s):return int(''.join(s.split()))

def article(lines,y,lang):
    """Match units before converting. A single dash can be punctuation.
    Deficits through 2006 are treated as shortfall magnitudes. The modern
    operation and net lending lines have an extra minus sign in two years.
    """
    patt=r'^(?:#+ )?Статья 1\.' if lang=='ru' else r'^(?:#+ )?1-бап *\.'
    start=next(i for i,l in enumerate(lines[:40]) if re.match(patt,l))
    txt='\n'.join(lines[start:start+60])
    txt=re.split(r'(?m)^(?:#+ )?(?:Статья 2[. ]|2-бап[. ])',txt,1)[0]
    assert str(y) in txt[:380]
    fields=schema(y,0)
    matches=list(MONEY.finditer(txt))
    assert len(matches)>=len(fields),(y,lang,len(matches),len(fields))
    for key,m in zip(fields,matches):
        pre=txt[:m.start()]
        first=start+1+pre.count('\n');last=first+m[0].count('\n')
        lead=pre.rsplit('\n',1)[-1]
        explicit=bool(re.search(r'[-–—]\s*[-−–—]\s*$',pre))
        negative=explicit or key in ('balance','nonOil')
        if explicit:assert key in ('net','operating','balance','nonOil'),(y,lang,key)
        mul=1000 if m[2].lower().startswith(('тыс','мың')) else 1
        yield key,first,last,value(m[1])*(-1 if negative else 1),mul,'stated',lead.strip()[-32:]

def annexes(lines,y,lang):
    """Use the order of Roman headings in each annex, never a global search for amounts."""
    headings=[]
    for i,l in enumerate(lines,1):
        if i<100:continue
        t=norm(l)
        if y==1994:
            if (lang=='ru' and re.match(r'^(?:всего доходов|ВСЕГО РАСХОДОВ|ПРЕВЫШЕНИЕ РАСХОДОВ НАД ДОХОДАМИ)',t)
             or lang=='kk' and re.match(r'^(?:БАРЛЫҚ КIРIСТЕР|БАРЛЫҚ ШЫҒЫС |ШЫҒЫСТЫҢ КIРIСТЕН АРТУЫ)',t)):
                headings.append((i,None,t))
            continue
        if y==1997 and lang=='kk' and t.startswith('1. Кiрiстер '):t='I.'+t[2:]
        m=re.match(r'^([IV]+)[. ]',t)
        if m:headings.append((i,m[1],t))
    ix=0
    for part in range(1,4 if y>=2009 else 2):
        keys=schema(y,part)
        seq=headings[ix:ix+len(keys)]
        assert len(seq)==len(keys),(y,lang,seq)
        if y!=1994:assert [k for _,k,_ in seq]==list(ROMAN[:len(keys)]),(y,lang,seq)
        first=seq[0][0]
        header=norm(' '.join(lines[first-27:first-1]))
        if y>=2009:assert str(y+part-1) in header,(y,lang,header)
        unit='header' if re.search(r'тыс|мың',header,re.I) else 'inferred'
        for key,(n,_,label) in zip(keys,seq,strict=True):
            end=n
            while not TAIL.search(label) and end<n+6:
                label+=' '+norm(lines[end]);end+=1
                label=' '.join(label.split())
            m=TAIL.search(label)
            assert m,(y,lang,n,label)
            amount=value(m[2])
            if m[1] or y==1994 and key=='balance':amount=-amount
            yield part,(key,n,end,amount,1000,unit,label[:m.start()].strip()[:62])
        ix+=len(keys)
    assert ix==len(headings),(y,lang,headings[ix:])

def read_table(name):
    with Path('results',name+'.csv').open() as fp:return list(csv.DictReader(fp))

def snapshots(law):
    catalog={r['id']:r for r in read_table('catalog') if r['category']=='budget'}
    ids={int(re.search('(?:19|20)[0-9]{2}',r['title'])[0]):k for k,r in catalog.items()}
    assert sorted(ids)==[1994,1997,*range(1999,2027)] and len(ids)==len(catalog)
    paths={lang:{p.stem:p for p in (law/lang).rglob('*.md')} for lang in LANG}
    data=[]
    for year,act in sorted(ids.items()):
        for lang in LANG:
            file=paths[lang][act]
            assert hashlib.sha256(file.read_bytes()).hexdigest()==catalog[act][lang+'_sha256']
            lines=file.read_text().replace('\\','').splitlines()
            for part,(key,n,end,count,mul,unit,label) in [
                *((0,t) for t in article(lines,year,lang)),*annexes(lines,year,lang)]:
                row=dict(year=year,act=act,lang=lang,part=part,period=year+max(0,part-1),field=key,
                         count=count,multiplier=mul,tenge=count*mul,scale=unit,
                         first=n,last=end,file=file.relative_to(law).as_posix(),label=label)
                data.append(row)
    return data

def lean_table(data):
    g=defaultdict(lambda:defaultdict(lambda:defaultdict(list)))
    for r in data:
        unit={1:'tenge',1000:'thousands'}[r['multiplier']]
        g[r['year']][r['part']][r['lang']].append(f"⟨.{r['field']}, {r['count']}, .{unit}⟩")
    out=['import KzLaw.Kernel.Budget','', '-- Generated by tools/budgets.py. Part 0 = article 1, then annexes in printed order.',
         'namespace KzLaw.Budget','']
    for year,parts in sorted(g.items()):
        out.append(f'def y{year} : List Pair := [')
        pairs=[]
        for p,j in parts.items():
            pairs.append('  ⟨['+', '.join(j['ru'])+'],\n   ['+', '.join(j['kk'])+']⟩')
        out += [',\n'.join(pairs)+']\n',
         'set_option maxHeartbeats 3200000 in',
         f'theorem audit{year} : verify {year} y{year} = true := by decide +kernel','']
    out += ['def allBudgets : List (Nat × List Pair) := [',
            '  '+',\n  '.join(f'({y},y{y})' for y in sorted(g))+']','',
            'theorem national_series : ∀ bp ∈ allBudgets, verify bp.1 bp.2 = true := by',
            '  intro bp hb',
            '  simp only [allBudgets, List.mem_cons, List.not_mem_nil, or_false] at hb',
            '  rcases hb with '+' | '.join('rfl' for _ in sorted(g)),
            *['  · exact audit'+str(y) for y in sorted(g)],'', 'end KzLaw.Budget','']
    return '\n'.join(out)


def history(law,data):
    paths={lang:{p.stem:p for p in (law/lang).rglob('*.md')} for lang in LANG}
    pins=[];edits=[];plans=[]
    def pin(a,l,n,label,end=None):
        f=paths[l][a]
        lines=f.read_text().splitlines()[n-1:(end or n)]
        s=norm(' '.join(lines))
        pins.append(dict(act=a,lang=l,first=n,last=end or n,key=label,
                     file=f.relative_to(law).as_posix(),sha256=hashlib.sha256('\n'.join(lines).encode()).hexdigest(),
                     excerpt=s[:240].rstrip()))
        return s
    for l in LANG:
        for a,indices,fields in [
          ('Z990000359_',range(33,45,2) if l=='ru' else range(36,48,2), OLD),
          ('Z990000406_',range(25,35,2) if l=='ru' else range(48,58,2), OLD[:-1]),
          ('Z060000159_',[32,34,36,40,42,44,48,50,54,56,58],
             'income tax nonTax transfers costs operating net loans assets purchase balance'.split())]:
            for n,k in zip(indices,fields,strict=True):
                s=pin(a,l,n,k)
                assert ('заменить' if l=='ru' else 'ауыстырылсын') in s
                old,new=map(value,re.findall(r'"(-?[\d ]+)"',s))
                if k=='balance':old,new=-old,-new
                edits.append(dict(act=a,lang=l,line=n,field=k,before=old,after=new))
                if a=='Z060000159_' and k=='balance':
                    assert '6)' in s and '7)' in s
                    edits.append(dict(act=a,lang=l,line=n,field='funding',before=-old,after=-new))
        for n,k in zip(([469,477,481,489,495] if l=='ru' else [463,471,475,483,489]),
                 ['net','assets','balance','funding','surplus'],strict=True):
            pin('K2500000171',l,n,k)
        for a,n,m in [('Z990000406_',83,124),('Z060000159_',3228,2810)]:
            s=pin(a,l,n if l=='ru' else m,'annex')
            assert ('245289425' if a=='Z990000406_' else '8468215') in s.replace(' ','')
        for a,n,m in [('Z090000198_',610,613),('Z080000096_',785,789)]:
            i=n if l=='ru' else m
            assert '44 119 734' in pin(a,l,i,'admin205')
            s=pin(a,l,i+2,'program005')
            assert '005' in s and ('23 699 435' if l=='ru' else '232 699 435') in s
        for a,yr,first in [('Z060000189_',2007,24),('Z2300000042',2024,31),
                           ('Z2400000140',2025,29 if l=='ru' else 33)]:
            if a=='Z2300000042' and l=='kk':
                assert a not in paths[l]
                continue
            for j in range(3):
                n=first+2*j
                s=pin(a,l,n,'schedule')
                assert s.startswith(str(yr+j)+' ')
                m=MONEY.search(s)
                assert m and m[2].startswith(('тыс','мың'))
                plans.append(dict(act=a,lang=l,line=n,kind='plan',start=yr,year=yr+j,thousands=value(m[1])))
                if yr>2009:
                    s=pin(a,l,n+10,'cutoff')
                    raw=re.search(r'(\d+),(\d)\b',s)
                    assert s.startswith(str(yr+j)+' ') and raw
                    plans[-1]['usdTenths']=int(raw[1]+raw[2])
                else:plans[-1]['usdTenths']=''
            t=first+18 if yr>2009 else (46 if l=='ru' else 42)
            assert str(yr) in pin(a,l,t,'entry')
            if yr==2025:
                repeal=pin(a,l,t+2,'repeal')
                assert '2024' in repeal and '2026' in repeal
        ymap={r['year']:r['act'] for r in data}
        for yr,nums in [(2007,(130,94)),(2008,(116,82)),(2009,(82,82)),(2024,(79,83)),(2025,(79,79)),(2026,(77,77))]:
            n=nums[l=='kk'];a=ymap[yr]
            s=pin(a,l,n,'annual',n+2 if yr==2008 and l=='ru' else n)
            assert 'трансферт' in s.lower() and str(yr) in s
            m=MONEY.search(s)
            assert m and m[2].startswith(('тыс','мың'))
            plans.append(dict(act=a,lang=l,line=n,kind='annual',start=yr,year=yr,thousands=value(m[1]),usdTenths=''))
        assert '2026' in pin(ymap[2026],l,315,'entry')
        r=pin(ymap[2026],l,317,'repeal')
        assert '2025' in r and '2027' in r
    write('budget_sources',pins);write('budget_changes',edits);write('budget_transfers',plans)
    out=['import KzLaw.Kernel.Budget','', 'namespace KzLaw.Budget','',
         'abbrev Changes := List (Key × Int × Int)','']
    for a in ['Z990000359_','Z990000406_','Z060000159_']:
        for l in LANG:
            out.append(f'def edit{a[7:10]}{l} : Changes := [')
            out.append(',\n'.join(f"  (.{x['field']}, {x['before']}, {x['after']})" for x in edits
                         if x['act']==a and x['lang']==l)+']\n')
    for kind in ('plan','annual'):
        for l in LANG:
            out.append(f'def {kind}{l} : List (Nat × Nat × Nat) := [')
            out.append(',\n'.join(f"  ({x['start']}, {x['year']}, {x['thousands']})" for x in plans
                      if x['lang']==l and x['kind']==kind)+']\n')
    out.append('def prices : List (Nat × Nat × Nat) := [')
    out.append(',\n'.join(f"  ({x['start']}, {x['year']}, {x['usdTenths']})" for x in plans
                  if x['lang']=='ru' and x['usdTenths']!='')+']\n')
    out+=['end KzLaw.Budget','']
    Path('KzLaw/BudgetHistory.lean').write_text('\n'.join(out))

def main(law):
    import budget_tree
    data=snapshots(law)
    write('budget_figures',data)
    Path('KzLaw/Budgets.lean').write_text(lean_table(data))
    history(law,data)
    budget_tree.generate(law,data)
if __name__=='__main__':main(Path(sys.argv[1]))
