"""Recheck the paragraphs behind the identity document example.
The saved evidence is an index of anchors and hashes, without HTML pages."""
import json,sys
from pathlib import Path
from age_sources import norm,open_rows
from catalog import verify,LAW,LEX,write
from percentage_sources import blocks
from rules import digest

ACT='Z1300000073'
PIN=Path('tools/filing_evidence.json')
# Article, first line in Russian archive, first block on Adilet, and paths.
SECTIONS=[('6',129,55,['1']+['1/'+str(i) for i in range(1,13)]+['special','2','3','4']),
          ('7',167,73,['1']+['1/'+str(i) for i in range(1,10)]+['2','2-1','3','3b','3c']),
          ('19',331,147,['lead']+['0/'+str(i) for i in range(1,12) if i!=5])]

def collect(law,lex,pages=None,record=False):
    verify(law,LAW)
    verify(lex,LEX)
    rel,=[Path(r['file']).parent for r in open_rows('source_index') if r['act']==ACT]
    saved={} if record else json.loads(PIN.read_text())
    result={};rows=[]
    texts={(x['article'],x['path']):x['body'] for x in open_rows('filing_items') if x['act']==ACT}
    assert len(texts)==19
    for shift,lang,short in [(0,'rus','ru'),(2,'kaz','kk')]:
        p,=(law/short).rglob(ACT+'.md')
        raw=p.read_text().splitlines()
        archive=list(blocks(pages,ACT,lang)) if pages else None
        for article,start,first,paths in SECTIONS:
            mirror=(lex/rel/f'статья-{int(article):03}.md').read_text().splitlines()
            for i,path in enumerate(paths):
                line=start+shift+2*i
                if article=='19' and i>=5:
                    line+=2
                    assert raw[start+shift+9].startswith('> 5)')
                t=norm(raw[line-1])
                key=f'{lang}/{article}/{path}'
                block=first+shift+i
                if archive:
                    tag,anchor,body=archive[block]
                    assert tag=='p' and anchor and norm(body)==t,(key,t[:42],body[:42])
                else:anchor=saved[key][0]
                result[key]=[anchor,digest(t)]
                ref=''
                if lang=='rus':
                    ref,=[j for j,x in enumerate(mirror,1) if norm(x)==t]
                    if (article,path) in texts:assert texts[article,path]==t
                rows.append(dict(act=ACT,article=article,path=path,language=lang,
                    file=p.relative_to(law).as_posix(),line=line,mirror=ref,block=block,
                    anchor=anchor,sha256=digest(t)))
    assert len(rows)==len(result)==86
    if record:
        assert pages
        PIN.write_text(json.dumps(result,sort_keys=True,indent=1)+'\n')
    else:assert saved==result,'identity document evidence changed'
    write('filing_sources',rows)
    print('Identity documents, 86 bilingual blocks, 43 Russian mirror matches')

if __name__=='__main__':
    args=sys.argv[1:]
    collect(Path(args[0]),Path(args[1]),Path(args[2]) if len(args)>2 else None,'--record' in args)
