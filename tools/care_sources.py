"""Trace the definition and amendment readings to both archived languages.
Optional Adilet pages and the publication register are checked independently."""
import csv, html, json, re, sys
from datetime import date,timedelta
from pathlib import Path
from catalog import LAW, verify, write
from percentage_sources import blocks
from rules import digest
FAMILY='K1100000518'
ACT='Z020000345_'
EDIT='Z2500000236'
PAPER='https://www.zanorda.kz/ru/content/218154-z2500000236'
FIXTURE=Path('tools/care_evidence.json')
FAM=[57,63,89]
NAMES=[38,40,54,56,58]
PARAS=[698,700,702,*range(704,721,2),726,728,734,742,748]
CMD=[511,*range(519,534,2)]

def normalize(s):return ' '.join(s.replace('\\','').split())

def record(pages):
    raw=html.unescape((pages/'236-registry.html').read_text())
    s=' '.join(re.sub('<[^>]*>',' ',raw).split())
    assert 'Z2500000236' in s and '№235 (32215) 05.12.2025' in s and '№235 (30613) 05.12.2025' in s
    records={'publication':dict(source=PAPER,date='2025-12-05',ru='235 (30613)',kk='235 (32215)')}
    for lang in ['rus','kaz']:
        def add(x,tag):
            records[lang+' '+tag]=dict(anchor=x[1],sha=digest(x[2]))
        acts=list(blocks(pages,ACT,lang))
        fam=list(blocks(pages,FAMILY,lang))
        edit=list(blocks(pages,EDIT,lang))
        for n,i in zip(FAM,([21,24,37] if lang=='rus' else [20,23,36]),strict=True):
            add(fam[i],'family '+str(n))
        for n,i in zip(NAMES,([14,15,22,23,24] if lang=='rus' else [15,16,23,24,25]),strict=True):
            add(acts[i],'name '+str(n))
        start,=[i for i,(_,a,t) in enumerate(acts) if t in ('Статья 28-2. Наставничество','28-2-бап. Тәлімгерлік')]
        for i,n in enumerate(PARAS,1):add(acts[start+i],'clause '+str(n))
        assert acts[start+18][2].startswith('4.')
        for i,n in zip([251,*range(255,263)],CMD,strict=True):add(edit[i],'edit '+str(n))
    return records

def main(root,pages=None):
    verify(root,LAW)
    facts=json.loads(FIXTURE.read_text())
    if pages:
        assert record(pages)==facts
        print('Matched all 68 Adilet passages and both newspaper dates')
    with open('results/catalog.csv') as f:catalog={r['id']:r for r in csv.DictReader(f)}
    with open('results/publication.csv') as f:
        im,=[r for r in csv.DictReader(f) if r['act']==EDIT]
    assert im['bank']=='2025-12-08' and not im['ru'] and not im['kk']
    assert date.fromisoformat(facts['publication']['date'])+timedelta(days=61)==date(2026,2,4)
    rows=[]
    for code,lang in [('ru','rus'),('kk','kaz')]:
        ru=code=='ru'
        assert catalog[ACT][code+'_date']=='2026-03-05'
        paths={a:next((root/code).rglob(a+'.md')) for a in (ACT,FAMILY,EDIT)}
        texts={a:['']+[normalize(t) for t in p.read_text().splitlines()] for a,p in paths.items()}
        edit=texts[EDIT]
        def add(a,n,tag,kind='same',patched=None):
            s=texts[a][n]
            key=lang+' '+tag
            e=facts.get(key)
            if e:
                assert digest(patched or s)==e['sha'],(lang,n,tag)
            rows.append(dict(act=a,lang=code,file=paths[a].relative_to(root).as_posix(),
                             line=n,reading=tag,state=kind,original=digest(s),later=e['sha'] if e else '',
                             anchor=e['anchor'] if e else ''))
        for n in FAM:add(FAMILY,n,'family '+str(n))
        for n in NAMES:add(ACT,n if ru else n-2,'name '+str(n))
        for n in CMD:add(EDIT,n,'edit '+str(n))
        assert edit[511].startswith('7. ') and '28-2' in edit[519]
        assert '13)' in edit[531] and '12)' in edit[533]
        if ru:
            assert 'шестидесяти календарных дней' in edit[1141]
            exceptions=' '.join(edit[1143:1150])
            assert 'подпунктов 1), 4), 5) и 6) пункта 7,' in exceptions
            assert len(re.findall(r'пункта 7\b',exceptions))==1
            assert 'не имеющее гражданства Республики Казахстан и не достигшее совершеннолетия' in texts[ACT][704]
            assert 'совершеннолетний гражданин Республики Казахстан' in texts[ACT][58]
            assert 'нуждающийся в обеспечении' in texts[FAMILY][57] and 'нуждающийся' not in texts[ACT][38]
            for n in range(1141,1150,2):add(EDIT,n,'commencement '+str(n),'archive')
        else:
            assert 'азаматтығы жоқ және кәмелетке толмаған' in texts[ACT][702]
            assert 'кәмелетке толған азаматы' in texts[ACT][56]
        for j,n in enumerate(PARAS,1):
            raw=n if ru else (694+2*j if j<=15 else 728 if j==16 else 730)
            tag='clause '+str(n)
            if n in (726,734):
                amended=edit[525 if n==726 else 529].removeprefix('"').removesuffix('";')
                if not ru:assert amended==texts[ACT][raw]
                add(ACT,raw,tag,'replaced' if ru else 'same',amended)
            elif ru and n==748:
                before,after=re.findall(r'"([^"]+)"',edit[533])
                assert texts[ACT][raw].count(before)==1
                add(ACT,raw,tag,'replaced',texts[ACT][raw].replace(before,' '+after))
            else:add(ACT,raw,tag)
        if ru:assert texts[ACT][740].startswith('13)') and '236-VIII' in texts[ACT][738]
        else:assert '13) алып тасталды' in texts[ACT][726] and '236-VIII' in texts[ACT][726]
        add(ACT,740 if ru else 726,'former 13','deleted' if ru else 'deletion-note')
    write('care_sources',rows)
    print('Child definitions and amendments',len(rows),'source rows')
if __name__=='__main__':main(*map(Path,sys.argv[1:]))
