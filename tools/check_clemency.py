"""Compare the exported Lean decision tables with an exact Python evaluation."""
from collections import Counter
from itertools import product,zip_longest
from fractions import Fraction
import subprocess
from age_sources import open_rows
from rules import digest

def both(v):
    return 2*all(x>=2 for x in v)+any(x%2 for x in v)

def either(v):
    return 2*any(x>=2 for x in v)+all(x%2 for x in v)

def check(r,refs,scope=2,default=2,prior=1,override=None,pick=None,term=(36,33)):
    alternatives=[s.split() for s in r['terms'].split('|')]
    prev=[int(i) for i in r['unless'].split()]
    if term is not None:d,s=term
    valid=term is not None and 0<=s<=d and d>0
    def fact(k):
        if k in ('near','third','half','cap36','cap60','cap72'):
            if not valid:return 0
            tests={'near':d-s<6,'half':Fraction(s,d)>=Fraction(1,2),'third':Fraction(s,d)>=Fraction(1,3),
                   'cap36':d<=36,'cap60':d<=60,'cap72':d<=72}
            return 2 if tests[k] else 1
        return override[1] if override and k==override[0] else default
    earlier=[(0,2,1,3)[pick[1] if pick and n==pick[0] else prior] for n in prev]
    result=both([scope,*earlier,either([both([fact(k) for k in seq]) for seq in alternatives])])
    suffix='.'
    if r['cut'] and result==2 and valid and r['article'] in refs[r['year']]:
        f=Fraction(r['cut'])
        a=(d-s)*f
        b=(d-s)-a
        suffix=f'{int(a*f.denominator)}/{f.denominator}:{int(b*f.denominator)}'
    return '?NY!'[result]+suffix

def expected(rows,times):
    refs={r['year']:r['targets'].split() for r in times if r['kind']=='unserved'}
    for i,r in enumerate(rows):
        assert r['key']==digest('|'.join(v for k,v in r.items() if k not in ('id','key')))
        assert int(r['id'])==i
        yield ','.join(['row',str(i),r['year'],r['article'],r['item'],str(int(r['key'],16)),
                        r['action'],r['terms'],r['unless'],r['cut']])
        for x,y,z in product(range(4),repeat=3):
            yield 'evidence,'+check(r,refs,x,y,z,term=(60,58))
        for k,v in product(r['terms'].replace('|',' ').split(),range(4)):
            yield 'fact,'+check(r,refs,override=(k,v))
        for j,v in product(r['unless'].split(),range(4)):
            yield 'except,'+check(r,refs,pick=(int(j),v))
        for d in [0,1,5,6,7,35,36,37,59,60,61,71,72,73]:
            for s in [0,d//3,d//3+1,d//2,d//2+1,d-6 if d>=6 else 0,d-5 if d>=5 else 0,d,d+1]:
                yield 'months,'+check(r,refs,term=(d,s))
        yield 'missing,'+check(r,refs,term=None)
    for t in times:yield ','.join(['clock',t['year'],t['article'],t['targets']])

if __name__=='__main__':
    stream=expected(open_rows('clemency_rules'),open_rows('clemency_timing'))
    got=subprocess.check_output(['lake','env','lean','--run','tools/ExportClemency.lean'],text=True).splitlines()
    for i,(a,b) in enumerate(zip_longest(stream,got)):
        assert a==b,(i,a,b)
    print('Clemency comparisons',len(got),dict(Counter(s.split(',')[0] for s in got)))
