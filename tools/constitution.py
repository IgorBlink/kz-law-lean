"""Link both constitutional texts and the paragraph operations in Law 306.
Inputs are local archives at the two commits pinned in catalog.py."""
import csv,hashlib,json,re,sys,subprocess
from pathlib import Path
from catalog import write

PIN=Path('tools/constitution_hashes.json')
KEY='K2600000000'
HOL='Z010000267_'
EDIT='Z2600000306'

def export():
    res={'topic':[],'list':[],'date':[],'test':[]}
    for row in subprocess.check_output(['lake','env','lean','--run','tools/ExportConstitution.lean'],text=True).splitlines():
        key,*args=row.split(',')
        res[key].append(list(map(int,args)))
    assert list(map(len,res.values()))==[9,4,6,256]
    res['test']=[x for x, in res['test']]
    return res

def collect(law,lex,data):
    index={}
    with open('results/source_index.csv') as f:
        for r in csv.DictReader(f):index[r['act']]=Path(r['file']).parent
    rows=[]
    def take(src,path,lo,hi):
        text=((lex if src=='lex' else law)/path).read_text().splitlines()[lo-1:hi]
        assert len(text)==hi-lo+1
        digest=hashlib.sha256('\n'.join(text).encode()).hexdigest()
        rows.append(dict(archive=src,file=str(path),first=lo,last=hi,sha256=digest))
        return [v.replace('\\','') for v in text if v and not v.startswith(('>','#'))]
    def comp(a):return ''.join(a.split()).replace('ё','е')
    def cls(n,lang):
        path=f'{lang}/konstitutsiya/{KEY}.md'
        lines=(law/path).read_text().splitlines()
        i=lines.index('### '+('Статья '+str(n) if lang=='ru' else str(n)+'-бап'))
        end=next((j for j in range(i+1,len(lines)) if lines[j].startswith('#')),len(lines))
        while not lines[end-1]:end-=1
        return take(lang,path,i+1,end)
    def mirror(key,n):
        path=index[key]/f'статья-{n:03}.md'
        t=(lex/path).read_text().splitlines()
        end=next((i for i,x in enumerate(t) if x.startswith('Раздел:')),len(t))
        while not t[end-1]:end-=1
        return take('lex',path,1,end)[1:]
    header=take('lex',index['K950001000_']/'README.md',3,3)[0]
    assert 'Прекратила действие с 01.07.2026' in header
    old=mirror('K950001000_',39)
    assert '11, 13–15, пунктом 1 статьи 16, статьей 17, статьей 19, статьей 22, пунктом 2 статьи 26' in old[2]
    for a,p,b,q,then,now in data['topic']:
        assert (then,now)==(1,int(b not in (18,29)))
        oldPoint=mirror('K950001000_',a)
        assert any(t.startswith(f'{p}. ') for t in oldPoint)
        for lang in ['ru','kk']:
            part=cls(b,lang)
            assert any(t.startswith(f'{q}. ') for t in part),(lang,b,q)
    for n in [41,94,95,96]:
        ru=cls(n,'ru');kk=cls(n,'kk');also=mirror(KEY,n)
        assert comp(''.join(ru))==comp(''.join(also)),n
        if n==41:
            assert all([re.findall(r'\d+',v[-1])==['3','12','14','16','17','20','22','25'] for v in [ru,kk]])
        if n==94:
            assert 'с 1 июля 2026 года' in ru[0] and '2026 жылғы 1 шілдеден' in kk[0]
    assert '15 марта 2026 года' in take('ru',f'ru/konstitutsiya/{KEY}.md',11,11)[0]
    orig=take('ru',f'ru/zakony/2001/{HOL}.md',42,70)
    kaz=take('kk',f'kk/zandar/2001/{HOL}.md',38,58)
    current=mirror(HOL,3)
    amendment=take('ru',f'ru/zakony/2026/{EDIT}.md',1585,1595)
    kzAmend=take('kk',f'kk/zandar/2026/{EDIT}.md',1589,1599)
    force=take('ru',f'ru/zakony/2026/{EDIT}.md',3379,3389)
    kkForce=take('kk',f'kk/zandar/2026/{EDIT}.md',3385,3395)
    assert '1 июля 2026 года' in force[0] and '2026 жылғы 1 шілдеден' in kkForce[-1]
    assert amendment[0].startswith('26.') and 'праздниках' in amendment[0]
    assert 'в статье 3' in amendment[2] and 'четвертым' in amendment[3] and 'девятый исключить' in amendment[5]
    assert not any(re.search(r'пункт(?:а|ов)? 26\b',t) for t in force[1:])
    assert '30 августа' in orig[8] and '15 марта' in amendment[4] and '15 наурыз' in kzAmend[4]
    assert amendment[4].startswith('"') and amendment[4].endswith('";')
    insert=amendment[4][1:-2]
    def insert4(t):return t[:3]+[insert]+t[3:]
    def erase9(t):return t[:8]+t[9:]
    assert insert4(erase9(orig))==current and erase9(insert4(orig))!=current
    def dates(lines,months):
        assert len(lines)==10
        out=[0]
        for line in lines[1:]:
            match=re.search(r'(\d+)(?:-\d+)?\s+('+'|'.join(months)+')',line)
            assert match,line
            out.append(100*months[match[2]]+int(match[1]))
        return out
    months={'января':1,'марта':3,'мая':5,'июля':7,'августа':8,'декабря':12}
    assert [dates(t,months) for t in [orig,insert4(erase9(orig)),erase9(insert4(orig)),current]]==data['list']
    assert dates(kaz,{'қаңтар':1,'наурыз':3,'мамыр':5,'шілде':7,'желтоқсан':12})==data['list'][3]
    return rows

def main(law,lex):
    data=export()
    rows=collect(law,lex,data)
    if rows!=json.loads(PIN.read_text()):raise ValueError('Review source coordinates or changed constitutional text')
    write('constitution_sources',rows)
    Path('results/constitution.json').write_text(json.dumps(data,indent=1)+'\n')
    print('Constitution',len(rows),'source ranges, two edits, nine topics and',len(data['test']),'cases')
if __name__=='__main__':
    if not __debug__:raise RuntimeError('Enable assertions')
    main(*map(Path,sys.argv[1:]))
