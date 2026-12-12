"""Local monetary expressions in the Russian article stream.
Keep bare multipliers separate from comparisons. Always retain unmatched mentions."""
from collections import Counter,defaultdict
from fractions import Fraction
from pathlib import Path
import csv,json,re,sys
from catalog import LAW,LEX,verify,write
from rules import digest,physical,locate
from ballot_rules import address
from percentages import RNUM,RU_PRE,BLOCK
from sanctions import number,BIG,SMALL
from occurrences import mirror

UNIT=re.compile(r'\b(?:месячн[а-я]+\s+расчетн[а-я]+\s+показател[а-я]+|мрп)\b')
STEMS={'двадцатипяти':25,'одно':1,'двух':2,'трех':3,'четырех':4,'пяти':5,'шести':6,'восьми':8,'десяти':10,
       'тринадцати':13,'пятнадцати':15,'восемнадцати':18,'двадцати':20,'тридцати':30,
       'сороко':40,'сорокапяти':45,'шестидесяти':60,'семидесятипяти':75,'сто':100,'ста':100,
       'стодевяти':109,'стодвадцати':120,'стапятидесяти':150,'двухсот':200,'трехсот':300,
       'трехсотпятидесяти':350,'пятисот':500,'шестисот':600,'восьмисот':800,
       'полуторамиллионно':1500000,'трехмиллионнопятисоттысяче':3500000}
SPECIAL={'ста двадцатикратного':120,'две тысячи пятисоткратного':2500,
         'полутора миллионократного':1500000,'семьсот пятидесяти тысячекратного':750000,
         'одной тысяче двумстам':1200,'одному':1,'одного миллиона':1000000,'девятьсот':900,
         'двадцати тысячам':20000}
WORDS=set(RNUM)|set(SMALL)|set(BIG)|{'тысяч','тысячи','тысячу','тысяча','полутора'}
WORD=r'(?:'+'|'.join(sorted(WORDS,key=lambda w:(-len(w),w)))+')'
AMOUNT=re.compile(r'(?<![\w.,/+\-])(?:(?P<special>'+'|'.join(SPECIAL)+r')|(?P<num>\d+(?: \d{3})*(?:,\d{1,6})?)(?: (?P<mul>тысяч[аи]?|миллион(?:ов|а)?))?(?: ?[-–] ?кратн[а-я]+)?|(?P<compound>[а-я]+?)кратн[а-я]+|(?P<word>(?:'+WORD+r' ){0,7}'+WORD+r'))(?: (?:размер[а-я]*|величин[а-я]*|раз превыша[а-я]*|неуплаченн[а-я]*|невзысканн[а-я]*))?$')
def multiplier(stem):
    if stem in STEMS:return STEMS[stem]
    for ending,factor in [('тысяче',1000),('миллионно',1000000),('миллионо',1000000)]:
        if stem.endswith(ending):
            return STEMS.get(stem[:-len(ending)],1 if stem==ending else 0)*factor

def parse(s,unit):
    m=AMOUNT.search(s[:unit.start()].rstrip())
    if not m:return
    left=s[:m.start()]
    prev=re.search(r'(\w+)\s*$',left)
    if prev and (prev[1].isdecimal() or prev[1] in WORDS|{'целых','миллионов','миллиона','тыс','минус'}):return
    if re.search(r'\d\s*[/–,.-]\s*$',left) and not re.search(r'\d{3}, \d{3} – $',left):return
    if m['special']:v=SPECIAL[m['special']]
    elif m['num']:
        v=Fraction(m['num'].replace(' ','').replace(',','.'))
        if m['mul']:v*=1000 if m['mul'].startswith('тысяч') else 1000000
    elif m['compound']:v=multiplier(m['compound'])
    else:
        w=m['word']
        v=Fraction(3,2) if w=='полутора' else RNUM.get(w,number(w))
    if not v or v<=0:return
    start,stop,op=m.start(),unit.end(),'amount'
    # A direction belongs only to an adjacent, unambiguous test.
    if ' раз превыша' in m[0]:return start,stop,op,v.numerator,v.denominator
    for code,rx in RU_PRE:
        hit=rx.search(left)
        if hit:
            if not (BLOCK.search(left[:hit.start()]) or re.search(r'\bне(?: \w+){0,4} $',left[:hit.start()])
                    or re.search(r' на(?: размер\w*)?\s*$',hit[0])):
                start,op=hit.start(),code
            break
    if op=='amount' and not BLOCK.search(left):
        post=re.match(r' (?:и|или) (более|менее)\b',s[stop:])
        if post:op='ge' if post[1]=='более' else 'le';stop+=post.end()
    return start,stop,op,v.numerator,v.denominator

def collect(law,lex):
    verify(law,LAW);verify(lex,LEX)
    with open('results/source_index.csv') as f:
        folders={r['act']:Path(r['file']).parent for r in csv.DictReader(f) if r['file']}
    paths={p.stem:p for p in (law/'ru').rglob('*.md')}
    arts={(a['id'],art['num']):(i//300,art,Counter(q for q,s,_ in art['units'] if s=='in-force'))
          for a in json.load(open('build/acts.json')) if a['status']=='in-force'
          for i,art in enumerate(a['arts'])}
    lines=defaultdict(list);todo=[];skips=[];mentions=0
    with open('build/lines.jsonl') as f:
        for j,(s,idx) in enumerate(zip(f,json.load(open('build/indices.json')),strict=True),1):
            a,n,p,t=json.loads(s)
            lines[a,n].append((j,t))
            text=t.lower().replace('ё','е');spans=[]
            for m in UNIT.finditer(text):
                mentions+=1
                shard,art,counts=arts[a,n]
                result=parse(text,m)
                reason=('excluded' if art['status']!='in-force' or (idx>=0 and art['units'][idx][1]!='in-force')
                        else 'repeated' if idx>=0 and counts[p]!=1 else 'noAmount' if not result else '')
                if reason:
                    skips.append(dict(act=a,article=n,path=p,index=idx,parsed=j,first=m.start(),stop=m.end(),
                                      sha256=digest(t),reason=reason))
                else:spans.append(result)
            if spans:todo.append((a,n,p,idx,j,t,shard,spans))
    previous=None;last=None;rows=[]
    for a,n,p,idx,j,t,shard,spans in todo:
        if previous!=a:src=physical(paths[a]);previous=a
        if last!=(a,n):
            last=a,n;seq=lines[a,n]
            path,second=mirror(lex,folders,a,n)
        try:line=address(src,seq,j)
        except ValueError:
            # An act with top-level article numbers but no article heading.
            if a!='Z940005000_' or p:raise
            line,=locate(src,[n+'. '+t])
        matched=[i for i,v in enumerate(second,1) if v==t]
        status='noArticle' if not path else 'different' if not matched else 'several' if len(matched)>1 else 'same'
        for start,end,op,lo,hi in spans:
            mod,off=divmod(len(rows),96)
            rows.append(dict(id=len(rows),act=a,article=n,path=p,index=idx,parsed=j,line=line,
                 first=start,stop=end,op=op,num=lo,den=hi,phrase=t[start:end],sha256=digest(t),
                 file=paths[a].relative_to(law).as_posix(),comparison=status,mirror=path or '',
                 mirrorLine=matched[0] if len(matched)==1 else '',module='M'+str(mod),offset=off,shard=shard))
    assert len(rows)+len(skips)==mentions
    stats=dict(mentions=mentions,tests=len(rows),lines=len(todo),positions=len({(r['act'],r['article'],r['index']) for r in rows if r['index']>=0}),
          acts=len({r['act'] for r in rows}),ops=Counter(r['op'] for r in rows),comparison=Counter(r['comparison'] for r in rows),
          skipped=Counter(r['reason'] for r in skips))
    for name,values in [('mci',rows),('mci_review',skips)]:write(name,values)
    Path('results/mci.json').write_text(json.dumps(stats,sort_keys=True,indent=1)+'\n')
    print(stats)
    return rows


def emit(rows):
    folder=Path('KzLaw/MciData')
    folder.mkdir(exist_ok=True)
    modules=[]
    for start in range(0,len(rows),96):
        batch=rows[start:start+96];m=batch[0]['module'];modules.append(m)
        imports=sorted({f"import KzLaw.Acts.{x['act']}.S{x['shard']}" for x in batch})
        ls=['-- Generated by tools/mci.py','import KzLaw.Kernel.Mci',*imports,'',
            'namespace KzLaw.MciData.'+m,'open KzLaw.Mci','set_option maxHeartbeats 9500000',
            'noncomputable def entries : List Entry := [']
        vals=[];rules=[]
        for j,x in enumerate(batch):
            assert x['module']==m and j==x['offset']
            idx='none' if x['index']==-1 else 'some '+str(x['index'])
            site=f"""⟨KzLaw.Acts.{x['act']}.«a{x['article']}», "{x['path']}", {idx}⟩"""
            r=f"""⟨.{x['op']}, {x['num']}, {x['den']}⟩"""
            vals.append(f"""  ⟨{site}, {x['parsed']}, {x['line']}, 0x{x['sha256']}, {x['first']}, {x['stop']}, {r}⟩""")
            rules.append('  '+r)
        ls += [',\n'.join(vals)+']','','def rules : List Rule := [',',\n'.join(rules)+']','',
           'theorem checked : entries.all Entry.valid = true ∧ entries.map Entry.rule = rules := by decide +kernel',
           '','end KzLaw.MciData.'+m]
        (folder/(m+'.lean')).write_text('\n'.join(ls)+'\n')
    ls=['-- Generated by tools/mci.py',*['import KzLaw.MciData.'+m for m in modules],
        '','namespace KzLaw.MciData','open KzLaw.Mci','set_option maxRecDepth 12000',
        'def allRules : List Rule := ['+', '.join(m+'.rules' for m in modules)+'].flatten',
        'theorem total : allRules.length = '+str(len(rows))+' := by decide +kernel','','end KzLaw.MciData']
    folder.with_suffix('.lean').write_text('\n'.join(ls)+'\n')

if __name__=='__main__':emit(collect(*map(Path,sys.argv[1:])))
