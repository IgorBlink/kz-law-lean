"""Check paired source paragraphs without publishing saved pages."""
import json,re,sys
from pathlib import Path
from catalog import verify,write,LAW
from percentage_sources import blocks
from rules import physical,digest
from parallel import normal
from age_sources import open_rows

PIN=Path('tools/modal_evidence.json')
M='Z060000163_'
V='Z1800000133'
# Each pair gives a physical line and a page paragraph offset. Fallback
# anchors point to the nearest parent when an unnumbered paragraph lacks one.
SITES=[
 ('organ',M,'17','1/2',(334,146),(332,146)),
 ('chair',M,'19','2',(398,177),(396,177)),
 ('outsider',M,'19','2',(400,178),(398,178)),
 ('board',M,'19','3',(402,179),(400,179)),
 ('vote',M,'19','5',(408,182),(406,182)),
 ('audit',M,'20','3',(418,187),(416,187)),
 ('expert',V,'12','2',(309,134),(311,134)),
 ('member',V,'24','4',(737,332),(739,332)),
 ('commission',V,'24','4',(739,333),(741,333)),
 ('council','Z1500000383','9','5',(287,120),(279,121)),
 ('academy','Z2400000103','15','21',(565,305),(561,305))]

def verify_sources(law,pages=None,record=False):
    paths={(lang,p.stem):p for lang in ('ru','kk') for p in (law/lang).rglob('*.md')}
    files={};web={};out=[];seen={}
    if record and not pages:raise ValueError('Need the original Adilet pages')
    pinned=[] if record else json.loads(PIN.read_text())
    records={(r['act'],r['article'],r['path'],r['line']):r for r in open_rows('modal_predicates')}
    for section,a,n,p,ru,kk in SITES:
        for lang,code,(line,i) in [('rus','ru',ru),('kaz','kk',kk)]:
            f=paths[code,a]
            if f not in files:files[f]=dict(physical(f)[1])
            text=normal(files[f][line])
            seen[section,code]=text.lower().replace('i','і')
            if pages:
                if f not in web:web[f]=list(blocks(pages,a,lang))
                tag,anchor,ref=web[f][i]
                assert tag=='p' and text==ref,(a,lang,i,text[:60],ref[:60])
                if not anchor:
                    assert section in ['organ','outsider']
                    anchor=web[f][144 if section=='organ' else 177][1]
                assert anchor
            else:anchor=pinned[len(out)]['anchor']
            r=records.get((a,n,p,str(ru[0])))
            if section in ('outsider','audit','commission','expert'):
                assert r and r['force']==('mayOmit' if section=='outsider' else 'barAct')
                if code=='ru':assert r['sha256']==digest(files[f][line])
            out.append(dict(section=section,act=a,article=n,path=p,language=lang,
               line=line,file=f.relative_to(law).as_posix(),anchor=anchor,sha256=digest(text),
               predicate=r['id'] if r else ''))
    assert 'может не являться' in seen['outsider','ru'] and 'болмауы да мүмкін' in seen['outsider','kk']
    assert 'не может являться' in seen['audit','ru'] and 'бола алмайды' in seen['audit','kk']
    for name in ('expert','commission'):
        assert 'не может быть избрано' in seen[name,'ru'] and 'два раза подряд' in seen[name,'ru']
        assert 'қатарынан екі рет ' in seen[name,'kk'] and 'сайлана алмайды' in seen[name,'kk']
    for name in ('council','academy'):
        assert 'не более двух раз подряд' in seen[name,'ru']
        assert 'қатарынан екі реттен артық' in seen[name,'kk']
        assert ('переизбираться' in seen[name,'ru'])==('қайта сайлана' in seen[name,'kk'])==(name=='academy')
    if record:PIN.write_text(json.dumps(out,indent=1)+'\n')
    elif out!=pinned:raise ValueError('Source evidence changed. Review the passages.')
    write('modal_sources',out)
    print('Verified',len(out),'bilingual source lines from',len(files),'files')
if __name__=='__main__':
    law=Path(sys.argv[1]);verify(law,LAW)
    verify_sources(law,Path(sys.argv[2]) if len(sys.argv)>2 else None,'--record' in sys.argv)
