"""Independent calculations with exact fractions, set membership and individual years."""
from collections import Counter
from fractions import Fraction
from itertools import product
from operator import gt,ge,lt,le
import subprocess
from age_sources import open_rows

def expected():
    for i,r in enumerate(open_rows('mci')):
        op=dict(gt=gt,ge=ge,lt=lt,le=le).get(r['op'])
        for b in (0,3063,3180,4325):
            n,d=int(r['num'])*b,int(r['den'])
            q=Fraction(n,d)
            values=[max(0,int(q)+k) for k in (-1,0,1)]
            flags=''.join('Y' if op(v,q) else 'N' for v in values) if b and op else '---'
            yield f'rule,{i},{str(n)+"/"+str(d) if b else "-"},{flags}'
    rates=[r for r in open_rows('mci_rates') if r['language']=='kk']
    for y,m,s in product(range(2004,2028),range(14),(False,True)):
        valid=[r for r in rates if int(r['year'])==y and int(r['month'])<=m<=12 and (s or r['socialOnly']=='0')]
        yield 'schedule,'+(valid[-1]['tenge'] if valid else '-')
    fees={int(r['row']):r for r in open_rows('plate_fees') if r['language']=='kk'}
    groups={i:set(fees[i]['codes'].split()) for i in range(3,13)}
    for n,same,want in product(range(1001),(False,True),(False,True)):
        if n in (0,1000):yield 'car,-,-';continue
        code=f'{n:03}'
        candidates=[i for i in range(3+int(same),11,2) if code in groups[i]]
        if same and code not in groups[11]:candidates.append(11)
        if want and not same and code not in groups[12]:candidates.append(12)
        if not candidates:assert not (same or want)
        row,=candidates or [0]
        yield f"car,{row},{fees[row]['tenths']}"
    for k in range(4):
        yield 'copy,'+(fees[3-k]['tenths'] if k in (1,2) else '-')
    zones={int(r['row']):r for r in open_rows('zone_rates') if r['language']=='kk'}
    for z in range(7):
        for first,last in product(range(1948,1992),repeat=2):
            pay='-'
            if 1<=z<=5 and first<=last:
                pay=str(4325*sum(int(zones[z]['first' if year<=1965 else 'second'])
                    for year in range(first,last+1) if 1949<=year<=1990))
            yield 'zone,'+pay
        for live,retired in product((False,True),(0,1997,1998,2000)):
            v=zones[z+13]['first']+'/'+zones[z+20]['first'] if live and 1<=z<=5 else '-'
            p=zones[z+9]['first'] if live and 0<retired<=1997 and z in (1,2) else '-'
            yield f'support,{v},{p}'

if __name__=='__main__':
    run=subprocess.run(['lake','env','lean','--run','tools/ExportMci.lean'],text=True,capture_output=True)
    if run.returncode:raise ValueError(run.stdout+run.stderr)
    counts=Counter()
    for j,(a,b) in enumerate(zip(run.stdout.splitlines(),expected(),strict=True)):
        assert a==b,(j,a,b)
        counts[a.split(',')[0]]+=1
    print('Monthly index checks',sum(counts.values()),dict(counts))
