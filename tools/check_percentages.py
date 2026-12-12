"""Compare evaluated Lean terms against independently computed exact fractions."""
from collections import Counter
from fractions import Fraction
import csv, subprocess

def expected(rows):
    for i,r in enumerate(rows):
        n,d=int(r['n']),int(r['d'])*100
        frac=Fraction(n,d)
        for p,b in ((0,0),(1,0),(0,1),(1,1),(max(0,n-1),d),(n,d),(n+1,d),
                    (n*30000000000000001,d*30000000000000001),(1,999),(1,1001)):
            cmp=amt='-'
            if r['op']=='rate':
                amt=frac*b
            elif b:
                x=Fraction(p,b)
                cmp='T' if {'lt':x<frac,'gt':x>frac,'le':x<=frac,'ge':x>=frac}[r['op']] else 'F'
            yield 'row',i,p,b,cmp,amt
    for m in (0,1,37,4000,9001):
        for k in (0,1,2,77,100000):
            limit=Fraction(m*k,25)
            v=m*k*500
            for a in (0,1,max(0,v//10-1),v//10,v//10+1,max(0,v-1),v,v+1,10**22):
                yield 'fee',m,k,a,min(limit,Fraction(a,12500)),min(limit,Fraction(a,1250))
    for b in (0,1,10,100,1000,10000):
        for p in range(b+1):
            z='----'
            if b:
                x=Fraction(p,b)
                z=''.join('TF'[int(x>=cut)]+'FT'[int(x>=cut)] for cut in (Fraction(1,1000),Fraction(3,4)))
            yield 'pair',p,b,z

def parse(r):
    if r[0]=='row':
        return ('row',*map(int,r[1:4]),r[4],Fraction(r[5]) if r[5]!='-' else '-')
    if r[0]=='pair':return 'pair',int(r[1]),int(r[2]),r[3]
    assert r[0]=='fee'
    return ('fee',*map(int,r[1:4]),Fraction(int(r[4]),12500),Fraction(int(r[5]),12500))

def main():
    with open('results/percentages.csv') as fp:rows=list(csv.DictReader(fp))
    out=subprocess.check_output(['lake','env','lean','--run','tools/ExportPercentages.lean'],text=True)
    counts=Counter()
    for got,want in zip(csv.reader(out.splitlines()),expected(rows),strict=True):
        assert parse(got)==want,(got,want)
        counts[want[0]]+=1
    print('Percentages compared with rational arithmetic',dict(counts))
if __name__=='__main__':main()
