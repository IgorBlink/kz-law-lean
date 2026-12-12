"""Independent count-based model. Match all plans, evidence sets, and bank boundaries."""
from collections import Counter,defaultdict
from itertools import product
from datetime import date,timedelta
import subprocess
from age_sources import open_rows

MODES=['every','someOf','one','noneOf','witness','exceptionAt']
def outcome(mode,xs):
    c=Counter(xs)
    if c['d']:return 'D'
    n=len(xs)-c['e'];lo=c['p'];hi=lo+c['u']
    if not n:return 'O'
    if mode in ('witness','exceptionAt'):
        if lo:return 'F' if mode=='witness' else 'X'
        return '?' if hi else 'M'
    if mode=='noneOf':return 'B' if lo else '?' if hi else 'Y'
    if mode=='every':return 'Y' if lo==n else 'N' if hi<n else '?'
    if mode=='someOf':return 'Y' if lo else 'N' if not hi else '?'
    assert mode=='one'
    return 'Y' if lo==hi==1 else '?' if lo<=1<=hi else 'N'

def expected():
    for n in range(6):
        for xs in product('paeud',repeat=n):
            yield 'truth,'+''.join(outcome(m,xs) for m in MODES)
    ledger=defaultdict(list)
    for r in open_rows('parent_items'):
        if r['live']=='1':ledger[r['id']].append(r['index'])
    for p in open_rows('parents'):
        i=p['id'];mode=p['mode'];ns=ledger[i];n=len(ns)
        assert n==int(p['live']) and n
        probes=''.join(outcome(mode,z*n) for z in 'paeud')+outcome(mode,'p'+'u'*(n-1))
        probes+='---'+(probes[0] if n==1 else '-')+'-'
        yield f"plan,{i},{int(p['sha256'],16)},{'.'.join(ns)},{probes}"
    start=date(2026,10,30)+timedelta(days=11)
    for y,m,d in product(range(2025,2028),range(14),range(33)):
        try:x=date(y,m,d)
        except ValueError:x=None
        yield 'date,'+('-' if not x or y!=2026 else 'Y' if x>=start else 'N')
    for cap in [1020000,1557000]:
        for counts in product((0,99,100,101,300),repeat=3):
            for amount in (0,1019999,1020000,1020001,1556999,1557000,1557001,9000000):
                yield 'amount,'+('Y' if min(counts)>=100 and amount>cap else 'N')
    for rev,confirmed,start,gap,n in product((0,1),(0,1),(0,1,6,10,11),(0,1),(99,100)):
        valid=confirmed and not gap and 1<=start<=10
        yield 'months,'+('-' if not valid else 'Y' if not rev and n==100 else 'N')
    for k in range(6):
        yield 'quarter,'+(f'{2026+int(k==4)}-{(k*3)%12+1}-15' if 1<=k<=4 else '-')

if __name__=='__main__':
    proc=subprocess.run(['lake','env','lean','--run','tools/ExportParents.lean'],text=True,capture_output=True)
    if proc.returncode:raise ValueError(proc.stdout+proc.stderr)
    totals=Counter()
    for j,(a,b) in enumerate(zip(proc.stdout.splitlines(),expected(),strict=True)):
        assert a==b,(j,a,b)
        totals[a.split(',')[0]]+=1
    print('Parent and bank checks',sum(totals.values()),dict(totals))
