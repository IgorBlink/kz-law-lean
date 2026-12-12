"""Numbered Article 1 insertions and replacements in the archived Russian acts.

Whole numbered instructions only. Never patch the reference files or silently
select a time of effect. The closing delimiter belongs to the instruction.
"""
from pathlib import Path
from collections import Counter,defaultdict
from dataclasses import dataclass
import json,re,sys
from catalog import verify,LAW,write
from amendments import clean,identify
from rules import digest
from age_sources import open_rows

NUM=r'[0-9]+(?:-[0-9]+)*'
HEAD=re.compile(r'^(?:статья\s*1\s*\.?\s*)?внести (?:следующ(?:ие|ее) )?(?:изменени\w*(?: и дополнени\w*)? )?в (.+)$')
OWNER=re.compile(r'^(\d+)\.\s*в (.+)$')
FIRST=re.compile(r'^"('+NUM+r')([.)])\s+')
ITEM=re.compile(r'^('+NUM+r')([.)])\s+')
LABEL=re.compile(r'^(\d+)\)\s*')
FRAME=re.compile(r'в (?:пункте ('+NUM+r') )?стать[еи] ('+NUM+r')\s*:')
PARENT=re.compile(r'в пункте ('+NUM+r')\s*:')
ADD=re.compile(r'(?:(?:статью (?P<article>'+NUM+r')|пункт (?P<parent>'+NUM+r')(?: статьи (?P<outer>'+NUM+r'))?) )?дополнить (?P<kind>подпунктом|пунктом) (?P<no>'+NUM+r')(?P<tail>\)?) следующего содержания\s*:')
REPLACE=re.compile(r'(?P<kind>подпункт|пункт) (?P<no>'+NUM+r')(?P<tail>\)?)(?: пункта (?P<parent>'+NUM+r'))?(?: статьи (?P<article>'+NUM+r'))? изложить в следующей редакции\s*:')
END=re.compile(r'"[.;]$')
NEXT=re.compile(r'^(?:статья [2-9](?:[ .]|$)|\d+\. в [а-я]|внести (?:в|изменени)|\d+\)\s+(?:в статье |в пункте |статью |пункт |подпункт )\d)',re.I)

def original(s):
    return ' '.join(s.replace('\\','').replace('&quot;','"').replace('«','"').replace('»','"').split())

def owner(text,dates):
    t=re.sub(r'(\d{4}) г\.',r'\1 года',text)
    t=re.sub(r' (?:следующ(?:ие|ее) )?(?:изменени[ея]|дополнени[ея])(?: и (?:изменени[ея]|дополнени[ея]))?\s*:?\s*$','',t)
    return identify(t,dates)

def command(text,article,point):
    m=ADD.fullmatch(text)
    if m:
        art=m['article'] or m['outer']
        action='add'
    else:
        m=REPLACE.fullmatch(text)
        if not m:return
        art=m['article']
        action='replace'
    child=m['kind'].startswith('под')
    if child!=bool(m['tail']):return
    if not child and (m['parent'] or (not art and point)):return
    if not art and not article:return
    if child:
        # An explicit article resets the parent. Never inherit a point from a
        # previous article or use an unrelated enclosing point in its place.
        parent=m['parent'] or ('' if art else point) or '0'
        if parent=='?':return
        path=parent+'/'+m['no']
    else:path=m['no']
    return action,art or article,path

def sections(lines,idx,plan):
    """Read either separate quotations or a single quotation with an
    explicit list of numbers. Yield nothing usable on a partial group."""
    out=[]
    for j,(_,_,expected) in enumerate(plan):
        body=[];labels=set()
        if idx>=len(lines):return 'unfinished',out,idx
        quoted=bool(FIRST.match(lines[idx][1]))
        if not quoted and (not out or END.search(lines[idx-1][1])):return 'boundary',out,idx
        start=idx
        while idx<len(lines) and idx<start+150:
            n,t=lines[idx]
            if idx==start:
                if quoted:t=t[1:]
                m=ITEM.match(t)
                if not m or m[1]!=expected.split('/')[-1] or (m[2]==')')!=('/' in expected):
                    return 'number',out,idx
            else:
                m=ITEM.match(t)
                if m and ('/' in expected or m[2]=='.'):
                    if j+1<len(plan):break
                    return 'compound',out,idx
                if t.startswith(('#','"')) or NEXT.match(clean(t)):return 'boundary',out,idx
                if m:
                    if m[1] in labels:return 'compound',out,idx
                    labels.add(m[1])
            end=bool(END.search(t))
            if end:t=t[:-2]
            if not t:return 'empty',out,idx
            body.append((n,t));idx+=1
            if end:break
        else:return 'unfinished',out,idx
        out.append(tuple(body))
    return 'ok',out,idx

@dataclass(frozen=True)
class Edit:
    source:str
    root:int
    group:str
    groupLine:int
    header:int
    pointLine:int
    command:int
    directive:str
    kind:str
    act:str
    article:str
    path:str
    lines:tuple

def commands(text,article,point):
    one=command(text,article,point)
    if one:return [one]
    # Expand only an explicit ordered list, never a numeric interval. Every
    # payload must be present in order, including the last closing delimiter.
    group=re.search(r'\b(подпунктами|пунктами|подпункты|пункты) (('+NUM+r'\)?)(?:, '+NUM+r'\)?)* и '+NUM+r'\)?) ',text)
    if not group:return []
    words={'подпунктами':'подпунктом','пунктами':'пунктом','подпункты':'подпункт','пункты':'пункт'}
    ids=re.split(', | и ',group[2])
    if len(ids)!=len(set(ids)):return []
    pieces=[command(text[:group.start()]+words[group[1]]+' '+n+text[group.end()-1:],article,point) for n in ids]
    return pieces if all(pieces) else []

def scan(a,path,dates):
    raw=path.read_text().splitlines()
    lines=[(i,original(t)) for i,t in enumerate(raw,1) if t.strip() and not t.lstrip().startswith('>')]
    found=[];held=[];issues=[]
    root=ownerLine=heading=pointLine=0
    group=target=article=point=''
    inside=False;stopped=False;used=set();flags={}
    for j,(i,t) in enumerate(lines):
        s=clean(t)
        if FIRST.match(t) and i not in used:
            status='outside' if not root or stopped else 'noTarget' if not target else 'instruction'
            held.append((i,flags.get(i,status)))
        if stopped:continue
        if inside or s.startswith('"'):
            inside=not s.endswith(('"','";','".'))
            continue
        if root and re.match(r'^статья\s+[2-9](?:[ .]|$)',s):
            stopped=True;continue
        if not root:
            m=HEAD.fullmatch(s)
            if not m:continue
            root=i
            if 'следующие законодательные акты' not in m[1]:
                target=owner(m[1],dates);group='0';ownerLine=i
            continue
        m=OWNER.match(s)
        if m:
            group=m[1];ownerLine=i;target=owner(m[2],dates)
            article=point='';heading=pointLine=0
            continue
        if re.match(r'^\d+\.\s*',s):
            target=article=point='';heading=pointLine=0
            continue
        if not target:continue
        lab=LABEL.match(s)
        if lab:
            article=point='';heading=pointLine=0
            s=s[lab.end():]
        f=FRAME.fullmatch(s)
        if f:
            point=f[1] or '';article=f[2];heading=i;pointLine=i if point else 0
            continue
        if f:=re.fullmatch(r'в части ([а-я]+)\s*:',s):
            ordinals='первой второй третьей четвертой пятой шестой седьмой восьмой девятой десятой'.split()
            point=str(ordinals.index(f[1])+1) if f[1] in ordinals else '?'
            pointLine=i;continue
        if f:=PARENT.fullmatch(s):
            point=f[1];pointLine=i;continue
        plan=commands(s,article,point)
        if plan and j+1<len(lines) and FIRST.match(lines[j+1][1]):
            status,bodies,at=sections(lines,j+1,plan)
            if status=='ok':
                for (act,art,p),body in zip(plan,bodies,strict=True):
                    assert body[0][0] not in used
                    used.add(body[0][0])
                    found.append(Edit(a,root,group,ownerLine,heading,pointLine,i,t,act,target,art,p,body))
            else:
                flags[lines[j+1][0]]=status
                if status=='number':
                    issues.append((a,group,i,lines[at][0],target,plan[len(bodies)][1],
                                   plan[len(bodies)][2],lines[at][1][:32]))
                for body in bodies[1:]:flags[body[0][0]]='incompleteGroup'
        # Unrecognized context changes end the inherited scope.
        if not plan and re.match(r'^(?:в (?:статье|главе|разделе) |статью |статья )',s):
            article=point='';heading=pointLine=0
        if not plan and re.match(r'^(?:в пункте |пункт )',s):point='';pointLine=0
    quoted={i for i,t in lines if FIRST.match(t)}
    assert (used & quoted).isdisjoint(i for i,_ in held) and len(used & quoted)+len(held)==len(quoted)
    return found,held,issues,len(quoted)

def digest_block(lines):
    return digest('\n'.join(lines))

def target_index():
    articles={};units=defaultdict(list);stream=[];starts={}
    for a in json.load(open('build/acts.json')):
        if a['status']!='in-force':continue
        for art in a['arts']:
            owner=(a['id'],art['num'])
            articles[owner]=art['status']
            for k,(p,s,_) in enumerate(art['units']):
                units[(*owner,p)].append((k,s))
    indices=json.load(open('build/indices.json'))
    with open('build/lines.jsonl') as fp:
        for s,k in zip(fp,indices,strict=True):
            a,n,p,t=json.loads(s)
            starts.setdefault((a,n,k),len(stream))
            stream.append((a,n,p,k,original(t)))
    def read(a,n,p):
        if (a,n) not in articles:return 'noArticle',-1,0,[]
        if articles[a,n]!='in-force':return 'oldArticle',-1,0,[]
        us=units[a,n,p]
        if not us:return 'noAddress',-1,0,[]
        if len(us)!=1:return 'multiple',-1,0,[]
        k,status=us[0]
        if status!='in-force':return 'oldUnit',k,0,[]
        i=starts[a,n,k]
        dest=[]
        for j in range(i,len(stream)):
            owner,art,path,ix,s=stream[j]
            if (owner,art)!=(a,n) or (ix!=k and not path.startswith(p+'/')):break
            dest.append(s)
        assert dest
        return 'present',k,i+1,dest
    return read

def assess(body,dest):
    if body==dest:return 'same'
    if len(body)<len(dest) and body==dest[:len(body)]:return 'longer'
    if len(dest)<len(body) and dest==body[:len(dest)]:return 'shorter'
    if body[0]==dest[0]:return 'leadOnly'
    return 'different'

def collect(law):
    dates=defaultdict(list)
    for a in json.load(open('build/acts.json')):
        if a['status']=='in-force':dates[a['date']].append(a)
    paths={p.stem:p for p in (law/'ru').rglob('*.md')}
    catalog={r['id']:r for r in open_rows('catalog')}
    triggers={r['act']:r for r in open_rows('commencement')}
    read=target_index()
    inventory=[];deferred=[];diagnostics=[];out=[];links=defaultdict(list)
    history=defaultdict(list);quoteCount=0
    for src,info in catalog.items():
        if info['category']!='amendment':continue
        path=paths[src]
        edits,held,issues,n=scan(src,path,dates)
        raw=path.read_text()
        assert digest(raw)==info['ru_sha256'],src
        day=re.search(r'^date: (\d{4}-\d\d-\d\d)',raw,re.M)
        effect=triggers.get(src,{})
        file=path.relative_to(law).as_posix()
        inventory.append(dict(source=src,file=file,date=day[1] if day else '',quoted=n,
                         acceptedQuotes=n-len(held),operations=len(edits),deferred=len(held),
                         trigger=effect.get('kind',''),argument=effect.get('argument',''),
                         qualified=effect.get('qualified',''),openingLine=effect.get('line','')))
        quoteCount+=n
        for l,reason in held:deferred.append(dict(source=src,line=l,reason=reason))
        for a,g,cmd,l,b,m,p,text in issues:
            f=ITEM.match(text.lstrip('"'))
            diagnostics.append(dict(source=a,group=g,command=cmd,line=l,target=b,article=m,path=p,
                                    printed=f[1] if f else ''))
        for e in edits:
            rows=[s for _,s in e.lines];body=digest_block(rows)
            state,k,start,dest=read(e.act,e.article,e.path)
            observed=digest_block(dest) if dest else ''
            condition=assess(rows,dest) if dest else state
            assert (body==observed)==(rows==dest)
            first=e.lines[0][0];last=e.lines[-1][0]
            key=digest('|'.join(map(str,(src,e.root,e.group,e.groupLine,e.header,e.pointLine,e.command,
                      digest(e.directive),first,last,e.kind,e.act,e.article,e.path,body))))
            r=dict(id=len(out),source=src,group=e.group,root=e.root,ownerLine=e.groupLine,
                   header=e.header or '',pointLine=e.pointLine or '',command=e.command,first=first,last=last,
                   operation=e.kind,act=e.act,article=e.article,path=e.path,index=k,parsed=start,
                   count=len(rows),targetLines=len(dest),key=key,newHash=body,snapshotHash=observed,
                   result=condition,nextMatch='',laterText='')
            links[src,e.article,e.path].append(r)
            history[e.act,e.article,e.path].append((r,day[1] if day else ''))
            out.append(r)
    for group in links.values():
        for r in group:
            if not r['snapshotHash'] or r['newHash']==r['snapshotHash']:continue
            r['nextMatch']=' '.join(str(s['id']) for s in group if r['act']!=s['act'] and
                                     r['group']!=s['group'] and r['snapshotHash']==s['newHash'])
    for group in history.values():
        for r,day in group:
            if not day or not r['snapshotHash'] or r['newHash']==r['snapshotHash']:continue
            r['laterText']=' '.join(str(s['id']) for s,otherDay in group
                      if day<otherDay and s['newHash']==r['snapshotHash'])
    assert len({r['key'] for r in out})==len(out)
    print('Amendments',len(inventory),'quotes',quoteCount,'held',len(deferred),'instructions',len(out),
          'owners',len({r['source'] for r in out}),'targets',len({r['act'] for r in out}))
    print(Counter(r['result'] for r in out),'other law',sum(bool(r['nextMatch']) for r in out),
          'later',sum(bool(r['laterText']) for r in out))
    return inventory,deferred,diagnostics,out

def emit(rows):
    out=Path('KzLaw/Insertions')
    out.mkdir(exist_ok=True)
    batches=[]
    for begin in range(0,len(rows),1024):
        num=begin//1024;name=f'KzLaw.Insertions.I{num}'
        chunk=rows[begin:begin+1024]
        lines=['-- Generated by tools/insertions.py. Evidence is in results/insertions.csv.',
               'import KzLaw.Kernel.Insert',f'namespace {name}','open KzLaw.Insert',
               'set_option maxHeartbeats 5500000']
        for pos in range(0,len(chunk),64):
            batch=f'b{pos//64}'
            lines.append('def '+batch+' : List Edit := [')
            strings=[]
            for r in chunk[pos:pos+64]:
                strings.append(('  ⟨0x{key}, "{source}", {group}, {command}, {first}, {last}, '+
                        '⟨"{act}", "{article}", "{path}"⟩, .{operation}, 0x{newHash}⟩').format(**r))
            lines.append(',\n'.join(strings)+']')
            lines.append(f'theorem ok{pos//64} : {batch}.all Edit.valid = true := by decide +kernel')
            batches.append(name+'.'+batch)
        lines.extend([f'end {name}',''])
        (out/f'I{num}.lean').write_text('\n'.join(lines))
    names=[f'import KzLaw.Insertions.I{j}' for j in range((len(rows)+1023)//1024)]
    names+=['namespace KzLaw.Insertions','open KzLaw.Insert',
            'def edits : List Edit := [\n  '+',\n  '.join(batches)+'].flatten','end KzLaw.Insertions','']
    Path('KzLaw/Insertions.lean').write_text('\n'.join(names))

def main(law):
    verify(law,LAW)
    inventory,held,issues,rows=collect(law)
    for name,data in [('amendment_inventory',inventory),('insertion_hold',held),
                      ('number_checks',issues),('insertions',rows)]:
        write(name,data)
    emit(rows)
if __name__=='__main__':main(Path(sys.argv[1]))
