"""Reject even one different heading, line, status or order in the Lean lookup."""
import subprocess
from collections import Counter,defaultdict
from addresses import read

def check(text):
    ids=defaultdict(list);seen=Counter()
    for r in read('secondary_numbers'):
        ids[r['act'],r['fileKey']].append(r)
    for x,row in zip(text.splitlines(),read('secondary_pages'),strict=True):
        a,k,n,head,marks=x.split(',')
        assert (a,k,n)==(row['act'],row['fileKey'],row['article'])
        assert head==('M' if int(row['copies'])>1 else 'X' if int(row['removed']) else 'F')
        rs=ids.pop((a,k),[])
        parent=defaultdict(list)
        for r in rs:
            if not r['sub']:parent[r['point']].append(r)
        def oneline(r):
            return {'text':'F','removed':'X','blank':'B'}[r['body']]
        for tag,r in zip(marks,rs,strict=True):
            seen[tag]+=1
            if r['lookup']=='parentUnclear':
                ps=parent[r['point']]
                assert r['sub'] and ps
                expect='M' if len(ps)>1 else oneline(ps[0])
                assert expect!='F'
            else:
                expect=dict(manyHeadings='M',manyMarkers='M',articleMarked='X',marked='X',
                            emptyLine='B',found='F')[r['lookup']]
            assert tag==expect,(a,n,k,r['line'],tag,expect)
    assert not ids
    return seen

if __name__=='__main__':
    if not __debug__:raise RuntimeError('Enable assertions')
    data=subprocess.check_output(['lake','env','lean','--run','tools/ExportAddresses.lean'],text=True)
    print('Verified against Lean',check(data))
