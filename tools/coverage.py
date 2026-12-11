"""A denominator for all in-scope parsed locations. Occurrence index separates duplicate paths."""
from pathlib import Path
import json, csv, collections

def main():
    manual=collections.Counter()
    for q in json.load(open('results/labour.json')):
        for n,p,*_ in q['provs']:manual['K1500000414',n,p]+=1
    checks=set()
    for a,n,paths in [('K2500000214','363',['0/1','0/2','0/3','0/4']),('K2500000214','403',['']),
                      ('Z1500000314','11',['2/1','2/3','2/4']),('Z1500000314','12',['2'])]:
        checks.update((a,n,p) for p in paths)
    for n,paths in [('576',['2','3']),('578',['1']),('600',['12','12/1','12/2']),('602',['1']),
                    ('603',['2']),('604',['1/1','1/2']),('615',['3']),('830',[''])]:
        checks.update(('K2500000214',n,p) for p in paths)
    checks.update([('Z030000444_','12','3'),('Z030000444_','12','4'),('Z030000444_','16','3')])
    modal,bounds=collections.Counter(),collections.Counter()
    for r in csv.DictReader(open('results/fragments.csv')):
        target=bounds if r['unit'] else modal
        target[r['act'],r['article'],int(r['index'])]+=1
    totals=collections.Counter()
    with open('results/coverage.csv','w',newline='') as f:
        add=csv.writer(f,lineterminator='\n').writerow
        add(['act','article','path','index','status','reading','labour_rules','numeric_phrases','modal_phrases'])
        for act in json.load(open('build/acts.json')):
            for art in act['arts']:
                a,n=act['id'],art['num']
                counts=collections.Counter(p for p,s,_ in art['units'] if s=='in-force')
                for idx,(p,s,_) in enumerate([('',art['status'],0)]+art['units'],-1):
                    key=a,n,p
                    position=a,n,idx
                    live=art['status']==s=='in-force'
                    if not live:scope='excluded'
                    elif counts[p]>1:scope='ambiguous-path'
                    elif manual[key] or key in checks:scope='manual-partial'
                    elif bounds[position] or modal[position]:scope='fragment'
                    else:scope='unmodelled'
                    exact=live and counts[p]<=1
                    add([a,n,p,idx,'live' if live else 'excluded',scope,
                         manual[key] if exact else '',bounds[position] if live else '',modal[position] if live else ''])
                    if idx>=0:totals[scope]+=1
    Path('results/coverage.json').write_text(json.dumps(dict(sorted(totals.items())),indent=1)+'\n')
    print(totals)
    with open('build/skipped.csv') as f:
        Path('results/skipped.csv').write_text(f.read())
    with open('build/refs.jsonl') as f,open('results/deferred.csv','w',newline='') as g:
        w=csv.writer(g,lineterminator='\n')
        w.writerow(['reason','act','article','path','index','target_acts','target_article','target_path'])
        for s in f:
            r=json.loads(s)
            if r['verdict'] in ['ambiguous-target','other-edition','transitional','stale-snapshot','range']:
                w.writerow([r['verdict'],*r['src'],r['src_index'],' '.join(r['dst_acts']),r['art'],r['path']])
if __name__=='__main__':main()
