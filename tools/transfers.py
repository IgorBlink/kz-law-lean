"""Three-year general transfers and annual republican budget checks.
Only parsed numbers and hashes are pinned for pages outside the two
repositories. Empty cells and absent jurisdictions are kept distinct."""
from collections import Counter,defaultdict
from pathlib import Path
import csv,html,json,re,sys
from catalog import LAW,LEX,verify,write
from age_sources import open_rows,norm
from percentage_sources import blocks
from rules import digest

ACTS=["Z040000602_","Z070000005_","Z1000000359","Z1300000149","Z1600000024","Z1900000275","Z2200000161","Z2500000238"]
CODE='K2500000171'
NATIONAL='Z2500000239'
PIN=Path('tools/transfer_evidence.json')
LANG={'ru':'rus','kk':'kaz'}
# Use distinct entries for historically printed names. In particular
# Almaty city and Almaty region are separate budgets.
NAMES=['Total','Abai','Akmola','Aktobe','Almaty region','Atyrau','West Kazakhstan','Zhambyl',
       'Zhetysu','Karaganda','Kostanay','Kyzylorda','Mangystau','Pavlodar','North Kazakhstan',
       'Turkistan','Ulytau','East Kazakhstan','Almaty city','Astana','Shymkent','South Kazakhstan','Nur-Sultan']
RU='Абай Акмолинской Актюбинской Алматинской Атырауской Западно-Казахстанской Жамбылской Жетісу Карагандинской Костанайской Кызылординской Мангистауской Павлодарской Северо-Казахстанской Туркестанской Ұлытау Восточно-Казахстанской Алматы Астаны Шымкента Южно-Казахстанской Нур-Султана'.split()
KK='Абай Ақмола Ақтөбе Алматы Атырау Батыс_Қазақстан Жамбыл Жетісу Қарағанды Қостанай Қызылорда Маңғыстау Павлодар Солтүстік_Қазақстан Түркістан Ұлытау Шығыс_Қазақстан Алматы Астана Шымкент Оңтүстік_Қазақстан Нұр-Сұлтан'.replace(' ','|').replace('_',' ').split('|')
CITIES={18,19,20,22}

def key(name,lang):
    s=name.replace('i','і').strip(' —–-')
    if lang=='ru':
        city=s.startswith(('города ','город '))
        name=re.sub(r'^(?:области|область|город|города) | (?:области|область)$','',s)
        name={'Астана':'Астаны','Шымкент':'Шымкента'}.get(name,name)
        if name.endswith('ая'):name=name[:-2]+'ой'
        i=RU.index(name)+1
    else:
        city=' қала' in s
        name=re.sub(r' (?:облыс|қалас)ы(?:на|нан|ның бюджетіне|ның бюджетінен)?$','',s)
        i=18 if name=='Алматы' and city else KK.index(name)+1
    assert city==(i in CITIES),(s,i)
    return i

def clean(t):
    return ' '.join(html.unescape(re.sub(r'<[^>]*>', ' ', t)).replace('\\','').replace('\u200b','').replace('\xad','').split())

MONEY=re.compile(r'(?<!\d)(\d+(?: \d{3})*)\s+(?:тысяч[иа]?\s+тенге|мың\s+теңге)',re.I)
def amount(m):return int(m[1].replace(' ',''))

def read_clause(s,lang,year,direction):
    matches=list(MONEY.finditer(s))
    assert len(matches)>=4,(year,direction,s[:110])
    header=s[:matches[0].start()]
    assert str(year) in header,(year,header)
    cue=r'изъя|алып\s+қою|алулардың' if direction==1 else 'субвенци'
    assert re.search(cue,header.replace('i','і'),re.I),header
    entries=[[0,amount(matches[0])]]
    for a,b in zip(matches,matches[1:]):
        name=re.split('[:;]',s[a.end():b.start()])[-1].strip()
        entries.append([key(name,lang),amount(b)])
    assert len(set(k for k,v in entries))==len(entries)
    return entries

def split_schedules(text,lang,start):
    # Match the printed paragraph markers even in the legacy pages that
    # combine all three paragraphs in a single HTML element.
    chunks=re.split(r'(?<![\d-])([1-3]) *\. (?=Установить|Облыстық|Республикалық)',text)
    assert len(chunks)==13,(start,lang,len(chunks))
    rows=[]
    for j,(point,s) in enumerate(zip(chunks[1::2],chunks[2::2],strict=True)):
        assert int(point)==j%3+1
        rows.append(read_clause(s,lang,start+j%3,1+j//3))
    return rows

def first_articles(s):
    start=re.search(r'(Статья\s*1\s*\.|1-бап\s*\.)',s,re.I)
    end=re.search(r'(Статья\s*3\s*\.|3-бап\s*\.)',s[start.end():],re.I)
    return s[start.start():start.end()+end.start()].strip()

def tables(folder,lang):
    data=(folder/f'{ACTS[-1]}-{lang}.html').read_text()
    for table in re.findall('<table.*?</table>',data,re.S|re.I):
        rs=re.findall('<tr.*?</tr>',table,re.I|re.S)
        if len(rs)<10:continue
        yield [[clean(v) for v in re.findall(r'<t[dh]\b[^>]*>(.*?)</t[dh]>',row,re.S|re.I)] for row in rs]

def parse_table(number,table,lang):
    assert [cell[:4] for cell in table[0][2:]]==['2026','2027','2028']
    result=[]
    for index,cols in enumerate(table[1:],2):
        if cols==['1','2','3','4','5']:continue
        rank,label,*cells=cols
        assert len(cells)==3
        if not rank and not any(cells):
            assert label.lower().startswith(('в том числе','оның ішінде','оның iшiнде')),label
            continue
        if not rank:result.append([])
        assert int(rank or 0)==len(result[-1])
        region=key(label,lang) if rank else 0
        assert all(not v or re.fullmatch(r'\d+(?: \d{3})*',v) for v in cells)
        result[-1].append([index,region,[int(v.replace(' ','')) if v else None for v in cells]])
    for k,entries in enumerate(result):
        expected=[i for i in range(21) if not (number==1 and k in [27,28] and i in {5,18,19,20})]
        assert [t[1] for t in entries]==expected,(lang,number,k)
    return result

def source_pages(folder):
    captures={}
    for l,lang in LANG.items():
        for j,a in enumerate(ACTS):
            t=first_articles(clean((folder/f'{a}-{lang}.html').read_text()))
            captures[a+'/'+l]=[digest(t),split_schedules(t,l,2005+3*j)]
        tableset=list(tables(folder,lang))
        assert len(tableset)==5
        for n,table in enumerate(tableset,1):
            captures[f'annex/{l}/{n}']=[digest(json.dumps(table,ensure_ascii=False)),parse_table(n,table,l)]
        rules={z:norm(s) for _,z,s in blocks(folder,ACTS[-1],lang) if z}
        for i in [0,1,2,3,4,6]:
            anchor='z'+str((75 if l=='ru' else 69)+i)
            captures[f'clause/{l}/{i}']=[anchor,digest(rules[anchor])]
        code={z:norm(s) for _,z,s in blocks(folder,CODE,lang) if z}
        for i in [*range(2043,2055),2063]:
            captures[f'code/{l}/{i}']=digest(code['z'+str(i)])
        for n in [5,11]:
            lines=list(blocks(folder,NATIONAL,lang))
            begin,=[i for i,(_,_,t) in enumerate(lines) if re.match(fr'^(?:Статья {n}\.|{n}-бап\.)',t)]
            end,=[i for i,(_,_,t) in enumerate(lines) if re.match(fr'^(?:Статья {n+1}\.|{n+1}-бап\.)',t)]
            t=' '.join(r[2] for r in lines[begin:end])
            captures[f'annual/{l}/{n}']=[digest(t),read_clause(t,l,2026,1 if n==5 else 2)]
    return captures


def annual(text,lang,y,direction):
    cue=r'изъя|алып\s+қою|алулардың көлемдер' if direction==1 else r'субвенци'
    m,=[i for i,t in enumerate(text[:360]) if i>13 and str(y) in t and re.search(cue,t,re.I)]
    heads=[(i+1,t) for i,t in enumerate(text[:m+1]) if re.match(r'^(?:#+ )?(?:Статья \d+ *\.|\d+-бап *\.)',t)]
    article=re.search(r'\d+',heads[-1][1])[0]
    first=m+1
    while not MONEY.search(text[m]):m+=1
    end=m
    while not text[end].endswith('.'):
        end+=1
        assert end<=m+48 and not text[end].startswith(('#','Статья')),text[end][:45]
    s=' '.join(t for t in text[first-1:end+1] if t)
    return article,first,end+1,read_clause(s,lang,y,direction)

def collect(law,lex,pages=None,record=False):
    verify(law,LAW);verify(lex,LEX)
    if record:
        assert pages
        evidence=source_pages(pages)
    else:
        evidence=json.loads(PIN.read_text())
        if pages:assert source_pages(pages)==evidence,'Adilet snapshot changed'
    annualActs={int(r['year']):r['act'] for r in open_rows('budget_figures') if int(r['year'])>=2005}
    assert sorted(annualActs)==list(range(2005,2027))
    files={(p.stem,l):p for l in LANG for p in (law/l).rglob('*.md')
           if p.stem in [*ACTS,*annualActs.values(),CODE]}
    folders={r['act']:lex/Path(r['file']).parent for r in open_rows('source_index') if r['act'] in ACTS}
    rows=[];sources=[];annex=[];annuals={};plans={};shuffled=[]
    def source(act,language,kind,article,point,path,first,last,body,ref=''):
        sources.append(dict(act=act,language=language,kind=kind,article=article,point=point,
            file=path,first=first,last=last,sha256=digest(body),adilet=ref))
    for j,a in enumerate(ACTS):
        start=2005+3*j
        for l in LANG:
            webHash,approved=evidence[a+'/'+l]
            copies=[]
            if (a,l) in files:copies.append(('LawCodex',files[a,l],law))
            if l=='ru':
                f=folders[a]
                for p in sorted(f.glob('статья-00[12].md')) or [f/'текст.md']:copies.append(('Lexifina',p,lex))
            found=Counter()
            for name,p,base in copies:
                raw=p.read_text().splitlines()
                text=[clean(t) for t in raw]
                indices=[i for i,t in enumerate(text) if re.match(r'^[1-3]\. (?:Установить бюджетные|Облыстық|Республикалық)',t)][:6]
                for i in indices:
                    k=found[name];found[name]+=1
                    assert k<6 and int(text[i][0])==k%3+1,(a,l,name,k)
                    stop=i
                    while len(MONEY.findall(' '.join(text[i:stop+1])))<len(approved[k]):
                        stop+=1
                        assert stop<len(text) and stop-i<=52,(a,l,i)
                    body=' '.join(t for t in text[i:stop+1] if t)
                    assert read_clause(body,l,start+k%3,k//3+1)==approved[k],(a,l,k)
                    source(a,l,name,k//3+1,k%3+1,p.relative_to(base).as_posix(),i+1,stop+1,body,webHash)
            assert all(found[name]==6 for name,_,_ in copies),(a,l,found)
            for k,items in enumerate(approved):
                d=k//3+1;y=start+k%3
                plans[y,d,l]=items
                for seq,(z,v) in enumerate(items):
                    rows.append(dict(year=y,kind='plan',act=a,language=l,article=d,point=k%3+1,
                                     direction=d,sequence=seq,region=z,name=NAMES[z],thousands=v))
    for y,a in sorted(annualActs.items()):
        for l in LANG:
            path=files[a,l]
            ts=[clean(t) for t in path.read_text().splitlines()]
            for d in (1,2):
                n,start,end,entries=annual(ts,l,y,d)
                webHash=''
                if y==2026:
                    webHash,copy=evidence[f'annual/{l}/{n}']
                    assert copy==entries
                body=' '.join(t for t in ts[start-1:end] if t)
                source(a,l,'Annual',n,'',path.relative_to(law).as_posix(),start,end,body,webHash)
                plan=plans[y,d,l]
                assert dict(plan)==dict(entries),(y,d,l)
                if plan!=entries:shuffled.append([y,d,l])
                annuals[y,d,l]=entries
                for seq,(z,v) in enumerate(entries):
                    rows.append(dict(year=y,kind='annual',act=a,language=l,article=n,point='',
                                     direction=d,sequence=seq,region=z,name=NAMES[z],thousands=v))
    for l in LANG:
        p=files[CODE,l]
        text=[norm(t) for t in p.read_text().splitlines()]
        for z,line in zip([*range(2043,2055),2063],[*range(4373,4396,2),4413],strict=True):
            line-=122 if l=='kk' else 0
            t=text[line-1]
            h=evidence[f'code/{l}/{z}']
            if digest(t)!=h:
                # In this capture only the order of the first three listed
                # jurisdictions differs. Require that exact edit and nothing else.
                assert (z,l)==(2053,'kk')
                old='Облыстардың, республикалық маңызы бар қалалардың, астананың,'
                new='Астананың, облыстардың, республикалық маңызы бар қалалардың,'
                assert t.startswith(old) and digest(new+t[len(old):])==h
            source(CODE,l,'Budget Code',80 if z==2063 else 79,
                   1 if z<=2045 or z==2063 else 2 if z<=2050 else 3,
                   p.relative_to(law).as_posix(),line,line,t,h)
    p=files[ACTS[-1],'ru']
    lines=p.read_text().splitlines()
    for i in [0,1,2,3,4,6]:
        line=163+i*2
        t=norm(lines[line-1])
        h=evidence[f'clause/ru/{i}'][1]
        assert digest(t)==h
        source(ACTS[-1],'ru','Expenses' if i<5 else 'Term',3 if i<5 else 4,
               '',p.relative_to(law).as_posix(),line,line,t,h)
    raw=[(i,[clean(v) for v in t.split('|')[1:-1]]) for i,t in enumerate(lines,1)
         if t.startswith('|') and t.count('|')==6 and '---' not in t]
    bounds=[i for i,(n,row) in enumerate(raw) if row[-1]=='2028 год']+[len(raw)]
    assert len(bounds)==6
    frames={}
    for n in range(1,6):
        data=raw[bounds[n-1]:bounds[n]]
        table=[x[1] for x in data]
        pin,rus=evidence['annex/ru/'+str(n)]
        kaz=evidence['annex/kk/'+str(n)][1]
        assert digest(json.dumps(table,ensure_ascii=False))==pin
        assert parse_table(n,table,'ru')==rus
        assert len(rus)==[29,9,1,1,1][n-1]
        frames[n]=rus
        for idx,(group,other) in enumerate(zip(rus,kaz,strict=True)):
            for (ri,r,v),(ki,k,w) in zip(group,other,strict=True):
                assert r==k and v==w,(n,idx,r,k,v,w)
                row=dict(annex=n,section=idx,region=r,name=NAMES[r],line=data[ri-1][0],
                         russianRow=ri,kazakhRow=ki)
                for j,num in enumerate(v):row[str(j+2026)]=num
                annex.append(row)
    if record:PIN.write_text(json.dumps(evidence,sort_keys=True,separators=(',',':'))+'\n')
    for stem,ds in [('transfer_sources',sources),('transfer_amounts',rows),('transfer_annexes',annex)]:write(stem,ds)
    summary=dict(planYears=24,annualYears=22,planValues=sum(r['kind']=='plan' for r in rows)//2,
       annualValues=sum(r['kind']=='annual' for r in rows)//2,permutations=shuffled,
       annexRows=len(annex),annexFigures=sum(row[str(y)]!=None for row in annex for y in range(2026,2029)),
       sourceRanges=len(sources),regions=NAMES)
    Path('results/transfers.json').write_text(json.dumps(summary,ensure_ascii=False,indent=1)+'\n')
    print('General transfers',{k:v for k,v in summary.items() if k!='regions'})
    return plans,annuals,frames

def lean(plans,annuals,frames):
    def bracket(xs):return '['+','.join(xs)+']'
    def opt(v):return 'none' if v is None else 'some '+str(v)
    def schedule(source,y,d,l):
        amt,*xs=source[y,d,l]
        return '⟨'+str(amt[1])+','+bracket(f'({z},{v})' for z,v in xs)+'⟩'
    def pair(source,y,l):
        return '⟨'+','.join(schedule(source,y,d,l) for d in [1,2])+'⟩'
    def year(y):
        annual='none' if (y,1,'ru') not in annuals else 'some ('+','.join(pair(annuals,y,l) for l in LANG)+')'
        return '⟨'+str(y)+','+','.join(pair(plans,y,l) for l in LANG)+','+annual+'⟩'
    def col(group,j):
        return '⟨'+opt(group[0][2][j])+','+bracket(f'({k},{opt(v[j])})' for _,k,v in group[1:])+'⟩'
    head=['-- Generated by tools/transfers.py','import KzLaw.Kernel.Transfer']
    head.extend('import KzLaw.Acts.'+a+'.S0' for a in ACTS+[CODE] if a!=ACTS[6])
    out=head+['','namespace KzLaw.TransferData','open Transfer','set_option maxHeartbeats 12000000',
              'set_option maxRecDepth 8000','']
    refs=[]
    for i,a in enumerate(ACTS):
        y=2005+i*3
        years=[]
        for n in range(y,y+3):
            out.append(f'def y{n} : Year := '+year(n))
            years.append('y'+str(n))
        out.extend([f'theorem checked{y} : '+bracket(years)+'.all Year.valid = true := by decide +kernel',''])
        if a!=ACTS[6]:
            for d in [1,2]:
                refs.extend(f'⟨Acts.{a}.«a{d}», "{i+1}", some {i}⟩' for i in range(3))
    out.extend(['def series : List Year := '+bracket('y'+str(n) for n in range(2005,2029)),
                'theorem sequential : series.map Year.year = (List.range 24).map (2005 + ·) := by decide +kernel',''])
    refs.extend(f'⟨Acts.{CODE}.«a{n}», "{p}", some {p-1}⟩' for n,p in [(79,1),(79,2),(79,3),(80,1)])
    refs.extend(f'⟨Acts.{ACTS[-1]}.«a{n}», "", none⟩' for n in [3,4]+['annex'+str(i) for i in range(1,6)])
    out.extend(['noncomputable def locations : List Loc := [\n  '+',\n  '.join(refs)+']',
        'theorem located : locations.length = 53 ∧ locations.all Loc.inForce = true := by decide +kernel',''])
    for i in range(1,6):
        for j in range(3):
            key=f'a{i}y{2026+j}'
            rows=[col(g,j) for g in frames[i]]
            out.append('def '+key+' : Column := '+rows[0])
            if i<=2:
                out.append('def '+key+'Parts : List Column := [\n  '+',\n  '.join(rows[1:])+']')
                out.append(f'theorem {key}Sums : {key}.valid = true ∧ {key}Parts.all Column.valid = true := by decide +kernel')
                out.append(f'theorem {key}PartsSum : reconciles {key} {key}Parts = true := by decide +kernel')
            else:
                out.append(f'theorem {key}Sums : {key}.valid = true := by decide +kernel')
            out.append('')
    out.extend(['end KzLaw.TransferData',''])
    Path('KzLaw/TransferData.lean').write_text('\n'.join(out))

if __name__=='__main__':
    args=sys.argv[1:]
    lean(*collect(Path(args[0]),Path(args[1]),Path(args[2]) if len(args)>2 else None,'--record' in args))
