"""Bind explicit percentage tests to numbered source positions and compare
single expressions at equivalent printed addresses. Never infer the base."""
from collections import Counter, defaultdict
from fractions import Fraction
from pathlib import Path
import csv, json, re, sys
from catalog import verify, LAW, write
from rules import digest, physical, locate
from bilingual import heading

RU=re.compile(r'\bпроцент(?:а|ов|ами|ах|ам|у|е|ом)?\b|%')
KK=re.compile(r'\b(?:пайыз|процент)\w*|%')
MARKER=re.compile(r'^(\d+(?:-\d+)*)([.)])(?:\s+|$)')
def lexicon(*rows):
    nums={}
    for start,step,seq in rows:
        for i,forms in enumerate(seq.split()):
            for word in forms.split('/'):
                nums[word]=start+i*step
    return nums

RNUM=lexicon((0,1,'ноль/нуль/нуля один/одного/одним/одна/одной два/двух/двумя три/трех/тремя четыре/четырех/четырьмя пять/пяти/пятью шесть/шести/шестью семь/семи/семью восемь/восьми/восемью девять/девяти/девятью десять/десяти/десятью одиннадцать/одиннадцати двенадцать/двенадцати тринадцать/тринадцати четырнадцать/четырнадцати пятнадцать/пятнадцати/пятнадцатью шестнадцать/шестнадцати семнадцать/семнадцати восемнадцать/восемнадцати девятнадцать/девятнадцати'),
    (20,10,'двадцать/двадцати/двадцатью тридцать/тридцати/тридцатью сорок/сорока пятьдесят/пятидесяти/пятьюдесятью шестьдесят/шестидесяти семьдесят/семидесяти восемьдесят/восьмидесяти девяносто/девяноста'),
    (100,100,'сто/ста двести/двухсот триста/трехсот четыреста/четырехсот пятьсот/пятисот'))
KNUM=lexicon((0,1,'нөл бір екі үш төрт бес алты жеті сегіз тоғыз'),
             (10,10,'он жиырма отыз қырық елу алпыс жетпіс сексен тоқсан жүз'))
# Prefix match includes the left-hand negation. A bare number, "up to" or
# numeric interval does not supply the direction of a comparison.
RU_PRE=[
 ('le',r'не (?:(?:долж(?:ен|на|но|ны)|может|могут) (?:быть |составлять )?)?(?:более|больше|выше|свыше|превыш(?:ать|ает|ают|ающ(?:ий|ая|ее|ие|ую|их|его|ей|ем|им|ими)))'),
 ('ge',r'не (?:(?:долж(?:ен|на|но|ны)|может|могут) (?:быть |составлять )?)?(?:менее|меньше|ниже)'),
 ('lt',r'(?:менее|меньше|ниже)'),('gt',r'(?:более|больше|свыше|выше|превыш(?:ает|ают|ающ(?:ий|ая|ее|ие|ую|их|его|ей|ем|им|ими)))')]
RU_PRE=[(op,re.compile(r'\b(?:'+pat+r')(?: чем)?(?: на)?(?: размер(?:а|у|е)?)?\s*$')) for op,pat in RU_PRE]
BLOCK=re.compile(r'(?:\b(?:не|не может|не должна|не должен|не должно|не должны|не могут|не допускается|не составля\w*|не набрал\w*|не быть|не может быть|не менее|не более|менее|более|до|от|свыше|выше|ниже|превыш\w*)|[0-9][,/–—-])\s*$')
def quantity(prefix,lang):
    words=RNUM if lang=='ru' else KNUM
    m=re.search(r'(?<![\w.,/+-])(?:\d+(?:,\d{1,6})?|[^\W\d_]+)$',prefix)
    if not m:return
    pos=m.start()
    word=m[0]
    if word[0].isdigit():
        if re.search(r'\d\s+$',prefix[:pos]):return
        val=Fraction(word.replace(',','.'))
    else:
        if word not in words:return
        val=words[word]
        prev=re.search(r'(\w+) +$',prefix[:pos])
        if prev and prev[1] in words:
            high=words[prev[1]]
            if not ((10 if lang=='kk' else 20)<=high<=90 and high%10==0 and 0<val<10
                    or lang=='kk' and val==100 and 1<high<10):return
            val=val*high if val==100 else val+high
            pos=prev.start()
    guard=re.search(r'(\w+)\s*$',prefix[:pos])
    if guard and (guard[1] in words or guard[1] in ('целых','тысяч','миллионов','жарым','бүтін','мың')):return
    return pos,Fraction(val)

def expr(s,m,lang):
    before=s[:m.start()].rstrip()
    after=s[m.end():]
    either=(r'\s+(?:и|или) (более|менее)$' if lang=='ru' else
            r'\s+(?:және|немесе) одан (?:да )?(көп|астам|аз)$')
    joint=re.search(either,before)
    q=quantity(before[:joint.start()] if joint else before,lang)
    if not q:return
    start,value=q
    end=m.end()
    left=s[:start]
    op='literal'
    if joint:
        op='le' if joint[1] in ('менее','аз') else 'ge'
        if lang=='ru' and BLOCK.search(left):op='literal'
    elif lang=='ru':
        post=re.match(r'\s+(?:и|или) (более|менее)\b',after)
        if post and not BLOCK.search(left):
            op='ge' if post[1]=='более' else 'le'
            end+=post.end()
        else:
            for code,rx in RU_PRE:
                hit=rx.search(left)
                if hit:
                    if not BLOCK.search(left[:hit.start()]):start=hit.start();op=code
                    break
            if op=='literal':
                hit=re.search(r'\b(?:в размере|по ставке|в сумме)\s*$',left)
                if hit and not BLOCK.search(left[:hit.start()]):start=hit.start();op='rate'
    else:
        hit=re.search(r'\b(кемінде|ең кемі|кем дегенде|ең көбі|көп дегенде)\s*$',left)
        if hit:
            start=hit.start()
            op='le' if hit[1] in ('ең көбі','көп дегенде') else 'ge'
        elif m[0].endswith(('дан','нан','ден','нен')):
            for code,rx in [('ge',r'кем (?:емес\w*|болма\w*)|төмен (?:емес\w*|болма\w*)'),
                            ('le',r'аспа\w*|артық (?:емес\w*|болма\w*)|көп (?:емес\w*|болма\w*)'),
                            ('gt',r'астам\w*|асатын\w*|асса|асады|артық\w*'),
                            ('lt',r'кем|аз|төмен')]:
                hit=re.match(r'\s+(?:'+rx+r')\b',after)
                if hit:
                    op=code;end+=hit.end();break
        elif (hit:=re.match(r'\s+мөлшерінде\b',after)):
            op='rate';end+=hit.end()
    return op,value,start,end

def normal(s):
    return s.lower().replace('ё','е').replace('i','і').replace('\xa0',' ')

def matches(body,lang):
    s=normal(body)
    assert len(s)==len(body)
    return [(m,expr(s,m,lang)) for m in (RU if lang=='ru' else KK).finditer(s)]


def indexed(path,lang):
    """Require a unique heading and point/subpoint. Do not move across
    unnumbered continuations or infer a subpoint from ordinal position."""
    heads=Counter()
    labels=Counter()
    buckets=defaultdict(list)
    article=parent=''
    for n,l in enumerate(path.read_text().splitlines(),1):
        t=l.strip().replace('\\','').replace('&quot;','"')
        if not t or t.startswith('>'):continue
        h=heading[lang].match(t)
        if h:
            article,parent=h[1],''
            heads[article]+=1
            continue
        if t.startswith('#'):article=''
        if not article:continue
        mark=MARKER.match(t)
        if not mark:continue
        if mark[2]=='.':
            parent=p=mark[1]
        else:p=(parent or '0')+'/'+mark[1]
        labels[article,p]+=1
        if (RU if lang=='ru' else KK).search(normal(t)):
            buckets[article,p].append((n,t))
    return {(a,p):v[0] for (a,p),v in buckets.items() if heads[a]==labels[a,p]==1
            and ('/' not in p or p.startswith('0/') or labels[a,p.split('/')[0]]==1)}

def clip(t,i,j):
    a=max(0,i-55);b=min(j+59,len(t))
    return ('…' if a else '')+t[a:b]+('…' if b<len(t) else '')

def other(r,rows):
    key=(r['article'],r['path'])
    if key not in rows:return 'unpaired'
    n,t=rows[key]
    values=matches(t,'kk')
    if len(values)!=1:return 'several'
    v=values[0][1]
    if v is None:return 'unread'
    op,amt,start,end=v
    r.update(kkLine=n,kkText=clip(t,start,end),kkOp=op,kkN=amt.numerator,kkD=amt.denominator,
             kkHash=digest(t))
    if amt!=Fraction(r['n'],r['d']):return 'value'
    cmp={'le','lt','ge','gt'}
    if op in cmp and r['op'] in cmp:
        return 'sameTest' if op==r['op'] else 'operator'
    return 'sameNumber'

def collect(root):
    from ballot_rules import address
    verify(root,LAW)
    with Path('results/catalog.csv').open() as fp:
        catalog={r['id']:r for r in csv.DictReader(fp)}
    paths={(lang,p.stem):p for lang in ('ru','kk') for p in (root/lang).rglob('*.md')}
    arts={(a['id'],art['num']):(j//300,art,Counter(p for p,s,_ in art['units'] if s=='in-force'))
          for a in json.loads(Path('build/acts.json').read_text()) if a['status']=='in-force'
          for j,art in enumerate(a['arts'])}
    candidates=[];context=defaultdict(list)
    with Path('build/lines.jsonl').open() as fp:
        for i,(l,ix) in enumerate(zip(fp,json.loads(Path('build/indices.json').read_text()),strict=True),1):
            a,n,p,t=json.loads(l)
            context[a,n].append((i,t))
            if not RU.search(normal(t)):continue
            shard,art,counts=arts[a,n]
            if art['status']!='in-force':continue
            if ix>=0:
                assert art['units'][ix][0]==p
                if art['units'][ix][1]!='in-force' or counts[p]!=1:continue
            candidates.append((a,n,p,ix,i,t,shard))
    tests=[];review=[];source=''
    for a,n,p,ix,i,t,shard in candidates:
        if a!=source:
            source=a
            ru=paths['ru',a]
            kk=paths.get(('kk',a))
            src=physical(ru)
            idx=indexed(ru,'ru')
            second=indexed(kk,'kk') if kk else {}
        item=idx.get((n,p))
        if item and item[1]==t:
            line=item[0]
        else:
            try:line=address(src,context[a,n],i)
            except ValueError:line=0
        parts=matches(t,'ru')
        for m,v in parts:
            kind,amount,start,end=v or ('unread',None,m.start(),m.end())
            if not line:kind='unlocated'
            record=dict(act=a,article=n,path=p,index=ix,parsed=i,line=line,first=start,stop=end,
                        op=kind,n=amount.numerator if amount is not None else '',
                        d=amount.denominator if amount is not None else '',phrase=t[start:end],
                        text=clip(t,start,end),sha256=digest(t),file=ru.relative_to(root).as_posix())
            if kind in ('unread','literal','unlocated'):
                review.append(record)
                continue
            k,offset=divmod(len(tests),96)
            record.update(ruDate=catalog[a]['ru_date'],kkDate=catalog[a]['kk_date'],
                          kkFile=kk.relative_to(root).as_posix() if kk else '',
                          kkLine='',kkText='',kkOp='',kkN='',kkD='',kkHash='',
                          module='P'+str(k),offset=offset,shard=shard)
            record['comparison']=('several' if len(parts)>1 else
                                 other(record,second) if item==(line,t) else 'unpaired')
            tests.append(record)
    from recovered import assign
    assign(tests,'percentages','P',96)
    write('percentages',tests)
    write('percentage_review',review)
    summary=dict(hits=len(tests)+len(review),tests=len(tests),positions=len({(r['act'],r['article'],r['index']) for r in tests}),
                 acts=len({r['act'] for r in tests}),ops=Counter(r['op'] for r in tests),
                 deferred=Counter(r['op'] for r in review),pairs=Counter(r['comparison'] for r in tests))
    Path('results/percentages.json').write_text(json.dumps(summary,sort_keys=True,indent=1)+'\n')
    print(summary)
    return tests


def emit(tests):
    from percentage_sources import audit,FIXTURE
    pairs=audit(tests)
    folder=Path('KzLaw/PercentageData')
    folder.mkdir(exist_ok=True)
    mods=[]
    for start in range(0,len(tests),96):
        group=tests[start:start+96]
        m=group[0]['module']
        mods.append(m)
        sources=sorted({f"import KzLaw.Acts.{r['act']}.S{r['shard']}" for r in group})
        ls=['-- Generated by tools/percentages.py','import KzLaw.Kernel.Percent',*sources,'',
            f'namespace KzLaw.PercentageData.{m}','open KzLaw.Percent',
            'set_option maxHeartbeats 6000000','noncomputable def rows : List Entry := [']
        lines=[]
        for j,r in enumerate(group):
            assert r['module']==m and r['offset']==j
            idx='none' if r['index']==-1 else 'some '+str(r['index'])
            site=f'''⟨KzLaw.Acts.{r['act']}.«a{r['article']}», "{r['path']}", {idx}⟩'''
            lines.append(f"""  ⟨{site}, {r['parsed']}, {r['line']}, 0x{r['sha256']}, ⟨.{r['op']}, {r['n']}, {r['d']}⟩⟩""")
        ls.extend([',\n'.join(lines)+']','def tests : List Rule := [',
            ',\n'.join(f"""  ⟨.{r['op']}, {r['n']}, {r['d']}⟩""" for r in group)+']',
            'theorem checked : rows.all Entry.valid = true ∧ rows.map Entry.rule = tests := by decide +kernel',
            f'end KzLaw.PercentageData.{m}',''])
        (folder/(m+'.lean')).write_text('\n'.join(ls))
    evidence=json.loads(FIXTURE.read_text())
    ls=['-- Generated by tools/percentages.py']+['import KzLaw.PercentageData.'+m for m in mods]+[
        '','namespace KzLaw.PercentageData','open KzLaw.Percent',
        'def allTests : List Rule := '+' ++ '.join(m+'.tests' for m in mods),
        'structure Pair where','  archiveRow : Nat','  ru : Rule','  kk : Rule','  ruHash : Nat','  kkHash : Nat',
        '  deriving Repr, DecidableEq','def comparisons : List Pair := [']
    values=[]
    for p in pairs:
        info=evidence[' '.join(p[k] for k in ('act','article','path'))]
        def val(k):
            v=info[k]
            return f"""⟨.{v['op']}, {v['n']}, {v['d']}⟩"""
        values.append(f"""  ⟨{p['row']}, {val('rus')}, {val('kaz')}, 0x{p['ruHash']}, 0x{p['kkHash']}⟩""")
    ls.extend([',\n'.join(values)+']','end KzLaw.PercentageData',''])
    Path('KzLaw/PercentageData.lean').write_text('\n'.join(ls))

if __name__=='__main__':emit(collect(Path(sys.argv[1])))
