"""Check annotated annex rows. The inference of a hierarchy is a hypothesis."""
import re,html
from collections import Counter,defaultdict
from catalog import write
from budgets import norm
from dataclasses import dataclass, field
from pathlib import Path

def cells(s):
    if s.startswith('|'):return [norm(t) for t in s[1:].removesuffix('|').split('|')]
    return [norm(t) for t in re.findall('<td[^>]*>(.*?)</td>',s)]

def blocks(law,source):
    grouped=defaultdict(list)
    for r in source:
        if r['year']>=2008 and r['part']:
            grouped[r['year'],r['lang'],r['part']].append(r)
    for key,group in grouped.items():
        path=law/group[0]['file']
        lines=path.read_text().splitlines()
        for a,b in zip(group,group[1:]):
            if a['field'] not in ('income','costs','net','assets'):continue
            yield (*key,a['field']),a,[(i,lines[i-1]) for i in range(a['first']+1,b['first'])]

@dataclass
class Row:
    line:int
    label:str
    val:int
    code:str
    depth:int
    children:list=field(default_factory=list)
    path:tuple=()
    def delta(self):
        return self.val-sum(self.parts())
    def parts(self):
        amounts=[x.val for x in self.children]
        if self.depth<0:
            assert len(amounts)==2
            amounts[1]=-amounts[1]
        return amounts

def outline(key,a,chunk):
    y,lang,p,k=key
    dual=k in ('net','assets')
    rows=[]; band=0;skip=[]
    for i,l in chunk:
        c=cells(l)
        if len(c)<2 or c[-2].isdigit() or not re.fullmatch(r'[\d ]+',c[-1]):
            if len(c)>1 and any(v.isdigit() for v in c[:-2]) and not c[-2].isdigit():
                skip.append((i,l[:109]))
            continue
        label=html.unescape(c[-2])
        amt=int(c[-1].replace(' ',''))
        if dual and (not any(c[:-2])) and re.match(
            r'^(?:Бюджетные кредиты|Погашение бюджетных кредитов|Приобретение финансовых активов|Поступления от продажи|Бюджеттік кредиттер|Қаржы активтерін|Мемлекеттің қаржы)',label,re.I):
            band+=1
            rows.append(Row(i,label,amt,str(-band),0))
            continue
        rows.append(Row(i,label,amt,'',-1))
    return rows,skip

def positions(chunk):
    """Start columns in the logical table, including empty cells carried by rowspan."""
    occupied={}
    out={}
    for i,line in chunk:
        if line.startswith('|'):
            out[i]=list(range(len(cells(line))))
            occupied={}
            continue
        if '<table' in line:occupied={}
        if not line.startswith('<tr>'):continue
        j=0;new={k:v-1 for k,v in occupied.items() if v>1}
        coords=[]
        for attr in re.findall(r'<td([^>]*)>',line):
            while j in occupied:j+=1
            coords.append(j)
            attrs={k:int(v) for k,v in re.findall(r'(colspan|rowspan)="(\d+)"',attr)}
            w=attrs.get('colspan',1)
            h=attrs.get('rowspan',1)
            if h>1:new.update({c:h-1 for c in range(j,j+w)})
            j+=w
        out[i]=coords
        occupied=new
    return out


def tree(key,a,chunk):
    rows,skip=outline(key,a,chunk)
    if skip:return 'numeric'
    pos=positions(chunk)
    raw=dict(chunk)
    dual=key[-1] in ('net','assets')
    bands=[i for i,r in enumerate(rows) if r.depth==0] if dual else [0]
    if dual and (len(bands)!=2 or bands[0]!=0):
        return 'bands'
    root=Row(a['first'],key[-1],a['count'],'@',-1 if dual else 0)
    stack=[root]
    for start,end in zip(bands,bands[1:]+[len(rows)]):
        v={}
        for r in rows[start:end]:
            if r.depth==0:continue
            pre=cells(raw[r.line])[:-2]
            codes=[(c,col) for c,col in zip(pre,pos[r.line]) if c]
            if len(codes)!=1:return 'merged'
            if not codes[0][0].isdigit():return 'code'
            r.code=codes[0][0]
            v[r.line]=codes[0][1]
        places=sorted(set(v.values()))
        if places and (len(places)!=3 or places[0]!=0):return 'columns'
        for r in rows[start:end]:
            if r.depth!=0:r.depth=places.index(v[r.line])+1
            while stack and stack[-1].depth>=r.depth:stack.pop()
            if not stack or r.depth!=stack[-1].depth+1:return 'skipped-level'
            r.path=stack[-1].path+(int(r.code),)
            stack[-1].children.append(r)
            stack.append(r)
    if len({r.path for r in rows})!=len(rows):return 'duplicate'
    return [root]+rows


def isolate(r,t,rp,tp):
    """Require identical sibling keys and other amounts, equal parents, and
    matching child vectors. Test *one* hypothetical substitution against both
    adjacent equations. A duplicate observation is not an independent source.
    """
    if r.path!=t.path or r.val==t.val or rp.val!=tp.val:return ''
    if rp.depth<0:return ''
    def rest(row):return [(e.path,e.val) for e in row.children if e.path!=r.path]
    if rest(rp)!=rest(tp) or rest(r)!=rest(t):return ''
    def works(x):
        return rp.val==sum(n for _,n in rest(rp))+x.val and (not x.children or x.val==sum(x.parts()))
    if works(r) and not works(t):return 'ru'
    if works(t) and not works(r):return 'kk'
    return ''

def lean_context(r,parent):
    if parent.depth<0:return 'none'
    def seq(xs):
        return '['+', '.join(f'({z.path[-1]},{z.val})' for z in xs if z.path!=r.path)+']'
    return 'some ⟨'+str(parent.val)+', '+seq(parent.children)+', '+seq(r.children)+'⟩'

def make_tests(law,figures):
    questions={};ledger=[];units=[];details=[];tables={};allrows=[]
    def add(k,n,label,lang,other,operands,refs,kind,fit=''):
        y,l,p,head=k
        row=dict(id=len(ledger)+1,year=y,part=p,section=head,kind=kind,lang=lang,line=n.line,
                 path='/'.join(map(str,n.path)),amount=n.val,
                 terms=' '.join(map(str,operands)),refs=' '.join(map(str,refs)),
                 difference=n.val-sum(operands),fits=fit)
        ledger.append(row)
        if row['difference']:
            details.append({**row,'label':label,'other':other})
    for key,a,c in blocks(law,figures):
        y,l,p,k=key
        result=tree(key,a,c)
        read=len(outline(key,a,c)[0])
        status=result if isinstance(result,str) else 'checked'
        units.append(dict(year=y,part=p,lang=l,section=k,first=a['first'],rows=read,status=status))
        if status!='checked':continue
        assert len(result)==read+1
        tables[key]={r.path:r for r in result}
        for row in result:
            if row.path:
                allrows.append(dict(year=y,part=p,lang=l,section=k,line=row.line,
                         path='/'.join(map(str,row.path)),amount=row.val,rawCode=row.code))
            if row.children:
                add(key,row,row.label,l,'',row.parts(),[t.line for t in row.children],
                    'net' if row.depth<0 else 'sum')
    for (y,l,p,k),nodes in tables.items():
        if l!='ru' or (y,'kk',p,k) not in tables:continue
        second=tables[y,'kk',p,k]
        for path,r in nodes.items():
            if not path or path not in second:continue
            t=second[path]
            fit=isolate(r,t,nodes[path[:-1]],second[path[:-1]])
            if r.val!=t.val:
                questions[y,p,k,r.line]=(r.val,t.val,lean_context(r,nodes[path[:-1]]),lean_context(t,second[path[:-1]]))
            add((y,l,p,k),r,r.label,'ru',t.label,[t.val],[t.line],'pair',fit)
    return units,allrows,ledger,details,questions

def lean_chunks(year,ledger):
    entries=[r for r in ledger if r['year']==year]
    code=['import KzLaw.Kernel.Subtotals','','-- Generated by tools/budget_tree.py. Ordinals in budget_checks.csv.',
          f'namespace KzLaw.Fiscal.Y{year}','']
    segments=[]
    for begin in range(0,len(entries),120):
        part=entries[begin:begin+120]
        first=part[0]['id']
        last=part[-1]['id']
        if last-first+1!=len(part):
            # Arithmetic precedes translations in the CSV. Split at the gap.
            raise ValueError('non-contiguous ids')
        name='b'+str(first)
        code+=[f'def {name} : List Test := [',
         ',\n'.join('  ⟨'+str(r['amount'])+', ['+', '.join(r['terms'].split())+']⟩' for r in part)+']',
         'set_option maxRecDepth 8192 in','set_option maxHeartbeats 2400000 in',
         f'theorem check{first} : {name}.length = {len(part)} ∧',
         f'    mismatches {name} {first} = ['+
          ', '.join(f"({r['id']},{r['difference']})" for r in part if r['difference'])+'] := by decide +kernel','']
        segments.append(dict(first=first,last=last,year=year,proof=f'KzLaw.Fiscal.Y{year}.check{first}'))
    return '\n'.join([*code,f'end KzLaw.Fiscal.Y{year}','']),segments

def generate(law,figures):
    buckets,raw,tests,flags,questions=make_tests(law,figures)
    tests.sort(key=lambda r:r['year'])
    for i,t in enumerate(tests,1):t['id']=i
    flagsByKey={(r['year'],r['part'],r['lang'],r['line'],r['kind']):r for r in flags}
    assert len(flagsByKey)==len(flags)
    flags=[]
    for r in tests:
        if r['difference']:
            original=flagsByKey[r['year'],r['part'],r['lang'],r['line'],r['kind']]
            original['id']=r['id'];flags.append(original)
    folder=Path('KzLaw/Fiscal')
    folder.mkdir(exist_ok=True)
    segments=[];imports=[]
    for year in sorted({t['year'] for t in tests}):
        code,parts=lean_chunks(year,tests)
        (folder/f'Y{year}.lean').write_text(code)
        segments+=parts
        imports.append(f'import KzLaw.Fiscal.Y{year}')
    imports+=['', 'namespace KzLaw.Fiscal','']
    for r in flags:
        if r['kind']!='pair':continue
        a,b,lc,rc=questions[r['year'],r['part'],r['section'],r['line']]
        tag={'ru':'rus','kk':'kaz','':'openCase'}[r['fits']]
        label=str(r['id'])
        imports+=[f'def q{label} : Question := ⟨{a}, {b},',f'  {lc},',f'  {rc}⟩',
                  f'theorem fit{label} : resolve q{label} = .{tag} := by decide +kernel','']
    imports+=['end KzLaw.Fiscal']
    Path('KzLaw/Fiscal.lean').write_text('\n'.join(imports)+'\n')
    for name,items in [('blocks',buckets),('lines',raw),('checks',tests),('flags',flags),('proofs',segments)]:
        write('budget_'+name,items)
    print('Annex sections',Counter(r['status'] for r in buckets),'rows',len(raw),'tests',len(tests),
          'nonzero',Counter((r['kind'],r['fits']) for r in flags),'segments',len(segments))
