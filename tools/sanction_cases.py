"""Pin the two language versions independently. Never project one edition
onto the other. Check the reviewed numeric phrases before exporting Lean."""
from pathlib import Path
import csv,json,sys,subprocess
from collections import Counter
from sanctions import A,C
from rules import save,digest

RANGES=[
    (A,'44','1',455,457,437,439),(A,'44','2',493,499,479,485),(A,'44','3',505,505,487,487),
    (A,'65','1',891,891,873,873),(A,'66','1',897,899,879,881),
    (A,'239','3',4757,4759,4695,4697),(A,'239','4',4761,4763,4699,4701),
    (A,'239','note',4769,4769,4707,4707),(A,'402','4',8093,8095,8007,8009),
    (A,'517','3',10735,10747,10593,10605),(A,'517','4',10749,10751,10607,10609),
    (A,'571','6',11477,11479,11333,11335),(A,'571','9',11489,11491,11345,11347),
    (A,'623','',12453,12469,12301,12317),(C,'56','2-4',937,949,897,909),
    (C,'179','4',3329,3331,3263,3265),(C,'293','2',5777,5787,5675,5685)]

def evidence(law):
    for a,n,p,lo,hi,b,e in RANGES:
        for lang,loc,i,j in [('ru','ru/kodeksy',lo,hi),('kk','kk/kodekster',b,e)]:
            path=f'{loc}/{a}.md'
            raw=(law/path).read_text().splitlines()[i-1:j]
            assert len(raw)==j-i+1 and raw[0] and raw[-1]
            body='\n'.join(s.replace('\\','') for s in raw if s.strip())
            if p and p!='note':assert body.startswith(p.split('-')[0]+'. ')
            if n=='402':
                assert ('штраф' not in body and 'пятидесяти' in body) if lang=='ru' else 'елу айлық' in body and 'айыппұл' in body
            if n=='571' and p=='6':
                if lang=='ru':
                    assert all(t in body for t in ('от одного до пяти тонн','от пяти до десяти тонн','от десяти тонн и выше'))
                else:
                    assert all(t in body for t in ('бір тоннадан бес тоннаға дейін','бес тоннадан он тоннаға дейін','он тоннадан және одан жоғары'))
                    pos=0
                    for x in ('қырық','сексен','бір жүз жиырма','екі жүз','сексен','бір жүз отыз','бір жүз сексен',
                              'екі жүз сексен','бір жүз сексен','төрт жүз сексен','жеті жүз сексен','бір мың'):
                        pos=body.index(x,pos)+len(x)
            if n=='239' and p=='4':
                assert ('до пяти процентов' in body and 'не менее ста' in body) if lang=='ru' else 'бес пайызына дейінгі' in body
            if n=='239' and p=='note':
                assert 'более ста' in body if lang=='ru' else 'жүз' in body
            yield [a,n,p,lang,path,i,j,digest('\n'.join(raw)),body]

def main(law):
    data=list(evidence(law))
    if [r[0:-1] for r in data]!=json.loads(Path('tools/sanction_hashes.json').read_text()):
        raise ValueError('Review the changes in cited sanctions')
    save('sanction_sources','act article path lang file first last hash body',data)
    result=subprocess.check_output(['lake','env','lean','--run','tools/ExportSanctions.lean'],text=True)
    cases=list(csv.reader(result.splitlines()))
    assert all(len(r)==4 for r in cases) and Counter(r[0] for r in cases)==dict(weight=104,late=48,account=240,age=103)
    save('sanction_examples','case inputs first second',cases)
    print('Sanction checks',len(data),len(cases))

if __name__=='__main__':main(Path(sys.argv[1]))
