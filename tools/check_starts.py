"""Independent comparison using the standard library calendar and CSV inputs."""
from collections import Counter
from datetime import date,timedelta
from itertools import product,zip_longest
import subprocess
from age_sources import open_rows

def valid(y,m,d):
    try:return date(y,m,d)
    except ValueError:return None

def verdict(row,day,pub,end=None):
    if not day:return 'I'
    kind=row['kind'];v=row['argument']
    if kind=='fixed':bound=date.fromisoformat(v)
    elif pub is None:return '?'
    elif pub is False:return 'I'
    elif kind=='publication':bound=pub
    else:
        if kind=='afterMonths':
            if not end:return '?'
            if end[0]!=int(v) or not end[1] or end[1]<=pub:return 'I'
            last=end[1]
        else:
            assert kind=='afterDays'
            try:last=pub+timedelta(days=int(v))
            except OverflowError:return 'I'
        if last==date.max:return 'I'
        return 'Y' if day>last else 'B'
    return 'Y' if day>=bound else 'B'

def expected():
    rows=open_rows('starts')
    pub=date(2024,2,28);day=date(2024,3,10)
    for r in rows:
        n=int(r['argument']) if r['kind']=='afterMonths' else 0
        answer='KU'+''.join(verdict(r,day,p,end) for p,end in [
            (None,None),(pub,None),(False,None),(pub,(n+1,date(2024,3,9))),
            (pub,(n,pub)),(pub,(n,date(2024,3,9))),(pub,(n,day)),(date.max,None)])+'I'
        yield 'keys,true,'+answer
        for year in [1995,2009,2022,2023,2024,2026,2027,2029]:
            for month,dom in [(1,1),(2,29),(7,1),(12,31)]:
                yield 'date,'+verdict(r,valid(year,month,dom),pub)
        if r['act']=='Z2200000153' and r['target']:
            removed=(r['target'],r['targetPath']) in [('44','4/5'),('44','4/6'),('47','2/4'),('47','3')]
            for t in ['2022-12-31','2023-01-01','2023-12-31','2024-01-01','2026-06-30','2026-07-01','2026-07-02']:
                yield 'court,'+('B' if t<r['argument'] else 'S' if not removed else 'X' if t>='2026-07-01' else 'W')
    for y,m,d,p,a in product(range(2025,2028),range(14),range(33),[None,False,True],[None,False,True]):
        t=valid(y,m,d)
        yield 'petition,'+('I' if not t else 'O' if t<date(2026,7,1) else 'X' if p is False else
                          '?' if p is None or a is None else 'A' if not a else 'Y')
    assert rows[111]['act']=='Z090000165_'
    for m,day,p in product([7,8],range(33),[15,16]):
        t=valid(2009,m,day)
        yield 'print,'+('I' if not t else 'Y' if t>=date(2009,7,p+11) else 'B')

if __name__=='__main__':
    result=subprocess.check_output(['lake','env','lean','--run','tools/ExportStarts.lean'],text=True).splitlines()
    for i,(a,b) in enumerate(zip_longest(expected(),result),1):
        assert a==b,(i,a,b)
    print('Start checks',len(result),dict(Counter(t.split(',')[0] for t in result)))
