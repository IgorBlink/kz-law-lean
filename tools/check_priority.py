"""Compare Lean against prefix sums, reordered claims and civil dates."""
from collections import Counter
from datetime import date
import csv,itertools,subprocess

# Category codes, independently transcribed in statutory order.
SEQUENCES=[[1,2,3,4,5,6,8],[1,2,4,5,3,7,8],[2,6,3,5,7,8,1,4],
           [1,2,3,4,5,6,8],[1,2,3,4,5,8],[9,10,11],[12,10]]
DATES=[date(2025,12,31),None,date(2026,3,18),date(2026,3,19),date(2026,3,20),
       date(2026,6,30),date(2026,7,1),date(2026,12,31),date(2027,1,1),date(2028,2,29)]

def split(cash,claims):
    amounts=[min(cash,x) for x in itertools.accumulate(claims,initial=0)]
    return [b-a for a,b in itertools.pairwise(amounts)]

def expected():
    for k,seq in enumerate(SEQUENCES):
        for i in range(96):
            claims=[(j*(i+11)+i*i)%17 for j in seq]
            n=sum(claims)
            for cash in [0,1,2,3,9,17,25,40,50,max(0,n-1),n,n+1,10**12]:
                out=split(cash,claims)
                assert sum(out)==min(cash,n) and all(0<=p<=c for p,c in zip(out,claims,strict=True))
                gates=('100' if k==4 else '110') if cash<n and k<5 else '000'
                yield 'pay,'+gates+','+','.join(f'{j}={v}' for j,v in zip(seq,out,strict=True))
    for past,fee,current,cash in itertools.product(range(10),range(10),range(10),range(31)):
        x=split(cash,[past,fee,current]);y=split(cash,[past,current,fee])
        gap=x[1]-y[2]
        assert gap==y[1]-x[2] and (gap>0)==(fee*current>0 and past<cash<past+current+fee)
        yield 'shift,'+str(gap)
    for day,n in itertools.product(range(367),[0,1,10,365,100000,999999999999]):
        rate='-' if not day else str(n*(50 if day<=90 else 3))
        yield f'rate,{rate},{max(0,1000*(n-10*day))},{int(day>90)}{int(day>180)}'
    cutoff=date(2026,3,19)
    for c,e in itertools.product(DATES,repeat=2):
        yield 'dates,'+('-' if c is None or e is None or e<c else
                        'E' if e<cutoff else '?' if e==cutoff and c<cutoff else 'N')
    with open('results/bank_repeal.csv') as f:
        for row in csv.DictReader(f):
            if row['index']!='-1':continue
            for d in DATES:
                end=row['repeal']
                yield 'end,'+row['article']+','+('-' if d is None or not end else str(int(d.isoformat()>=end)))

if __name__=='__main__':
    data=subprocess.run(['lake','env','lean','--run','tools/ExportPriority.lean'],capture_output=True,text=True)
    if data.returncode:raise ValueError(data.stdout+data.stderr)
    counts=Counter()
    for i,(x,y) in enumerate(zip(data.stdout.splitlines(),expected(),strict=True)):
        assert x==y,(i,x,y)
        counts[x.split(',')[0]]+=1
    print('Independent payment and repeal cases',dict(counts),sum(counts.values()))
