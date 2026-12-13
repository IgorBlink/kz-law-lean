"""Match separately archived blocks to two language editions of each historical act."""
from pathlib import Path
import re,sys
from catalog import write
from age_sources import open_rows
from percentage_sources import blocks
from rules import digest

ACTS={1996:'Z960000027_',1999:'Z990000415_',2000:'Z000000134_'}
COUNTS={1996:45,1999:38,2000:26}
PARTS={(1996,1):7,(1999,1):10,(1999,12):2,(2000,1):5,(2000,8):2,(2000,25):3}

def text(s):
    return s.strip().lstrip('# ').replace('\\','').replace('&quot;','"')

def norm(s):
    return ''.join(text(s).replace('i','і').split())

def split_tail(t):
    p=t.index('3) обеспечению контроля')
    q=t.index('Статья 26. Настоящий Закон')
    u=t.index(' Президент Республики',q)
    assert t.startswith('2) ') and t[q:u].endswith('со дня опубликования.')
    return {(25,2):(0,p-1),(25,3):(p,q-1),(26,0):(q,u)}

def check(law,lex,pages=None,record=False):
    old=[] if record else open_rows('clemency_sources')
    catalogue={r['id']:r for r in open_rows('catalog')}
    out=[]
    for year,a in ACTS.items():
        for lang,code,pattern in [('ru','rus',r'^Статья (\d+)\.'),('kk','kaz',r'^(\d+)-бап\.')]:
            src,=(law/lang).rglob(a+'.md')
            raw=src.read_text()
            assert digest(raw)==catalogue[a][lang+'_sha256']
            lines=raw.splitlines()
            heads=[(int(m[1]),j) for j,t in enumerate(lines,1) if (m:=re.match(pattern,text(t)))]
            merged=year==2000 and lang=='ru'
            assert [n for n,_ in heads]==list(range(1,COUNTS[year]+1-int(merged)))
            starts=dict(heads)
            web=list(blocks(pages,a,code)) if pages else None
            for n in range(1,COUNTS[year]+1):
                for part in range(1+PARTS.get((year,n),0)):
                    hidden=merged and (n==26 or (n==25 and part>=2))
                    j=starts[25]+4 if hidden else starts[n]+2*part
                    line=text(lines[j-1])
                    lo,hi=split_tail(line)[n,part] if hidden else (0,len(line))
                    snippet=line[lo:hi]
                    if part:assert snippet.startswith(str(part)+')'),(a,lang,n,part)
                    else:assert int(re.match(pattern,snippet)[1])==n
                    if web:
                        block,=[k for k,(_,_,t) in enumerate(web) if norm(t)==norm(line)]
                        anchor=web[block][1]
                    else:
                        block=old[len(out)]['block']
                        anchor=old[len(out)]['anchor']
                    out.append(dict(year=str(year),act=a,language=lang,article=str(n),item=str(part),
                        file=src.relative_to(law).as_posix(),line=str(j),first=str(lo),last=str(hi),
                        lineHash=digest(line),textHash=digest(snippet),block=str(block),anchor=anchor))
                    if hidden:
                        rel=next(r for r in open_rows('source_index') if r['act']==a)['file']
                        other=lex/Path(rel).parent/'статья-025.md'
                        assert any(norm(snippet) in norm(s) for s in other.read_text().splitlines())
    assert len(out)==276 and len({(r['act'],r['language'],r['article'],r['item']) for r in out})==len(out)
    if record:
        assert pages
        write('clemency_sources',out)
    else:assert out==old
    print('Clemency source spans',len(out),'unique blocks',len({(r['act'],r['language'],r['block']) for r in out}),
          'web' if pages else 'pinned')

if __name__=='__main__':
    check(Path(sys.argv[1]),Path(sys.argv[2]),Path(sys.argv[3]) if len(sys.argv)>3 else None,'--record' in sys.argv)
