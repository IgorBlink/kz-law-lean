"""Reconstruct numbered parent scopes from four independent item ledgers.
Check the entire physical run. Keep intervening prose as context, never as a
new numbered premise. One documented exception admits a second-line lead."""
from collections import Counter,defaultdict
from pathlib import Path
import json,re,sys
from age_sources import open_rows
from catalog import verify,LAW,write
from rules import physical,locate,POINT,SUB,digest

SOURCES={'lists':('list_items','Lists','groups','ofList'),
         'relations':('relation_items','Conditions','data','ofRelation'),
         'scope_lists':('scope_items','ScopeData','data','ofScope'),
         'filings':('filing_items','FilingData','data','ofFile')}
# Runs interrupted by a second colon. The child numbering resumes after
# this internal material. Recheck the boundaries if any fingerprint moves.
RECOVER={60496,114885,121601,128214,182715,196667,33370,33606,56599,56642,57181,57218,
         57391,65236,66879,67443,72489,88101,88512,88596,116801,117797,121474,121569,
         192193,196641,63674,67328}

def mode(src,g):
    if src=='filings':return 'every' if g['mode']=='all' else 'someOf'
    if src=='scope_lists':return 'exceptionAt' if g['negative']=='1' else 'witness'
    return {'require':'every','contents':'every','every':'every','someOf':'someOf',
            'oneOrMore':'someOf','oneChoice':'one','forbid':'noneOf',
            'exemption':'exceptionAt','carveout':'exceptionAt'}.get(g['kind'],'witness')

def collect(law):
    verify(law,LAW)
    paths={p.stem:p for p in (law/'ru').rglob('*.md')}
    acts={(a['id'],x['num']):x['units'] for a in json.load(open('build/acts.json'))
          if a['status']=='in-force' for x in a['arts'] if x['status']=='in-force'}
    with open('build/lines.jsonl') as f:
        stream=[(a,n,p,k,t) for s,k in zip(f,json.loads(Path('build/indices.json').read_text()),strict=True)
                for a,n,p,t in [json.loads(s)]]
    rows=[];slots=[];hold=[];review=[];extra=[];offset=module=size=0
    # Reuse a physical index across the four input families.
    jobs=[];active=defaultdict(list)
    for name,(sub,*_) in SOURCES.items():
        for g in open_rows(name):
            if int(g['index'])>=0:jobs.append((name,g))
        for r in open_rows(sub):active[name,r['group']].append(int(r['index']))
    previous=None
    for name,g in sorted(jobs,key=lambda t:int(t[1]['parsed'])):
        a,n,p,k,j=g['act'],g['article'],g['parent'],int(g['index']),int(g['parsed'])
        lead=g['lead'];art=acts[a,n]
        assert stream[j-1]==(a,n,p,k,lead)
        h=POINT.match(lead)
        if not h and j!=65236:
            hold.append(dict(source=name,group=g['group'],act=a,article=n,parent=p,index=k,
                             parsed=j,reason='internalLead'))
            continue
        first=j-1 if j==65236 else j
        assert stream[first-1][:4]==(a,n,p,k)
        assert POINT.match(stream[first-1][-1])[1]==p
        if first!=j:assert (a,n,p)==('K2500000214','335','12')
        children=[(i,q,s) for i,(q,s,_) in enumerate(art) if q.startswith(p+'/')]
        assert len(children)==len({q for _,q,s in children})
        assert [i for i,_,_ in children]==list(range(k+1,k+len(children)+1))
        assert [i for i,(q,*_) in enumerate(art) if q==p]==[k]
        end=children[-1][0];raw=[];begins=[]
        assert end+1==len(art) or "/" not in art[end+1][0]
        for index in range(first-1,len(stream)):
            b,m,q,z,v=stream[index]
            if (a,n)!=(b,m) or not k<=z<=end:break
            if z>k:
                assert art[z][0]==q and q==p+'/'+SUB.fullmatch(v)[1]
                begins.append(len(raw))
            elif index!=first-1:
                assert q==p and not POINT.match(v) and not SUB.fullmatch(v)
                if (a,n,index+1)==('Z970000155_','33',94967):
                    assert v.startswith('**НОТАРИАЛЬНЫЕ ДЕЙСТВИЯ')
                    break
            raw.append((z,v))
        assert [raw[u][0] for u in begins]==[i for i,_,_ in children]
        assert begins[0]==j-first+1
        if previous!=a:
            src=physical(paths[a]);previous=a
        texts=[v for _,v in raw]
        refs=locate(src,texts)
        assert refs and refs[j-first]==int(g['line']),(a,n,p,j)
        live=[i for i,_,s in children if s=='in-force']
        prior=active[name,g['group']]
        assert prior==live[:len(prior)] and len(prior)==int(g['live'])
        assert (prior!=live)==(j in RECOVER),(a,n,p,j)
        if size and size+len(children)>196:module+=1;size=offset=0
        id=len(rows);how=mode(name,g)
        key=digest('\n'.join([a,n,p,str(k),name,g['kind'],how,str(first),*texts]))
        row=dict(id=id,act=a,article=n,parent=p,index=k,source=name,group=g['group'],kind=g['kind'],
                 mode=how,parsed=j,first=first,last=first+len(raw)-1,file=g['file'],line=refs[0],
                 endLine=refs[-1],live=len(live),excluded=len(children)-len(live),prior=len(prior),
                 context=len(raw)-1-len(children),sha256=key,module='P'+str(module),offset=offset,
                 origin=g['module'],originOffset=g['offset'])
        rows.append(row)
        if prior!=live:review.append(row)
        for (i,q,s),u,v in zip(children,begins,begins[1:]+[len(raw)],strict=True):
            if prior!=live or s!='in-force' or v-u>1:
                extra.append(dict(id=id,index=i,body='\n'.join(texts[u:v])))
            slots.append(dict(id=id,act=a,article=n,path=q,index=i,live=int(s=='in-force'),
                 added=int(s=='in-force' and i not in prior),parsed=first+u,stop=first+v,
                 line=refs[u],lastLine=refs[v-1],sha256=digest('\n'.join(texts[u:v]))))
        size+=len(children);offset+=1
    assert len(review)==len(RECOVER)
    assert len(rows)==len({r['sha256'] for r in rows})==len({(r['act'],r['article'],r['index']) for r in rows})
    assert len(slots)==len({(r['act'],r['article'],r['index']) for r in slots})
    stats=dict(numbered=len(jobs),parents=len(rows),acts=len({r['act'] for r in rows}),deferred=len(hold),
               live=sum(r['live'] for r in rows),excluded=sum(r['excluded'] for r in rows),
               recovered=len(review),added=sum(r['added'] for r in slots),context=sum(r['context'] for r in rows),
               modes=Counter(r['mode'] for r in rows),sources=Counter(r['source'] for r in rows),batches=module+1)
    for name,values in [('parents',rows),('parent_items',slots),('parent_review',hold),('parent_repairs',review),('parent_context',extra)]:
        write(name,values)
    Path('results/parents.json').write_text(json.dumps(stats,sort_keys=True,indent=1)+'\n')
    print(stats)
    return rows,slots

def emit(rows,slots):
    mods=defaultdict(list);parts=defaultdict(list)
    for r in rows:mods[r['module']].append(r)
    for r in slots:parts[r['id']].append(r)
    folder=Path('KzLaw/ParentData');folder.mkdir(exist_ok=True)
    for m,batch in mods.items():
        deps=set();plans=[];checks=[]
        for i,r in enumerate(batch):
            _,ns,attr,fn=SOURCES[r['source']]
            assert r['offset']==i
            path='KzLaw.'+ns+'.'+r['origin'];deps.add('import '+path)
            lhs=f"({path}.{attr}[{r['originOffset']}]?).map {fn}"
            children=parts[r['id']]
            layout=', '.join('("'+c['path'].split('/')[1]+'", '+('true' if c['live'] else 'false')+')' for c in children)
            ids=[c['index'] for c in children if c['live']]
            plans.append(f"  ⟨0x{r['sha256']}, .{r['mode']}, {ids}⟩")
            checks.append(f"  check ({lhs}) [{layout}] plans[{i}]!")
        ls=['-- Generated by tools/parents.py','import KzLaw.Kernel.Parent',*sorted(deps),'',
            'namespace KzLaw.ParentData.'+m,'open KzLaw.Parent','set_option maxRecDepth 8500',
            'set_option maxHeartbeats 18000000','def plans : List Plan := [',',\n'.join(plans)+']',
            'noncomputable def checks : List Bool := [',',\n'.join(checks)+']',
            'theorem checked : checks.all id = true ∧ plans.length = '+str(len(plans))+' := by decide +kernel',
            'end KzLaw.ParentData.'+m,'']
        (folder/(m+'.lean')).write_text('\n'.join(ls))
    folder.with_suffix('.lean').write_text('\n'.join(['-- Generated by tools/parents.py',
        *['import KzLaw.ParentData.'+m for m in mods],'','namespace KzLaw.ParentData',
        'set_option maxRecDepth 16000','set_option maxHeartbeats 5000000',
        'def allPlans : List Parent.Plan := ['+', '.join(m+'.plans' for m in mods)+'].flatten',
        'theorem total : allPlans.length = '+str(len(rows))+' := by decide +kernel',
        'end KzLaw.ParentData','']))

if __name__=='__main__':emit(*collect(Path(sys.argv[1])))
