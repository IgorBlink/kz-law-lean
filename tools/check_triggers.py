"""Check every cue by word boundaries, archive bytes, offsets and all Lean rows."""
from collections import Counter,defaultdict
from functools import lru_cache
from itertools import product,zip_longest
import re,sys,subprocess,json
from pathlib import Path
from age_sources import open_rows
from rules import digest
from triggers import CUES

def meet(*xs):
    return 2*int(all(x>=2 for x in xs))+int(any(x%2 for x in xs))

@lru_cache(None)
def probes(sign,form):
    out=[]
    for mode in ['positive','absent','dispensed']:
        if not (mode==sign or (sign=='optional' and mode in ('absent','dispensed'))):
            out.append('.'*22)
            continue
        def effect(s,v,w=2,p=2):
            value=meet(v,w if form in ('written','priorWritten') else 2,p if form in ('prior','priorWritten') else 2)
            if mode=='absent':value=[0,2,1,3][value]
            if mode=='dispensed':value=2
            return '?NY!'[meet(s,value)]
        out.extend(effect(s,v) for s,v in product(range(4),repeat=2))
        out.extend(['...',effect(2,2,1,2),effect(2,2,2,1),effect(2,2,0,0)])
    return ''.join(out)

def expected(rules):
    for i,r in enumerate(rules):
        assert int(r['id'])==i
        yield ','.join(['rule',str(i),r['act'],r['article'],r['path'],r['index'],str(int(r['key'],16))]+
            [r[k] for k in 'line first last cue after start stop kind sign form'.split()]+[probes(r['sign'],r['form'])])
    for i,b in product(range(5),[False,True]):
        for s,c,w,h,t in product(range(4),repeat=5):
            facts=[[s,h,c],[s,c,w],[s,h],[s,t],[s,t]][i]
            yield ','.join(['labour',str(i),str(b).lower(),'?NY!'[meet(*facts)] if b else '.'])

def sources(law,rules):
    catalog={r['id']:r for r in open_rows('catalog')}
    files={r['act']:r for r in open_rows('trigger_files')}
    active={(r['act'],r['article'],int(r['index'])):r['path'] for r in open_rows('coverage')
            if r['status']=='live' and r['index']!='-1'}
    dup=Counter((a,n,p) for (a,n,_),p in active.items())
    stream=[json.loads(s) for s in open('build/lines.jsonl')]
    idx=json.load(open('build/indices.json'))
    cues=defaultdict(list)
    for cue in CUES:cues[cue.split()[0]].append(cue)
    found=set()
    for i,(a,n,p,t) in enumerate(stream):
        if (a,n,idx[i]) not in active:continue
        s=t.lower().replace('ё','е')
        end=0
        for m in re.finditer(r'\b\w+\b',s):
            if m.start()<end or m[0] not in cues:continue
            for phrase in sorted(cues[m[0]],key=len,reverse=True):
                k=m.start()+len(phrase)
                if not s.startswith(phrase,m.start()) or (k<len(s) and (s[k].isalnum() or s[k]=='_')):continue
                found.add((i,m.start(),k));end=k;break
    total=len(found)
    data=defaultdict(list)
    for row in rules+open_rows('trigger_review'):data[row['act']].append(row)
    assert files.keys()==data.keys()
    for a,rows in data.items():
        lines={}
        for lang in ('ru','kk'):
            if not files[a][lang]:continue
            src=law/files[a][lang]
            assert src.stem==a and src.relative_to(law).parts[0]==lang
            raw=src.read_text()
            assert digest(raw)==catalog[a][lang+'_sha256']
            lines[lang]=[t.strip().replace('\\','').replace('&quot;','"') for t in raw.splitlines()]
        for r in rows:
            i=int(r['parsed'])-1
            act,n,p,t=stream[i]
            assert (act,n,p,idx[i])==(a,r['article'],r['path'],int(r['index']))
            j,k=int(r['cue']),int(r['after'])
            found.remove((i,j,k))
            assert CUES[t[j:k].lower().replace('ё','е')]==(r['kind'],r['sign'],r['form'])
            if int(r['line']):assert lines['ru'][int(r['line'])-1].lstrip('> ')==t
            if 'reason' in r:continue
            assert int(r['line'])>0 and dup[a,n,p]==1
            first,last,start,stop=[int(r[k]) for k in 'first last start stop'.split()]
            assert 0<=first<=j<k<start<stop<=last<len(t) and t[last] in '.;!?'
            assert t[k:start]==' ' and t[start:stop].strip()
            assert digest(t)==r['sha256'] and digest(t[first:last])==r['sentenceHash']
            assert digest(t[j:stop])==r['testHash']
            q=int(r['kkLine'])
            assert r['kkHash']==(digest(lines['kk'][q-1]) if q else '')
            assert r['key']==digest('|'.join(v for k,v in r.items() if k not in ('id','key')))
    assert not found,len(found)
    print('Accounted for',total,'triggers in',len(files),'acts')

if __name__=='__main__':
    rules=open_rows('triggers')
    if len(sys.argv)>1:sources(Path(sys.argv[1]),rules)
    got=subprocess.check_output(['lake','env','lean','--run','tools/ExportTriggers.lean'],text=True).splitlines()
    for i,(a,b) in enumerate(zip_longest(expected(rules),got)):
        assert a==b,(i,a,b)
    print('Trigger comparisons',len(got),dict(Counter(s.split(',')[0] for s in got)))
