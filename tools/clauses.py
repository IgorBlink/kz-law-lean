"""Single-predicate readings for independent paragraphs in the pinned RU text.
Keep operands opaque. No synonym expansion, priority or scope inference.
"""
from collections import Counter, defaultdict
from pathlib import Path
import csv, json, re, sys
from rules import NUM, POINT, physical, locate, save, digest, text

PATTERNS = {
    'ban':r'не вправе|не име(?:ет|ют) права|не допуска(?:ется|ются)|запрещ(?:ается|аются|ено|ены)',
    'duty':r'обязан[аоы]?|должен|должн[аоы]',
    'may':r'вправе',
    'claim':r'име(?:ет|ют) право',
    'admit':r'допуска(?:ется|ются)|разреша(?:ется|ются)',
    'subjectTo':r'подлеж[иа]т',
    'notSubjectTo':r'не подлеж[иа]т',
    'deemed':r'призна(?:ется|ются)|счита(?:ется|ются)|явля(?:ется|ются)',
    'notDeemed':r'не (?:призна(?:ется|ются)|счита(?:ется|ются)|явля(?:ется|ются))',
    'applies':r'применя(?:ется|ются)|распространя(?:ется|ются)',
    'notApplies':r'не (?:применя(?:ется|ются)|распространя(?:ется|ются))',
    'defines':r'определя(?:ется|ются)|устанавлива(?:ется|ются)',
    'approves':r'утвержда(?:ется|ются)',
    'performs':r'осуществля(?:ется|ются)',
}
PRED = re.compile(r'\b(?:'+'|'.join('(?P<'+k+'>'+v+')' for k,v in PATTERNS.items())+r')\b',re.I)
OTHER = re.compile(r'\b(?:могут|может|возможно|необходимо|обязуется|следует|надлежит|предусматрива(?:ется|ются)|имеют возможность|не обязан[аоы]?)\b',re.I)
START = re.compile(r'^(если |в случае если |при условии, что |в случае |при )([^,]+), (?:то )?',re.I)
END = re.compile(r', (если |в случае если |при условии, что |за исключением |кроме )(.+)$',re.I)
GUARDS = re.compile(r'\b(?:если|в случае|в случаях|за исключением|при условии|кроме|при отсутствии|при наличии|несмотря на|независимо от|в зависимости от)\b',re.I)
OTHER_CLAUSE = re.compile(r'\b(?:а|но|однако|то|то есть|которы[емх]|которо[йме]|который|которая|которую)\b',re.I)

def dissect(line,path):
    """Return offsets into the original line (half-open code point ranges).
    Each predicate has two operands or an explicit impersonal reading.
    A second line, list, second modality or unstable match is left for review."""
    start=0
    if path:
        head=POINT.match(line)
        if not head or head[1]!=path:return 'number'
        start=head.end()
    if not line.endswith('.') or re.search(r'[.;:!?«»"<>]|[–—]| - ',line[start:-1]):return 'punctuation'
    stop=len(line)-1
    t=line[start:stop]
    if not t or len(t)>750 or OTHER.search(t):return 'complex'
    ms=list(PRED.finditer(t))
    if len(ms)!=1:return 'several'
    m=ms[0];first=start+m.start();end=start+m.end()
    kind=m.lastgroup
    sign='plain';u=v=0
    pref=START.search(t);suff=END.search(t)
    if pref and suff:return 'two-guards'
    if pref:
        sign='given';u=start+pref.start(2);v=start+pref.end(2)
        start+=pref.end()
        if first<start:return 'nested'
    if suff:
        sign='unless' if suff[1].lower() in ('за исключением ','кроме ') else 'given'
        u=start+suff.start(2);v=stop;stop=start+suff.start()
        if end>stop:return 'nested'
    if sign!='plain':
        if ',' in line[u:v] or GUARDS.search(line[u:v]) or OTHER_CLAUSE.search(line[u:v]):return 'complex-test'
    for field in (line[u:v],line[start:first],line[end:stop]):
        if not re.fullmatch(r'(?:[^()]|\([^()]*\))*',field):return 'parentheses'
    left=text(line[start:first]);right=text(line[end:stop])
    if re.search(r'(?:^| )(?:не|ни|либо|или|и|также|как|только|может быть|что)$',left):return 'modifier'
    if re.match(r'^(?:лишь|только|также|не|или|либо|и|если|кроме)\b',right):return 'modifier'
    if ',' in left or GUARDS.search(line[start:stop]) or OTHER_CLAUSE.search(line[start:stop]):return 'scope'
    if re.search(r'\b(?:в том числе|за вычетом|исключительно)\b',left):return 'scope'
    if not left or not right:
        if kind not in ('ban','admit') or 'прав' in m[0].lower() or not (left or right):return 'missing-side'
    if left and not re.search('[а-я]',left) or right and not re.search('[а-я]',right):return 'nonword'
    if left.startswith(('в соответствии с ','в целях ','в отношении ','в порядке ','согласно ','в силу ','на основании ')):return 'frame'
    if left.startswith(('право ','права ')) and kind=='claim':return 'nested'
    return (kind,sign,start,first,end,stop,u,v)

def keys(r):
    t=r['body']
    return (text(t[r['start']:r['first']]),text(t[r['end']:r['stop']]))

def opposite(a,b):
    return frozenset([a,b]) in [frozenset(x) for x in [
        ('ban','duty'),('ban','may'),('ban','admit'),('ban','claim'),
        ('deemed','notDeemed'),('subjectTo','notSubjectTo'),('applies','notApplies')]]

def compare(rows):
    seen=defaultdict(list)
    for i,r in enumerate(rows):
        key=keys(r)
        for j in seen[key]:
            if opposite(rows[j]['kind'],r['kind']):yield j,i
        seen[key].append(i)

def render(records):
    root=Path('KzLaw/Clauses');root.mkdir(exist_ok=True)
    imports=[];mods=[];groups=defaultdict(list)
    for r in records:groups[r['module']].append(r)
    for name,rs in groups.items():
        mod='KzLaw.Clauses.'+name
        imports.append('import '+mod);mods.append(name)
        headers=sorted({f"import KzLaw.Acts.{x['act']}.S{x['shard']}" for x in rs})
        src=['import KzLaw.Kernel.Clauses',*headers,'','namespace '+mod,
             'set_option maxHeartbeats 8000000','noncomputable def entries : List Entry := [']
        parts=[]
        for n,r in enumerate(rs):
            assert r['offset']==n
            idx='some '+str(r['index']) if r['index']>=0 else 'none'
            loc=f"""⟨KzLaw.Acts.{r['act']}.«a{r['article']}», "{r['path']}", {idx}⟩"""
            fields=', '.join(str(r[k]) for k in ['start','first','end','stop','u','v'])
            parts.append(f"  ⟨{loc}, {r['line']}, 0x{r['sha256']}, .{r['kind']}, .{r['sign']}, {len(r['body'])}, {fields}⟩")
        src+=[',\n'.join(parts)+']','theorem verified : entries.all Entry.valid = true := by decide +kernel',
              f'theorem size : entries.length = {len(rs)} := by decide +kernel','end '+mod,'']
        (root/(name+'.lean')).write_text('\n'.join(src))
    body=imports+['','namespace KzLaw.Clauses','set_option maxRecDepth 8000','set_option maxHeartbeats 18000000',
      'noncomputable def registry := ['+', '.join(m+'.entries' for m in mods)+']',
      'theorem verified : registry.all (fun es => es.all Entry.valid) = true := by',
      '  simp only [registry,List.all_nil,List.all_cons,Bool.and_self,'+', '.join(m+'.verified' for m in mods)+']',
      'theorem total : (registry.map List.length).sum = '+str(len(records))+' := by',
      '  simp only [registry,List.map_cons,List.map_nil,List.sum_cons,List.sum_nil,'+', '.join(m+'.size' for m in mods)+']',
      '  <;> decide +kernel','end KzLaw.Clauses','']
    Path('KzLaw/Clauses.lean').write_text('\n'.join(body))

def main(root):
    files={p.stem:p for p in (root/'ru').rglob('*.md')}
    ix=json.load(open('build/indices.json'))
    by=defaultdict(list)
    for i,s in enumerate(open('build/lines.jsonl'),1):
        a,n,p,t=json.loads(s)
        if '/' not in p:by[a,n,ix[i-1]].append((i,p,t))
    records=[];skips=[]
    for act in json.load(open('build/acts.json')):
        a=act['id']
        if act['status']!='in-force':continue
        src=physical(files[a])
        for j,art in enumerate(act['arts']):
            n=art['num']
            if art['status']!='in-force' or not re.fullmatch(NUM,n):continue
            units=art['units']
            counts=Counter(p for p,s,_ in units if s=='in-force')
            parents={p.split('/')[0] for p,s,_ in units if '/' in p}
            for k,(p,s,_) in enumerate([('',art['status'],0)]+units,-1):
                if '/' in p or s!='in-force':continue
                bodies=by[a,n,k]
                if not any(PRED.search(t) for _,_,t in bodies):continue
                i,q,t=bodies[0]
                assert p==q
                res=dissect(t,p)
                pos=locate(src,[t])
                if counts[p]>1:res='ambiguous'
                elif (p or '0') in parents or (not p and units):res='parent'
                elif len(bodies)!=1:res='continuation'
                elif not pos:res='duplicate-text'
                if isinstance(res,str):
                    skips.append((a,n,p,k,i,res));continue
                kind,sign,start,first,end,stop,u,v=res
                mod,offset=divmod(len(records),120)
                records.append(dict(act=a,article=n,path=p,index=k,parsed=i,line=pos[0],kind=kind,sign=sign,
                    start=start,first=first,end=end,stop=stop,u=u,v=v,body=t,sha256=digest(t),
                    file=files[a].relative_to(root).as_posix(),module='C'+str(mod),offset=offset,shard=j//300))
    from recovered import assign
    assign(records,'clauses','C',120)
    clashes=list(compare(records))
    counts=dict(entries=len(records),acts=len({r['act'] for r in records}),numbered=sum(r['index']>=0 for r in records),
        kinds=dict(Counter(r['kind'] for r in records)),guards=dict(Counter(r['sign'] for r in records)),
        rejected=dict(Counter(x[-1] for x in skips)),opposite=len(clashes))
    print(counts,clashes[:4])
    save('clauses',' '.join(records[0]),(r.values() for r in records))
    save('clause_pairs','first second',clashes)
    save('clause_skips','act article path index parsed reason',skips)
    Path('results/clauses.json').write_text(json.dumps(counts,indent=1)+'\n')
    render(records)
if __name__=='__main__':main(Path(sys.argv[1]))
