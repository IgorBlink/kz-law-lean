"""Independent truth tables for the definitions and the narrow mentoring model."""
import subprocess
from itertools import product,zip_longest

def checks():
    states=list(product([0,1],repeat=2))
    def meet(x,y):return min(x[0],y[0]),max(x[1],y[1])
    def either(x,y):return max(x[0],y[0]),min(x[1],y[1])
    def bits(*values):return ''.join(str(int(i)) for i in values)
    for cue,ok,a,b,q in product(['relative','modifier','exception'],range(2),states,[None,*states],states):
        if not ok:
            yield '-'
            continue
        if cue=='exception':q=q[::-1]
        if b is None:yield bits(*meet(a,q))
        else:yield bits(*meet(either(a,b),q),*either(a,meet(b,q)))
    for y in range(26):
        for p,d in product(range(4),range(5)):
            yield '-' if p not in [1,2] or d>p else bits(y<18 and d==p)
        for o,l,s in product(range(2),repeat=3):
            yield bits(y<18 and l,y<18 and l and s,y in range(10,18) and (o or l) and s)
    for a,c,s,u in product(range(2),repeat=4):
        yield bits(a and c,not (a or c),all((a,c,s,u)))
    def field(ids):return sum(1<<(i-1) for i in ids)
    for amended,member in product(range(2),repeat=2):
        allowed=field([4,5,6,10,12,13]) if member else (1<<14)-1
        if amended:allowed &= ~field([13])
        swapped=field([10,12]) if amended else 0
        for mask in range(1<<14):
            yield str((mask^swapped)&allowed)

if __name__=='__main__':
    output=subprocess.check_output(['lake','env','lean','--run','tools/ExportCare.lean'],text=True)
    for i,(actual,expected) in enumerate(zip_longest(output.splitlines(),checks()),1):
        if actual!=expected:raise ValueError((i,actual,expected))
    print('Definition and mentoring model checks passed',i)
