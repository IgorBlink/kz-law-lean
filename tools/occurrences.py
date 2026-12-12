"""Enumerate all live occurrences of repeated printed addresses.
A candidate can only be selected with independent context. Do not assign
a citation to the first matching index. Preserve every archived occurrence."""
from bisect import bisect_left,bisect_right
from collections import Counter,defaultdict
from pathlib import Path
import csv,json,re,sys
from catalog import LAW,LEX,verify,write
from rules import digest,physical,locate

def align(src,texts):
    hit=locate(src,texts)
    if hit:return hit
    # Editorial material can interrupt the block. Keep only a unique
    # order-preserving alignment (earliest and latest embeddings coincide).
    index,rows=src
    left=[];right=[];lo=-1;hi=len(rows)
    for t in texts:
        positions=index[t];j=bisect_right(positions,lo)
        assert j<len(positions)
        lo=positions[j];left.append(lo)
    for t in reversed(texts):
        positions=index[t];j=bisect_left(positions,hi)-1
        assert j>=0
        hi=positions[j];right.append(hi)
    assert left==right[::-1]
    return [rows[i][0] for i in left]

def mirror(lex,folders,a,n):
    if a not in folders:return None,[]
    lead,*suffix=n.split('-')
    path=folders[a]/('статья-'+'-'.join([lead.zfill(3),*suffix])+'.md')
    if not (lex/path).is_file():return None,[]
    lines=(lex/path).read_text().splitlines()
    if not re.match(r'^Статья\s+'+re.escape(n)+r'(?=[ .,:]|$)',lines[0]):return None,[]
    return path.as_posix(),lines

def collect(law,lex):
    verify(law,LAW);verify(lex,LEX)
    with open('results/source_index.csv') as f:
        folders={r['act']:Path(r['file']).parent for r in csv.DictReader(f) if r['file']}
    paths={p.stem:p for p in (law/'ru').rglob('*.md')}
    articles={};repeated=defaultdict(list)
    for act in json.load(open('build/acts.json')):
        if act['status']!='in-force':continue
        a=act['id']
        for j,art in enumerate(act['arts']):
            if art['status']!='in-force':continue
            n=art['num'];articles[a,n]=(j//300,art)
            counts=Counter(p for p,s,r in art['units'] if s=='in-force')
            for i,(p,s,run) in enumerate(art['units']):
                if s=='in-force' and counts[p]>1:repeated[a,n,p].append((i,run))
    refs=[x for x in map(json.loads,open('build/refs.jsonl')) if x['verdict']=='ambiguous-target']
    watched={k[:2] for k in repeated}|{tuple(e['src'][:2]) for e in refs}
    by=defaultdict(list);raw={};occ=defaultdict(list)
    for j,(line,i) in enumerate(zip(open('build/lines.jsonl'),json.load(open('build/indices.json')),strict=True),1):
        a,n,p,t=json.loads(line)
        if (a,n) in watched:
            by[a,n].append((i,p,t,j));occ[a,n,i].append((j,t));raw[j]=t
    origin={};context={};row13={};twins={};previous=None
    for a,n in sorted(watched):
        if a!=previous:src=physical(paths[a]);previous=a
        seq=by[a,n];rows=align(src,[x[2] for x in seq])
        origin.update({x[3]:r for x,r in zip(seq,rows,strict=True)})
        twins[a,n]=mirror(lex,folders,a,n)
        lead=None;last=None
        for j,(i,p,t,pos) in enumerate(seq):
            if i<0 or occ[a,n,i][0][0]!=pos:continue
            mark=re.match(r'^(\d+(?:-\d+)*)([.)])\s*(.*)',t)
            assert mark and p.split('/')[-1]==mark[1]
            number,sign,_=mark.groups()
            if sign==')':
                if j and seq[j-1][2].endswith(':'):lead=seq[j-1][3]
                elif (last is None or last[1]!=')' or number=='1' or
                      last[0].rsplit('/',1)[0]!=p.rsplit('/',1)[0]):lead=None
            else:lead=None
            context[a,n,i]=lead
            last=p,sign
            if j+1<len(seq) and seq[j+1][2]=='<table>':
                table=[]
                for y in seq[j+2:]:
                    if y[2]=='</table>':break
                    assert y[2].startswith('<tr>')
                    if re.match(r'^<tr><td(?: [^>]*)?>13\.</td>',y[2]):table.append(y[3])
                else:raise AssertionError((a,n,i))
                if len(table)==1:row13[a,n,i]=table[0]
    groups=[];rows=[];links=[];mentions=[];members=defaultdict(list)
    for key,pairs in repeated.items():
        a,n,p=key;g=len(groups)
        match,lines=twins[a,n]
        heads=[context[a,n,i] for i,_ in pairs]
        kind=('distinctLeads' if all(heads) and len(set(heads))==len(heads)
              else 'points' if '/' not in p else 'incomplete' if not all(heads) else 'sharedLead')
        groups.append(dict(group=g,act=a,article=n,path=p,count=len(pairs),kind=kind,
                  file=paths[a].relative_to(law).as_posix(),module='G'+str(g//24),offset=g%24,
                  shard=articles[a,n][0]))
        for order,((i,run),head) in enumerate(zip(pairs,heads,strict=True),1):
            pos,t=occ[a,n,i][0]
            hits=[j for j,s in enumerate(lines,1) if s==t]
            table=row13.get((a,n,i))
            status='noArticle' if not match else 'different' if not hits else 'several' if len(hits)>1 else 'same'
            r=dict(group=g,act=a,article=n,path=p,index=i,ordinal=order,run=run,
                parsed=pos,line=origin[pos],sha256=digest(t),text=t,
                leadLine=origin[head] if head else '',lead=raw[head] if head else '',
                tableRow=origin[table] if table else '',tableHash=digest(raw[table]) if table else '',
                comparison=status,mirror=match or '',mirrorLine=hits[0] if len(hits)==1 else '')
            members[key].append(r);rows.append(r)
    for e in refs:
        a,n,p=e['src'];i=e['src_index'];z=e['words']
        pos,=[j for j,t in occ[a,n,i] if z in t]
        group=members[e['dst_act'],e['art'],e['checked']]
        # Only explicit first-part references or a numbered row in the
        # table immediately following an item get a structural suggestion.
        mode='open';options=group
        if 'строке 13 таблицы' in z:
            mode='table13';options=[x for x in group if x['tableRow']]
        if re.search(r'подпункте 3\) части первой статьи 16\b',z):
            mode='firstPart'
            assert group[0]['index']==2 and group[0]['path']=='0/3'
            assert all(context[group[0]['act'],'16',k]==by[group[0]['act'],'16'][0][3] for k in range(3))
            options=[x for x in group if x['leadLine']==origin[by[x['act'],'16'][0][3]]]
        assert mode=='open' or len(options)==1
        links.append(dict(reference=len(links),act=a,article=n,path=p,index=i,parsed=pos,line=origin[pos],
                 file=paths[a].relative_to(law).as_posix(),sha256=digest(raw[pos]),quote=z,
                 requested=e['path'],group=group[0]['group'],mode=mode,
                 suggestion=options[0]['index'] if mode!='open' else '',shard=articles[a,n][0]))
        if e['dst_act']=='Z980000220_':
            for j,t in occ[a,n,i]:
                if 'пунктом 2 статьи 12-1 Закона Республики Казахстан "О товариществах' in t:
                    mentions.append(dict(reference=len(links)-1,act=a,article=n,path=p,index=i,
                                         parsed=j,line=origin[j],sha256=digest(t)))
    stats=dict(acts=len({k[0] for k in repeated}),articles=len({k[:2] for k in repeated}),
               groups=len(groups),positions=len(rows),kinds=Counter(g['kind'] for g in groups),
               comparison=Counter(r['comparison'] for r in rows),counts=Counter(g['count'] for g in groups),
               references=Counter(r['mode'] for r in links),mentions=len(mentions))
    for name,values in [('occurrence_groups',groups),('occurrences',rows),('occurrence_refs',links),
                        ('affiliate_mentions',mentions)]:write(name,values)
    Path('results/occurrences.json').write_text(json.dumps(stats,sort_keys=True,indent=1)+'\n')
    print(stats)
    return groups,rows,links


def emit(groups,rows,links):
    out=Path('KzLaw/OccurrenceData')
    out.mkdir(exist_ok=True)
    locations=defaultdict(list)
    for x in rows:locations[x['group']].append(x)
    def imports(records):
        return sorted({f"import KzLaw.Acts.{r['act']}.S{r['shard']}" for r in records})
    def article(r):return f"""KzLaw.Acts.{r['act']}.«a{r['article']}»"""
    header=['-- Generated by tools/occurrences.py','import KzLaw.Kernel.Occurrences']
    opts=['open KzLaw.Occurrences','set_option maxRecDepth 5000','set_option maxHeartbeats 12000000']
    mods=[]
    for start in range(0,len(groups),24):
        batch=groups[start:start+24];mod=batch[0]['module'];mods.append(mod)
        ns='KzLaw.OccurrenceData.'+mod
        content=[];count=0
        for j,g in enumerate(batch):
            assert g['module']==mod and g['offset']==j and g['group']==start+j
            places=[f"""⟨{x['index']}, {x['parsed']}, {x['line']}, 0x{x['sha256']}, {x['leadLine'] or 0}, {x['tableRow'] or 0}⟩"""
                    for x in locations[g['group']]]
            count+=len(places)
            content.append(f"""  ⟨{article(g)}, "{g['path']}", [{', '.join(places)}]⟩""")
        lines=[*header,*imports(batch),'','namespace '+ns,*opts,'noncomputable def data : List Group := [',
               ',\n'.join(content)+']','','theorem checked : data.all Group.valid = true ∧',
               f'    data.length = {len(batch)} ∧ (data.map fun g => g.places.length).sum = {count} := by decide +kernel',
               '','end '+ns]
        (out/(mod+'.lean')).write_text('\n'.join(lines)+'\n')
    values=[]
    for x in links:
        g=groups[x['group']]
        idx='none' if x['index']==-1 else 'some '+str(x['index'])
        target=f"""{g['module']}.data[{g['offset']}]?"""
        cue={'open':'.absent','table13':'.table13','firstPart':'.leadLine '+str(locations[x['group']][0]['leadLine'])}[x['mode']]
        sel='none' if x['suggestion']=='' else 'some '+str(x['suggestion'])
        values.append(f"""  ⟨⟨{article(x)}, "{x['path']}", {idx}⟩, {x['line']}, 0x{x['sha256']}, {target}, {cue}, {sel}⟩""")
    lines=[*header,*['import KzLaw.OccurrenceData.'+m for m in mods],*imports(links),'',
           'namespace KzLaw.OccurrenceData',*opts,'noncomputable def links : List Link := [',
           ',\n'.join(values)+']','','theorem citations : links.length = 13 ∧ links.all Link.valid = true ∧',
           '    links.filterMap Link.expected = [1, 1, 2] := by decide +kernel','','end KzLaw.OccurrenceData']
    out.with_suffix('.lean').write_text('\n'.join(lines)+'\n')

if __name__=='__main__':emit(*collect(*map(Path,sys.argv[1:])))
