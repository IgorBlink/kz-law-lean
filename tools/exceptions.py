"""Executable local antecedents. Keep the entire effect and any undivided
condition as source text. Do not infer a converse, a sanction, or an outcome
from an unsupported exception. Dates and control of the cited source are inputs.
"""
import csv,json,re,sys
from collections import Counter,defaultdict
from pathlib import Path
from rules import POINT,physical,locate,save,digest

# Captures one top-level sentence per match. Never expand clause fragments
# in lists: the action there may belong to a different (parent) statement.
TREATY=re.compile(r'международн\w* договор',re.I)
CORE=re.compile(r'перед (?:настоящим |ее )|издание закона|издание законодательного акта|применяются (?:нормы|правила)',re.I)
IF=re.compile(r'^(?:в случае,? если|если|при условии,? что|в случаях,? когда|в случае,? когда|в случае|при наличии|при отсутствии|в отсутствие|при условии) ',re.I)
TAIL=re.compile(r', (если|в случае,? если|при условии,? что|в случае|при наличии|при отсутствии|в отсутствие|при условии|за исключением|кроме) ',re.I)
MARK=re.compile(r'\b(?:если|в случае|в случаях,? когда|при наличии|при отсутствии|в отсутствие|при условии|за исключением|кроме)\b',re.I)
SPLIT=re.compile(r', то (?!есть\b)',re.I)
DEFAULT=re.compile(r'иное не (?:установлен[оы]|предусмотрено|определено|оговорено|предписано|указано|предусматривается|вытекает)\b',re.I)
NEG=re.compile(r'^иное\b|^не предусмотрено иное\b',re.I)
INNER=re.compile(r'^(?:котор\w*|являющ\w*|установленн\w*|указанн\w*|производящ\w*|предусмотренн\w*|содержащ\w*|имеющ\w*|зарегистрированн\w*|подлежащ\w*|определенн\w*|осуществляющ\w*|предоставляем\w*|связанн\w*|в том числе|а также|и|или|либо|что|чем|когда|где|включая|но|за исключением)\b',re.I)
UNFINISHED=re.compile(r'(?:\b(?:а|как|либо|или|и|но|то|из|также|при|в|с|на|к|по|чем|том числе|кроме)|[–—-])$',re.I)
TERMS={'priority','differ','direct','both','selectDirect','selectExcept','prioritySelect','combined'}
WIDTH=90
OBLIQUE=re.compile(r'^(?:а |причем |при этом |но |даже |независимо |в том числе |соответственно |начиная |включительно|следующего |кроме |если |вместо |то есть |[а-яё]+(?:ющ|ящ|вш|ущ|ащ|ем|нн)(?:ий|ая|его|ей|ые|ие|их|ых|ими|ую|ему|им|ым)(?:ся)?\b)',re.I)
FINITE=re.compile(r'\b(?:может|могут|вправе|обязан[аыо]?|должен|должн[ыао]|имеет|имеют|подлежит|подлежат|необходимо|запрещено|запрещены|возможно|недопустимо|следует|надлежит|допустимо|несет|несут|ответственен|нельзя|[а-яё]{3,}(?:ается|яются|яется|аются|уется|уются|ится|атся|ятся|ется|утся|ает|яют|яет|ают|ует|уют|ут))\b',re.I)
ALTERNATIVE=re.compile(r'иное не (?:предусмотрено|установлено|определено) ((?:настоящим )?(?:законодательством|законодательными актами|законами|законом|кодексом)(?: республики казахстан)?) (или|либо) ((?:иными )?(?:законами|договором|контрактом|соглашением сторон|административным актом)(?: республики казахстан)?)$',re.I)

def treaty(s):
    """Bounded reading of reviewed templates, restricted by pinned hashes.
    Distinguish a direction to choose a rule from a statement of priority
    and from a statement of direct application."""
    t=s.lower()
    if not TREATY.search(s) or not CORE.search(s) or 'ратифицированн' not in t:return
    if not t.startswith(('если международн','международные договоры')):return
    pr='имеют приоритет перед' in t
    rule=bool(re.search(r'применяются (?:нормы|правила) ',t))
    direct='применяются непосредственно' in t
    excepted='издание закон' in t
    if direct and not excepted:return
    return {
      (False,True,False,False):'differ',
      (True,False,False,False):'priority',
      (False,False,True,True):'direct',
      (True,False,True,True):'both',
      (False,True,True,True):'selectDirect',
      (False,True,False,True):'selectExcept',
      (True,True,False,False):'prioritySelect',
      (True,True,True,True):'combined'
    }.get((pr,rule,direct,excepted))

def split(s):
    """Unicode half-open spans: normalized cue, premise, local conclusion.
    Return a reason for every rejected candidate, not an implicit negative."""
    if len(s)>1500:return 'length'
    if any(c in s for c in '«»";:!?<>') or re.search(r'(?<!\d)\.|\.(?!\d)',s):return 'punctuation'
    if not s or s[0].isdigit():return 'number'
    if not re.fullmatch(r'(?:[^()]|\([^()]*\))*',s):return 'parentheses'
    # Commas and conjunctions inside parentheses cannot delimit a condition.
    t=re.sub(r'\([^()]*\)',lambda m:' '*len(m[0]),s)
    head=IF.match(t)
    if head:
        u=0;v=head.end()-1;first=v+1
        if MARK.search(t,first):return 'nested'
        seps=list(SPLIT.finditer(t,first))
        if len(seps)==1:end=seps[0].start();a=seps[0].end()
        elif len(seps)>1:return 'multiple'
        else:
            if t.count(', ',first)!=1:return 'comma'
            end=t.index(', ',first);a=end+2
        b=len(s)
        if INNER.match(t[a:]) or OBLIQUE.match(t[a:]):return 'dependent'
        if not FINITE.search(t[a:]):return 'no-verb'
        if t[:v].lower() in ('в случае','при наличии','при отсутствии','в отсутствие','при условии') and FINITE.search(t[first:end]):return 'prior-verb'
    else:
        ms=list(TAIL.finditer(t))
        if len(ms)!=1:return 'attachment'
        tail=ms[0]
        a=0;b=tail.start();u=b+2;v=tail.end()-1;first=v+1;end=len(s)
        if MARK.search(t,0,b) or MARK.search(t,first):return 'nested'
        if re.search(r'\b(?:а|но|однако|то|то есть|либо)\b',t[first:],re.I):return 'continuation'
        relative=re.fullmatch(r'[^,]+, (?:предусмотренн|указанн|определенн|установленн|перечисленн|закрепленн|оговоренн|названн)\w+ [^,]+',t[first:],re.I)
        if ', ' in t[first:] and not relative and not DEFAULT.match(t[first:]):return 'continuation'
        if ', ' in t[first:] and not relative and not re.fullmatch(r'иное не [^,]+(?:, [^,]+)* (?:законами|актами|договором|кодексом|правилами)(?: республики казахстан)?',t[first:],re.I):return 'scope'
    cue=s[u:v].lower();predicate=s[first:end];effect=s[a:b]
    if not (5<=len(predicate) and len(effect)>=9 and re.search('[а-яА-Я]',effect)):return 'short'
    if any(UNFINISHED.search(q) for q in [predicate,effect]):return 'unfinished'
    if not head and not FINITE.search(t[a:b]):return 'no-verb'
    if not head and cue in ('кроме','за исключением'):
        k='excepted'
    elif cue in ('при отсутствии','в отсутствие'):k='absent'
    elif cue=='при наличии':k='present'
    elif 'если' in cue and DEFAULT.match(predicate):k='either' if ALTERNATIVE.fullmatch(predicate) else 'fallback'
    elif 'если' in cue and NEG.match(predicate):return 'default'
    else:k='given'
    return (k,u,v,first,end,a,b)

def scan(root,templates):
    acts=json.loads(Path('build/acts.json').read_text())
    arts={(a['id'],x['num']):(j//300,x) for a in acts for j,x in enumerate(a['arts'])
          if a['status']==x['status']=='in-force'}
    paths={p.stem:p for p in (root/'ru').rglob('*.md')}
    indices=json.loads(Path('build/indices.json').read_text())
    rows=[];skips=[];owner=None
    with open('build/lines.jsonl') as stream:
        for i,(line,k) in enumerate(zip(stream,indices,strict=True),1):
            act,n,p,t=json.loads(line)
            if (act,n) not in arts or not (MARK.search(t) or TREATY.search(t)):continue
            shard,article=arts[act,n]
            if k>=0:
                q,status,_=article['units'][k]
                assert p==q
                if status!='in-force':continue
            def skip(reason):skips.append([act,n,p,k,i,reason])
            if '/' in p:skip('subpoint');continue
            if p and sum(x[0]==p and x[1]=='in-force' for x in article['units'])!=1:
                skip('ambiguous');continue
            if owner!=act:src=physical(paths[act]);owner=act
            pos=locate(src,[t])
            if not pos:skip('coordinate');continue
            m=POINT.match(t)
            if m and m[1]!=p:skip('parent');continue
            start=m.end() if m else 0
            raw=t[start:]
            # An inline second numbered point in Z940004000_ is not part of 1-1.
            if act=='Z940004000_' and n=='4' and p=='1-1':raw=raw.split('. 2. ',1)[0]+'.'
            kind=treaty(raw)
            if kind:
                if templates is not None and templates.get(digest(raw))!=kind:
                    skip('treaty-template');continue
                matches=[(start,(kind,0,0,0,0,0,len(raw)))]
            else:
                if TREATY.search(raw) and not MARK.search(raw):skip('treaty-other');continue
                if not raw.endswith('.'):skip('sentence');continue
                # Keep sentence coordinates in the original line and show the
                # entire line beside every projection. No cross-sentence transfer.
                spans=[0]+[m.end() for m in re.finditer(r'(?<=[а-яё)])\. (?=[А-ЯЁ])',raw)]+[len(raw)+1]
                matches=[];problems=[]
                for x,y in zip(spans,spans[1:]):
                    piece=raw[x:y-2]
                    if not MARK.search(piece):continue
                    row=split(piece)
                    if isinstance(row,str):problems.append(row);continue
                    matches.append((start+x,row))
                if problems:skip(problems[0])
                if not matches and not problems:skip('context')
            for base,(kind,u,v,l,h,a,b) in matches:
                alt=ALTERNATIVE.fullmatch(t[base+l:base+h]) if kind=='either' else None
                mi,slot=divmod(len(rows),WIDTH)
                rows.append(dict(act=act,article=n,path=p,index=k,parsed=i,file=paths[act].relative_to(root).as_posix(),
                         line=pos[0],kind=kind,split=base+l+alt.start(2) if alt else 0,cue=base+u,after=base+v,left=base+l,right=base+h,first=base+a,last=base+b,
                         body=t,sha256=digest(t),module='E'+str(mi),offset=slot,shard=shard))
    return rows,skips

def entry(r):
    k=int(r['index'])
    site=f"""⟨KzLaw.Acts.{r['act']}.«a{r['article']}», "{r['path']}", {f'some {k}' if k>=0 else 'none'}⟩"""
    field=', '.join(str(r[x]) for x in ['split','cue','after','left','right','first','last'])
    return f"""  ⟨{site}, {r['line']}, 0x{r['sha256']}, .{r['kind']}, {len(r['body'])}, {field}⟩"""

def render(rows):
    root=Path('KzLaw/Exceptions');root.mkdir(exist_ok=True)
    modules=[]
    for i in range(0,len(rows),WIDTH):
        mod='E'+str(i//WIDTH)
        group=rows[i:i+WIDTH]
        modules.append(mod)
        assert all(x['module']==mod and x['offset']==j for j,x in enumerate(group))
        imports=sorted({f"import KzLaw.Acts.{x['act']}.S{x['shard']}" for x in group})
        lines=['import KzLaw.Kernel.Exceptions',*imports,'','namespace KzLaw.Exceptions.'+mod,
               'set_option maxHeartbeats 6000000','noncomputable def entries : List Occurrence := [',
               ',\n'.join(map(entry,group))+']',
               'theorem checked : entries.all Occurrence.valid = true := by decide +kernel',
               f'theorem size : entries.length = {len(group)} := by decide +kernel',
               'theorem count : (entries.filter (·.kind.treaty)).length = '+
               str(sum(x['kind'] in TERMS for x in group))+' := by decide +kernel',
               'end KzLaw.Exceptions.'+mod,'']
        (root/(mod+'.lean')).write_text('\n'.join(lines))
    def names(t):return ', '.join(m+'.'+t for m in modules)
    lines=['import KzLaw.Exceptions.'+m for m in modules]+['','namespace KzLaw.Exceptions',
           'set_option maxRecDepth 4000','noncomputable def groups : List (List Occurrence) := ['+names('entries')+']',
           'theorem verified : groups.all (fun xs => xs.all Occurrence.valid) = true := by',
           '  simp only [groups,List.all_nil,List.all_cons,Bool.and_self,'+names('checked')+']',
           f'theorem total : (groups.map List.length).sum = {len(rows)} := by',
           '  simp only [groups,List.map_nil,List.map_cons,'+names('size')+']','  decide +kernel',
           'theorem agreements : (groups.map (fun xs => (xs.filter (·.kind.treaty)).length)).sum = '+
           str(sum(x['kind'] in TERMS for x in rows))+' := by',
           '  simp only [groups,List.map_nil,List.map_cons,'+names('count')+']','  decide +kernel',
           'end KzLaw.Exceptions','']
    Path('KzLaw/Exceptions.lean').write_text('\n'.join(lines))

def main(root):
    pins=json.loads(Path('tools/treaty_hashes.json').read_text())
    rows,skips=scan(root,pins)
    agreements=[x for x in rows if x['kind'] in TERMS]
    assert pins=={digest(x['body'][x['first']:x['last']]):x['kind'] for x in agreements}
    assert len({(x['parsed'],x['cue'],x['first']) for x in rows})==len(rows)
    sites=Counter((r['act'],r['article'],r['index']) for r in rows if r['index']>=0)
    d=dict(count=len(rows),numbered=len(sites),repeated=sum(c>1 for c in sites.values()),
           lines=len({x['parsed'] for x in rows}),articles=len({(x['act'],x['article']) for x in rows}),
           acts=len({x['act'] for x in rows}),kinds=Counter(x['kind'] for x in rows),
           treatyActs=len({x['act'] for x in agreements}),treaties=len(agreements),
           other=Counter(r[-1] for r in skips))
    print('Conditional readings',d)
    save('gates',' '.join(rows[0]),(r.values() for r in rows))
    save('gate_skips','act article path index parsed reason',skips)
    Path('results/gates.json').write_text(json.dumps(d,indent=1)+'\n')
    render(rows)

if __name__=='__main__':main(Path(sys.argv[1]))
