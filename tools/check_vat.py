"""Check the Lean results against independent integer and date calculations."""
from itertools import product,zip_longest
from datetime import date
from pathlib import Path
import subprocess,csv

def expected():
    states=[(0,0),(0,1),(1,0),(1,1)]
    for n,s,i in product(range(2),states,states):
        pos=s[0] and i[0]
        neg=s[1] or i[1]
        yield ('disputed' if neg else 'opposes' if n else 'supports') if pos else ('outside' if neg else 'missing')
    for platform in range(2):
        for items in product(range(4),repeat=5):
            yield 'platform' if platform else 'excluded' if 2 in items else 'ordinary' if items.count(1)==5 else 'check'
    limit=4325*10000
    nums=[0,1,249999,250000,250001,1000000,43000000,43249999,43250000,43250001,90000000]
    for r,t,c,p,d in product(['ordinary','platform','excluded','check'],range(2),range(2),nums,nums):
        if r!='ordinary':yield r
        elif t:yield 'trustee'
        elif p>limit:yield 'earlier'
        elif p+d<limit:yield 'voluntary'
        elif p+d==limit:yield 'boundary'
        elif c or d>limit:yield 'advance'
        else:yield 'five'
    for req,r,i,x,y,z in product(range(2),range(2),range(2),nums,nums,[0,1,90000000]):
        yield str(x+y if r or i or not req else 0)
    for n,a,b in product(range(9),range(11),range(11)):
        yield str(b*b-(a-1)**2) if 1<=a<=b<=n else '-'
    with Path('results/work_days.csv').open() as f:rows=list(csv.DictReader(f))
    for v,w in product(['published','july'],['five','six']):
        days=[(date.fromisoformat(r['day']),r['state']=='work') for r in rows if (r['version'],r['week'])==(v,w)]
        assert len(days)==365 and [d.timetuple().tm_yday for d,_ in days]==list(range(1,366))
        for today,_ in days:
            future=[(d-today).days for d,working in days if d>today and working]
            for length in [5,10]:yield str(future[length-1]) if len(future)>=length else '-'

if __name__=='__main__':
    results=subprocess.check_output(['lake','env','lean','--run','tools/ExportVAT.lean'],text=True).splitlines()
    for i,(actual,want) in enumerate(zip_longest(results,expected()),1):
        if actual!=want:raise ValueError((i,actual,want))
    print('Signed list, VAT and date comparisons passed',i)
