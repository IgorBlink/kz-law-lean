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
    modal,bounds=collections.Counter(),collections.Counter()
    for r in csv.DictReader(open('results/fragments.csv')):
        target=bounds if r['unit'] else modal
        target[r['act'],r['article'],r['path']]+=1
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
                    live=art['status']==s=='in-force'
                    if not live:scope='excluded'
                    elif counts[p]>1:scope='ambiguous-path'
                    elif manual[key] or key in checks:scope='manual-partial'
                    elif bounds[key] or modal[key]:scope='fragment'
                    else:scope='unmodelled'
                    exact=live and counts[p]<=1
                    add([a,n,p,idx,'live' if live else 'excluded',scope,
                         manual[key] if exact else '',bounds[key] if exact else '',modal[key] if exact else ''])
                    if idx>=0:totals[scope]+=1
    Path('results/coverage.json').write_text(json.dumps(dict(sorted(totals.items())),indent=1)+'\n')
    print(totals)
if __name__=='__main__':main()
