"""Check Lean against an independent enumeration with exact fractions."""
import subprocess
from collections import Counter
from fractions import Fraction
from itertools import product

def bits(seq):return ''.join('1' if x else '0' for x in seq)

def cases():
    for n in range(13):
        for p,t in product([0,1,9,10,11,99,100,101,10**24],[0,1,10,99,100,101,10**25,10**25+1]):
            ok=n in (1,4,5,6,7,8,9,11) and t and Fraction(1,10)<=Fraction(p,t)<=1
            yield f'stake,{n},{p},{t},{int(bool(ok))}'
        for i in range(512):
            e,s,d,h,f,p,r,o,k=map(int,format(i,'09b')[::-1])
            tests=[p or f,not e and n in (1,3,9) and (r or f or p),
                   not e and (o or n==1 or 4<=n<=11),e and d,e and (r or h),
                   e and (p or s),e and (k or r),e and f,o and k,
                   n in (1,4,5,6,7,8,9,11) and i>=100,p]
            yield f'facts,{n},{i},'+bits(tests+[any(tests),not s and (d or h),d])
    for a,b in product(range(3),repeat=2):
        for selector in ('all','table',0,1,2):
            indices=[i for i,x in [(1,a),(4,b)] if selector=='all' or x and selector in ('table',x)]
            yield f'cue,{a},{b},{indices[0] if len(indices)==1 else 0}'

if __name__=='__main__':
    data=subprocess.check_output(['lake','env','lean','--run','tools/ExportAffiliates.lean'],text=True)
    seen=Counter()
    for actual,expected in zip(data.splitlines(),cases(),strict=True):
        assert actual==expected,(actual,expected)
        seen[actual.split(',')[0]]+=1
    print('Affiliation and disambiguation cases',dict(seen))
