"""Reproduce six flags against both archives. Optional HTML check for eight
Adilet pages and the amending act's publication record. Store only digests,
block locations, the short edit and its effective date."""
import csv,html,json,re,sys
from pathlib import Path
from catalog import LAW,LEX,verify,write
from age_sources import norm
from percentage_sources import blocks
from rules import digest

HOUSE='Z970000094_'
INTRO='Z2500000207'
BASE='Z2500000245'
EDIT='Z2600000291'
FIX=Path('tools/citation_evidence.json')

def corrections(old,edits):
    assert len(old)==3 and len(edits)==2
    out=[]
    for i,line in enumerate(old):
        before,after=re.findall(r'"([^"]+)"',edits[int(i>0)])
        assert before==('пункта 9' if i else 'пунктом 9') and after==before[:-1]+'8'
        assert line.count(before)==1 and before+' статьи 59' in line
        out.append(line.replace(before,after))
    return out

def sources(law,lex,pages=None,record=False):
    verify(law,LAW);verify(lex,LEX)
    known={} if record else json.loads(FIX.read_text())
    pins={};registry=[];memo={};replay=[]
    def check(a,l,i,text=None):
        key=f'{a}/{l}/{i}'
        if pages:
            if (a,l) not in memo:memo[a,l]=list(blocks(pages,a,l))
            _,anchor,t=memo[a,l][i]
            t=norm(t)
            if text is not None:assert text==t,(key,text[:35],t[:35])
            sha=digest(t)
        else:
            anchor,sha=known[key]
            if text is not None:assert sha==digest(text),key
        assert key not in pins
        pins[key]=[anchor,sha]
        return anchor,sha
    def lines(f,first,count,step=2):
        data=f.read_text().splitlines()
        return [norm(data[first-1+step*i].lstrip('# ')) for i in range(count)]
    lawroots=[law/'ru/zakony',law/'kk/zandar']
    housing=next((lex/'законы/1997').glob('94-*/преамбула.md'))
    quoted=next((lex/'законы/2025').glob('207-*/статья-042.md'))
    for j,l in enumerate(('rus','kaz')):
        start=[1507,1498][j];first=[531,537][j]
        snap=lines(lawroots[j]/'1997'/f'{HOUSE}.md',start,71)
        edit=lines(lawroots[j]/'2025'/f'{INTRO}.md',first,71)
        if not j:
            assert lines(housing,614,71,1)==snap
            assert lines(quoted,1,71,1)==edit
        else:assert snap==edit
        changes=[('объекта информатизации','цифрового объекта'),('объекте информатизации','цифровом объекте')] if not j else [
            ('ақпараттандыру объектісінде','цифрлық объектіде'),
            ('ақпараттандыру объектісін','цифрлық объектіні'),('ақпараттандыру объектісі','цифрлық объект')]
        for i,t in enumerate(edit):
            now=t
            for old,new in changes:now=now.replace(old,new)
            assert (t!=now)==(i in [5,6,36,41]),(i,l)
            if not j:assert now==snap[i]
            k=[655,658][j]+i;u=262+j+i
            ha,hs=check(HOUSE,l,k,now)
            qa,qs=check(INTRO,l,u,t)
            registry.append(dict(language=l,offset=i,line=start+2*i,amendmentLine=first+2*i,
                mirrorLine=614+i if not j else '',amendmentMirror=i+1 if not j else '',
                block=k,anchor=ha,sha256=hs,amendmentBlock=u,amendmentAnchor=qa,
                amendmentHash=qs,archiveHash=digest(snap[i]),termChanged=int(t!=now)))
        assert [re.match(r'(\d+)\)',s)[1] for s in edit[19:41]]==[str(i) for i in range(1,23)]
        assert [re.match(r'(\d+)\)',s)[1] for s in edit[55:66]]==[str(i) for i in range(1,12)]
        assert edit[41].startswith('6. ') and edit[42].startswith('7. ')
        assert ('6-тармағының 9) және 11)' if j else '9) и 11) пункта 6') in edit[47]
        assert all(('орынтұрақ' if j else 'парковочных') in edit[i] for i in (27,29))
        assert all(('орынтұрақ' if j else 'парковочных') not in edit[i] for i in (63,65))
    # Article 1(18) of the amending act is an explicit exception.
    for j,l in enumerate(('rus','kaz')):
        act=lines(lawroots[j]/'2026'/f'{EDIT}.md',569,8)
        for k,t in enumerate(act):check(EDIT,l,280+k,t)
        if j:
            assert all(v in act[2]+' '+act[3] for v in ['9-тармағында','8-тармағында','9-тармағының','8-тармағының'])
            assert '18-тармағын' in act[5] and 'алғашқы ресми жарияланған' in act[5]
        else:
            assert 'профилактике правонарушений' in act[0] and 'пункте 5 статьи 66' in act[1]
            assert '1 июля 2026' in act[4] and 'пункта 18 статьи 1' in act[5]
            assert 'со дня его первого официального опубликования' in act[5]
            old=lines(lawroots[0]/'2025'/f'{BASE}.md',1517,3)
            revised=corrections(old,act[2:4])
            assert lines(next((lex/'законы/2025').glob('245-*/статья-066.md')),17,3,1)==revised
        for i in range(7):
            text=None if j else lines(lawroots[0]/'2025'/f'{BASE}.md',1327+2*i,1)[0]
            check(BASE,l,661+j+i,text)
            if pages:
                marker=['8.','1)','2)','3)','4)','5)','9.'][i]
                assert memo[BASE,l][661+j+i][2].startswith(marker+' ')
        for i in range(3):
            anchor,sha=check(BASE,l,756+j+i,None if j else revised[i])
            if pages and j:
                val=memo[BASE,l][757+i][2]
                assert '59-баб' in val and '8-тармағ' in val
                assert re.findall(r'(\d+)\)',val)==[[],['2','3','5'],['1']][i]
            replay.append(dict(language=l,paragraph=i+1,originalLine=1517+i*2 if not j else '',
                oldHash=digest(old[i]) if not j else '',amendmentLine=573+int(i>0)*2,
                newLine=17+i if not j else '',block=756+j+i,anchor=anchor,newHash=sha,
                before=9,after=8,flags=['','71 72 73','74'][i],effective='2026-05-20'))
    with open('results/imprints.csv') as f:
        days={r['outlet']:r['day'] for r in csv.DictReader(f) if r['act']==EDIT}
    assert days=={'ru':'2026-05-20','kk':'2026-05-20','bank':'2026-05-22'}
    if pages:
        records=[norm(html.unescape(x)) for x in re.sub('<[^>]*>',' ',(pages/'info.html').read_text()).splitlines() if '31323' in x]
        assert len(records)==1 and '30721' in records[0]
        assert re.findall(r'\d\d\.\d\d\.\d{4}',records[0])==['20.05.2026','20.05.2026','22.05.2026']
        pins['info']=digest(records[0])
    else:pins['info']=known['info']
    assert len(pins)==321 and len(registry)==142 and len(replay)==6
    if record:
        assert pages and not FIX.exists()
        FIX.write_text(json.dumps(pins,ensure_ascii=False,sort_keys=True,indent=1)+'\n')
    assert pins==json.loads(FIX.read_text())
    write('housing_sources',registry);write('citation_edits',replay)
    print('Article 42 and references',len(pins)-1,'Adilet blocks and publication record')

if __name__=='__main__':
    sources(Path(sys.argv[1]),Path(sys.argv[2]),Path(sys.argv[3]) if len(sys.argv)>3 else None,'--record' in sys.argv)
