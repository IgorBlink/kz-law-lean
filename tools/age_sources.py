"""Tie age models to both archives and optional Adilet captures.
Only public paragraph hashes, anchors, short edits and parameters are saved."""
import csv,datetime,html,json,re,sys
from collections import Counter
from pathlib import Path
from catalog import LAW,LEX,verify,write
from percentage_sources import blocks
from rules import digest

SOC='K2300000224'
SCI='Z2400000103'
EDIT='Z2600000321'
FIX=Path('tools/age_evidence.json')
# article, number of paragraphs, first archive lines and first HTML blocks
SOCIAL=[(199,3,5735,5429,2643,2631),(200,9,5743,5437,2647,2635),
        (205,3,5867,5557,2701,2688),(206,6,5877,5567,2705,2692),
        (207,18,5929,5619,2730,2717)]
EDITS=[('30','2',899,895,482,250),('31','1',923,919,494,251),('31','3',927,923,496,251)]
AMEND={169:347,170:349,171:351,173:355,250:509,251:511,370:749,371:751,372:753,373:755}

def norm(t):
    return ' '.join(t.strip().replace('\\','').replace('&quot;','"').replace('\u200b','').split())
def open_rows(name):
    with open('results/'+name+'.csv') as fp:return list(csv.DictReader(fp))
def evidence(law,lex,pages=None,record=False):
    verify(law,LAW);verify(lex,LEX)
    paths={(l,p.stem):p for l in ('ru','kk') for p in (law/l).rglob('*.md') if p.stem in (SOC,SCI,EDIT)}
    pin={k:[norm(s) for s in p.read_text().splitlines()] for k,p in paths.items()}
    folders={r['act']:lex/Path(r['file']).parent for r in open_rows('source_index') if r['act'] in (SOC,SCI)}
    def mirror(a,n,t):
        f=folders[a]/('статья-'+str(n).zfill(3)+'.md')
        if not f.exists():return 0
        hits=[i for i,v in enumerate(f.read_text().splitlines(),1) if norm(v)==t]
        return hits[0] if len(hits)==1 else 0
    known={} if record else json.loads(FIX.read_text())
    archive={};data={};social=[];science=[]
    def get(a,l,i,t=None):
        k=f'{a}/{l}/{i}'
        if pages:
            if (a,l) not in archive:archive[a,l]=list(blocks(pages,a,l))
            _,anchor,s=archive[a,l][i]
            s=norm(s)
            if t is not None:assert s==t,(k,t[:45],s[:45])
        else:
            anchor=known[k][0];s=t if t is not None else known[k][2]
        # Without a pinned Kazakh copy of the amending act, retain only the hashes.
        if s is None:
            assert a==EDIT and l=='kaz'
            data[k]=known[k]
        else:
            data[k]=[anchor,digest(s),None]
        return anchor,data[k][1]
    for j,(l,lang) in enumerate([('ru','rus'),('kk','kaz')]):
        for n,count,ru,kk,ir,ik in SOCIAL:
            for offset in range(count):
                line=(ru,kk)[j]+2*offset;i=(ir,ik)[j]+offset
                raw=pin[l,SOC][line-1]
                published=raw;status='same'
                if l=='kk' and line in (5439,5443):
                    published=raw.replace('ақпараттық','цифрлық')
                    status='systemTerm'
                if l=='kk' and line==5561:
                    published=raw.replace('зейнеткерлiк','зейнеткерлік')
                    status='letter'
                anchor,sha=get(SOC,lang,i,published)
                social.append(dict(article=n,language=lang,line=line,block=i,anchor=anchor,
                    comparison=status,sha256=digest(raw),published=sha,
                    secondLine=mirror(SOC,n,raw) if j==0 else ''))
                if n==206 and offset:
                    nums=list(map(int,re.findall(r'\d+',raw)))
                    year=2022+offset
                    assert sorted(nums)==sorted([1,year,[60,65,70,70,70][offset-1],2,[100,105,110,118,120][offset-1]])
                if n==207 and offset>=3 and offset<=12:
                    year=[2018,2019,2020,2021,2022,2023,2028,2029,2030,2031][offset-3]
                    months=702+6*(offset-3)
                    countYears=str(months//12)+(',5' if months%12 else '')
                    assert sorted(re.findall(r'\d+(?:,\d+)?',raw))==sorted([str(year),'1',countYears])
        for i,line in AMEND.items():
            get(EDIT,lang,i,pin['ru',EDIT][line-1] if j==0 else None)
        if j==0:
            definition=pin[l,EDIT][354][1:-2]
            assert 'до сорока четырех лет включительно' in definition
            assert 'не более десяти лет' in definition and 'до достижения им возраста трех лет' in definition
            assert mirror(SCI,1,definition)>0
            get(SCI,lang,42,definition)
        else:
            k=f'{SCI}/{lang}/42'
            if pages:
                get(SCI,lang,42)
                assert norm(archive[EDIT,lang][173][2])[1:-2]==norm(archive[SCI,lang][42][2])
            else:data[k]=known[k]
        for n,path,ru,kk,block,op in EDITS:
            line=(ru,kk)[j];before=pin[l,SCI][line-1]
            deletion=(' в возрасте до сорока лет включительно' if l=='ru' else
                'қырық жастағы ғалымдарды қоса алғандағы ' if n=='30' else ', қырық жастағы ғалымдарды қоса алғандағы')
            assert before.count(deletion)==1
            after=before.replace(deletion,'')
            anchor,sha=get(SCI,lang,block,after)
            old,change=data[f'{EDIT}/{lang}/{op}'][:2]
            if pages:assert '"'+deletion.strip()+'"' in archive[EDIT,lang][op][2]
            if not j:assert mirror(SCI,n,after)>0
            science.append(dict(language=lang,article=n,path=path,line=line,sha256=digest(before),
                deletion=deletion,editAnchor=old,editHash=change,anchor=anchor,published=sha,
                secondLine=mirror(SCI,n,after) if not j else ''))
    imprints=[r for r in open_rows('imprints') if r['act']==EDIT]
    assert [(r['outlet'],r['day'],r['serial']) for r in imprints]==[
        ('kk','2026-06-25','31348'),('ru','2026-06-25','30746'),('bank','2026-06-29','')]
    assert min(r['day'] for r in imprints)=='2026-06-25'
    assert 'шестидесяти календарных дней' in pin['ru',EDIT][748]
    assert 'пункта 16' in pin['ru',EDIT][750]
    assert datetime.date(2026,6,25)+datetime.timedelta(days=61)==datetime.date(2026,8,25)
    if pages:
        records=[norm(html.unescape(x)) for x in re.sub('<[^>]*>',' ',(pages/'info.html').read_text()).splitlines() if '31348' in x]
        assert len(records)==1 and records[0].count('25.06.2026')==2 and '30746' in records[0]
        data['info']=digest(records[0])
    else:data['info']=known['info']
    if record:
        assert pages and not FIX.exists()
        FIX.write_text(json.dumps(data,ensure_ascii=False,sort_keys=True,indent=1)+'\n')
    assert data==json.loads(FIX.read_text())
    write('pension_sources',social);write('scientist_edits',science)
    print('Age evidence',len(data)-1,'Adilet passages, pension',Counter(r['comparison'] for r in social),
          'mirror',sum(bool(r['secondLine']) for r in social),'science edits',len(science))
if __name__=='__main__':
    evidence(Path(sys.argv[1]),Path(sys.argv[2]),Path(sys.argv[3]) if len(sys.argv)>3 else None,
             '--record' in sys.argv)
