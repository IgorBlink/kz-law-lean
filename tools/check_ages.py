"""Recompute Lean outputs from exact months, civil dates and binary inputs."""
import calendar,csv,datetime,itertools,subprocess
from collections import Counter
from pathlib import Path

def code(*xs):return ''.join('-' if x is None else 'Y' if x else 'N' for x in xs)
def valid(y,m,d):
    try:return datetime.date(y,m,d)
    except ValueError:return None

def months(b,d):
    if not b or not d or b>d:return None
    total=(d.year-b.year)*12+d.month-b.month
    anniversary=d.replace(day=min(calendar.monthrange(d.year,d.month)[1],b.day))
    return total-(d<anniversary)
def cut(year):
    return {2022:726,2028:738,2029:744,2030:750}.get(year,732 if year<2028 else 756)

def expected():
    with Path('results/ages.csv').open() as fp:
        for i,x in enumerate(csv.DictReader(fp)):
            a,b=int(x['low']),int(x['months'])
            for n in [0,max(a-1,0),a,a+1,b-1,b,b+1,b+11,b+12,1200]:
                def check(closed):
                    return {'range':a<=n and (n//12<=b//12 if closed else n<b),
                      'through':a<=n and n//12<=b//12,'inclusive':n//12<=b//12,
                      'below':n<b,'atLeast':n>=b,'older':n//12>b//12}[x['op']]
                l,r=check(False),check(True)
                yield f'age,{i},{n},'+code(l,r,l if l==r else None)
    for y,years in itertools.product(range(2000,2035),range(56)):
        floor,limit={2023:(60,100),2024:(65,105),2025:(70,110),2026:(70,118)}.get(y,(70,120))
        r='-' if y<2023 else min(limit,floor+sum(2 for _ in range(10,years)))
        yield f'rate,{y},{years},{r}'
    for y,m,d in itertools.product(range(2022,2035),range(1,13),(1,28,29,30,31)):
        day=valid(y,m,d);t=cut(y)
        for birth in [(1966,12,31),(1967,1,1),(1968,2,29),(1966,8,31),(1965,6,30),(1967,2,29),(2030,7,30)]:
            age=months(valid(*birth),day)
            result='--' if age is None else code(age>=t,age>=756)
            yield f"dates,{age if age is not None else '-'},{t if day else '-'},{result}"
    for i in range(1<<14):
        p=[bool(int(x)) for x in f'{i:014b}'[::-1]]
        grounds=[p[2],any(p[3:6]),p[6] and not p[7],p[8],p[9],any(p[10:12]),any(p[12:14])]
        yield 'apply,'+code(*grounds,any(p[:3]) and not p[3],p[0] and not p[3],
            any(p[4:6]) and p[6],any(p[:2]) and not any(grounds))
    for a,s,c,i in itertools.product([479,480,491,492,527,528,539,540],[0,35,36,119,120,121,132],[0,1,12,36],range(128)):
        p=[bool(int(x)) for x in f'{i:07b}'[::-1]]
        old=p[3] and a//12<=40
        if c>s:yield 'research,'+code(old)+'----';continue
        new=all(p[:3]) and a//12<=44 and s-c<=120
        yield 'research,'+code(old,new,new and p[4] and s>=36,new and all(p[5:]),new and p[4])

if __name__=='__main__':
    data=subprocess.run(['lake','env','lean','--run','tools/ExportAges.lean'],capture_output=True,text=True)
    if data.returncode:raise ValueError(data.stdout+data.stderr)
    counts=Counter()
    for i,(x,y) in enumerate(zip(data.stdout.splitlines(),expected(),strict=True)):
        assert x==y,(i,x,y)
        counts[x.split(',')[0]]+=1
    print('Independent age cases',dict(counts),sum(counts.values()))
