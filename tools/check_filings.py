"""Independent truth tables for the evidence model and Act 73-V."""
from collections import Counter
from itertools import product
import subprocess

def result(xs,mode):
    states=set(xs)-{'excused'}
    if 'disputed' in states:return '!'
    if not states:return '-'
    if mode=='all':
        if 'absent' in states:return 'n'
        return 'y' if states=={'present'} else '?'
    if 'present' in states:return 'y'
    return 'n' if states=={'absent'} else '?'

def profile(n,ethnicity,russian,gate):
    marks=['R']*11
    if n==11:
        for i in [3,5,6,8,9]:marks[i-1]='E'
    if n not in (1,2,5,6):marks[3]='-'
    elif not ethnicity:marks[3]='O'
    if 7<=n<=10:marks[9]='-'
    if n in (5,6) or n>=9:marks[10]='-'
    else:marks[10]={None:'?',False:'-',True:'R'}[gate]
    main='R' if russian else 'K'
    lang='KE' if n in (5,6,8,12) else main+'E' if n in (1,4) else main
    return ''.join(marks),lang

def expected():
    for n in range(6):
        for xs in product(['present','absent','excused','unknown','disputed'],repeat=n):
            for mode in ('all','any'):yield 'list,'+result(xs,mode)
    for i,e,r,g in product(range(1,13),(False,True),(False,True),(None,False,True)):
        yield 'profile,'+str(i)+','+','.join(profile(i,e,r,g))
    for mask in range(2048):
        yield f'grounds,{mask},'+('n' if mask in (0,16) else 'y')

if __name__=='__main__':
    run=subprocess.run(['lake','env','lean','--run','tools/ExportFilings.lean'],text=True,capture_output=True)
    if run.returncode:raise ValueError(run.stdout+run.stderr)
    counts=Counter()
    for i,(x,y) in enumerate(zip(run.stdout.splitlines(),expected(),strict=True)):
        assert x==y,(i,x,y)
        counts[x.split(',')[0]]+=1
    print('Independent filing tests',dict(counts),sum(counts.values()))
