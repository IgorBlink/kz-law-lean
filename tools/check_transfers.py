"""Recalculate flows, minima and decision levels from the exported ledgers."""
from collections import Counter
from itertools import product
import subprocess
from age_sources import open_rows

def expected():
    amounts={(int(r['year']),r['language'],int(r['direction']),int(r['region'])):int(r['thousands'])
             for r in open_rows('transfer_amounts') if r['kind']=='plan'}
    for y,l in product(range(2005,2029),('ru','kk')):
        yield f'net,{y},{amounts[y,l,2,0]-amounts[y,l,1,0]}'
        for n in range(1,23):
            a=amounts.get((y,l,1,n));b=amounts.get((y,l,2,n))
            x='!' if a is not None and b is not None else f'W{a}' if a is not None else f'S{b}' if b is not None else '-'
            yield f'flow,{y},{n},{x}'
    mins={(int(r['annex']),y,int(r['region'])):int(r[str(y)]) for r in open_rows('transfer_annexes')
          for y in range(2026,2029) if r['annex'] in ('4','5') and r[str(y)]}
    for k,y,n,b,v,p in product(range(1,6),range(2025,2030),range(1,22),(False,True),
                (None,0,4100000,10**12),(0,1,4000000,4295497,4295498,4295499,10**12+1)):
        value='-'
        if b and (k,y,n) in mins:
            amount=mins[k,y,n] if v is None else v
            value=str(max(0,amount-p))
        yield f'minimum,{k},{y},{n},{value}'
    for level,body,amend in product(range(3),range(3),(False,True)):
        yield 'route,'+str(level==body and not (level==2 and amend)).lower()

if __name__=='__main__':
    run=subprocess.run(['lake','env','lean','--run','tools/ExportTransfers.lean'],text=True,capture_output=True)
    if run.returncode:raise ValueError(run.stdout+run.stderr)
    counts=Counter()
    for j,(a,b) in enumerate(zip(run.stdout.splitlines(),expected(),strict=True)):
        assert a==b,(j,a,b)
        counts[a.split(',')[0]]+=1
    print('Independent transfer comparisons',dict(counts),sum(counts.values()))
