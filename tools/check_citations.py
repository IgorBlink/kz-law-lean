"""Independent arithmetic and calendar checks of the Lean case studies."""
import datetime,itertools,subprocess
from collections import Counter

def flags(*args):
    return ''.join('-' if x is None else '1' if x else '0' for x in args)

def expected():
    for i in range(128):
        p=[bool(i & (1<<n)) for n in range(7)]
        g=[all(p[:2]),p[2] and not p[3],p[4],p[5],p[6]]
        yield 'grounds,'+flags(*g,any(g),g[1] or g[2] or g[4],g[0])
    date=datetime.date
    for y,m,d in itertools.product(range(2025,2029),range(14),range(33)):
        try:dt=date(y,m,d)
        except ValueError:dt=None
        s='-' if dt is None or dt<date(2026,5,12) else '9' if dt<date(2026,5,20) else '8'
        tests=[None if dt is None or dt>target else (target-dt).days==5
               for target in (date(y,3,1),date(y,6,3),date(y+1,1,1))]
        yield 'date,'+s+','+flags(*tests)
    for n,p,v in itertools.product(range(14),repeat=3):
        valid=n>0 and v<=p<=n
        q=p>=n//2+1 if valid else None
        init=p>=(n+9)//10 if n and p<=n else None
        signed=v>=3 if init and v<=p else None
        extra=[v>=2*n//3+1 and i==5 if valid else None for i in range(8)]
        yield 'tally,'+flags(q,init,signed,*extra)
        for i in range(24):
            total=n if i in (6,7,8,9,10,11,12,13,14,15,16,21) else p
            normal=q and v>=total//2+1 if valid and 1<=i<=22 else None
            parking=v>=n//2+1 if valid and i in [9,11] else None
            yield 'item,'+flags(normal,None,parking)

if __name__=='__main__':
    data=subprocess.run(['lake','env','lean','--run','tools/ExportCitations.lean'],capture_output=True,text=True)
    if data.returncode:raise ValueError(data.stdout+data.stderr)
    counts=Counter()
    for i,(x,y) in enumerate(zip(data.stdout.splitlines(),expected(),strict=True)):
        assert x==y,(i,x,y)
        counts[x.split(',')[0]]+=1
    print('Citation and meeting comparisons',dict(counts),sum(counts.values()))
