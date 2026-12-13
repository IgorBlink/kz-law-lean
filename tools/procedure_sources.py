"""Replay all opposite verb signs in the paired procedure index.
The two surface polarities determine the review queue, not its conclusion."""
from pathlib import Path
from collections import defaultdict
import json,re,sys
from catalog import verify,LAW,write
from parallel import indexed
from rules import digest,physical
from age_sources import open_rows
from percentage_sources import blocks

ACT='Z1100000380'
EDIT='Z1900000292'
PIN=Path('tools/procedure_evidence.json')
# act, article, path, criterion, end, period in months (counts only), RU, KK
CASES=[
 ('K1700000125','211','3','remainingYears',4,0,'не ранее чем за четыре года','төрт жылдан ерте берілмейді'),
 ('K1700000125','278','6','elapsedMonths',2,0,'не ранее чем через два месяца','екі айдан ерте белгіленбейді'),
 ('Z040000576_','32','3','elapsedDays',14,0,'не раньше чем через четырнадцать календарных дней','күнтізбелік он төрт күннен ерте өткізілмейді'),
 ('Z100000274_','6-2','10','frequency',1,6,'не чаще одного раза в полгода','жарты жылда бір реттен жиі жүргізілмейді'),
 (ACT,'11','9','applicability',0,0,'распространяется действие','күші қолданылмайды'),
 ('Z2200000166','29','6','frequency',2,12,'не чаще двух раз в год','жылына екі реттен артық жүргізілмейді'),
 ('Z2400000103','29','5','frequency',1,120,'не более одного раза в десять лет','он жылда бір реттен көп берілмейді'),
 ('Z2400000120','11','10','frequency',2,12,'не более двух раз в течение года','бір жыл ішінде екі реттен артық жүргізілмейді')]
FIRST=[1,5,8,11,12,13,14,15]
SECOND=[5,6,7,8]
SITES=[('16','1/'+str(i),i) for i in FIRST]+[('17','1/'+str(i),i+2) for i in SECOND]+[('17','3',14)]
def normal(s,lang):
    s=' '.join(s.split())
    return s.replace('i','і') if lang=='kaz' else s
def cited(t,lang):
    # Require both full sentences, including the scope and the polarity.
    seq=r'(\d+\)(?:(?:, | и | және )\d+\))*)'
    if lang=='rus':
        pat=(r'9\. На лиц, проходящих первоначальную профессиональную подготовку, распространяется действие подпунктов '+
             seq+r' пункта 1 статьи 16, подпунктов '+seq+r' пункта 1 и пункта 3 статьи 17 настоящего Закона\.')
    else:
        pat=(r'9\. Алғашқы кәсіптік даярлықтан өтіп жатқан адамдарға осы Заңның 16-бабы 1-тармағы '+
             seq+r' тармақшаларының, 17-бабының 1-тармағы '+seq+r' тармақшаларының және 3-тармағының күші қолданылмайды\.')
    m=re.fullmatch(pat,t)
    if not m:raise ValueError('Changed Article 11(9) in '+lang)
    return [(n,'1/'+i) for n,g in zip(('16','17'),m.groups()) for i in re.findall(r'\d+',g)]+[('17','3')]

def main(law,pages=None,record=False):
    verify(law,LAW)
    if record and pages is None:raise ValueError('Web captures required')
    pins=[] if record else json.loads(PIN.read_text())
    files={(l,p.stem):p for l in ('ru','kk') for p in (law/l).rglob('*.md')}
    review=[r for r in open_rows('procedures') if r['kkSign'] and r['sign']!=r['kkSign']]
    assert len(review)==len(CASES)
    evidence=[];pairs=[];cache={};anchors={}
    def check(a,lang,name,line):
        code='ru' if lang=='rus' else 'kk'
        f=files[code,a]
        if (a,lang) not in cache:
            cache[a,lang]=dict(physical(f)[1])
            if pages:
                groups=defaultdict(list)
                for j,(_,b,t) in enumerate(blocks(pages,a,lang)):
                    groups[normal(t,lang)].append((j,b))
                anchors[a,lang]=groups
        text=cache[a,lang][line];t=normal(text,lang)
        if pages:
            (j,b),=anchors[a,lang][t]
        else:
            r=pins[len(evidence)]
            j,b=r['page'],r['anchor']
        evidence.append(dict(act=a,language=lang,section=name,file=f.relative_to(law).as_posix(),
            line=line,page=j,anchor=b,sourceHash=digest(text),normalizedHash=digest(t)))
        return text,t
    trainee={}
    for r,(a,n,p,criterion,value,months,ru,kk) in zip(review,CASES,strict=True):
        assert (r['act'],r['article'],r['path'])==(a,n,p)
        assert (r['sign'],r['kkSign'])==('positive','negative')
        assert (r['guard']=='limit')==(criterion!='applicability')
        for lang,word,ln,sha in [('rus',ru,'line','sha256'),('kaz',kk,'kkLine','kkHash')]:
            raw,t=check(a,lang,'case'+r['id'],int(r[ln]))
            assert digest(raw)==r[sha] and t.count(word)==1
            if a==ACT:
                assert cited(t,lang)==[(n,p) for n,p,_ in SITES]
                trainee[lang]=t
        pairs.append(dict(id=r['id'],key=r['key'],act=a,article=n,path=p,index=r['index'],kind=r['kind'],
          test=criterion,value=value,months=months,reading='opposite' if a==ACT else 'sameLimit'))
    for lang,code,lines in [('rus','ru',[2379,2435,2437,2471]),('kaz','kk',[2383,2439,2441,2475])]:
        owner,order,heading,clause=[check(EDIT,lang,name,i)[1] for name,i in
            zip(['owner','order','heading','inserted'],lines)]
        assert owner.startswith('14.') and '2011' in owner
        assert ('О правоохранительной службе' if code=='ru' else 'Құқық қорғау қызметі туралы') in owner
        assert order.startswith('5) статью 11 ' if code=='ru' else '5) 11-бап ')
        assert heading.startswith('"Статья 11.' if code=='ru' else '"11-бап.')
        assert clause==trainee[lang]+'";'
        idx=indexed(files[code,ACT],code)
        for n,p,k in SITES:
            q,t=idx[n,p]
            assert check(ACT,lang,n+'/'+p,q)[0]==t
    assert len(evidence)==50
    if record:PIN.write_text(json.dumps(evidence,indent=1)+'\n')
    elif pins!=evidence:raise ValueError('Source ledger changed')
    base={(r['art'],r['path']) for r in map(json.loads,open('build/refs.jsonl'))
          if r['src']==[ACT,'11','9'] and r['verdict']=='ok'}
    assert base=={('17','3')}
    acts=json.load(open('build/acts.json'))
    act,=[x for x in acts if x['id']==ACT and x['status']=='in-force']
    expanded=[]
    for n,p,k in SITES:
        art,=[x for x in act['arts'] if x['num']==n and x['status']=='in-force']
        assert [i for i,(q,s,_) in enumerate(art['units']) if p==q and s=='in-force']==[k]
        expanded.append(dict(act=ACT,article=n,path=p,index=k,baseline=int((n,p) in base),
            ru='applies',kk='outside'))
    write('procedure_sources',evidence)
    write('procedure_pairs',pairs)
    write('trainee_targets',expanded)
    print('Procedure sources',len(evidence),'comparisons',len(pairs),'direct references',len(expanded),'baseline',len(base))
if __name__=='__main__':main(Path(sys.argv[1]),Path(sys.argv[2]) if len(sys.argv)>2 else None,'--record' in sys.argv)
