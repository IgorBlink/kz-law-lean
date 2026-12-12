"""Check opposing modal predicates and reconcile every matching Tax Code
line with both language snapshots, including formula terms ending in ';'."""
from pathlib import Path
import json,re,sys
from collections import defaultdict
from percentage_sources import blocks
from rules import physical,digest
from age_sources import open_rows
from catalog import verify,LAW,write

ACT='K2500000214'
PINS=Path('tools/signed_vat_evidence.json')
# Explicit paragraph offsets disambiguate repeated formula definitions.
PAIRS=[
 ('237','6','Adjusted annual income',8285,4123,8277,4122),
 ('257','10','Adjusted deductions',8967,4452,8959,4451),
 ('350','4','Post-declaration advances',12514,6256,12502,6253),
 ('484','8','Adjusted VAT for offset',16791,8391,16779,8388),
 ('486','2','Adjusted VAT for offset',16823,8407,16811,8404)]
TERMS=['Proportional method','Proportional formula','Creditable VAT','Adjusted VAT',
       'Taxable turnover','Total turnover','Separate accounting','No sales','Disallowed VAT',
       'Difference formula','Disallowed VAT','Adjusted VAT','Creditable VAT','Treatment under Article 259']
PAIRS.extend(('488',str(1 if i<8 else 2),s,16871+i*2,8427+i,16859+i*2,8424+i)
             for i,s in enumerate(TERMS))
PAIRS.extend([
 ('489','2','Creditable VAT',16915,8449,16903,8446),
 ('489','2','Adjusted VAT',16917,8450,16905,8447),
 ('489','2','Disallowed VAT',16923,8453,16911,8450),
 ('490','2','Creditable VAT 1',17023,8503,17011,8500),
 ('490','2','Adjusted VAT',17025,8504,17013,8501),
 ('490','2','Creditable VAT 2',17031,8507,17019,8504),
 ('547','2','Adjusted tax base',18819,9502,18807,9499)])

def compare(rows):
    buckets=defaultdict(list)
    for r in rows:buckets[r['actionHash']].append(r)
    return [dict(negative=r['id'],positive=s['id'],actionHash=h,
                 sameLead=int(r['leadHash']==s['leadHash']),sameAct=int(r['act']==s['act']))
            for h,group in buckets.items() for r in group if r['force']=='barAct'
            for s in group if s['force']=='mayAct']

def main(law,pages=None,record=False):
    verify(law,LAW)
    if record and not pages:raise ValueError('Recording needs original pages')
    rows=open_rows('modal_predicates');opposites=compare(rows)
    write('modal_opposites',opposites)
    byLine={int(r['line']):r for r in rows+open_rows('modal_review')
            if r['act']==ACT and int(r['line'])>0}
    pins=[] if record else json.loads(PINS.read_text())
    out=[];events=defaultdict(dict)
    for lang,folder in [('rus','ru/kodeksy'),('kaz','kk/kodekster')]:
        path=Path(folder,ACT+'.md')
        src=dict(physical(law/path)[1])
        if pages:official=list(blocks(pages,ACT,lang))
        if lang=='rus':
            lines={i for i,t in src.items() if 'иметь отрицательное значение' in t}
        for j,(art,p,name,r,ri,k,ki) in enumerate(PAIRS):
            line,i=(r,ri) if lang=='rus' else (k,ki)
            text=' '.join(src[line].split())
            if pages:
                tag,z,other=official[i]
                assert tag=='p' and z and text==other,(i,text[:50],other[:50])
            else:z=pins[len(out)]['anchor']
            force='context'
            if r in lines:
                if lang=='rus':
                    m,=re.finditer(r'\b(не )?мо(?:жет|гут) иметь отрицательное значение[.;]$',text)
                    force='barAct' if m[1] else 'mayAct'
                    bound=byLine[r]
                    assert (art,p,force)==(bound['article'],bound['path'],bound['force'])
                else:
                    assert 'теріс' in text
                    if text.endswith('бола алмайды.'):force='barAct'
                    elif re.search(r'болуы мүмкін[.;]$',text):force='mayAct'
                    else:raise ValueError(text[-65:])
                events[lang][r]=force
            out.append(dict(id=j,language=lang,article=art,path=p,label=name,force=force,
                file=path.as_posix(),line=line,anchor=z,sha256=digest(text),
                predicate=byLine[r].get('id','') if r in lines else ''))
    assert set(events['rus'])==lines and events['rus']==events['kaz']
    if record:PINS.write_text(json.dumps(out,indent=1)+'\n')
    elif pins!=out:raise ValueError('Source mismatch in signed amounts')
    write('signed_vat_sources',out)
    print('Opposite pairs',len(opposites),'including same lead',sum(r['sameLead'] for r in opposites),
          'Tax Code signs',len(lines),'bilingual paragraphs',len(out))

if __name__=='__main__':main(Path(sys.argv[1]),Path(sys.argv[2]) if len(sys.argv)>2 else None,'--record' in sys.argv)
