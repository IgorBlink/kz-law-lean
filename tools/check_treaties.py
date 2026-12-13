"""Cross-check Lean with a separate date, multiset and evidence implementation."""
from collections import Counter
from datetime import date
from itertools import product,zip_longest
import re,sys,subprocess
from pathlib import Path
from rules import digest
from age_sources import open_rows
from check_triggers import meet

def compare(r):
    x,y=r['ru_action'],r['kk_action']
    if not x or not y:return 'neither' if not x and not y else 'oneSided'
    if x!=y:return 'differentAction'
    a,b=[r[l+'_dates'].split() for l in ('ru','kk')]
    if not a or not b:return 'incomplete'
    if a==b:return 'sameOrder'
    if Counter(a)==Counter(b):return 'reordered'
    return 'singleDifference' if len(a)==len(b)==1 else 'differentLists'

def passage(r,l):
    v=lambda k:r[l+'_'+k]
    if not v('action'):return ['']*5
    ds=[date.fromisoformat(k) for k in v('dates').split()]
    return [v('first'),v('last'),str(int(v('sha256'),16)),v('action')[0].upper(),
            ' '.join(t.strftime('%Y%m%d') for t in ds)]

def clock(d,v):
    if not d:return 'I'
    if v is None:return '?'
    try:dt=date.fromisoformat(v)
    except ValueError:return 'I'
    return 'Y' if d>=dt else 'B'

def expected(rows):
    for i,r in enumerate(rows):
        assert i==int(r['id'])
        assert r['key']==digest('|'.join(v for k,v in r.items() if k not in ('id','key')))
        probe=''
        for l in ('ru','kk'):
            probe+='.'*10+(r[l+'_action'] or '.')[0].upper()+'.'*6
        assert compare(r)==r['comparison']
        yield ','.join(['entry',str(i),r['act'],str(int(r['key'],16)),r['category'][0].upper(),
            *passage(r,'ru'),*passage(r,'kk'),compare(r),probe])
    for s in range(4):
        for t,u in product(range(4),repeat=2):
            yield 'conditions,'+'?NY!'[meet(s,t)]+','+'?NY!'[meet(s,t,u)]
        for k in 'CLLZZZ':yield 'tax,'+(k if s==2 else '?')
    for y,m,n in product([1996,1997,1998,2000,2100],[0,1,2,4,12,13],range(33)):
        try:day=date(y,m,n)
        except ValueError:day=None
        for a,b in product([None,'1997-02-10','1997-02-18','1997-02-29'],[None,'1998-12-18','1998-13-01']):
            yield 'events,'+clock(day,a)+','+clock(day,b)

def sources(rows,law):
    cat={r['id']:r for r in open_rows('catalog') if r['category'] in ['ratification','denunciation','accession']}
    assert sorted(cat)==[r['act'] for r in rows]
    for r in rows:
        a=r['act']
        assert cat[a]['scope']=='catalogue' and r['category']==cat[a]['category']
        for l in ['ru','kk']:
            v=lambda k:r[l+'_'+k]
            if not v('file'):
                assert not cat[a][l+'_sha256'] and not v('action')
                continue
            f=law/v('file')
            assert f.stem==a and f.relative_to(law).parts[0]==l
            t=f.read_text()
            assert digest(t)==cat[a][l+'_sha256']
            if not v('action'):continue
            lines=t.splitlines()[int(v('first'))-1:int(v('last'))]
            snippet=' '.join(t.strip().lstrip('# ').replace('\\','').replace('&quot;','"') for t in lines if t.strip())
            assert digest(snippet)==v('sha256')
            assert v('action')==r['category']
            words={'ru':('ратифицировать','присоединиться','денонсировать'),
                   'kk':('ратификациялансын','бекітілсін','қосылсын','күші жойылсын')}
            assert any(k in snippet.lower().replace('i','і') for k in words[l]),(a,l)
    print('Treaty records accounted for',len(rows))

if __name__=='__main__':
    rows=open_rows('treaty_directions')
    if len(sys.argv)>1:sources(rows,Path(sys.argv[1]))
    got=subprocess.check_output(['lake','env','lean','--run','tools/ExportTreaties.lean'],text=True).splitlines()
    for i,(a,b) in enumerate(zip_longest(expected(rows),got)):
        assert a==b,(i,a,b)
    print('Treaty comparisons',len(got),Counter(x.split(',')[0] for x in got))
