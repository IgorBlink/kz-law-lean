"""Parse numeric references with a shared trailing scope.
Keep baseline results immutable. A detected link is not a model of a duty.
"""
import re,json,sys,csv
from pathlib import Path
from collections import Counter,defaultdict
from rules import digest,physical
from catalog import LAW,verify,write
from ballot_rules import address
from parallel import indexed

SELF=re.compile(r'\bнастоящ(?:его (?:(?:конституционного )?закона|кодекса|пункта)|ей (?:статьи|части))\b',re.I)
NUM=r'[1-9]\d*(?:-\d+)*'
SEP=r'(?:, *| (?:и \(или\)|и|или|либо) )'
UNIT=r'(?:(?:под)?пункт(?:а|у|ом|е|ы|ов|ами|ам|ах)?|част(?:ь|и|ью|ям|ями|ях|ей)|стат(?:ья|ьи|ье|ью|ьей|ьёй|ьям|ьями|ьях|ей))'
ATOM=re.compile(r'\b('+UNIT+r') ('+NUM+r'\)?(?:'+SEP+NUM+r'\)?)*)\b\)?',re.I)
BADHEAD=re.compile(r'(?:\bабзац\w* +(?:\w+ +){1,4}|(?:\d\)?|[–—-])(?:, | (?:и|или|либо) | +[—–-] +))$',re.I)
TRANSITION=re.compile(r'введени[еяю] в действие|переходн|заключительн|действу[ею]т до|утрачива[ею]т силу|приостановить|ввод[ия]тся в действие|до 1 (?:января|июля)',re.I)
CIVIL=('K940001000_','K990000409_')
ORD=re.compile(r'\b(?:абзац|подпункт|пункт|стать|част)\w* ',re.I)
ROLE={
 'compliance':r'в соответствии с',
 'procedure':r'в порядке, (?:предусмотренном|установленном|определенном)',
 'conditions':r'(?:на условиях|при (?:соблюдении|выполнении) условий), (?:установленных|определенных|предусмотренных|указанных)',
 'grounds':r'по (?:основаниям|основанию), (?:указанным|предусмотренным|установленным|предусмотренному|указанному)(?: в)?',
 'exception':r'(?:за исключением|кроме) (?:случаев|лиц|товаров|доходов|сведений|положений), (?:указанных|предусмотренных|определенных|перечисленных|установленных|названных)(?: в)?',
 'cases':r'в (?:случаях|случае), (?:указанных|предусмотренных|определенных|установленных|предусмотренном|указанном)(?: в)?',
 'identified':r'(?:указанн(?:ый|ая|ые|ое|ую|ого|ых|ой|ым|ыми|ому|ом)|перечисленн(?:ых|ые|ым|ыми)) в',
 'definedBy':r'(?:установленн|предусмотренн|определенн)(?:ый|ая|ые|ое|ую|ого|ых|ой|ым|ыми|ому|ом)'}
CUES={n:re.compile(r'\b(?:'+v+r') $',re.I) for n,v in ROLE.items()}

def tag(word):
    w=word.lower()
    return 0 if w.startswith('под') else 2 if w.startswith('стат') else 1

def read(t,m,n,p):
    """Read complete atoms from right to left. A dependent list gets one
    parent only. A shared point or article is applied within its own group."""
    prefix=t[:m.start()]
    if not prefix.endswith(' '):return 'spacing'
    left=prefix.rsplit('.',1)[-1] if '.' in prefix else prefix
    if not ORD.search(left):return 'noNumber'
    stop=len(prefix)-1
    seq=[]
    for x in reversed(list(ATOM.finditer(prefix))):
        gap=prefix[x.end():stop]
        if not seq:
            if x.end()!=stop:return 'tail'
        elif gap!=' ' and not re.fullmatch(SEP,gap,re.I):break
        level=tag(x[1]);items=re.findall(NUM+r'\)?',x[0])
        if not items or any(v.endswith(')')!=(level==0) for v in items):return 'punctuation'
        seq.append((level,[v.rstrip(')') for v in items],gap,x.start(),x[1].lower().startswith('част')))
        stop=x.start()
    if not seq:return 'tail'
    if prefix[:stop].count('"')%2 or prefix[:stop].count('«')>prefix[:stop].count('»'):return 'quote'
    if re.search(r'\b(?:част\w+|абзац\w*) (?:[а-яё]+ ){1,4}$',prefix[:stop],re.I):return 'ordinal'
    if BADHEAD.search(prefix[:stop]):return 'incomplete'
    if re.search(r'\bабзац\w+ [^,;.]{1,48} $',prefix[:stop],re.I):return 'paragraph'
    scope=m[0].lower().split()[-1]
    level={'статьи':1,'пункта':0,'части':0}.get(scope,2)
    parent=p.split('/')[0]
    if level==0 and (not re.fullmatch(NUM,parent) or p.startswith('0/')):return 'noParent'
    if seq[0][0]!=level:return 'scope'
    result=[];pending=[];partial=[];part=False
    for j,(k,ids,sep,begin,as_part) in enumerate(reversed(seq)):
        if j and seq[len(seq)-j][2]!=' ' and seq[len(seq)-j][0]<k:return 'danglingJoin'
        if k>level:return 'level'
        if k==0:
            if pending:return 'items'
            pending=ids
        elif k==1:
            if pending and len(ids)!=1:return 'manyParents'
            partial.extend([ids[0]+'/'+i for i in pending] if pending else ids)
            pending=[];part=part or as_part
        if k==2:
            if pending and partial:return 'partMissing'
            if (partial or pending) and len(ids)!=1:return 'manyArticles'
            parts=partial or ['0/'+x for x in pending] or ['']
            result.extend((art,q,part) for art in ids for q in parts)
            partial=[];pending=[];part=False
        if sep==' ' and seq[len(seq)-2-j][0]<=k:return 'missingJoin'
    if level==0:result=[(n,parent+'/'+x,False) for x in pending]
    elif level==1:
        if pending:return 'dangling'
        result=[(n,q,part) for q in partial]
    elif partial or pending:return 'dangling'
    if not result or len(set((a,b) for a,b,_ in result))!=len(result):return 'duplicate'
    if len(result)>80:return 'size'
    if any(not re.fullmatch(NUM,x) for x,_,_ in result):return 'unnumbered'
    term=t[stop:m.start()].lower()
    role='link';start=stop;head=prefix[:stop].lower().replace('ё','е')
    for key,rx in CUES.items():
        cue=rx.search(head)
        if cue:
            if re.search(r'\b(?:не|ни|невыполнение|несоблюдение|вне|кроме) $',head[:cue.start()]):break
            role=key;start=cue.start();break
    if len(result)==1:join='single'
    elif ' или ' in term or ' либо ' in term or ' и (или) ' in term:join='alternative'
    else:join='series'
    if role=='link' and re.search(r'\bположения $',head) and t[m.end():].lower().startswith(' не применяются в отношении '):
        start-=len('положения ');role='disapply'
    return start,stop,role,join,result


def scan(law):
    files={(l,p.stem):p for l in ('ru','kk') for p in (law/l).rglob('*.md')}
    articles={(a['id'],x['num']):(j//300,x) for a in json.load(open('build/acts.json')) if a['status']=='in-force'
         for j,x in enumerate(a['arts'])}
    baseline={(r['src'][0],r['src'][1],r['src_index'],r['art'],r['path']):r['verdict']
         for r in map(json.loads,open('build/refs.jsonl')) if r['src'][0] in r['dst_acts']}
    context=defaultdict(list);by=defaultdict(list)
    with open('build/lines.jsonl') as f:
        for i,(s,k) in enumerate(zip(f,json.load(open('build/indices.json')),strict=True),1):
            a,n,p,t=json.loads(s);shard,x=articles[a,n];context[a,n].append((i,t))
            if x['status']!='in-force' or (k>=0 and x['units'][k][1]!='in-force'):continue
            if SELF.search(t):by[a].append((n,p,k,i,shard,t))
    groups=[];targets=[];review=[];paths=[];seen=set()
    for a,items in by.items():
        f=files['ru',a];source=physical(f);ru=indexed(f,'ru');kk=indexed(files['kk',a],'kk') if ('kk',a) in files else {}
        paths.append(dict(act=a,ru=f.relative_to(law).as_posix(),kk=files['kk',a].relative_to(law).as_posix() if ('kk',a) in files else ''))
        for n,p,k,i,shard,t in items:
            x=articles[a,n][1]
            amb=k>=0 and sum(b==p for b,_,_ in x['units'])!=1
            try:line=address(source,context[a,n],i)
            except ValueError:line=0
            for m in SELF.finditer(t):
                base=dict(act=a,article=n,path=p,index=k,parsed=i,line=line,anchor=m.start(),end=m.end())
                def skip(why):review.append(dict(**base,reason=why))
                res=read(t,m,n,p)
                if isinstance(res,str):skip(res);continue
                if not line:skip('unlocated');continue
                if amb:skip('repeatedSource');continue
                start,first,role,join,dests=res
                if a in CIVIL and m[0].lower().endswith('кодекса') and any((a,v) not in articles for v,_,_ in dests):
                    skip('civilPart');continue
                dest=[];why=''
                for v,q,isPart in dests:
                    if (a,v) not in articles:why='articleMissing';break
                    ds,article=articles[a,v]
                    allpos=[(j,s) for j,(name,s,_) in enumerate(article['units']) if name==q]
                    idx=-1
                    if article['status']!='in-force':status='articleRemoved'
                    elif not q:status='live'
                    elif len(allpos)>1:status='repeated'
                    elif allpos:
                        idx,st=allpos[0];status='live' if st=='in-force' else 'removed'
                    elif isPart:why='partNumber';break
                    elif re.fullmatch(r'\d+-\d+',q) and all(any(p0==j for p0,_,_ in article['units']) for j in q.split('-')):
                        why='possibleRange';break
                    else:status='absent'
                    identity=(a,n,k,v,q)
                    prev=baseline.get(identity,'')
                    dest.append(dict(group=len(groups),slot=len(dest),act=a,article=v,path=q,index=idx,
                        status=status,baseline=prev,firstSeen=int(not prev and identity not in seen),shard=ds))
                if why:skip(why);continue
                if role=='link' and len(dest)==1 and dest[0]['baseline']:skip('baselineSingle');continue
                for row in dest:seen.add((a,n,k,row['article'],row['path']))
                q,u=kk.get((n,p),(0,'')) if k>=0 and ru.get((n,p),(0,''))[1]==t else (0,'')
                transition=bool(TRANSITION.search(t) or TRANSITION.search(x['heading']))
                eligible=role not in ('link','identified','definedBy') and not transition and all(d['status']=='live' for d in dest)
                base.update(eligible=int(eligible),first=first,start=start,role=role,join=join,transition=int(transition),
                    kkLine=q,kkHash=digest(u) if q else '',sha256=digest(t),wordsHash=digest(t[start:m.end()]),
                    size=len(dest),extra=sum(d['firstSeen'] for d in dest),
                    unresolved=sum(d['status']!='live' for d in dest),shard=shard,
                    destHash=digest('\n'.join('|'.join(map(str,d.values())) for d in dest)))
                key=digest('|'.join(map(str,base.values())))
                groups.append(dict(id=len(groups),key=key,**base));targets.extend(dest)
    assert len({r['key'] for r in groups})==len(groups)
    for name,data in [('grouped',groups),('grouped_targets',targets),('grouped_review',review),('grouped_files',paths)]:write(name,data)
    print('Groups',len(groups),'targets',len(targets),'acts',len({r['act'] for r in groups}),'queue',len(review))
    print('Links',Counter(d['status'] for d in targets if d['firstSeen']),'all',Counter(d['status'] for d in targets))
    print('Roles',Counter(g['role'] for g in groups),'reasons',Counter(g['reason'] for g in review))
    return groups,targets


def emit(groups,targets):
    by=defaultdict(list)
    for t in targets:by[t['group']].append(t)
    def idx(r):return 'none' if r['index']==-1 else 'some '+str(r['index'])
    def art(r):return 'KzLaw.Acts.{act}.«a{article}»'.format(**r)
    def dest(t):return '⟨"{article}", "{path}", {i}, .{status}⟩'.format(**t,i=idx(t))
    def render(r):
        return ('  ⟨"{act}", "{article}", "{path}", {i}, 0x{key}, {line}, .«{role}», .{join}, {tr}, ['.format(
            **r,i=idx(r),tr='true' if r['transition'] else 'false')+
            ', '.join(map(dest,by[r['id']]))+']⟩')
    def anchor(r):
        return '('+art(r)+', ['+', '.join(map(art,by[r['id']]))+'])'
    batches=[];imports=[]
    for part,i in enumerate(range(0,len(groups),360)):
        rows=groups[i:i+360]
        name=f'G{part}'
        imports.append('import KzLaw.Grouped.'+name)
        acts=sorted({(p['act'],p['shard']) for r in rows for p in [r]+by[r['id']]})
        body=['-- Generated by tools/grouped.py','import KzLaw.Kernel.Grouped']
        body.extend(f'import KzLaw.Acts.{a}.S{j}' for a,j in acts)
        body+=['',f'namespace KzLaw.Grouped.{name}','set_option maxHeartbeats 5500000']
        for j,k in enumerate(range(0,len(rows),30)):
            sub=rows[k:k+30];batch=f'b{j}'
            body.append('def '+batch+' : List Entry := [')
            body.append(',\n'.join(map(render,sub))+']')
            body.append(f'theorem ok{j} : aligned {batch}')
            body.append('    ['+',\n      '.join(map(anchor,sub))+'] = true := by decide +kernel')
            batches.append(name+'.'+batch)
        body+=[f'end KzLaw.Grouped.{name}','']
        f=Path('KzLaw/Grouped',name+'.lean')
        f.parent.mkdir(exist_ok=True)
        f.write_text('\n'.join(body))
    Path('KzLaw/Grouped.lean').write_text('\n'.join(imports+['','namespace KzLaw.Grouped',
        'def groups : List Entry := [\n  '+',\n  '.join(batches)+'].flatten',
        'end KzLaw.Grouped','']))
    print('Batches',len(batches))

if __name__=='__main__':
    law=Path(sys.argv[1]);verify(law,LAW)
    emit(*scan(law))
