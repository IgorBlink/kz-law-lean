"""Compare exact spans, preserving every source. Dates on subparts do not
flow upward to whole units. A bound on an entire article applies to all of
its units unless another scope also has to be resolved; the exported table
is a set of conditions, never a decision that a cross-reference is invalid.
"""
from pathlib import Path
from datetime import date
from collections import defaultdict,Counter
import csv,json,re
from periods import TAX

def rows(name):
    with open('results/'+name+'.csv') as f:return list(csv.DictReader(f))

def contains(bound,path):
    q=bound['path']
    return not bound['qualifier'] and (not q or q==path or path.startswith(q+'/'))

def is_barrier(r,day):
    return day<r['day'] if r['direction']=='start' else day>=r['day']

def main(folder):
    bs=rows('boundaries')
    lookup={(a['id'],x['num']):x for a in json.load(open('build/acts.json')) for x in a['arts']}
    bykey=defaultdict(list); article=defaultdict(list)
    for b in bs:
        key=tuple(b[k] for k in ['act','article','path','qualifier','direction'])
        bykey[key].append(b)
        article[key[:2]].append(b)
    mismatches=[]
    for key,group in bykey.items():
        for i,r in enumerate(group):
            for s in group[i+1:]:
                if r['day']==s['day']:continue
                r1,r2=sorted([r,s],key=lambda t:t['day'])
                days=(date.fromisoformat(r2['day'])-date.fromisoformat(r1['day'])).days
                mismatches.append([*key,r1['index'],r2['index'],r1['day'],r2['day'],days])
    with open('results/date_conflicts.csv','w',newline='') as f:
        w=csv.writer(f,lineterminator='\n')
        w.writerow(['act','article','path','qualifier','direction','early_row','late_row','from','until_exclusive','days'])
        w.writerows(mismatches)
    # Independent traces in both archived texts. Keep line numbers and dates, not whole copies.
    trace=[]
    for lang,directory in [('ru','kodeksy'),('kk','kodekster')]:
        path=folder/lang/directory/(TAX+'.md')
        data=path.read_text().splitlines()
        lines={2027:[],2029:[]}
        for i,t in enumerate(data,1):
            t=t.replace(chr(92),'')
            if lang=='ru':
                if not re.search(r'(?:подпункт 13\)|подпункты 10\) и 13\)) части первой пункта 2 статьи 337',t):continue
                m=re.search(r'до 1 января (202[79]) года',t)
            else:
                if not re.search(r'337-баптың 2-тармағы бірінші бөлігінің (?:10\) және )?13\) тармақша',t):continue
                m=re.search(r'(202[79]) жылғы 1 қаңтарға дейін',t)
            if m:lines[int(m[1])].append(i)
        for year,v in lines.items():
            assert len(v)==1,(lang,year,v)
            trace.append([lang,TAX,'848','2/1' if year==2027 else '2/3',v[0],str(year)+'-01-01'])
    with open('results/date_sources.csv','w',newline='') as f:
        w=csv.writer(f,lineterminator='\n')
        w.writerow(['language','act','article','path','physical_line','until_exclusive'])
        w.writerows(trace)
    matched=defaultdict(set)
    with open('results/edge_dates.csv','w',newline='') as f:
        w=csv.writer(f,lineterminator='\n')
        w.writerow(['theorem','offset','side','act','article','path','boundary','direction','date'])
        for e in rows('edges'):
            for side,(a,n,p) in [('source',(e['act'],e['article'],e['path'])),
                                 ('target',(e['target'],e['target_article'],e['target_path']))]:
                for b in article.get((a,n),[]):
                    if contains(b,p):
                        w.writerow([e['theorem'],e['offset'],side,a,n,p,b['index'],b['direction'],b['day']])
                        matched[int(b['index'])].add((e['theorem'],e['offset']))
    active={}
    for i,b in enumerate(bs):
        x=lookup[b['act'],b['article']]
        active[i]=x['status']=='in-force' and (not b['path'] or any(
            u==b['path'] and s=='in-force' for u,s,j in x['units']))
    stats=dict(boundaries=len(bs),whole=sum(not b['qualifier'] for b in bs),
               groups=len(bykey),different_dates=len(mismatches),traced=len(set().union(*matched.values())),
               examples={})
    for day in ('2026-12-12','2027-01-01','2028-01-01','2029-01-01'):
        ids=[i for i,b in enumerate(bs) if not b['qualifier'] and is_barrier(b,day)]
        stats['examples'][day]={'bounds':len(ids),'already_excluded':sum(not active[i] for i in ids),
            'edges':len(set().union(*(matched[i] for i in ids)))}
    print(stats)
    Path('results/date_summary.json').write_text(json.dumps(stats,indent=1)+'\n')
if __name__=='__main__':
    import sys
    main(Path(sys.argv[1]))
