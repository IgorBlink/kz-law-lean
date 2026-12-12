"""Reconcile the two archives by literal Adilet key only. A missing edition
is not a repeal. The second archive has its own historical acts, duplicate
language folders and documents without article files."""
import csv,re,hashlib,json,sys
from collections import defaultdict,Counter
from pathlib import Path
from catalog import verify,LEX,write

PAIRS=[
 ('Z950002733_','Z2600000296',43,3,'26 декабря 1995 года'),
 ('Z950002529_','Z2600000297',60,4,'16 октября 1995 года'),
 ('Z970000101_','Z2600000297',60,5,'7 мая 1997 года'),
 ('Z080000070_','Z2600000298',23,3,'20 октября 2008 года'),
 ('Z930004200_','Z2600000300',22,3,'8 декабря 1993 года')]
MARK=re.compile(r'\b(?:утратил[аои]?\s+силу|признан(?:а|о|ы)?\s+утративш(?:им|ими|ей)\s+силу|прекратил[аои]?\s+действие|күш[іi]\s+жойылды)\b',re.I)
CODE=re.compile(r'adilet.zan.kz/(?:rus|kaz)/docs/([A-Za-z0-9_]+)')

def sha(f):return hashlib.sha256(f.read_bytes()).hexdigest()

def find(root):
    index=defaultdict(list)
    for p in sorted(root.glob('*/*/**/README.md')):
        s=p.read_text()
        m=CODE.search(s)
        if not m:continue
        h,info=s.split('\n\n')[:2]
        assert h.startswith('# ') and m[1]
        index[m[1]].append((p,' '.join(h[2:].split()),info.strip()))
    return index

def transition(index,root):
    records=[]
    for old,new,n,line,when in PAIRS:
        src,_,notice=index[old][0]
        dest,title,head=index[new][0]
        file=dest.parent/f'статья-{n:03}.md'
        text=file.read_text().splitlines()
        assert text[0].startswith('Статья '+str(n)+'.')
        assert text[1]=='1. Настоящий Конституционный закон вводится в действие с 1 июля 2026 года.'
        assert 'Признать утративш' in text[2] and any('со дня введения в действие' in x for x in text[2:line])
        assert when in text[line-1] and when in notice and MARK.search(notice)
        assert '№ '+str(int(new[-3:]))+'-' in notice
        assert '№ '+str(int(new[-3:]))+'-' in head
        records.append(dict(old=old,new=new,article=n,at=line,day='2026-07-01',words=text[line-1],
                            file=file.relative_to(root).as_posix(),sha256=sha(file),
                            oldFile=src.relative_to(root).as_posix(),oldHash=sha(src)))
    write('succession',records)
    return records

def spans(law):
    files=[
     ('ru/kodeksy/K2600000253.md',4495,4507),('kk/kodekster/K2600000253.md',4689,4701),
     ('ru/kodeksy/K2600000253.md',2457,2459),('ru/zakony/2001/Z010000242_.md',2019,2025)]
    out=[]
    for file,first,last in files:
        s='\n'.join((law/file).read_text().splitlines()[first-1:last])
        if first in (4495,4689):
            for tag in ['11-1','23-19','23-20','23-22','23-25','23-26','17-6','18-6','32-1','2026','2027','2028']:
                assert tag in s
        out.append(dict(file=file,first=first,last=last,sha256=hashlib.sha256(s.encode()).hexdigest()))
    return out

def main(root,law):
    records=spans(law)
    if records!=json.loads(Path('tools/transition_hashes.json').read_text()):raise ValueError('Review art. 148')
    write('construction_sources',records)
    verify(root,LEX)
    index=find(root)
    with open('results/catalog.csv') as f:primary={r['id']:r for r in csv.DictReader(f)}
    articles=[];records=[];extra=[]
    for k in sorted(set(primary)|set(index)):
        src=primary.get(k)
        group=index.get(k,[])
        scope=src['scope'] if src else 'additional'
        status='primaryOnly' if not group else 'secondaryOnly' if not src else 'shared'
        file=title=stamp=notice=''
        start=len(articles)
        if group:
            p,title,meta=group[0];file=p.relative_to(root).as_posix();stamp=sha(p)
            if MARK.search(meta):
                notice=meta
                if scope=='in-force':status='checkStatus'
            if not src:
                assert len(group)==1
                for a in sorted(p.parent.rglob('статья-*.md')):
                    m=re.fullmatch(r'статья-0*(\d+(?:-\d+)*)\.md',a.name)
                    assert m
                    articles.append(dict(act=k,article=m[1],file=a.relative_to(root).as_posix(),sha256=sha(a)))
                extra.append((k,bool(notice),articles[start:]))
        records.append(dict(act=k,scope=scope,state=status,folders=len(group),otherTitle=title,
                            marked=notice,file=file,sha256=stamp,articles=len(articles)-start if not src else ''))
    write('source_index',records);write('extra_articles',articles)
    pairs=transition(index,root)
    counts=dict(total=len(records),primary=len(primary),second=len(index),common=len(set(index)&set(primary)),
                states=dict(Counter(x['state'] for x in records)),additional=len(extra),
                historical=sum(gone for k,gone,arts in extra),articleFiles=len(articles),
                noArticles=sum(not arts for k,gone,arts in extra),transitions=len(pairs))
    Path('results/source_counts.json').write_text(json.dumps(counts,indent=1)+'\n')
    print(counts)
    render(extra,pairs)

def render(extra,pairs):
    out=Path('KzLaw/Additional');out.mkdir(exist_ok=True)
    chunks=[[]];size=0
    for k,gone,arts in extra:
        if size+len(arts)+5>1700:chunks.append([]);size=0
        chunks[-1].append((k,gone,arts));size+=len(arts)+5
    imports=[];mods=[]
    for i,batch in enumerate(chunks):
        name='X'+str(i);mod='KzLaw.Additional.'+name
        mods.append(name);imports.append('import '+mod)
        lines=['-- Generated from secondary file names and hashes in results/extra_articles.csv.',
               'import KzLaw.Kernel.Sources','namespace '+mod,'open KzLaw.Sources',
               'set_option maxRecDepth 16000','set_option maxHeartbeats 6000000']
        data=[]
        for k,gone,arts in batch:
            refs=[f'⟨"{a["article"]}", 0x{a["sha256"]}⟩' for a in arts]
            chunksOfRefs=[]
            for j in range(0,len(refs),60):
                defname='f_'+k+'_'+str(j)
                lines+=['noncomputable def '+defname+' : List File := ['+', '.join(refs[j:j+60])+']']
                chunksOfRefs.append(defname)
            data.append(f'  ⟨"{k}", {str(gone).lower()}, List.flatten ['+',\n    '.join(chunksOfRefs)+']⟩')
        lines+=['noncomputable def files : List Record := [',',\n'.join(data)+']','theorem checked : files.all Record.ok = true := by decide +kernel',
                'end '+mod,'']
        (out/(name+'.lean')).write_text('\n'.join(lines))
    lines=imports+['','namespace KzLaw.Additional','open KzLaw.Sources',
        'set_option maxRecDepth 10000','set_option maxHeartbeats 9000000',
        'noncomputable def registry := ['+', '.join(m+'.files' for m in mods)+']',
        'theorem checked : registry.all (fun xs => xs.all Record.ok) = true := by',
        '  simp only [registry, List.all_cons, List.all_nil, Bool.and_self, '+', '.join(m+'.checked' for m in mods)+']',
        'theorem totals : (registry.map List.length).sum = '+str(len(extra))+' ∧',
        '    (registry.map fun xs => (xs.map (·.articles.length)).sum).sum = '+str(sum(len(z[2]) for z in extra))+' ∧',
        '    (registry.map fun xs => xs.countP (·.marked)).sum = '+str(sum(g for k,g,arts in extra))+' := by decide +kernel',
        'def changes : List Change := [',
        ',\n'.join(f'  ⟨"{r["old"]}", "{r["new"]}", "{r["article"]}", {r["at"]}, ⟨2026,7,1⟩, 0x{r["sha256"]}, 0x{r["oldHash"]}⟩' for r in pairs)+']',
        'theorem linked : changes.all Change.valid = true ∧ changes.length = 5 := by decide +kernel',
        'end KzLaw.Additional','']
    Path('KzLaw/Additional.lean').write_text('\n'.join(lines))

if __name__=='__main__':main(Path(sys.argv[1]),Path(sys.argv[2]))
