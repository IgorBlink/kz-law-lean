"""Prepare the dependency-free fiscal viewer directly from audited CSVs."""
from collections import defaultdict,Counter
from pathlib import Path
import json
from budgets import read_table
from catalog import LAW

def report():
    standard=read_table('budget_figures')
    years={int(r['year']):r['act'] for r in standard}
    catalog={r['id']:r for r in read_table('catalog')}
    metadata={y:dict(act=a,ru=catalog[a]['ru_date'],kk=catalog[a]['kk_date']) for y,a in years.items()}
    totals=defaultdict(dict)
    for r in standard:
        y,p,l=int(r['year']),int(r['part']),r['lang']
        metadata[y][l+'File']=r['file']
        totals[y,p].setdefault(r['field'],{})[l]=[int(r[k]) for k in ('tenge','first','last','multiplier')]+[r['scale']]
    facts=[dict(year=y,part=p,rows=v) for (y,p),v in totals.items()]
    labels={}
    for r in read_table('budget_lines'):
        labels[r['year'],r['lang'],r['line']]=r['rawCode']
    checks=read_table('budget_checks')
    proofs={}
    for s in read_table('budget_proofs'):
        for x in range(int(s['first']),int(s['last'])+1):proofs[x]=s['proof']
    assert len(proofs)==len(checks)
    parents={};equations={}
    for row in checks:
        if row['kind']=='pair':continue
        key=(row['year'],row['lang'])
        equations[*key,row['line']]=row
        for line in row['refs'].split():
            assert (*key,line) not in parents
            parents[*key,line]=row
    def eq(row):
        if not row:return None
        y,l=row['year'],row['lang']
        terms=[[int(n),labels[y,l,n],int(v)] for n,v in zip(row['refs'].split(),row['terms'].split(),strict=True)]
        return dict(line=int(row['line']),total=int(row['amount']),terms=terms,delta=int(row['difference']),id=int(row['id']))
    def context(y,l,n):
        return dict(line=int(n),parent=eq(parents.get((y,l,n))),own=eq(equations.get((y,l,n))))
    flags=[];arith=[]
    for r in read_table('budget_flags'):
        x=int(r['id'])
        y,l,n=r['year'],r['lang'],r['line']
        record=dict(id=x,year=int(y),part=int(r['part']),label=r['label'],section=r['section'],
                    path=r['path'],proof=proofs[x],diff=int(r['difference']))
        if r['kind']=='pair':
            flags.append(dict(**record,other=r['other'],a=int(r['amount']),b=int(r['terms']),fit=r['fits'],
                         ru=context(y,'ru',n),kk=context(y,'kk',r['refs'])))
        else:
            arith.append(dict(**record,lang=l,eq=eq(r)))
    blocks=read_table('budget_blocks')
    skipped=[dict(year=int(r['year']),lang=r['lang'],part=int(r['part']),section=r['section'],
                  line=int(r['first']),why=r['status']) for r in blocks if r['status']!='checked']
    return dict(rev=LAW,meta=metadata,top=facts,flags=sorted(flags,key=lambda r:-abs(r['diff'])),
         sums=sorted(arith,key=lambda r:-abs(r['diff'])),skipped=skipped,
         count=dict(annexes=len(totals)-len(years),blocks=len(blocks),rows=len(labels),
                    tests=len(checks),national=len(read_table('budget_totals')),
                    pairs=sum(r['kind']=='pair' for r in checks)))

def emit():
    s=json.dumps(report(),ensure_ascii=False,separators=(',',':')).replace('<','\\u003c')
    Path('docs/budget-data.js').write_text('window.budgets='+s+';\n')
if __name__=='__main__':emit()
