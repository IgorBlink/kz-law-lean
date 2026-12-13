"""Pin Civil Code paragraphs in two languages, preserving source coordinates."""
from pathlib import Path
import sys
from percentage_sources import blocks
from catalog import write
from rules import digest
from age_sources import open_rows

ACT='K940001000_'
ARTICLES=['286']*2+['287']*11+['288']*2+['289']*7
PARTS=['title','body','title','1','1','2','3','3','3','4','4','5','5',
       'title','body','title','1','1','2','2','2','3']

def norm(t):
    return ' '.join(t.lstrip('># ').replace('\\','').replace('&quot;','"').replace('i','і').split())

def check(law,web=None,record=False):
    rows=[]
    pins=[] if record else open_rows('debt_sources')
    for lang,code,path,first,block in [('ru','rus','kodeksy',3733,1640),('kk','kaz','kodekster',3741,1628)]:
        src=Path(lang)/path/(ACT+'.md')
        lines=(law/src).read_text().splitlines()
        page=list(blocks(web,ACT,code)) if web else None
        anchor=''
        for j,(n,p) in enumerate(zip(ARTICLES,PARTS,strict=True)):
            i=first+2*j+2*int(lang=='ru' and j>=13)
            t=norm(lines[i-1])
            if page:
                hits=[k for k,(_,_,v) in enumerate(page) if norm(v)==t]
                assert hits==[block+j],(lang,n,p,hits)
                anchor=page[block+j][1] or anchor
            else:anchor=pins[len(rows)]['anchor']
            assert anchor and t
            rows.append(dict(act=ACT,language=lang,article=n,part=p,line=str(i),lawfile=src.as_posix(),
                             pageBlock=str(block+j),anchor=anchor,sha256=digest(t)))
    if record:
        assert web
        write('debt_sources',rows)
    else:assert rows==pins
    print('Civil Code paragraphs and headings checked',len(rows),'web' if web else 'pinned')

if __name__=='__main__':
    check(Path(sys.argv[1]),Path(sys.argv[2]) if len(sys.argv)>2 else None,'--record' in sys.argv)
