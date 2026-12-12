"""Restrictive clauses in single-line Russian definitions, pinned to the existing register.
Only a conditional reading. Legal scope, correct attachment, applicability of the
source and the truth of irreducible predicates are never inferred from spelling.
"""
import csv,json,re,sys
from pathlib import Path
from collections import Counter,defaultdict
from rules import digest,save
from terms import rows as terms
from clock_sources import segments

# Identity tests only for closed, literal head phrases. Other noun groups,
# including the generic "лицо", are explicitly supplied by the reader.
NAT=['физическое лицо','физические лица']
JUR=['юридическое лицо','юридические лица']
BOTH=['физическое или юридическое лицо','юридическое или физическое лицо',
      'любое физическое или юридическое лицо','физические или юридические лица',
      'физические и юридические лица','физические и (или) юридические лица']
WHO={s:k for k,ss in [('natural',NAT),('corporate',JUR),('person',BOTH)] for s in ss}
FORM=r'(?:котор(?:ая|ые|ое|ый|ому|ым|ой|ого|ых|ыми|ую|ом)|[а-яё-]{2,}(?:(?:[аяую]щ|вш|ш|ем|им|енн|ённ|анн|янн|т)(?:ий|ый|ая|яя|ее|ое|ые|ие|его|ого|ей|ых|их|ими|ую|ему|ой|им|ым)(?:ся)?))'
PRED=re.compile(r'^(?:не )?'+FORM+r'(?: |,|$)',re.I)
EXTRA=re.compile(r'(?:,\s*(?:а также|либо|а равно|или|иные|и (?:иные|другие)|но не|включая|за исключением|в том числе|кроме)\b|(?:;|:|\s[–—-]\s)|(?<!\d)\.|\.(?!\d))',re.I)
COORD=re.compile(r'(?:^| )(?:и|или|либо|а также|иных|кроме|за исключением|в том числе|или же|включая|также)(?: |$)',re.I)
def split(body):
    base,sep,rest=body.partition(', ')
    if not sep:return 'no-cut'
    if not re.fullmatch(r'[а-яёА-ЯЁ][а-яёА-ЯЁ -]{1,94}',base) and base.casefold() not in WHO:return 'base'
    if base.casefold() not in WHO and COORD.search(base):return 'compound'
    if re.search(r'(?:ый|ий|ая|яя|ое|ее|ые|ие)$',base) and len(base.split())==1 and not base.endswith(('ние','тие','щие','вие','жие','ствие','рие')):return 'incomplete'
    if not PRED.match(rest):return 'relative'
    if re.search(r'(?:, | или | либо | и \(или\) )(?:(?:физическ|юридическ)(?:ое|ие) лиц[оа]|индивидуальны[йе] предпринимател|филиал[ы]?\b|представительств[оа]\b|иностранны[йе] граждан|граждан(?:ин|е)\b)',rest,re.I):return 'additional'
    if re.search(r', и (?!имеющ|содержащ|являющ|включающ|котор)',rest):return 'additional'
    if EXTRA.search(rest):return 'attachment'
    if re.search(r'[«»"]',rest) or not re.fullmatch(r'(?:[^()]|\([^()]*\))*',rest):return 'context'
    if re.search(r'^(?:указанные|определенные|установленные|предусмотренные) (?:в )?(?:подпункт|пункт|стать)',rest):return 'cross'
    if len(rest.split())<2 or rest.endswith((',', '-', ' в',' на',' и',' или')):return 'short'
    if base.casefold() in WHO:
        allowed=r'(?:ое|ее|оеся|ееся|ому|ого|ом|ым)' if base.endswith('лицо') else r'(?:ие|ые|иеся|ыеся|ых|ым|ыми)'
        if not re.search(allowed+'$',PRED.match(rest)[0].strip(', ').split()[-1]):return 'agreement'
    return WHO.get(base.casefold(),'named'),base,rest

def parse(law,lex):
    labels='act article path index parsed file line scope term body sha256 module row'.split()
    data=[dict(zip(labels,v,strict=True)) for v in terms(law)]
    owners=defaultdict(list);needed=defaultdict(dict);found=defaultdict(list)
    for i,r in enumerate(data):
        assert r['line'] and (r['module'],int(r['row']))==('D'+str(i//100),i%100)
        if r['scope']=='act':owners[r['act'],r['term']].append(i)
        raw=(r['file'],int(r['line']))
        needed[r['act']][r['article'],r['parsed']]=raw
    with open('results/source_index.csv') as fp:src={r['act']:r['file'] for r in csv.DictReader(fp)}
    for a,items in needed.items():
        if not src[a]:continue
        lines=(law/next(iter(items.values()))[0]).read_text().splitlines()
        index=defaultdict(list)
        for (n,j),(_,i) in items.items():
            index[n,lines[i-1].strip().replace('\\','').replace('&quot;','"')].append(j)
        for f in sorted((lex/src[a]).parent.glob('*.md')):
            for n,h,_,ls in segments(f):
                for line,t in enumerate(ls[1:],h+1):
                    for j in index.get((n,t),[]):
                        found[j].append((f.relative_to(lex).as_posix(),line))
    rows=[];rejected=[]
    for i,t in enumerate(data):
        kind=split(t['body'])
        if t['scope']!='act':kind='scope'
        if not isinstance(kind,str) and t['term']==kind[1].casefold():kind='self'
        if isinstance(kind,str):
            rejected.append([i,t['act'],t['article'],t['path'],t['index'],kind]);continue
        mode,base,condition=kind
        ref=owners[t['act'],base.casefold()]
        if len(ref)>1:
            rejected.append([i,t['act'],t['article'],t['path'],t['index'],'several']);continue
        hits=found[t['parsed']]
        match='matched' if len(hits)==1 else 'ambiguous' if hits else 'notIndexed' if not src[t['act']] else 'different'
        file,line=hits[0] if match=='matched' else ('','')
        rows.append(dict(termId=i,act=t['act'],article=t['article'],path=t['path'],index=t['index'],
                         parsed=t['parsed'],file=t['file'],line=t['line'],term=t['term'],kind=mode,
                         base=base,test=condition,sha256=t['sha256'],parent=ref[0] if ref else -1,
                         match=match,second=file,secondLine=line))
    mapping={r['termId']:r for r in rows}
    for i,r in mapping.items():
        path=[];j=i
        while j in mapping:
            assert j not in path,(i,j)
            path.append(j)
            j=mapping[j]['parent']
        if j>=0:path.append(j)
        r['trail']=' '.join(map(str,path))
    return data,rows,rejected

def item(r):
    if not r:return '  none'
    i=r['parent']
    p='none' if i<0 else f'(KzLaw.Definitions.D{i//100}.entries[{i%100}]?)'
    name=json.dumps(r['base'].casefold(),ensure_ascii=False)
    return f"""  some ⟨0x{r['sha256']}, {name}, .{r['kind']}, {len(r['base'])+2+len(r['test'])}, {p}⟩"""

def generate(ts,rows):
    root=Path('KzLaw/Subjects');root.mkdir(exist_ok=True)
    by={r['termId']:r for r in rows}
    imports=[]
    for j in range(0,len(ts),100):
        m='R'+str(j//100)
        block=[by.get(k) for k in range(j,min(j+100,len(ts)))]
        deps={j//100}|{r['parent']//100 for r in block if r and r['parent']>=0}
        lines=['import KzLaw.Kernel.Subjects',*['import KzLaw.Definitions.D'+str(x) for x in sorted(deps)],
               '',f'namespace KzLaw.Subjects.{m}','set_option maxHeartbeats 4000000',
               'noncomputable def rules : List (Option Rule) := [',',\n'.join(map(item,block))+']',
               f'theorem checked : aligned KzLaw.Definitions.D{j//100}.entries rules = true := by decide +kernel',
               f'theorem count : rules.reduceOption.length = {sum(bool(r) for r in block)} := by decide +kernel',
               f"theorem linked : (rules.reduceOption.filter (·.parent.isSome)).length = {sum(1 for r in block if r and r['parent']>=0)} := by decide +kernel",
               f'end KzLaw.Subjects.{m}','']
        (root/(m+'.lean')).write_text('\n'.join(lines))
        imports.append('import KzLaw.Subjects.'+m)
    Path('KzLaw/Subjects.lean').write_text('\n'.join(imports)+'\n')

def comparisons(rows):
    """Only explicit tests on the type of person. No inference across acts."""
    from itertools import combinations
    by=defaultdict(list)
    for r in rows:
        if r['kind']!='named':by[r['term']].append(r)
    hits=[];calls=[]
    def look(r):
        i=r['termId']
        return f"Definitions.D{i//100}.entries R{i//100}.rules {i%100}"
    for term,group in sorted(by.items()):
        for l,r in combinations(group,2):
            if l['act']==r['act'] or l['kind']==r['kind']:continue
            for k in ('natural','corporate'):
                yes=[x['kind'] in (k,'person') for x in (l,r)]
                if yes[0]==yes[1]:continue
                vals=[str(b).lower() for b in (k=='corporate',*yes)]
                calls.append(f"  pair {look(l)} {look(r)} {' '.join(vals)}")
                hits.append([term,l['termId'],r['termId'],l['act'],r['act'],k,*map(int,yes)])
    save('subject_pairs','term left right act other witness leftPass rightPass',hits)
    text="""import KzLaw.Subjects

/-! Compare exactly one requirement from two definitions, independently
assuming all other conditions of each. These are witnesses against blind
substitution of a word. They do not show a conflict between the acts. -/
namespace KzLaw.PersonPairs
open KzLaw.Subjects KzLaw.Exceptions KzLaw.Definition
set_option maxHeartbeats 6500000

def passes (s : Rule) (company : Bool) : Evidence :=
  memberOf s.head established
    (if company then rejected else established)
    (if company then established else rejected) unknown established

def pair (as' : List Entry) (xs : List (Option Rule)) (i : Nat)
    (bs : List Entry) (ys : List (Option Rule)) (j : Nat)
    (company left right : Bool) : Bool :=
  match as'[i]?,xs[i]?,bs[j]?,ys[j]? with
  | some a,some (some x),some b,some (some y) =>
    accepts a x && accepts b y && a.site.art.act != b.site.art.act &&
    a.term == b.term && left != right &&
    passes x company == (if left then established else rejected) &&
    passes y company == (if right then established else rejected)
  | _,_,_,_ => false

noncomputable def checks : List Bool := [
"""+',\n'.join(calls)+f"""]

theorem witnesses : checks.length = {len(hits)} ∧ checks.all id = true := by decide +kernel

end KzLaw.PersonPairs
"""
    Path('KzLaw/PersonPairs.lean').write_text(text)

def main(law,lex):
    data,rows,skips=parse(law,lex)
    generate(data,rows)
    comparisons(rows)
    save('subjects',' '.join(rows[0]),(r.values() for r in rows))
    save('subject_skips','termId act article path index reason',skips)
    data=dict(total=len(rows),acts=len({r['act'] for r in rows}),
              kinds=Counter(r['kind'] for r in rows),matches=Counter(r['match'] for r in rows),
              linked=sum(r['parent']>=0 for r in rows),lengths=Counter(len(r['trail'].split()) for r in rows),
              rejected=Counter(x[-1] for x in skips))
    Path('results/subjects.json').write_text(json.dumps(data,indent=1)+'\n')
    print(data)

if __name__=='__main__':main(*map(Path,sys.argv[1:]))
