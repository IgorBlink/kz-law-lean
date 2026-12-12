"""Compare Lean against independent calendar arithmetic, set differences and rounding."""
from collections import Counter
from datetime import date,timedelta
from itertools import product,zip_longest
import subprocess

ORIGINAL=['8/3 8/4 8/5 8/6 8/7','8/1 8/3 8/4 8/7','8/4 8/7 10/1 10/2 10/6 10/7 11/3 11/4']
AFTER=['8/3 8/4 8/5 8/6','8/1 8/3 8/4','8/4 10/1 10/2 10/6 10/7 11/3 11/4']

def expected():
    published=date(2026,8,21)
    cut=published+timedelta(days=61)
    assert cut==date(2026,10,21)
    for i in range(19):
        yield 'line,'+('-' if i in (0,18) else str((cut if i<=14 else published).toordinal()))
    for y,m,d in product(range(2025,2028),range(14),range(33)):
        try:day=date(y,m,d)
        except ValueError:day=None
        rows=['-']*3
        if day and date(2026,9,9)<=day<=date(2026,12,31):rows=AFTER if day>=cut else ORIGINAL
        for x in rows:yield 'date,'+x
    for change,g,p in product([False,True],[None,False,True],[None,False,True]):
        yield 'copy,'+('removed' if change else 'excused' if g or p else 'unclear' if None in [g,p] else 'required')
    for raw,patched in zip(ORIGINAL,AFTER,strict=True):
        paths=raw.split()
        for mask in range(1<<len(paths)):
            seen={p for i,p in enumerate(paths) if mask & (1<<i)}
            yield 'subset,'+''.join('Y' if set(s.split())<=seen else 'N' for s in [raw,patched])
    for total in range(18):
        yield 'course,?'
        for a,b,mask in product(range(total+2),range(total+2),range(4)):
            if not total or max(a,b)>total:answer='?'
            else:
                best=max([0]+[v for bit,v in enumerate([a,b]) if mask & (1<<bit)])
                answer='Y' if best>=(total+1)//2 else 'N'
            yield 'course,'+answer

if __name__=='__main__':
    got=subprocess.check_output(['lake','env','lean','--run','tools/ExportEditions.lean'],text=True).splitlines()
    for i,(x,y) in enumerate(zip_longest(got,expected()),1):
        assert x==y,(i,x,y)
    print('Edition checks',len(got),dict(Counter(s.split(',')[0] for s in got)))
