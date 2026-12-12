"""Locate numeric intervals anchored to events. A time window alone
does not determine who may act, which event happened or when time stops."""
from pathlib import Path
from collections import Counter,defaultdict
import json,sys,re
from rules import NUM,digest,locate,physical,save

def numerals():
    words={}
    for forms,tens,hundred in [
        ('одного двух трех четырех пяти шести семи восьми девяти десяти одиннадцати двенадцати тринадцати четырнадцати пятнадцати шестнадцати семнадцати восемнадцати девятнадцати',
         'двадцати тридцати сорока пятидесяти шестидесяти семидесяти восьмидесяти девяноста','ста'),
        ('один два три четыре пять шесть семь восемь девять десять одиннадцать двенадцать тринадцать четырнадцать пятнадцать шестнадцать семнадцать восемнадцать девятнадцать',
         'двадцать тридцать сорок пятьдесят шестьдесят семьдесят восемьдесят девяносто','сто')]:
        form=forms.split()
        ws={t:i for i,t in enumerate(form,1)}
        for j,ten in enumerate(tens.split(),2):
            ws[ten]=j*10
            for i,one in enumerate(form[:9],1):ws[ten+' '+one]=10*j+i
        words.update(ws)
        words[hundred]=100
        words.update({hundred+' '+w:v+100 for w,v in ws.items()})
    words.update({'одной':1,'одни':1,'одних':1,'две':2,'трехсот шестидесяти пяти':365,'трехсот шестидесяти':360})
    return words
WORDS=numerals()
COUNT=r'(?:[1-9][0-9]{0,2}|'+'|'.join(sorted(WORDS,key=lambda x:(-len(x),x)))+')'
SCALES={
    'work':r'рабоч(?:их дн(?:ей|я)|его дня|ий день)',
    'calendar':r'календарн(?:ых дн(?:ей|я)|ого дня|ый день)',
    'days':r'день|дня|дней','daily':r'суток|сутки',
    'hours':r'час(?:ов|а)?','weeks':r'недел[юьи]',
    'months':r'(?:календарн(?:ых|ого|ый) )?месяц(?:ев|а)?',
    'years':r'(?:календарн(?:ых|ого|ый) )?(?:года?|лет)'}
UNIT='|'.join('(?P<'+k+'>'+p+')' for k,p in SCALES.items())
PREFIX=r'(?:не (?:позднее|ранее)(?: чем)?(?: через| за)?|в течение|в срок (?:не более|до)|составляет|не более чем до|не более|не менее)'
HEAD=re.compile(r'\b(?P<op>'+PREFIX+r') (?:(?P<count>'+COUNT+r') )?(?:'+UNIT+r')\b',re.I)
LINKS={
    'next':r' со дня, следующего за днем |, следующ(?:его|их) за днем | после дня | после даты ',
    'fromDay':r' со дня ','fromDate':r' с даты ','fromMoment':r' с момента ',
    'after':r' после ','prior':r' до (?:даты |дня |момента )?'}
TAIL=re.compile('|'.join('(?P<'+k+'>'+p+')' for k,p in LINKS.items()),re.I)
CUE=re.compile(r'\b(?:в течение|не позднее|не ранее|в срок|не более|не менее|составляет)\b',re.I)
IMPLICIT={'года','год','месяца','месяц','недели','неделю','суток','сутки','часа','час','дня','день'}
BLOCK=re.compile(r'\b(?:не|раза?|раз|реже|чаще|повторно|неоднократно|каждый|последних|последующие|начиная|только|лишь|непрерывно|периодически|периодичностью|свыше|кратно|минимум|по истечении)\s*$',re.I)

def extract(body):
    """Positions are half-open Unicode code point spans in the full physical line.
    The event itself can be a cross-reference or a compound predicate.
    Keep the entire context, including trailing qualifications."""
    s=body.lower().replace('ё','е')
    if len(s)!=len(body) or re.search(r'[<>|]|(?:изложить|заменить) в следующей|подлежит исключению',s):return
    for m in HEAD.finditer(s):
        op=m['op'];unit=m.lastgroup
        if BLOCK.search(s[:m.start()]):continue
        if m['count'] is None and m[unit] not in IMPLICIT:continue
        count=m['count'] or 'одного'
        qty=int(count) if count.isdecimal() else WORDS[count]
        end=TAIL.match(s,m.end())
        if not end or not re.match('[а-я0-9]',s[end.end():]):continue
        if re.match(r'(?:котор|следующ|установленн(?:ый|ого) срок)',s[end.end():]):continue
        anchor=end.lastgroup
        if anchor=='prior':
            if not op.endswith(' за'):continue
            relation='noticeMin' if op.startswith('не позднее') else 'noticeMax'
        elif op.endswith(' за'):continue
        elif op.startswith('не ранее') or op=='не менее':relation='lower'
        elif op=='составляет':relation='length'
        else:relation='upper'
        # A negative interval is not the same as its positive counterpart.
        if re.search(r'\bне\s+(?:должен|может)\s+(?:быть|составлять)\s*$',s[:m.start()]):continue
        yield (m.start(),m.end(),end.end(),unit,qty,relation,anchor)

def render(rs):
    root=Path('KzLaw/Deadlines');root.mkdir(exist_ok=True)
    mods=[];headers=[]
    for j in range(0,len(rs),120):
        xs=rs[j:j+120]
        name=xs[0]['module'];mod='KzLaw.Deadlines.'+name
        mods.append(name);headers.append('import '+mod)
        imports=sorted({f"import KzLaw.Acts.{r['act']}.S{r['shard']}" for r in xs})
        src=['import KzLaw.Kernel.Deadlines',*imports,'','namespace '+mod,
             'set_option maxHeartbeats 8000000','noncomputable def spans : List Span := [']
        entries=[]
        for i,r in enumerate(xs):
            assert i==r['offset'] and r['module']==name
            idx='some '+str(r['index']) if r['index']>=0 else 'none'
            ref=f"""⟨KzLaw.Acts.{r['act']}.«a{r['article']}», "{r['path']}", {idx}⟩"""
            spec=f"⟨.{r['scale']}, {r['qty']}, .{r['relation']}, .{r['anchor']}⟩"
            entries.append(f"  ⟨{ref}, {r['line']}, 0x{r['sha256']}, {len(r['body'])}, {r['start']}, {r['stop']}, {r['event']}, {spec}⟩")
        src+=[',\n'.join(entries)+']','theorem checked : spans.all Span.valid = true := by decide +kernel',
              f'theorem size : spans.length = {len(xs)} := by decide +kernel','end '+mod,'']
        (root/(name+'.lean')).write_text('\n'.join(src))
    body=headers+['','namespace KzLaw.Deadlines','set_option maxRecDepth 8000',
       'noncomputable def registry := ['+', '.join(m+'.spans' for m in mods)+']',
       'theorem checked : registry.all (fun xs => xs.all Span.valid) = true := by',
       '  simp only [registry,List.all_nil,List.all_cons,Bool.and_self,'+', '.join(m+'.checked' for m in mods)+']',
       'theorem total : (registry.map List.length).sum = '+str(len(rs))+' := by',
       '  simp only [registry,List.map_cons,List.map_nil,List.sum_cons,List.sum_nil,'+', '.join(m+'.size' for m in mods)+']',
       '  <;> decide +kernel','end KzLaw.Deadlines','']
    Path('KzLaw/Deadlines.lean').write_text('\n'.join(body))

def main(law):
    acts={x['id']:x for x in json.load(open('build/acts.json')) if x['status']=='in-force'}
    paths={x.stem:x for x in (law/'ru').rglob('*.md')}
    articles={(a,art['num']):(j//300,art,Counter(p for p,s,_ in art['units'] if s=='in-force'))
               for a,x in acts.items() for j,art in enumerate(x['arts'])}
    indices=json.load(open('build/indices.json'))
    records=[];skipped=[];previous=None
    with open('build/lines.jsonl') as f:
        for i,(idx,line) in enumerate(zip(indices,f,strict=True),1):
            a,n,p,t=json.loads(line)
            if not CUE.search(t) or a not in acts or not re.fullmatch(NUM,n):continue
            j,art,counts=articles[a,n]
            if art['status']!='in-force' or idx>=0 and art['units'][idx][1]!='in-force':continue
            if a!=previous:src=physical(paths[a]);previous=a
            picks=list(extract(t))
            pos=locate(src,[t]) if picks else None
            if not picks or counts[p]>1 or not pos:
                reason='pattern' if not picks else 'ambiguous' if counts[p]>1 else 'duplicate'
                skipped.append([a,n,p,idx,i,reason]);continue
            for start,stop,event,scale,qty,relation,anchor in picks:
                mod,offset=divmod(len(records),120)
                records.append(dict(act=a,article=n,path=p,index=idx,line=pos[0],parsed=i,start=start,stop=stop,event=event,
                   scale=scale,qty=qty,relation=relation,anchor=anchor,body=t,sha256=digest(t),
                   file=paths[a].relative_to(law).as_posix(),module='T'+str(mod),offset=offset,shard=j))
    from recovered import assign
    assign(records,'deadlines','T',120)
    positions={(r['act'],r['article'],r['index']) for r in records}
    stats=dict(count=len(records),lines=len({r['parsed'] for r in records}),acts=len({r['act'] for r in records}),
         articles=len({(r['act'],r['article']) for r in records}),positions=sum(k>=0 for _,_,k in positions),
         withoutNumber=sum(k<0 for _,_,k in positions),skipped=dict(Counter(r[-1] for r in skipped)))
    for key in ['scale','relation','anchor']:stats[key]=dict(Counter(r[key] for r in records))
    save('deadlines',' '.join(records[0]),(r.values() for r in records))
    save('time_skips','act article path index parsed reason',skipped)
    Path('results/deadlines.json').write_text(json.dumps(stats,indent=1)+'\n')
    print(stats)
    render(records)
if __name__=='__main__':main(Path(sys.argv[1]))
