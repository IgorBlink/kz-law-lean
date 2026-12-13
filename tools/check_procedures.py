"""Compare Lean outcomes, the source text and the marker inventory."""
from itertools import product,zip_longest
from pathlib import Path
from collections import Counter,defaultdict
from fractions import Fraction
import json,re,sys,subprocess
from rules import digest
from age_sources import open_rows
from procedures import VERBS,STEMS

def outcomes(mode,kind,sign):
    code={'apply':'AO','admissible':'PB','requirement':'RW'}.get(kind,'+-')[sign=='negative']
    def valid(s,t):
        return s==2 and (mode=='context' or t==(1 if mode=='unless' else 2))
    return ''.join((code if valid(s,t) else '.')+'..' for s,t in product(range(4),repeat=2))

def expected(rows):
    for r in rows:
        yield ','.join(['entry',r['act'],r['article'],r['path'],r['index'],str(int(r['key'],16))]+
            [r[k] for k in 'line first last lo end cue after start stop kind sign guard'.split()]+
            [outcomes(r['guard'],r['kind'],r['sign'])])
    refs=[(r['article'],r['path'],r['index']) for r in open_rows('trainee_targets')]
    for target in refs+[('16','1/2','2'),('17','1/5','5'),('18','3','14')]:
        for member,edition in product([False,True],repeat=2):
            yield 'target,'+','.join(target)+(','+('YN' if member and edition and target in refs else '??'))
    for item in open_rows('procedure_pairs'):
        if item['test']=='applicability':continue
        for n,d,w,b in product(range(65),(0,1,2,3,4,10),(0,6,12,120),(False,True)):
            result='?'
            if d and b and w==int(item['months']) and (not w or d==1):
                x=Fraction(n,d);bound=int(item['value'])
                valid=(x>=bound) if item['test'].startswith('elapsed') else (x<=bound)
                result='Y' if valid else 'N'
            yield 'limit,'+item['id']+','+result*2

def sources(law,rules):
    files={(l,f.stem):f for l in ('ru','kk') for f in (law/l).rglob('*.md')}
    catalog={r['id']:r for r in open_rows('catalog')}
    acts=defaultdict(list)
    for r in rules+open_rows('procedure_review'):acts[r['act']].append(r)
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
            if int(r['line']):assert lines['ru'][int(r['line'])-1]==t
            else:assert r['reason']=='unlocated'
            j,k=int(r['cue']),int(r['after'])
            key=t[j:k].lower()
            assert VERBS[key.removeprefix('не ')]==r['kind']
            assert (r['sign']=='negative')==key.startswith('не ')
            marker=(i,k)
            assert marker not in found
            found.add(marker)
            if 'reason' in r:continue
            u,v,l,h,x,y=[int(r[w]) for w in 'first last lo end start stop'.split()]
            assert 0<=u<=l<=j<k<=h<=v<len(t) and t[v] in '.;'
            assert digest(t)==r['sha256'] and digest(t[l:h])==r['clauseHash']
            if x:
                assert u<=x<y<=v and (y<l or x>h)
                assert r['guard'] in ('when','unless') and digest(t[x:y])==r['testHash']
            else:assert not r['testHash'] and not y and r['guard'] in ('context','limit')
            q=int(r['kkLine'])
            if q:assert digest(lines['kk'][q-1])==r['kkHash']
            else:assert not r['kkHash']
            left,right=int(r['kkStart']),int(r['kkEnd'])
            if r['kkSign']:
                assert q and left<right
                term=lines['kk'][q-1][left:right].lower().replace('i','і')
                endings=('майды','мейді','пайды','пейді','байды','бейді') if r['kkSign']=='negative' else ('ады','еді')
                assert any(term==stem+suffix for stem in STEMS[r['kind']].split('|') for suffix in endings),term
            else:assert left==right==0
            assert digest('|'.join(v for key,v in r.items() if key not in ('id','key')))==r['key']
    inventory={(i,m.end()) for i,(a,n,p,t) in enumerate(stream) if (a,n,idx[i]) in active
               for m in re.finditer(r'\b\w+\b',t) if m.group().lower() in VERBS}
    assert inventory==found,(len(inventory),len(found))
    print('Checked all',len(found),'procedure verb occurrences in',len(acts),'acts')

if __name__=='__main__':
    rows=open_rows('procedures')
    if len(sys.argv)>1:sources(Path(sys.argv[1]),rows)
    got=subprocess.check_output(['lake','env','lean','--run','tools/ExportProcedures.lean'],text=True).splitlines()
    for i,(a,b) in enumerate(zip_longest(expected(rows),got)):
        assert a==b,(i,a,b)
    print('Procedure checks',len(got),dict(Counter(s.split(',')[0] for s in got)))
