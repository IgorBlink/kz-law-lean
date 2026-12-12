"""Check eligibility, sources, all detected markers and compiled Lean answers independently."""
from itertools import product,zip_longest
from pathlib import Path
from collections import Counter,defaultdict
import json,re,sys,subprocess
from rules import digest
from age_sources import open_rows

def truth(nested):
    # 0 = neither, 1 = against, 2 = for, 3 = both.
    bits=[]
    for base,cut,inner in product(range(4),repeat=3):
        live=bool(base&2) and (bool(cut&1) or (nested and bool(inner&2)))
        blocked=bool(base&1) or (bool(cut&2) and (not nested or bool(inner&1)))
        bits.append('?' if not (live or blocked) else '!' if live and blocked else 'Y' if live else 'N')
    return ''.join(c+'--' for c in bits)

def line(label,*args):
    return label+','+','.join('?' if x is None else str(x).lower() for x in args)

def expected(rows):
    patterns={b:truth(b) for b in (False,True)}
    for r in rows:
        yield ','.join(['entry',r['act'],r['article'],r['path'],r['index'],str(int(r['key'],16))]+
                [r[k] for k in 'line lo end cue after start stop right last inner until kind'.split()]+
                [patterns[r['kind']=='nested']])
    flags=(False,True)
    for race in range(4):
        for n,f in product(range(4),range(128)):
            multi=n>=2 and race!=3
            ok=not f&88 and ((n==0) if f&1 else n!=0 and not multi)
            bad=multi or bool(f&62)
            yield line('paper',ok,bad,'ground' if bad else 'clear' if ok else 'review')
        for x,i,y,z in product(range(6),range(7),range(6),range(6)):
            remaining=x-i-1
            valid=max(y,z)<=remaining<=y+z if race==3 else remaining==y+z
            yield line('sheet',max(0,x-i) if i<=x else None,x>4,valid)
        for _ in range(3):yield line('reject',False)
    for n,y in product(range(41),range(42)):
        yield line('vote',None if n==0 or y>n else y>=n//2+1)
    for july,senate in product(flags,repeat=2):
        for changed,t in product(flags,(None,0,1080,1439,1440,1441)):
            start=t if changed or senate else 1200
            if (senate and july) or start==1441:start=None
            clock=None if senate else start
            yield line('clock',start,clock,clock+720 if clock is not None else None)
        for x,r in product(range(11),repeat=2):
            yield line('box',x>r and (senate or not july))
    for a,b,n,t in product(flags,flags,range(3),(None,*flags)):
        yield line('request',t if a and b and not n else False)

def sources(law,rules):
    files={(l,f.stem):f for l in ('ru','kk') for f in (law/l).rglob('*.md')}
    catalog={r['id']:r for r in open_rows('catalog')}
    acts=defaultdict(list)
    for r in rules+open_rows('carveout_review'):acts[r['act']].append(r)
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
            assert t[j:k].lower() in ('за исключением','кроме','исключая')
            assert (i,j) not in found
            found.add((i,j))
            if 'reason' in r:continue
            l,h,v,w,b,c,x,y=(int(r[q]) for q in 'lo end start stop right last inner until'.split())
            assert 0<=l<h<=j<k<v<w<=b<=c<=len(t) and t[k:v]==' ' and int(r['line'])>0
            assert digest(t[v:w])==r['exclusionHash']
            assert digest(t[l:h]+'|'+t[b:c])==r['surroundHash']
            if r['kind']=='nested':assert v<x<y<w and t[x:y]=='маслихатов'
            else:assert x==y==0
            if r['kind']=='bracket':assert t[h:j]=='(' and t[w:b]==')'
            else:assert t[h:j]==', ' and t[w:b]==(', ' if r['kind']=='middle' else '')
            assert digest('|'.join(v for key,v in r.items() if key not in ('id','key')))==r['key']
    all_markers={(i,m.start()) for i,(a,n,p,s) in enumerate(stream) if (a,n,idx[i]) in active
                   for m in re.finditer(r'\b(?:кроме|исключая|за исключением)\b',s,re.I)}
    assert all_markers==found,(len(all_markers),len(found))
    print('Verified all',len(found),'numbered exception markers across',len(acts),'acts')

if __name__=='__main__':
    rows=open_rows('carveouts')
    if len(sys.argv)>1:sources(Path(sys.argv[1]),rows)
    got=subprocess.check_output(['lake','env','lean','--run','tools/ExportCarveouts.lean'],text=True).splitlines()
    for i,(a,b) in enumerate(zip_longest(expected(rows),got)):
        assert a==b,(i,a,b)
    print('Exception checks',len(got),dict(Counter(s.split(',')[0] for s in got)))
