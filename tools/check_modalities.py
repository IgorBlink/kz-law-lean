"""Independent checks of archive lines, offsets and compiled Lean answers."""
from itertools import product,zip_longest
from pathlib import Path
from collections import Counter,defaultdict
import json,re,sys,subprocess
from rules import digest
from age_sources import open_rows

# A policy is a pair of truth values for allowing the action and its omission.
# Drop the empty permission set before imposing any constraints.
POLICIES=[p for p in product([True,False],repeat=2) if any(p)]
REQUIRE={'mayAct':(0,True),'barAct':(0,False),'mayOmit':(1,True),'barOmit':(1,False)}
def answer(seq):
    choices=set(POLICIES)
    for f in seq:
        k,bit=REQUIRE[f]
        choices={s for s in choices if s[k]==bit}
    if not choices:return '!!'
    return ''.join('Y' if all(s[k] for s in choices) else 'N' if not any(s[k] for s in choices)
                   else '?' for k in range(2))

def board(n,p,y,b,c):
    if not n or not (y+b<=p<=n) or (c is not None and (y if c else b)==0):return 'invalid'
    if p<n//2+1:return 'quorum'
    if p-y-b or (y==b and c is None):return 'open'
    if y==b:return 'yes' if c else 'no'
    return 'yes' if y>=p//2+1 else 'no'

def expected(rules):
    for r in rules:
        yield ','.join(['rule',r['act'],r['article'],r['path'],r['index'],str(int(r['key'],16)),
              r['line'],r['start'],r['cue'],r['after'],r['inf'],r['stop'],r['end'],r['force'],
              answer([r['force']])+'-----'])
    for seq in product(REQUIRE,repeat=4):
        for n in range(5):yield 'logic,'+answer(seq[:n])
    for args in product(range(10),range(11),range(11),range(11),(None,False,True)):
        yield 'board,'+board(*args)
    def bits(*flags):return ','.join(str(f).lower() for f in flags)
    for a,b in product([False,True],repeat=2):
        yield 'office,'+bits(a,a and b,a and b)
        for n in range(16):
            yield 'election,'+bits(a and b and n==0,n==0,n<2,n<3)

    for x,t,e,n in product(range(-20,21),range(11),range(11),(False,True)):
        prefix='vat,'+str(x>=0).lower()+','
        if n and t+e==0:yield prefix+f'{x},0,1'
        elif n or not t+e:yield prefix+'?'
        else:yield prefix+f'{x*t},{x*e},{t+e}'

def sources(law,rules):
    files={(l,f.stem):f for l in ('ru','kk') for f in (law/l).rglob('*.md')}
    catalog={r['id']:r for r in open_rows('catalog')}
    acts=defaultdict(list)
    for r in rules+open_rows('modal_review'):acts[r['act']].append(r)
    stream=[json.loads(l) for l in open('build/lines.jsonl')]
    idx=json.load(open('build/indices.json'))
    active={(r['act'],r['article'],int(r['index'])) for r in open_rows('coverage')
            if r['status']=='live' and r['index']!='-1'}
    found=set()
    for a,rs in acts.items():
        lines={}
        for lang in ('ru','kk'):
            if (lang,a) in files:
                source=files[lang,a].read_text()
                assert digest(source)==catalog[a][lang+'_sha256']
                lines[lang]=[s.strip().replace('\\','').replace('&quot;','"') for s in source.splitlines()]
        for r in rs:
            i=int(r['parsed'])-1
            act,n,p,t=stream[i]
            assert (act,n,p,idx[i])==(a,r['article'],r['path'],int(r['index']))
            assert digest(t)==r['sha256']
            if int(r['line']):assert lines['ru'][int(r['line'])-1]==t
            else:assert r['reason']=='unlocated'
            if int(r['kkLine']):assert digest(lines['kk'][int(r['kkLine'])-1])==r['kkHash']
            else:assert not r['kkHash']
            j,k=int(r['cue']),int(r['after'])
            tokens=t[j:k].lower().split()
            assert len([s for s in tokens if s in ('может','могут')])==1
            x=t.index(next(s for s in t[j:k].split() if s.lower() in ('может','могут')),j)
            assert (i,x) not in found
            found.add((i,x))
            assert r['force']==('bar' if tokens[0]=='не' else 'may')+('Omit' if tokens[-1]=='не' else 'Act')
            if 'reason' in r:continue
            l,h,v,w=map(int,(r['start'],r['end'],r['inf'],r['stop']))
            assert 0<=l<j<k<v<w<=h<len(t) and t[h]=='.'
            assert t[v:w]==r['word'] and t[k]==' '
            assert digest(t[l:h])==r['sentenceHash'] and digest(t[l:j].strip())==r['leadHash']
            assert digest(t[k+1:h])==r['actionHash']
            assert digest('|'.join(v for key,v in r.items() if key not in ('id','key')))==r['key']
    all_markers={(i,m.start()) for i,(a,n,p,s) in enumerate(stream) if (a,n,idx[i]) in active
                   for m in re.finditer(r'\b(?:может|могут)\b',s,re.I)}
    assert all_markers==found,(len(all_markers),len(found))
    print('Verified all',len(found),'numbered modal occurrences across',len(acts),'acts')

if __name__=='__main__':
    rows=open_rows('modal_predicates')
    if len(sys.argv)>1:sources(Path(sys.argv[1]),rows)
    got=subprocess.check_output(['lake','env','lean','--run','tools/ExportModal.lean'],text=True).splitlines()
    for i,(a,b) in enumerate(zip_longest(expected(rows),got)):
        assert a==b,(i,a,b)
    print('Modal checks',len(got),dict(Counter(s.split(',')[0] for s in got)))
