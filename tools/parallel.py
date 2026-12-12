"""Compare numbered lines in the two snapshots and find long repeated passages.
The comparison separates lexical observations from executable, reviewed pairs.
"""
from collections import Counter,defaultdict
from pathlib import Path
from itertools import combinations
import csv,json,re,sys
from catalog import verify,LAW,write
from rules import digest,physical,locate
from percentages import MARKER,heading
from ballot_rules import address

RU=re.compile(r'\bи\s*\(\s*или\s*\)',re.I)
KK=re.compile(r'\b(?:ж[әə]не|мен|бен|пен)\s*\(\s*(?:немесе|не|яки)\s*\)',re.I)
PIN=Path('tools/parallel_evidence.json')
CHANGE='Z2500000205'
TARGETS=['Z030000440_','Z030000444_']
PARTS=['3','3/1','3/2']
CODE='K2000000350'
OTHER=[(CODE,'11','2'),(CODE,'47','2/5'),('Z040000574_','37','1'),('Z1900000212','1','0/8-2')]

def normal(s):
    return ' '.join(s.split())

def indexed(path,lang):
    heads=Counter()
    labels=Counter()
    buckets={}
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
        buckets[article,p]=(n,t)
    return {(a,p):v for (a,p),v in buckets.items() if heads[a]==labels[a,p]==1
            and ('/' not in p or p.startswith('0/') or labels[a,p.split('/')[0]]==1)}

def passages(lines):
    """All maximal cross-act equal runs of 3+ consecutive live parsed lines
    in one article per side, at least 150 characters excluding line breaks in total.
    A shorter overlap is suppressed only on the same two aligned diagonals.
    """
    triples=defaultdict(list)
    for i in range(len(lines)-2):
        if lines[i] and lines[i+1] and lines[i+2] and lines[i][:2]==lines[i+1][:2]==lines[i+2][:2]:
            triples[tuple(r[-1] for r in lines[i:i+3])].append(i)
    def follows(i,j,k):
        l=i+k;r=j+k
        return (0<=l<len(lines) and 0<=r<len(lines) and lines[l] and lines[r] and
            lines[i][:2]==lines[l][:2] and lines[j][:2]==lines[r][:2] and lines[l][-1]==lines[r][-1])
    for indexes in triples.values():
        for i,j in combinations(indexes,2):
            if lines[i][0]==lines[j][0] or follows(i,j,-1):continue
            length=3
            while follows(i,j,length):length+=1
            terms=[s[-1] for s in lines[i:i+length]]
            if sum(map(len,terms))>=150:yield i,j,terms

def survey(law,files):
    with open('results/catalog.csv') as f:
        dates={r['id']:(r['ru_date'],r['kk_date']) for r in csv.DictReader(f)}
    arts={(a['id'],x['num']):(j//300,x,Counter(p for p,s,_ in x['units'] if s=='in-force'))
          for a in json.load(open('build/acts.json')) if a['status']=='in-force'
          for j,x in enumerate(a['arts'])}
    stream=[None];contexts=defaultdict(list);raw={};active={}
    with open('build/lines.jsonl') as f:
        for i,(line,k) in enumerate(zip(f,json.load(open('build/indices.json')),strict=True),1):
            a,n,p,t=json.loads(line)
            shard,art,counts=arts[a,n]
            live=art['status']=='in-force' and (k<0 or art['units'][k][1]=='in-force')
            assert k<0 and not p or k>=0 and art['units'][k][0]==p
            stream.append((a,n,p,k,normal(t)) if live else None)
            contexts[a,n].append((i,t))
            raw[i]=t
            if live and RU.search(t):active[i]=(shard,k>=0 and counts[p]>1)
    shared=[];archives={}
    for i,j,terms in sorted(passages(stream)):
        r=dict(id=len(shared),lines=len(terms),characters=sum(map(len,terms)),sha256=digest('\n'.join(terms)))
        for side,q in [('left',i),('right',j)]:
            a,n,p,k,_=stream[q]
            if a not in archives:archives[a]=physical(files['ru',a])
            src=archives[a];ids=range(q,q+len(terms))
            locations=locate(src,[raw[ix] for ix in ids])
            if not locations:
                locations=[address(src,contexts[a,n],ix) for ix in ids]
            assert locations==sorted(set(locations))
            r.update({side+'Act':a,side+'Article':n,side+'Path':p,side+'Index':k,side+'Parsed':q,
                      side+'File':str(files['ru',a].relative_to(law)),
                      side+'Lines':' '.join(map(str,locations))})
        shared.append(r)
    owners={a for a,n in arts}
    byAct=defaultdict(list)
    for i in active:byAct[stream[i][0]].append(i)
    review=[];pairs=[]
    for a,ids in byAct.items():
        ru=indexed(files['ru',a],'ru')
        kk=indexed(files['kk',a],'kk') if ('kk',a) in files else {}
        src=physical(files['ru',a])
        for i in ids:
            _,n,p,k,_=stream[i]
            shard,repeated=active[i];t=raw[i]
            item=ru.get((n,p))
            exact=item is not None and item[1]==t
            if exact:line=item[0]
            else:
                try:line=address(src,contexts[a,n],i)
                except ValueError:line=0
            match=kk.get((n,p)) if exact and not repeated else None
            h,v=match or ('','')
            m=list(RU.finditer(t));q=list(KK.finditer(v))
            state=('repeated' if repeated else 'unlocated' if not line else 'continuation' if not exact
                   else 'unpaired' if not match else 'differentCount' if len(m)!=len(q)
                   else 'several' if len(q)>1 else 'oneEach')
            row=dict(id=len(review),act=a,article=n,path=p,index=k,parsed=i,ruLine=line,
                     kkLine=h,ruDate=dates[a][0],kkDate=dates[a][1],ruCount=len(m),
                     kkCount=len(q) if match else '',comparison=state,ruHash=digest(t),kkHash=digest(v) if match else '')
            review.append(row)
            if state=='oneEach':
                pairs.append((row,t,v,m[0],q[0],shard))
    write('shared_passages',shared);write('connectives',review)
    print('Scanned',len(stream)-1,len(owners),'acts, shared runs',len(shared),'survey',len(review),
          Counter(x['comparison'] for x in review),'occurrences',sum(r['ruCount'] for r in review))
    return shared,review,pairs

# All nine blocks of each amendment are pinned before the quotation marks
# around the new paragraph are stripped. All twelve destination lines are
# selected independently by printed article and paragraph.
def evidence(law,files,pages):
    from percentage_sources import blocks,select
    rows=[];fingerprints={};text_by_hash={}
    def identify(t):
        h=digest(t)
        if text_by_hash.setdefault(h,t)!=t:raise ValueError('Non-unique content digest')
        return h
    for lang,code in [('rus','ru'),('kaz','kk')]:
        source=files[code,CHANGE]
        lines=[(i,normal(t)) for i,t in physical(source)[1]]
        lead='18. В Закон' if code=='ru' else '18. "'
        start,=[j for j,(_,s) in enumerate(lines) if s.startswith(lead) and
                ('аудиторских организаций' if code=='ru' else 'Аудиторлық ұйымдардың') in s]
        if pages:
            page=list(blocks(pages,CHANGE,lang))
            official,=[j for j,(_,_,s) in enumerate(page) if s==lines[start][1]]
        for pos in range(18):
            line,t=lines[start+pos]
            if pos%9==0:assert t.startswith(f'{18+pos//9}. ')
            if pos%9==1:assert t==('в статье 4:' if code=='ru' else '4-бапта:')
            if pos%9==5:assert t==('дополнить пунктом 3 следующего содержания:' if code=='ru' else
                                   'мынадай мазмұндағы 3-тармақпен толықтырылсын:')
            anchor=f'z{797+pos}'
            if pages:assert page[official+pos][1:]==(anchor,t),(lang,pos,t)
            text=t
            if pos%9==6:
                assert t.startswith('"3. ')
                text=t[1:]
            if pos%9==8:
                assert t.startswith('2) ') and t.endswith('.".')
                text=t[:-2]
            key=str(18+pos//9)
            slot=pos%9-6
            if slot>=0:
                assert text.startswith(['3. ','1) ','2) '][slot])
                fingerprints[lang,key,slot]=identify(text)
            rows.append(dict(lang=lang,act=CHANGE,article='1',path=key,slot=slot,
                 line=line,anchor=anchor,file=str(source.relative_to(law)),sha256=digest(t),content=digest(text)))
        for a in TARGETS+[CODE,'Z040000574_','Z1900000212']:
            f=files[code,a];idx=indexed(f,code)
            keys=[('4',p) for p in PARTS] if a in TARGETS else [(n,p) for b,n,p in OTHER if a==b]
            for n,p in keys:
                i,s=idx[n,p];t=normal(s)
                key=' '.join([lang,a,n,p])
                anchor=''
                if pages:
                    anchor,v=select(pages,a,lang,n,p)
                    assert t==v,(key,t,v)
                slot=PARTS.index(p) if a in TARGETS else ''
                if a in TARGETS:fingerprints[lang,a,slot]=identify(t)
                rows.append(dict(lang=lang,act=a,article=n,path=p,slot=slot,
                            line=i,anchor=anchor,file=str(f.relative_to(law)),sha256=digest(t),content=digest(t)))
    return rows,fingerprints

def bind(law,files,pages,record,shared):
    rows,hashes=evidence(law,files,pages)
    if record:
        if not pages:raise ValueError('Recording requires independent pages')
        PIN.write_text(json.dumps(rows,indent=1,ensure_ascii=False)+'\n')
    saved=json.loads(PIN.read_text())
    if not pages:
        for r,q in zip(rows,saved,strict=True):
            if r['act']!=CHANGE:r['anchor']=q['anchor']
    if rows!=saved:raise ValueError('A source line, URL fragment, or fingerprint changed. Review both editions.')
    write('parallel_sources',rows)
    run,=[r for r in shared if (r['leftAct'],r['rightAct'])==tuple(TARGETS)
        and r['leftArticle']==r['rightArticle']=='4' and r['leftPath']==r['rightPath']=='3']
    assert run['lines']==3
    table=[];defs=[]
    for lang in ['rus','kaz']:
        for who,a in enumerate(TARGETS):
            for slot,p in enumerate(PARTS):
                value=hashes[lang,a,slot]
                expected=hashes[lang,str(18+who),slot]
                adjacent=hashes[lang,str(19-who),slot]
                assert expected!=adjacent
                found='assigned' if value==expected else 'neighbor' if value==adjacent else 'other'
                table.append(dict(act=a,article=4,path=p,lang=lang,assigned=18+who,other=19-who,
                    source=value,expected=expected,adjacent=adjacent,result=found))
        for name,key in zip(['item18','item19','auditors','carriers'],['18','19']+TARGETS):
            seq=', '.join('0x'+hashes[lang,key,k] for k in range(3))
            defs.append(f'def {lang}_{name} : Block := ⟨{seq}⟩')
    write('insurance_comparison',table)
    return defs

# These are positive local categories. The enclosing sentence might be a
# prohibition, a definition, a quotation or part of a longer coordinated list.
# The reviewer supplies scope and applicability before the rule can run.
FAMILIES=[
 ('Higher education','Postgraduate education',r'высш\w+',r'послевузовск\w+ образован\w+',r'жоғары',r'жоғары оқу орнынан кейінгі білім\w*'),
 ('Scientific activity','Scientific and technical activity',r'научн\w+',r'научно-техническ\w+ деятельност\w+',r'ғылыми',r'ғылыми-техникалық қызмет\w*'),
 ('Amendments','Additions',r'изменени\w+',r'дополнени\w+',r'өзгеріс\w*',r'толықтыру\w*'),
 ('Natural persons','Legal entities',r'физическ\w+',r'юридическ\w+ лиц\w*',r'жеке',r'заңды тұлға\w*'),
 ('Central authorities','Local executive bodies',r'центральн\w+',r'местн\w+ исполнительн\w+ орган\w+',r'орталық',r'жергілікті атқарушы орган\w*'),
 ('Exploration','Extraction',r'разведк\w*',r'добыч\w*',r'барлау\w*',r'өндіру\w*'),
 ('Violations','Shortcomings',r'нарушени\w+',r'недостат\w+',r'бұзушылық\w*',r'кемшілік\w*'),
 ('Payments','Money transfers',r'платеж\w*',r'перевод\w* денег',r'төлем\w*',r'ақша аударым\w*'),
 ('Life','Health',r'жизн\w+',r'здоровь\w+',r'өмір\w*',r'денсаулы\w+'),
 ('Health','Property',r'здоровь\w+',r'имуществ\w+',r'денсаулы\w+',r'мүл\w+'),
 ('Documents','Particulars',r'документ\w*',r'сведени\w+',r'құжат\w*',r'мәлімет\w*'),
 ('Documents','Information',r'документ\w*',r'информаци\w+',r'құжат\w*',r'ақпарат\w*'),
 ('Water supply','Water disposal',r'водоснабжени\w+',r'водоотведени\w+',r'сумен жабдықтау\w*',r'су бұру\w*'),
 ('Boundaries','Area',r'границ\w*',r'площад\w+',r'шекара\w*',r'алаң\w*'),
 ('Information','Particulars',r'информаци\w+',r'сведени\w+',r'ақпарат\w*',r'мәлімет\w*'),
 ('Samples','Specimens',r'проб\w*',r'образц\w+',r'сынама\w*',r'үлгі\w*'),
 ('Harmful','Dangerous',r'вредн\w+',r'опасн\w+',r'зиянды',r'қауіпті'),
 ('International','Republican',r'международн\w+',r'республиканск\w+',r'халықаралық',r'республикалық'),
 ('Reconstruction','Renewal',r'реконструкци\w+',r'обновлени\w+',r'реконструкциялау\w*',r'жаңарту\w*'),
 ('Deductions','Contributions',r'отчислени\w+',r'взнос\w*',r'аударым\w*',r'жарна\w*'),
 ('Reconstruction','Expansion',r'реконструкци\w+',r'расширени\w+',r'реконструкциялау\w*',r'кеңейту\w*'),
 ('Electricity','Heat',r'электрическ\w+',r'теплов\w+ энерги\w+',r'электр',r'жылу энергия\w*'),
 ('Paper','Electronic',r'бумажн\w+',r'электронн\w+',r'қағаз\w*',r'электрондық'),
 ('Owner','Operator',r'собственник\w*',r'оператор\w*',r'меншік иес\w+',r'оператор\w*'),
 ('Use','Disposal',r'пользовани\w+',r'распоряжени\w+',r'пайдалану\w*',r'(?:оларға |оған )?билік ету\w*'),
 ('Production','Sale',r'производим\w+',r'реализуем\w+',r'өндіретін',r'өткізетін'),
 ('Directly','Indirectly',r'прямо',r'косвенно',r'тікелей',r'жанама'),
 ('National currency','Foreign currency',r'национальн\w+',r'иностранн\w+ валют\w+',r'ұлттық',r'шетел валют\w*'),
 ('Statute','Charter',r'закон\w*',r'устав\w*',r'заң(?:да|ға|мен)',r'(?:қоғамның |қордың |серіктестіктің )?жарғы\w*'),
 ('Cinematography','Television',r'кинематографии',r'телевидения',r'кинематография',r'телевизия'),
 ('Ship owner','Vessel operator',r'собственником судна',r'судовладельцем',r'кеменің меншік иесі',r'кеме иесі'),
]
def pattern(left,right):
    return re.compile(r'(?<![\w-])'+left+r'\s*$'),re.compile(r'\s*'+right+r'(?![\w-])')

MATCHERS=[(pattern(rl,rr),pattern(kl,kr)) for _,_,rl,rr,kl,kr in FAMILIES]

def segment(t,m,pattern):
    s=t.lower().replace('i','і').replace('ə','ә')
    if len(s)!=len(t):return
    l=pattern[0].search(s[:m.start()]);r=pattern[1].match(s,m.end())
    if l and r:return (l.start(),r.end(),t[l.start():r.end()])

def choose(t,v,m,q):
    hits=[]
    for k,(r,h) in enumerate(MATCHERS,1):
        left=segment(t,m,r)
        if left and (right:=segment(v,q,h)):hits.append((k,*left,*right))
    if len(hits)==1:return hits[0]

def render(pairs,defs,files,law):
    groups=[];modules=set()
    for r,t,v,m,q,shard in pairs:
        hit=choose(t,v,m,q)
        if not hit:continue
        k,l,h,phrase,x,y,second=hit
        key=digest('|'.join(str(r[field]) for field in ['act','article','path','index','parsed','ruHash','kkHash'])+
                   f'|{l}|{h}|{x}|{y}|{k}')
        groups.append(dict(id=len(groups),**{s:r[s] for s in ('act','article','path','index','parsed')},
                     ruFile=str(files['ru',r['act']].relative_to(law)),kkFile=str(files['kk',r['act']].relative_to(law)),
                     source=r['id'],key=key,family=k,left=FAMILIES[k-1][0],right=FAMILIES[k-1][1],
                     ruLine=r['ruLine'],kkLine=r['kkLine'],ruFirst=l,ruStop=h,ruText=phrase,
                     kkFirst=x,kkStop=y,kkText=second,shard=shard))
        modules.add((r['act'],shard))
    assert len({r['key'] for r in groups})==len(groups)
    assert {r['family'] for r in groups}==set(range(1,len(FAMILIES)+1)),set(range(1,len(FAMILIES)+1))-{r['family'] for r in groups}
    write('paired_terms',groups)
    body=['-- Generated by tools/parallel.py. File and paragraph hashes are in the source ledgers.',
        'import KzLaw.Kernel.Parallel']+[f'import KzLaw.Acts.{a}.S{j}' for a,j in sorted(modules)]
    body+=['','namespace KzLaw.ParallelData','open Parallel','set_option maxHeartbeats 4500000',*defs]
    parts=[]
    for num,start in enumerate(range(0,len(groups),55)):
        sub=groups[start:start+55];name='batch'+str(num);parts.append(name)
        body.append('def '+name+' : List Pair := [')
        body.append(',\n'.join('  ⟨"{act}", "{article}", "{path}", {index}, 0x{key}, {family}, {ruLine}, {kkLine}, {ruFirst}, {ruStop}, {kkFirst}, {kkStop}⟩'.format(**r)
                              for r in sub)+']')
        body.append(f'theorem checked{num} : anchored {name}')
        body.append('    (['+',\n      '.join('⟨KzLaw.Acts.{act}.«a{article}», "{path}", some {index}⟩'.format(**r) for r in sub)+
                    '] : List Loc) = true := by decide +kernel')
    body+=['def allPairs : List Pair := ['+', '.join(parts)+'].flatten','end KzLaw.ParallelData','']
    Path('KzLaw/ParallelData.lean').write_text('\n'.join(body))
    print('Paired terms',len(groups),'acts',len({r['act'] for r in groups}),'batches',len(parts))
    return groups

def main(law,pages=None,record=False):
    verify(law,LAW)
    files={(lang,p.stem):p for lang in ('ru','kk') for p in (law/lang).rglob('*.md')}
    shared,review,pairs=survey(law,files)
    render(pairs,bind(law,files,pages,record,shared),files,law)
    print('Pinned',len(json.loads(PIN.read_text())),'Adilet blocks')
if __name__=='__main__':
    main(Path(sys.argv[1]),Path(sys.argv[2]) if len(sys.argv)>2 else None,'--record' in sys.argv)
