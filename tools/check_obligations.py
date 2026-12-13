"""Compare all Lean outputs against an independent exact calculation and the pinned archive."""
from collections import Counter,defaultdict
from itertools import product,zip_longest
from fractions import Fraction
import sys,subprocess,json
from pathlib import Path
from age_sources import open_rows
from rules import digest
from obligations import CUES,TRIGGER,SCAN,normal
from check_triggers import probes

POLARITY={"liability":"liable+",
          "noLiability":"liable-",
          "release":"discharged+",
          "noRelease":"discharged-",
          "joint":"joint+",
          "secondary":"secondary+",
          "refund":"reimburse+",
          "noRefund":"reimburse-",
          "free":"charge-",
          "paid":"charge+",
          "self":"ownExpense+",
          "budget":"publicFunds+",
          "funded":"namedSource+"}

def expected(rules):
    for i,r in enumerate(rules):
        assert int(r['id'])==i
        signed=POLARITY.get(r['action'])
        gate='.'*66 if signed else probes(r['sign'],r['form'])
        declaration='.'*10+(signed or '.')+'.'*7
        yield ','.join(['rule',str(i),r['act'],r['article'],r['path'],r['index'],str(int(r['key'],16))]+
            [r[k] for k in 'line first last cue after start stop action kind sign form'.split()]+[gate,declaration])
    for x,y,s in product(POLARITY,POLARITY,[False,True]):
        m,n=POLARITY[x],POLARITY[y]
        opposed=s and m[:-1]==n[:-1] and m[-1]!=n[-1]
        yield f'pair,{x},{y},{str(s).lower()},{str(opposed).lower()}'
    for n,d,q,a,b in product(range(10),[0,1,2,6,7,99,101,300,301,1000],
            [0,1,2,5,39,40,50,99,100,101,299,300,301,1001],[False,True],[False,True]):
        share=after=equal=joint=secondary='.'
        if a and n>=2 and d>0:
            base=Fraction(d,n)
            if q<=d:
                joint=f'{d-q}/1'
                if b and q<d:secondary=joint
            if q<=base:equal=f'{d-q*n}/{n}'
            if b:
                share=f'{d}/{n}'
                if q<=base:
                    final=base+(base-q)/(n-1)
                    assert final*(n-1)+q==d
                    after=f'{int(final*(n-1))}/{n-1}'
        yield ','.join(map(str,['debt',n,d,q,str(a).lower(),str(b).lower(),min(d,q),max(0,d-q),
                                max(0,q-d),share,after,'.',equal,joint,joint,secondary]))

def sources(law,rules):
    catalog={r['id']:r for r in open_rows('catalog')}
    files={r['act']:r for r in open_rows('obligation_files')}
    active={(r['act'],r['article'],int(r['index'])):r['path'] for r in open_rows('coverage')
            if r['status']=='live'}
    dup=Counter((a,n,p) for (a,n,_),p in active.items())
    stream=[json.loads(s) for s in open('build/lines.jsonl')]
    idx=json.load(open('build/indices.json'))
    found=set()
    for i,(a,n,p,t) in enumerate(stream):
        if (a,n,idx[i]) not in active:continue
        for m in SCAN.finditer(normal(t)):found.add((i,*m.span(),m.lastgroup))
        if idx[i]<0:
            for m in TRIGGER.finditer(normal(t)):found.add((i,*m.span(),'condition'))
    total=len(found)
    data=defaultdict(list)
    for row in rules+open_rows('obligation_review'):data[row['act']].append(row)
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
            found.remove((i,j,k,r['action']))
            if r['action']=='condition':
                assert idx[i]==-1 and CUES[normal(t[j:k])]==(r['kind'],r['sign'],r['form'])
            if int(r['line']):
                raw=lines['ru'][int(r['line'])-1].lstrip('> ')
                assert raw==t or (a=='Z940005000_' and raw==n+'. '+t),(a,n,p,i,raw[:24],t[:24])
            if 'reason' in r:continue
            assert int(r['line'])>0 and dup[a,n,p]==1
            first,last,start,stop=[int(r[k]) for k in 'first last start stop'.split()]
            assert 0<=first<=j<k<=last<len(t) and t[last] in '.;!?'
            if r['action']=='condition':
                assert k<start<stop<=last and t[k:start]==' ' and t[start:stop].strip()
            else:assert first<j and start==stop==0
            assert int(r['note'])==int(t.startswith('Примечание.'))
            assert digest(t)==r['sha256'] and digest(t[first:last])==r['sentenceHash']
            assert digest(t[j:stop or k])==r['windowHash']
            q=int(r['kkLine'])
            assert r['kkHash']==(digest(lines['kk'][q-1]) if q else '')
            assert r['key']==digest('|'.join(v for k,v in r.items() if k not in ('id','key')))
    assert not found,len(found)
    print('Accounted for',total,'markers in',len(files),'acts')

if __name__=='__main__':
    rules=open_rows('obligations')
    if len(sys.argv)>1:sources(Path(sys.argv[1]),rules)
    got=subprocess.check_output(['lake','env','lean','--run','tools/ExportObligations.lean'],text=True).splitlines()
    for i,(a,b) in enumerate(zip_longest(expected(rules),got)):
        assert a==b,(i,a,b)
    print('Obligation comparisons',len(got),dict(Counter(s.split(',')[0] for s in got)))
