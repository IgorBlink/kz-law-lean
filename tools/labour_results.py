"""Read the normalized Lean registry. Only names, theorem labels and notes come from source syntax."""
import ast, collections, csv, json, re, subprocess
from pathlib import Path

root=Path('KzLaw/Labour')
chapters=sorted(root.glob('Ch*.lean'))+[root/'Supplement.lean']
def entries(file,group):
    s=file.read_text()
    m=re.search(r'def '+group+r' : List Question := \[([^\]]*)\]',s)
    assert m,(file,group)
    for name in re.findall(r'(\w+)\.q',m[1]):
        yield file.stem,name

def registry():
    for ch in chapters:yield from entries(ch,'questions')
    yield from entries(root/'Ch04b.lean','specials')
    for key in ['faulty','specials','dead']:
        yield from entries(root/'Cross.lean',key)

def info(ch,name):
    s=(root/(ch+'.lean')).read_text()
    m=re.search(r'^namespace '+name+r'\n(.*?)^end '+name+r'$',s,re.M|re.S)
    assert m,(ch,name)
    thms=set(re.findall(r'^theorem (\w+)',m[1],re.M))
    if 'gap' in thms:status='gap'
    elif 'resolved' in thms:status='special'
    elif (ch,name) in dead:status='dominated'
    elif 'inconsistent' in thms:status='contradiction'
    elif 'literal_inconsistent' in thms:status='ordered-by-text'
    elif 'sound' in thms:status='consistent'
    else:raise ValueError((ch,name,thms))
    pre=s[:m.start()].rstrip()
    notes=re.findall(r'/-!(.*?)-/',pre,re.S)
    note=' '.join(notes[-1].split()) if pre.endswith('-/') and notes else ''
    return status,note

def output(file,rows):
    with open('results/'+file+'.csv','w',newline='') as f:
        w=csv.DictWriter(f,fieldnames=list(rows[0]),lineterminator='\n')
        w.writeheader();w.writerows(rows)

def main():
    keys=list(registry())
    assert len(keys)==len(set(keys))
    # Check order against the actual Lean list, including the special and cross-chapter questions.
    Path('build').mkdir(exist_ok=True)
    src=Path('build/Registry.lean')
    names=', '.join(f'{ch}.{q}.q' for ch,q in keys)
    src.write_text(Path('tools/Export.lean').read_text()+'\nexample : allQuestions = ['+names+'] := by rfl\n')
    code=subprocess.run(['lake','env','lean',str(src)],text=True,capture_output=True)
    if code.returncode:raise RuntimeError((code.stdout+code.stderr)[-1500:])
    values=ast.literal_eval(code.stdout)
    assert len(keys)==len(values)
    data=[];rows=[];findings=[];cited=set();paths=set()
    for (ch,name),(about,measures,provs) in zip(keys,values):
        status,note=info(ch,name)
        cites=set()
        for a,p,words,cond,op,n in provs:
            cited.add(a); paths.add((a,p)); cites.add(a+'.'+p if p else a)
        row=dict(chapter=ch,question=name,about=about,rules=len(provs),status=status,cites='; '.join(sorted(cites)))
        rows.append(row)
        if status!='consistent':findings.append(dict(row,note=note))
        data.append(dict(id=ch+'.'+name,about=about,measures=measures,provs=provs,status=status))
    output('labour_questions',rows); output('labour_findings',findings)
    Path('results/labour.json').write_text(json.dumps(data,ensure_ascii=False,indent=1)+'\n')
    tk=next(a for a in json.load(open('build/acts.json')) if a['id']=='K1500000414')
    arts={x['num']:x for x in tk['arts'] if x['status']=='in-force'}
    assert set(arts)==cited
    coverage=[]
    for a,x in arts.items():
        live=[p for p,s,_ in x['units'] if s=='in-force']
        hit=[p for p in live if (a,p) in paths]
        coverage.append(dict(article=a,title=x['heading'],units=len(live),direct=len(hit),
                             whole_article=int((a,'') in paths),cited=' '.join(hit),
                             no_direct_citation=' '.join(p for p in live if p not in hit)))
    output('labour_coverage',coverage)
    stats=dict(act=tk['id'],questions=len(rows),rules=sum(r['rules'] for r in rows),
        articles_cited=len(cited),articles_skipped=0,units=sum(r['units'] for r in coverage),
        directly_cited_units=sum(r['direct'] for r in coverage),
        single_rule_questions=sum(r['rules']==1 for r in rows),
        list_memberships=sum(r['question'].startswith('Set') and r['chapter']=='Supplement' for r in rows),
        by_status=collections.Counter(r['status'] for r in rows))
    Path('results/labour_summary.json').write_text(json.dumps(stats,ensure_ascii=False,indent=1)+'\n')
    print(stats)

dead=set(entries(root/'Cross.lean','dead'))
if __name__=='__main__': main()
