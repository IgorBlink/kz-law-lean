"""Reconcile active scope markers, source files, exact addresses and Lean output."""
from itertools import product,zip_longest
from pathlib import Path
from collections import Counter,defaultdict
import re,json,sys,subprocess
from rules import digest
from age_sources import open_rows

def outcomes(r):
    if r['eligible']=='0':return '.'*44
    def code(s,t):
        if r['role']=='exception':t=(t%2)*2+t//2
        return {'exception':'O','disapply':'X'}.get(r['role'],'C')+str((s & t)>>1)+str((s|t)&1)
    reverse=code(2,2) if r['size']=='1' else '.'
    return (''.join(code(s,t) for s,t in product(range(4),repeat=2))+'.....'+reverse)*2

def expected(groups,by):
    for r in groups:
        yield ','.join(['G',r['id'],r['act'],r['article'],r['path'],r['index'],str(int(r['key'],16))]+
            [r[k] for k in 'line role join transition eligible'.split()]+[outcomes(r)])
        for x in by[r['id']]:
            yield ','.join(['T']+[x[k] for k in 'group slot act article path index status'.split()])
    for r in open_rows('insurance_targets'):
        yield 'I,'+','.join(r.values())

def reference_cases(groups,by):
    for name,act,article,p in [('insurance_targets','Z000000126_','48','7-1'),('trainee_targets','Z1100000380','11','9')]:
        rows=open_rows(name)
        r,=[x for x in groups if (x['act'],x['article'],x['path'],int(x['size']))==(act,article,p,len(rows))]
        assert [(d['article'],d['path'],d['index']) for d in by[r['id']]]==[
            (d['article'],d['path'],d['index'] or '-1') for d in rows]
        assert r['eligible']=='0'
    previous={(r['act'],r['article'],r['index'],r['article'],q) for r in open_rows('series') for q in r['additional'].split()}
    extra={(r['act'],r['article'],r['index'],d['article'],d['path'])
           for r in groups for d in by[r['id']] if d['firstSeen']=='1'}
    assert previous<=extra
    print(len(extra),'additional links relative to refs,',len(extra-previous),'beyond refs and series')

def targets(groups,by,cover):
    baseline={}
    for x in map(json.loads,open('build/refs.jsonl')):
        a,n,_=x['src']
        if a in x['dst_acts']:baseline[a,n,str(x['src_index']),x['art'],x['path']]=x['verdict']
    paths=defaultdict(list)
    for (a,n,k),(p,s) in cover.items():paths[a,n,p].append((k,s))
    seen=set()
    assert set(by)==set(str(i) for i in range(len(groups)))
    for i,r in enumerate(groups):
        a,n,k=r['act'],r['article'],r['index']
        q=by[str(i)]
        assert r['id']==str(i) and int(r['size'])==len(q)>0
        assert len({(x['article'],x['path']) for x in q})==len(q)
        assert (r['join']=='single')==(len(q)==1)
        assert len(paths[a,n,r['path']])==1 and cover[a,n,k]==(r['path'],'live')
        assert digest('\n'.join('|'.join(x.values()) for x in q))==r['destHash']
        for j,d in enumerate(q):
            v,p=d['article'],d['path']
            assert d['act']==a and int(d['slot'])==j
            pos=paths[a,v,p]
            idx='-1'
            if cover[a,v,'-1'][1]!='live':status='articleRemoved'
            elif len(pos)>1:status='repeated'
            elif not pos:status='absent'
            else:
                idx,st=pos[0]
                status='live' if st=='live' else 'removed'
            assert (status,idx)==(d['status'],d['index']),(d,pos)
            link=(a,n,k,v,p)
            assert baseline.get(link,'')==d['baseline']
            assert int(d['firstSeen'])==int(link not in seen and link not in baseline)
            seen.add(link)
        assert int(r['extra'])==sum(int(x['firstSeen']) for x in q)
        assert int(r['unresolved'])==sum(x['status']!='live' for x in q)
        eligible=(r['role'] in {'exception','conditions','procedure','cases','grounds','compliance','disapply'}
                  and r['transition']=='0' and r['unresolved']=='0')
        assert str(int(eligible))==r['eligible']

def sources(law,groups,cover):
    catalog={r['id']:r for r in open_rows('catalog')}
    files={r['act']:r for r in open_rows('grouped_files')}
    stream=[json.loads(l) for l in open('build/lines.jsonl')]
    idx=json.load(open('build/indices.json'))
    suffix=re.compile(r'\b(?:настоящего (?:закона|конституционного закона|кодекса|пункта)|настоящей (?:статьи|части))\b',re.I)
    markers={(i,m.start(),m.end()) for i,(a,n,p,t) in enumerate(stream) if cover[a,n,str(idx[i])][1]=='live'
            for m in suffix.finditer(t)}
    acts=defaultdict(list)
    for r in groups+open_rows('grouped_review'):acts[r['act']].append(r)
    assert acts.keys()==files.keys()
    total=len(markers)
    for a,rs in acts.items():
        lines={}
        for lang in ('ru','kk'):
            if not files[a][lang]:continue
            path=law/files[a][lang]
            assert path.stem==a and path.relative_to(law).parts[0]==lang
            raw=path.read_text()
            assert digest(raw)==catalog[a][lang+'_sha256']
            lines[lang]=[s.strip().replace('\\','').replace('&quot;','"') for s in raw.splitlines()]
        for r in rs:
            i,b,c=[int(r[x]) for x in ('parsed','anchor','end')]
            i-=1
            markers.remove((i,b,c))
            act,n,p,t=stream[i]
            assert (act,n,p,idx[i])==(a,r['article'],r['path'],int(r['index']))
            if int(r['line']):assert lines['ru'][int(r['line'])-1].lstrip('> ')==t,(r,t)
            if 'reason' in r:continue
            k,l=int(r['start']),int(r['first'])
            assert int(r['line'])>0 and 0<=k<=l<b<c<=len(t)
            assert re.match(r'(?:стат|част|подпункт|пункт)',t[l:b],re.I)
            assert digest(t)==r['sha256'] and digest(t[k:c])==r['wordsHash']
            assert digest('|'.join(v for key,v in r.items() if key not in ('id','key')))==r['key']
            q=int(r['kkLine'])
            assert r['kkHash']==(digest(lines['kk'][q-1]) if q else '')
    assert not markers,len(markers)
    print('Accounted for',total,'scope markers in',len(acts),'acts')

if __name__=='__main__':
    groups=open_rows('grouped')
    by=defaultdict(list)
    for x in open_rows('grouped_targets'):by[x['group']].append(x)
    cover={(r['act'],r['article'],r['index']):(r['path'],r['status']) for r in open_rows('coverage')}
    reference_cases(groups,by)
    targets(groups,by,cover)
    if len(sys.argv)>1:sources(Path(sys.argv[1]),groups,cover)
    got=subprocess.check_output(['lake','env','lean','--run','tools/ExportGrouped.lean'],text=True).splitlines()
    for i,(x,y) in enumerate(zip_longest(expected(groups,by),got)):
        assert x==y,(i,x,y)
    print('Grouped checks',len(got),dict(Counter(s.split(',')[0] for s in got)))
