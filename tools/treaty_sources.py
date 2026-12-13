"""Verify normalized archived passages against unique spans in captured public pages."""
from pathlib import Path
import html,re,sys
from catalog import write
from age_sources import open_rows
from rules import digest
from treaties import normal,read_span

VAT='Z980000271_'
ROLES='notice 1a 1b 1c 2 3.1 3.2 4 5.1 5.2 5.3 execution interpretation'.split()
LINES={'ru':[37,49,51,53,59,65,67,73,79,81,83,85,87],
       'kk':[28,40,42,44,48,52,54,58,62,64,66,68,70]}
def flat(t):
    return ''.join(normal(t).split()).replace('\u200b','')

def check(law,folder=None,record=False):
    old=[] if record else open_rows('treaty_sources')
    rows=[]
    for r in open_rows('treaty_directions'):
        a=r['act']
        if r['comparison'] not in ('singleDifference','differentLists') and r['ru_method']!='sharedYear':continue
        for lang,code in [('ru','rus'),('kk','kaz')]:
            p=r[lang+'_file']
            src=(law/p).read_text()
            inputs=[('direction',int(r[lang+'_first']),int(r[lang+'_last']))]
            if a==VAT:
                inputs.extend((role,j,j) for role,j in zip(ROLES,LINES[lang],strict=True))
            if a=='Z960000021_' and lang=='kk':inputs.append(('annexHeading',34,34))
            if folder:
                raw=(folder/f'{a}-{code}.html').read_text()
                web=flat(html.unescape(re.sub('<[^>]*>','',raw)))
            for role,i,j in inputs:
                s=read_span(src,i,j)
                assert s
                t=flat(s)
                if folder:
                    assert web.count(t)==1,(a,lang,role)
                    at=web.index(t)
                else:at=int(old[len(rows)]['start'])
                rows.append(dict(act=a,language=lang,role=role,file=p,line=str(i),last=str(j),
                    sha256=digest(s),normalized=digest(t),start=str(at),stop=str(at+len(t))))
    if record:
        assert folder
        write('treaty_sources',rows)
    else:assert rows==old
    print('Treaty source spans',len(rows),'web' if folder else 'pinned')

if __name__=='__main__':
    check(Path(sys.argv[1]),Path(sys.argv[2]) if len(sys.argv)>2 else None,'--record' in sys.argv)
