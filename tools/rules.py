"""Recover scopes lost when a numbered list is read line by line.
No inference from a bare colon. Every accepted run must match a unique
contiguous slice of the pinned source apart from notes and empty lines.
"""
from pathlib import Path
from status_words import FOOT_UNIT
from collections import Counter,defaultdict
import sys,re,json,hashlib,csv

NUM=r'\d+(?:-\d+)*'
POINT=re.compile(r'^('+NUM+r')\.\s*')
SUB=re.compile(r'^('+NUM+r')\)\s*(.+)')
ANY=re.compile(r'\b(?:хотя бы (?:одно|одного|одному|одним|одном)|(?:одно|одного|одному|одним|одном|любое|любого|любому|любым|любом)) из следующих (?:условий|оснований|случаев|признаков|критериев|обстоятельств|требований|фактов):$')
ALL=re.compile(r'\b(?:(?:одновременном (?:соблюдении|наличии|выполнении)|совокупности|соблюдении всех|наличии всех|выполнении всех) следующих (?:условий|критериев|требований|признаков|обстоятельств)|(?:одновременно (?:всем )?|всем )(?:ниже)?следующим (?:условиям|критериям|требованиям|признакам)):$')
JOINT=re.compile(r'\b(?:(?:в совокупности|в совокупности все|одновременно|одновременно все|все|всем|всех) (?:следующ\w+|нижеследующ\w+) (?:услови\w+|критери\w+|признак\w*|обстоятельств\w*|требовани\w+)|при одновременном (?:исполнении|выполнении|наличии|соблюдении) (?:всех )?следующих (?:условий|критериев|обстоятельств|требований)):$')
MODAL=re.compile(r'\b(не вправе|не име(?:ет|ют) права|вправе|име(?:ет|ют) право|обязан[оыа]?|должен|должн[оыа]|запрещ(?:ается|аются|ено)|не допуска(?:ет|ют)ся)\b(.*):$')
FIELDS=re.compile(r'(?:содержать|включать(?: в себя)?|предусматривать)(?: следующ(?:ие (?:сведения|данные|условия|положения|документы|реквизиты)|ую информацию))?|быть указаны(?: следующие сведения)?|быть приложены')
DUTY=re.compile(r'(?:обеспечить|обеспечивать|осуществлять|иметь|соответствовать следующим требованиям|отвечать следующим требованиям)')
BLOCK=re.compile(r'\b(?:кроме|за исключением|в случае|если|в зависимости|из следующ|по следующим|одновременно|только|один из|любой из|не|либо|когда|вправе|обязан[ыао]?|могут|может|следующи[хм]|необходимо|котор\w+|следует)\b|[;:!?"]')
CUE=re.compile(r'\b(?:за исключением|кроме|при|если|когда|услови\w+|в случае|предусмотр\w+|с учетом|в порядке|согласно|установлен\w+|в соответствии|либо|в зависимости|котор\w+|в пределах)\b')
ALT=re.compile(r'(?:[,;]\s*|\s)(?:либо|или|и \(или\))\s*$|^(?:или|либо|и \(или\)) ')
def text(x):
    return ' '.join(x.lower().replace('ё','е').split())

def classify(lead):
    """Return operator, subject/operand, connector. Only the *test*, not
    a legal consequence, is inferred from quantified prerequisites."""
    t=text(POINT.sub('',lead))
    if not t.endswith(':') or not t[:-1] or ';' in t or 'следующей редакции' in t:return
    if ALL.search(t) or JOINT.search(t):return 'every','',t[:-1]
    if ANY.search(t) and not re.search(r'\b(?:не менее двух|не более|только|ровно|более чем|исключительно)\b',t):
        return 'someOf','',t[:-1]
    if re.fullmatch(r'физическое лицо, не использующее труд работников на постоянной основе, вправе не регистрироваться в качестве индивидуального предпринимателя при получении следующих доходов, установленных кодексом республики казахстан .+кодекс\):',t):
        return 'exemption','физическое лицо','вправе не регистрироваться'
    m=MODAL.search(t)
    if m:
        subject=t[:m.start()].strip()
        op=m[1];tail=m[2].strip()
        if BLOCK.search(subject) or len(subject)>240:return
        if op.startswith(('запрещ','не допуска')):
            if tail or re.search(r'\b(?:исключени\w*|помимо)\b',subject):return
            mode='forbid'
        elif not subject:return
        elif op.startswith('не '):
            if tail:return
            mode='forbid'
        elif op.startswith('име'):
            if tail not in ('','на'):return
            mode='right'
        elif op=='вправе':
            if tail:return
            mode='permit'
        elif FIELDS.fullmatch(tail):mode='contents'
        elif not tail or DUTY.fullmatch(tail):mode='require'
        else:return
        return mode,subject,(' '.join((op,tail))).strip()
    if re.fullmatch(r'к (?:компетенции|полномочиям|функциям) .+ относятся:',t) and not BLOCK.search(t[:-1]):
        return 'competence',t.split(' ',2)[2][:-len(' относятся:')],t[:-1]
    m=re.fullmatch(r'(.+) осуществля(?:ет|ют) следующие (функции|полномочия):',t)
    if m and not BLOCK.search(m[1]):return 'competence',m[1],t[:-1]
    m=re.fullmatch(r'к (.+) относятся:',t)
    if m and not BLOCK.search(m[1]) and 'не относятся' not in t:
        return 'member',m[1],'относятся'
    return None

def save(file,header,rows):
    with open('results/'+file+'.csv','w',newline='') as f:
        w=csv.writer(f,lineterminator='\n')
        w.writerow(header.split());w.writerows(rows)

def digest(s):
    return hashlib.sha256(s.encode()).hexdigest()

def physical(file):
    lines=[];where=defaultdict(list)
    for i,s in enumerate(file.read_text().splitlines(),1):
        s=s.strip()
        if not s:continue
        if s.startswith('>'):
            s=s.lstrip('> ')
            if not FOOT_UNIT.match(s.replace("\\","")):continue
        v=s.replace('\\','').replace('&quot;','"')
        where[v].append(len(lines));lines.append((i,v))
    return where,lines

def locate(src,sequence):
    where,lines=src
    found=[]
    for j in where.get(sequence[0],()):
        span=lines[j:j+len(sequence)]
        if [t for i,t in span]==sequence:found.append([i for i,t in span])
    return found[0] if len(found)==1 else None

def numbered_span(lines,i):
    """Keep intervening paragraphs as context, not as independent premises.
    Stop before a new lead, parent, note or end of article. Never attach the
    open tail after a final numbered child to that child automatically."""
    p,k,_,_=lines[i]
    prefix=(p or '0')+'/'
    end=i+1
    for at in range(i+1,len(lines)):
        q,j,t,_=lines[at]
        if q.startswith(prefix):end=at+1
        elif q!=p or k!=j or t.endswith(':'):break
    return lines[i+1:end]

def check_run(art,lines,i,src):
    """Require one physical occurrence, consecutive indices (even across
    explanatory paragraphs), unique and strictly increasing live addresses."""
    p,k,lead,anchor=lines[i]
    if '/' in p or p and not re.fullmatch(NUM,p):return 'not-point'
    if k>=0 and art['units'][k][1]!='in-force':return 'excluded'
    if k>=0 and sum(u[0]==p and u[1]=='in-force' for u in art['units'])!=1:return 'ambiguous-parent'
    run=None;rows=[];last=k;starts=[];breakSeen=False
    span=numbered_span(lines,i)
    for distance,(q,j,v,at) in enumerate(span,1):
        if q==p:
            if not rows or rows[-1][-1]!='in-force':return 'unattached'
            if SUB.fullmatch(v) or POINT.match(v) or v.startswith(('|','<','>','Примечание')):return 'nested-context'
            if not re.search(r'[а-яА-ЯёЁ]',v):return 'context'
            rows[-1][2]+='\n'+v
            breakSeen=True
            continue
        if j<0 or j<=last or (last>=0 and j!=last+1):return 'position'
        path,status,current=art['units'][j]
        if run is not None and (run!=current)!=breakSeen:return 'nesting'
        if q!=path:return 'nesting'
        run=current;breakSeen=False
        m=SUB.fullmatch(v)
        if not m or m[1]!=q.split('/')[-1]:return 'label'
        if status=='in-force':
            context=distance<len(span) and span[distance][0]==p
            if len(m[2].strip())<2 or (not context and m[2].endswith((':',',',' –',' -'))):return 'unfinished'
            if ALT.search(text(m[2])):return 'alternative'
            if not context and not v.endswith((';','.')):return 'punctuation'
            if sum(u[0]==q and u[1]=='in-force' for u in art['units'])!=1:return 'ambiguous-child'
        last=j;rows.append([q,j,v,at,status]);starts.append(distance)
    if not rows:return 'no-items'
    live=[r for r in rows if r[-1]=='in-force']
    if not live:return 'all-excluded'
    if any(not r[2].endswith((';','.')) or ALT.search(text(r[2])) for r in live):return 'context-end'
    tags=[tuple(map(int,r[0].split('/')[-1].split('-'))) for r in rows]
    if any(y<=x for x,y in zip(tags,tags[1:])):return 'out-of-order'
    if live[-1][2].endswith(';') and rows[-1][-1]=='in-force':return 'open-end'
    if len({q for q,*_ in rows})!=len(rows):return 'duplicate'
    if rows[0][0]!=(p or '0')+'/1':return 'start'
    places=locate(src,[lead]+[r[2] for r in span])
    if not places:return 'source'
    return [places[0]]+[places[j] for j in starts],rows

def render(rows,edits):
    out=Path('KzLaw/Lists')
    out.mkdir(exist_ok=True)
    modules=defaultdict(list)
    children=defaultdict(list)
    for r in rows:modules[r['module']].append(r)
    for v in edits:children[v['group']].append(v)
    imports=[]
    for name,groups in modules.items():
        mod='KzLaw.Lists.'+name
        headers={f"KzLaw.Acts.{g['act']}.S{g['shard']}" for g in groups}
        body=['-- Generated by tools/rules.py. SHA-256 of the parent and each full pair in results/list*.csv.',
              'import KzLaw.Kernel.Lists']+['import '+h for h in sorted(headers)]
        body+=['','namespace '+mod,'open KzLaw.Lists','set_option maxHeartbeats 4000000',
               'set_option maxRecDepth 3000','noncomputable def groups : List Group := [']
        entries=[]
        for g in groups:
            assert g['offset']==len(entries) and len(children[g['group']])==g['live']
            idx='none' if g['index']==-1 else 'some '+str(g['index'])
            loc=f'⟨KzLaw.Acts.{g["act"]}.«a{g["article"]}», "{g["parent"]}", {idx}⟩'
            parts=[]
            for e in children[g['group']]:
                label=e['path'].split('/')[-1]
                parts.append(f'    ⟨"{label}", {e["index"]}, {e["line"]}, {"true" if e["guarded"] else "false"}, 0x{e["sha256"]}⟩')
            entries.append(f'  ⟨{loc}, {g["line"]}, 0x{g["sha256"]}, .{g["kind"]}, [\n'+',\n'.join(parts)+']⟩')
        body+=[',\n'.join(entries)+']','theorem sourced : groups.all Group.valid = true := by decide +kernel',
               f'theorem size : groups.length = {len(groups)} ∧ (groups.map (·.items.length)).sum = {sum(g["live"] for g in groups)} := by decide +kernel',
               'end '+mod,'']
        (out/(name+'.lean')).write_text('\n'.join(body))
        imports.append('import '+mod)
    names=list(modules)
    tail=['','namespace KzLaw.Lists','set_option maxRecDepth 5000','set_option maxHeartbeats 9000000',
          'noncomputable def registry := ['+', '.join(m+'.groups' for m in names)+']',
          'theorem sourced : registry.all (fun gs => gs.all Group.valid) = true := by',
          '  simp only [registry,List.all_cons,List.all_nil,'+', '.join(m+'.sourced' for m in names)+',Bool.and_self]',
          'theorem totals : (registry.map List.length).sum = '+str(len(rows))+' ∧',
          '    (registry.map fun gs => (gs.map (·.items.length)).sum).sum = '+str(len(edits))+' := by decide +kernel',
          'end KzLaw.Lists','']
    Path('KzLaw/Lists.lean').write_text('\n'.join(imports+tail))

def main(root):
    paths={p.stem:p for p in (root/'ru').rglob('*.md')}
    by=defaultdict(list)
    indices=json.load(open('build/indices.json'))
    for line,v in enumerate(open('build/lines.jsonl'),1):
        a,n,p,t=json.loads(v)
        by[a,n].append((p,indices[line-1],t,line))
    accepted=[];items=[];deferred=[];stats=Counter();module=0;size=0
    for a in json.load(open('build/acts.json')):
        act=a['id']
        if a['status']!='in-force':continue
        src=physical(paths[act])
        for j,art in enumerate(a['arts']):
            n=art['num']
            if not re.fullmatch(NUM,n) or art['status']!='in-force':continue
            lines=by[act,n]
            for i,(p,k,t,line) in enumerate(lines):
                if '/' in p or not t.endswith(':') or i+1==len(lines):continue
                if not lines[i+1][0].startswith((p or '0')+'/'):continue
                m=classify(t)
                if not m:
                    deferred.append([act,n,p,k,line,'syntax']);continue
                match=check_run(art,lines,i,src)
                if isinstance(match,str):
                    deferred.append([act,n,p,k,line,match]);continue
                places,rs=match
                kind,subject,link=m
                group=len(accepted)
                if size+len(rs)>125:module+=1;size=0
                offset=0 if size==0 else accepted[-1]['offset']+1
                live=sum(r[4]=='in-force' for r in rs)
                accepted.append(dict(group=group,act=act,article=n,parent=p,index=k,parsed=line,
                        line=places[0],kind=kind,prefix=subject,connector=link,lead=t,live=live,excluded=len(rs)-live,
                        file=paths[act].relative_to(root).as_posix(),module=f'R{module}',offset=offset,
                        sha256=digest(t),shard=j//300))
                for ix,((q,z,v,at,status),raw) in enumerate(zip(rs,places[1:])):
                    if status!='in-force':continue
                    items.append(dict(group=group,act=act,article=n,path=q,index=z,parsed=at,line=raw,
                                      guarded=int('\n' in v or bool(CUE.search(text(t+' '+v)))),body=v,
                                      sha256=digest(t+'\n'+v)))
                    stats[kind]+=1
                size+=len(rs)
    for name,seq in [('lists',accepted),('list_items',items)]:
        save(name,' '.join(seq[0].keys()),(r.values() for r in seq))
    save('list_deferred','act article parent index parsed reason',deferred)
    counts=dict(groups=len(accepted),items=len(items),addresses=len({(r['act'],r['article']) for r in items}),
                acts=len({r['act'] for r in items}),kinds=dict(stats),
                groupsByKind=dict(Counter(r['kind'] for r in accepted)),guarded=sum(r['guarded'] for r in items),
                deferred=dict(Counter(v[-1] for v in deferred)),excluded=sum(r['excluded'] for r in accepted))
    print(counts)
    Path('results/lists.json').write_text(json.dumps(counts,indent=1)+'\n')
    render(accepted,items)

if __name__=='__main__':main(Path(sys.argv[1]))
