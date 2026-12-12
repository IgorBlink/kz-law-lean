"""Bind completed single-line numbered definition candidates to exact positions.
A fingerprint is evidence of spelling only. Never infer that two rules conflict.
"""
import csv, collections, hashlib, json, re
from pathlib import Path
HEADER=re.compile(r'^(?:основные понятия\b|понятия,|определения\b|основные термины\b|термины и определения\b)',re.I)
LEAD=re.compile(r'^\d+(?:-\d+)*\) +')
SEP=re.compile(r'\s+[–—-]\s+')

def split(s):
    start=LEAD.match(s)
    if not start or not s.endswith((';','.')):return
    for sep in SEP.finditer(s,start.end()):
        name=s[start.end():sep.start()].strip()
        if name.count('(')!=name.count(')') or name.count('"')%2 or name.count('«')!=name.count('»'):continue
        # Tax Code arts. 3 and 11. The dash in «юридическое лицо – нерезидент»
        # belongs to the defined expression. Do not split at that dash.
        if (re.search(r'юридического лица$|юридическое лицо$',name,re.I)
                and re.match(r'(?:не)?резидент(?:а)?\b',s[sep.end():],re.I)):continue
        description=' '.join(s[sep.end():-1].split())
        if not 2<=len(name)<=180 or not name[0].isalpha() or len(description)<6:return
        return ' '.join(name.casefold().split()),description

def scope(title):
    s=title.casefold()
    if 'главе' in s:return 'chapter'
    if 'параграфе' in s:return 'paragraph'
    if re.search(r'в (?:настоящем )?(?:конституционном )?(?:кодексе|законе)\b',s):return 'act'
    return 'unspecified'

def main():
    out=Path('KzLaw/Definitions')
    out.mkdir(exist_ok=True)
    acts=json.load(open('build/acts.json'))
    sites={(a['id'],x['num']):(j//300,x) for a in acts for j,x in enumerate(a['arts'])
           if a['status']==x['status']=='in-force' and HEADER.match(x['heading'])}
    seen=collections.Counter()
    records=[]
    with open('build/lines.jsonl') as f:
        for line,(s,ix) in enumerate(zip(f,json.load(open('build/indices.json')),strict=True),1):
            a,n,p,t=json.loads(s)
            if (a,n) not in sites or ix<0:continue
            j,x=sites[a,n]
            if x['units'][ix][1]!='in-force':continue
            assert x['units'][ix][0]==p
            seen[a,n,ix]+=1
            pair=split(t)
            if not pair:continue
            term,definition=pair
            digest=hashlib.sha256(definition.encode()).hexdigest()
            records.append((a,n,p,ix,line,scope(x['heading']),term,digest,j))
    records=[r for r in records if seen[r[0],r[1],r[3]]==1]
    byTerm=collections.defaultdict(set)
    byText=collections.defaultdict(set)
    pieces=[]
    width=100
    with open('results/definitions.csv','w',newline='') as fp:
        add=csv.writer(fp,lineterminator='\n').writerow
        add(['act','article','path','index','line','scope','term','sha256','module','row'])
        for i,(a,n,p,ix,line,region,name,digest,j) in enumerate(records):
            k,b=divmod(i,width)
            add([a,n,p,ix,line,region,name,digest,'D'+str(k),b])
            byTerm[name].add(a)
            byText[name].add(digest)
            loc=f'⟨KzLaw.Acts.{a}.«a{n}», "{p}", some {ix}⟩'
            entry=f'  ⟨{loc}, {line}, {json.dumps(name,ensure_ascii=False)}, .{region}, 0x{digest}⟩'
            pieces.append((f'KzLaw.Acts.{a}.S{j}',entry))
    mods=[]
    for k,start in enumerate(range(0,len(pieces),width)):
        chunk=pieces[start:start+width]
        mod=f'KzLaw.Definitions.D{k}'
        body=['import KzLaw.Kernel.Definition']+['import '+h for h in sorted({h for h,_ in chunk})]
        body+=['',f'namespace {mod}','open KzLaw.Definition','set_option maxHeartbeats 2500000',
               'noncomputable def entries : List Entry := [',',\n'.join(r for _,r in chunk)+']',
               'theorem checked : entries.all Entry.valid = true := by decide +kernel',f'end {mod}','']
        (out/f'D{k}.lean').write_text('\n'.join(body))
        mods.append('import '+mod+'\n')
    Path('KzLaw/Definitions.lean').write_text(''.join(mods))
    multi=sorted(name for name,owners in byTerm.items() if len(owners)>1)
    with open('results/shared_terms.csv','w',newline='') as fp:
        add=csv.writer(fp,lineterminator='\n').writerow
        add(['term','acts','distinct_texts','identifiers'])
        for name in multi:add([name,len(byTerm[name]),len(byText[name]),' '.join(sorted(byTerm[name]))])
    stats=dict(candidates=len(records),acts=len({r[0] for r in records}),terms=len(byTerm),
               shared=len(multi),different=sum(len(byText[t])>1 for t in multi),
               scopes=dict(collections.Counter(r[5] for r in records)))
    print(stats)
    Path('results/definition_summary.json').write_text(json.dumps(stats,indent=1)+'\n')
if __name__=='__main__':main()
