"""Verify the two versions of the 15-part list in Article 48(7-1).
Run in the released repository root with the pinned LawCodex path and
optionally four saved public pages. See GROUPED.md.
"""
from pathlib import Path
import sys,csv,re,json
from rules import digest
from percentage_sources import blocks
from catalog import LAW,verify
from parallel import indexed

A='Z000000126_'
B='Z2200000138'
def expand(t,lang):
    # A closed grammar. A change in any printed index forces review.
    seq=re.findall(r'\d+(?:-\d+)*',t)
    if lang=='rus':
        assert 'настоящего Закона не применяются' in t
        assert 'подпункта 4) пункта 1 и подпункта 7) пункта 2 статьи 55-4' in t
        assert seq=='2 4 7 8 1 53-3 2 3 5 2 53-4 1 53-5 5 54-1 3 55 1 55-1 4 1 7 2 55-4 2 69 2 71'.split()
        def two(q,n):return seq[n],seq[q]
        first=[(seq[5],seq[4]+'/'+s) for s in seq[:4]]+[(seq[10],seq[9]+'/'+s) for s in seq[6:9]]
        core=[two(i,i+1) for i in (11,13,15,17)]
        extra=[(seq[23],seq[i+1]+'/'+seq[i]) for i in (19,21)]
        tail=[two(i,i+1) for i in (24,26)]
    else:
        assert t.startswith('Осы Заңның') and t.endswith('қолданылмайды.')
        assert '55-4-бабы 1-тармағы 4) тармақшасының және 2-тармағы 7) тармақшасының' in t
        assert seq=='53-3 1 2 4 7 8 53-4 2 2 3 5 53-5 1 54-1 5 55 3 55-1 1 55-4 1 4 2 7 69 2 71 2'.split()
        first=[(seq[0],seq[1]+'/'+s) for s in seq[2:6]]+[(seq[6],seq[7]+'/'+s) for s in seq[8:11]]
        core=[(seq[i],seq[i+1]) for i in (11,13,15,17)]
        extra=[(seq[19],seq[i]+'/'+seq[i+1]) for i in (20,22)]
        tail=[(seq[i],seq[i+1]) for i in (24,26)]
    return first+core+extra+tail

def verify_all(law,pages):
    verify(law,LAW)
    files={(l,p.stem):p for l in ('ru','kk') for p in (law/l).rglob('*.md') if p.stem in [A,B]}
    rows=[];references={}
    with open('results/insurance_sources.csv') as f:pins=list(csv.reader(f))[1:]
    for code,lang in [('ru','rus'),('kk','kaz')]:
        ru=code=='ru'
        originals={a:files[code,a].read_text().splitlines() for a in [A,B]}
        captures={a:list(blocks(pages,a,lang)) for a in [A,B]} if pages else {}
        def norm(t):
            t=' '.join(t.replace('\\','').replace('&quot;','"').split())
            return t if ru else t.replace('i','і')
        def pin(act,name,line):
            raw=originals[act][line-1].removeprefix('> ').removeprefix('### ')
            t=norm(raw)
            if not pages:i,b=pins[len(rows)][4:6]
            else:(i,b),=[(i,b) for i,(_,b,s) in enumerate(captures[act]) if norm(s)==t and (name!="insert" or b==("z938" if ru else "z939"))]
            rows.append([act,lang,name,str(line),str(i),b,digest(t)])
            return t
        assert pin(B,'owner',831 if ru else 835).startswith('11.')
        assert '48' in pin(B,'change',1877 if ru else 1881)
        assert '7-1' in pin(B,'insert',1889 if ru else 1893)
        assert pin(B,'start',1891 if ru else 1895)=='"'+pin(A,'start',3207 if ru else 3200)
        inserted=pin(B,'list',1893 if ru else 1897)
        assert inserted==pin(A,'list',3209 if ru else 3202)
        first=pin(B,'delete48',2121 if ru else 2125)
        second=pin(B,'delete50',2133 if ru else 2137)
        assert re.findall(r'\d+(?:-\d+)*',first)==['48','55-1']
        assert re.findall(r'\d+(?:-\d+)*',second)==['50','55-3','55-4','55-5','55-6']
        for s in (first,second):assert ('исключить' if ru else 'алып тасталсын') in s
        for n,i in [('55-1',3803 if ru else 3796),('55-4',3827 if ru else 3820)]:
            pin(A,'heading'+n,i-2)
            note=pin(A,'removed'+n,i)
            assert n in note and '138' in note and '12.07.2022' in note
            assert ('исключена' if ru else 'алып тасталды') in note
        idx=indexed(files[code,A],code)
        items=expand(inserted,lang)
        references[lang]=items
        for n,p in items:
            if n in ('55-1','55-4'):
                assert (n,p) not in idx
            else:
                q,text=idx[n,p]
                assert pin(A,n+'/'+p,q)==norm(text)
    refs=references['rus']
    assert refs==references['kaz'] and len(refs)==len(set(refs))==15
    with open('results/coverage.csv') as f:
        data={(r['article'],r['path']):r for r in csv.DictReader(f) if r['act']==A}
    paths=[]
    for n,p in refs:
        if n in ('55-1','55-4'):
            assert data[n,'']['status']=='excluded' and (n,p) not in data
            paths.append([n,p,'','article excluded'])
        else:
            assert data[n,p]['status']=='live'
            paths.append([n,p,data[n,p]['index'],'located'])
    assert len(rows)==50 and rows==pins
    return rows,paths


if __name__=='__main__':
    rows,paths=verify_all(Path(sys.argv[1]),Path(sys.argv[2]) if len(sys.argv)>2 else None)
    with open('results/insurance_targets.csv') as f:
        assert list(csv.reader(f))==[['article','path','index','result']]+paths
    print('Insurance references. 50 locations, 15 destinations per language, 12 located, 3 under excluded articles.')
