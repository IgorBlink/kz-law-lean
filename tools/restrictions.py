"""Second pass on act-wide definitions. Split only at a top-level comma.
Each candidate is conditional on the interpretation of the whole modifier.
The first-pass subject register remains unchanged."""
import csv, json, re, sys
from pathlib import Path
from collections import Counter, defaultdict
from terms import rows as source_terms
from subjects import PRED
from catalog import verify,LAW,write
from subjects import WHO

REL=re.compile(r'^(?:[а-яё-]+ ){1,6}котор(?:ая|ый|ые|ое|ой|ого|ом|ых|ым|ому|ыми|ую)\b',re.I)
EXCLUDE=re.compile(r'^(?:за исключением|кроме) (.+)',re.I)
COORD=re.compile(r'(?:,\s*(?:а также|а равно|но не|при этом|за исключением|кроме|либо|или|и иные|и другие|иные)\b|[;:!?]| [–—-] )',re.I)
UNSAFE=re.compile(r'\b(?:следующие|один из|одно из|в частности|в том числе|состоит из|например|за исключением|кроме)\b',re.I)
CHOICE=re.compile(r' (или|либо|и \(или\)) ')
# Both branches must be complete noun phrases. Restrict distributive readings
# to explicit names of entities, never two adjectives sharing one noun.
ENTITY=re.compile(r'^(?:физическ(?:ое лицо|ие лица)|юридическ(?:ое лицо|ие лица)|индивидуальн(?:ый предприниматель|ые предприниматели)|банк|банки|организаци[яи]|гражданин Республики Казахстан|филиал|представительство|государственный орган|иностранный гражданин|лицо без гражданства|нерезидент Республики Казахстан|резидент Республики Казахстан)$',re.I)

def top(s):
    # Return a mask of outer characters in the original code-point coordinates.
    stack=[];result=[]
    for ch in s:
        if ch in '(«"':
            if ch=='"' and stack and stack[-1]=='"':stack.pop()
            else:stack.append({'(':')','«':'»','"':'"'}[ch])
            result.append(' ')
        elif ch in ')»':
            if not stack or stack.pop()!=ch:return
            result.append(' ')
        else:result.append(' ' if stack else ch)
    return None if stack else ''.join(result)

def parse(s):
    mask=top(s)
    if mask is None:return 'punctuation'
    j=mask.find(', ')
    if j<2:return 'no-split'
    head=s[:j];tail=s[j+2:]
    if len(head)>195 or len(tail)<5 or re.search(r'[:;!?]|\.\s| [–—-] ',mask[:j]):return 'head'
    if not re.match('[а-яё]',head,re.I) or head.endswith((' и',' либо',' или',' на',' в',' по')):return 'head'
    if UNSAFE.search(mask[:j]):return 'head'
    if re.search(r'[аяую]щ(?:их|его|ей|ими|ие|ая|ее)$',head,re.I):return 'head'
    if re.match(r'(?:детей|дети|хорошего)\b',tail,re.I):return 'coordination'
    if COORD.search(mask[j+2:]) or re.search(r'\.\s',mask[j+2:]):return 'attachment'
    sep=EXCLUDE.fullmatch(tail)
    if sep:
        if ',' in mask[j+2:]:return 'exception-scope'
        cue='exception';start=j+2+sep.start(1)
    elif REL.match(tail):
        cue='relative';start=j+2
    elif PRED.match(tail):
        cue='modifier';start=j+2
    else:return 'modifier-open'
    if len(s[start:])<4 or re.search(r'\b(?:включая|в том числе|в частности|за исключением|кроме)\b',mask[start:],re.I):
        return 'attachment'
    if cue=='modifier' and re.search(r', (?:физическ(?:ое лицо|ие лица)|юридическ(?:ое лицо|ие лица)|индивидуальны[йе] предпринимател\w*|иностранны[йе] граждан\w*)\b',mask[start:],re.I):return 'new-subject'
    # A relative clause inside the head can have multiple antecedents.
    # The reader must confirm the attachment even for an unsplit head.
    a=head;b='';join=''
    either=CHOICE.split(head)
    if len(either)==3 and ENTITY.fullmatch(either[0]) and ENTITY.fullmatch(either[2]):
        a,join,b=either
    return a,join,b,cue,s[start:],start

def load_table(name):
    with Path('results',name+'.csv').open() as f:return list(csv.DictReader(f))

def collect(root):
    verify(root,LAW)
    data=[dict(zip('act article path index parsed file line scope term body sha256 module row'.split(),v,strict=True))
          for v in source_terms(root)]
    owners=defaultdict(list)
    for i,t in enumerate(data):
        if t['scope']=='act':owners[t['act'],t['term']].append(i)
    skipped={int(r['termId']):r for r in load_table('subject_skips')}
    primary={int(r['termId']) for r in load_table('subjects')}
    assert set(skipped).isdisjoint(primary) and set(skipped)|primary==set(range(len(data)))
    rows=[];miss=[]
    for i,r in skipped.items():
        t=data[i]
        assert (t['act'],t['article'],t['path'],t['index'])==tuple(r[k] for k in ('act','article','path','index'))
        assert t['line'] and (t['module'],int(t['row']))==('D'+str(i//100),i%100)
        parts=parse(t['body'])
        if t['scope']!='act':parts='scope'
        if len(owners[t['act'],t['term']])>1:parts='term-ambiguous'
        if not isinstance(parts,str):
            a,join,b,cue,condition,start=parts
            bases=[owners[t['act'],x.casefold()] if x else [] for x in (a,b)]
            if any(len(v)>1 for v in bases):parts='parent-ambiguous'
            if any(i in v for v in bases):parts='self'
        if isinstance(parts,str):
            miss.append(dict(termId=i,act=t['act'],article=t['article'],path=t['path'],index=t['index'],reason=parts))
            continue
        parents=[v[0] if v else -1 for v in bases]
        rows.append(dict(termId=i,act=t['act'],article=t['article'],path=t['path'],index=t['index'],
                         parsed=t['parsed'],file=t['file'],line=t['line'],term=t['term'],head=a,join=join,
                         alternative=b,cue=cue,test=condition,start=start,sha256=t['sha256'],
                         parent=parents[0],alternativeParent=parents[1],module='R'+str(i//100),offset=i%100))
    write('restrictions',rows);write('restriction_review',miss)
    stats=dict(rules=len(rows),acts=len({r['act'] for r in rows}),kinds=Counter(r['cue'] for r in rows),
               alternatives=sum(bool(r['alternative']) for r in rows),
               parentLinks=sum(int(r[k]>=0) for r in rows for k in ('parent','alternativeParent')),
               deferred=len(miss),skips=Counter(r['reason'] for r in miss))
    Path('results/restrictions.json').write_text(json.dumps(stats,sort_keys=True,indent=1)+'\n')
    print(stats)
    return data,rows


def make_rule(r,field,parent):
    i=int(r[parent])
    p='none' if i<0 else f'(KzLaw.Definitions.D{i//100}.entries[{i%100}]?)'
    value=r[field].casefold()
    name=json.dumps(value,ensure_ascii=False)
    size=int(r['start'])+len(r['test'])
    return f"""⟨0x{r['sha256']}, {name}, .{WHO.get(value,'named')}, {size}, {p}⟩"""

def item(r):
    if not r:return '  none'
    a=make_rule(r,'head','parent')
    b='some '+make_rule(r,'alternative','alternativeParent') if r['alternative'] else 'none'
    return f"""  some ⟨{a}, {b}, .{r['cue']}, {r['start']}⟩"""

def render(data,rows):
    folder=Path('KzLaw/Restrictions');folder.mkdir(exist_ok=True)
    by={r['termId']:r for r in rows}
    imports=[]
    for first in range(0,len(data),100):
        block=[by.get(i) for i in range(first,min(len(data),first+100))]
        j=first//100
        ref={int(r[k])//100 for r in block if r for k in ('parent','alternativeParent') if int(r[k])>=0}
        name='KzLaw.Restrictions.R'+str(j)
        imports.append('import '+name)
        code=['-- Generated by tools/restrictions.py','import KzLaw.Kernel.Restrictions',
              *['import KzLaw.Definitions.D'+str(k) for k in sorted(ref|{j})],
              '',f'namespace {name}','set_option maxHeartbeats 7000000',
              'noncomputable def rows : List (Option Reading) := [',
              ',\n'.join(item(x) for x in block)+']',
              f'theorem checked : aligned KzLaw.Definitions.D{j}.entries rows = true ∧',
              f'    rows.reduceOption.length = {sum(bool(x) for x in block)} := by decide +kernel',
              f'end {name}','']
        (folder/('R'+str(j)+'.lean')).write_text('\n'.join(code))
    Path('KzLaw/Restrictions.lean').write_text('\n'.join(imports)+'\n')

if __name__=='__main__':render(*collect(Path(sys.argv[1])))
