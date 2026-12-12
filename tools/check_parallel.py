"""Recheck the source addresses and operator results independently of Lean."""
from collections import Counter,defaultdict
from itertools import product,zip_longest,combinations
from pathlib import Path
import hashlib,json,subprocess
from age_sources import open_rows

def answer(b):
    return '?' if b is None else 'Y' if b else 'N'

def pair(a,b):
    if True in (a,b):return True
    if a==b==False:return False
    return None

def expected():
    values=[None,False,True]
    for r in open_rows('paired_terms'):
        yield ','.join(['pair',r['act'],r['article'],r['path'],r['index'],str(int(r['key'],16)),
                      *[r[k] for k in ('family','ruLine','kkLine','ruFirst','ruStop','kkFirst','kkStop')]])
        for a,b in product(values,repeat=2):
            yield 'scope,'+answer(pair(a,b))+'??'
    for op,a,b in product(['either','both','one','unknown'],values,values):
        if op=='either':v=pair(a,b)
        elif op=='both':v=False if False in (a,b) else True if a==b==True else None
        elif op=='one' and None not in (a,b):v=a!=b
        else:v=None
        yield 'logic,'+answer(v)
    for a,b,c in product(values,repeat=3):
        v=pair(a,b)
        yield 'extra,'+answer(False if False in (v,c) else True if v and c else None)*2
    for a,b,c,d in product([False,True],repeat=4):
        p=answer(any([b,c,d]))
        yield 'aim,'+p+answer(a)+p*2
    for s,a,b in product(range(3),repeat=3):
        yield 'match,'+{(True,True):'I',(True,False):'A',(False,True):'N',(False,False):'O'}[s==a,s==b]

def repeats():
    # Use a two-line index, extend independently in either direction and
    # compare the entire set of start/end pairs including repeated overlaps.
    live={(r['act'],r['article'],int(r['index'])) for r in open_rows('coverage') if r['status']=='live'}
    lines=[None]
    with open('build/lines.jsonl') as f:
        for s,k in zip(f,json.load(open('build/indices.json')),strict=True):
            a,n,p,t=json.loads(s)
            lines.append((a,n,p,k,' '.join(t.split())) if (a,n,k) in live else None)
    two=defaultdict(list)
    for i in range(1,len(lines)-1):
        a,b=lines[i:i+2]
        if a and b and a[:2]==b[:2]:two[a[-1],b[-1]].append(i)
    found=set()
    for subset in two.values():
        for x,y in combinations(subset,2):
            if lines[x][0]==lines[y][0]:continue
            def ok(j):
                if x+j<1 or y+j>=len(lines):return False
                a,b=lines[x+j],lines[y+j]
                return a and b and a[:2]==lines[x][:2] and b[:2]==lines[y][:2] and a[-1]==b[-1]
            i=0;j=2
            while ok(i-1):i-=1
            while ok(j):j+=1
            if j-i>=3 and sum(len(t[-1]) for t in lines[x+i:x+j])>=150:found.add((x+i,y+i,j-i))
    declared=set()
    for r in open_rows('shared_passages'):
        x,y,l=[int(r[k]) for k in ('leftParsed','rightParsed','lines')]
        assert (x,y,l) not in declared
        declared.add((x,y,l))
        for z,tag in [(x,'left'),(y,'right')]:
            assert tuple(str(t) for t in lines[z][:4])==tuple(r[tag+k] for k in ('Act','Article','Path','Index'))
            words=[p[-1] for p in lines[z:z+l]]
            assert sum(map(len,words))==int(r['characters'])
            assert hashlib.sha256('\n'.join(words).encode()).hexdigest()==r['sha256']
    assert found==declared,(len(found),len(declared))
    print('Shared passages verified',len(found))

if __name__=='__main__':
    repeats()
    outputs=subprocess.check_output(['lake','env','lean','--run','tools/ExportParallel.lean'],text=True).splitlines()
    for i,(want,got) in enumerate(zip_longest(expected(),outputs)):
        assert want==got,(i,want,got)
    print('Parallel checks',len(outputs),dict(Counter(x.split(',')[0] for x in outputs)))
