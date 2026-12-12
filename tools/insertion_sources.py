"""Review six numbering warnings in both languages, excluding no evidence on mismatch."""
from pathlib import Path
import html,json,re,sys
from insertions import original,ITEM
from rules import digest
from catalog import write,verify,LAW
from age_sources import open_rows
from percentage_sources import blocks

PIN=Path('tools/insertion_evidence.json')
# Each location pair is (first physical line, first Adilet paragraph index).
GROUPS=[
 ('power','Z1200000025',(541,12),(529,8),8),
 ('remove','Z1500000394',(829,410),(825,408),6),
 ('trade','Z1500000364',(301,146),(299,145),36),
 ('sunset','Z1500000364',(751,369),(753,368),4),
 ('degree','Z1500000398',(1563,777),(1561,776),4),
 ('title','Z1200000561',(125,50),(127,52),1),
 ('agency','Z1700000127',(2861,1427),(2863,1428),2),
 ('officer','K1400000235',(15713,7036),(15517,7051),1),
 ('deposit','Z1900000249',(409,210),(409,210),2),
 ('definitions','Z020000284_',(39,13),(34,13),2),
 ('cargo','Z020000284_',(2387,1034),(2290,1045),8),
 ('pool','Z2200000138',(851,422),(855,423),3),
 ('insurer','Z000000126_',(149,62),(148,64),1),
]
CASES=['power','trade','degree','agency','deposit','pool']
TARGETS=['Z040000588_','Z040000544_','Z1200000561','K1400000235','Z020000284_','Z000000126_']

def strip(t):
    return original(t.strip().lstrip('># ').replace('\u200b',''))

def normhtml(t):
    return strip(html.unescape(re.sub('<[^>]*>','',t)))

def power_lines(raw,group):
    # This edition uses br elements with anchors on separate lines. Require
    # one complete ordered block, including every intervening nonempty line.
    rows=[];anchor=''
    for line in raw.splitlines():
        if match:=re.search(r'<a name="(z\d+)">',line):anchor=match[1]
        text=normhtml(line)
        if text:rows.append((anchor,text))
    start,=[i for i,(_,text) in enumerate(rows) if text==group[0] and
            [s for _,s in rows[i:i+len(group)]]==group]
    return rows[start:start+len(group)]

def gather(law,pages):
    files={(k,p.stem):p for k in ('ru','kk') for p in (law/k).rglob('*.md')}
    rows=[];phrases={}
    for name,a,rus,kaz,count in GROUPS:
        for lang,k,(line,start) in [('rus','ru',rus),('kaz','kk',kaz)]:
            file=files[k,a]
            lines=file.read_text().splitlines()
            group=[strip(lines[line-1+2*i]) for i in range(count)]
            if pages:
                raw=(pages/f'{a}-{lang}.html').read_text()
                page=list(blocks(pages,a,lang))
                if name=='power':power=power_lines(raw,group)
            for idx,s in enumerate(group):
                anchor=''
                if pages:
                    if name=='trade' and idx==20:
                        # Repeal notice falls outside the p elements.
                        anchor='z122' if lang=='rus' else 'z193'
                        t,=[normhtml(v) for v in raw.splitlines() if f'name="{anchor}"' in v and '2-3.' in v]
                    elif name=='power':
                        anchor,t=power[idx]
                    else:
                        j=start+idx-int(name=='trade' and idx>20)
                        _,anchor,t=page[j]
                        t=strip(t)
                    assert s==t,(name,lang,idx,s[:54],t[:54])
                rows.append(dict(section=name,act=a,language=lang,offset=idx,line=line+idx*2,
                                 file=str(file.relative_to(law)),anchor=anchor,sha256=digest(s)))
            phrases[name,lang]=group
    return rows,phrases

def labels(row):
    return re.findall(r'(?<![\w-])(\d+(?:-\d+)*)\)',row)

def numbered(rows):
    return [ITEM.match(s.lstrip('"'))[1] for s in rows]

def audit(phrases):
    out=[]
    for lang in ('rus','kaz'):
        part={name:t for (name,l),t in phrases.items() if l==lang}
        p=part['power'];m=part['remove'];t=part['trade'];b=part['sunset']
        assert labels(p[3])==['16','17','18','19','20','21','22']
        assert numbered(p[4:])==['16','18','19','22']
        assert ('шестой, девятый и десятый подпункта 6)' if lang=='rus' else
                '6) тармақшаның алтыншы, тоғызыншы және оныншы') in m[5]
        assert '2012' in m[0] and '4' in m[3] and '6)' in p[0]
        assert t[0].startswith('8)') and t[20].startswith('2-3.') and '01.01.2026' in t[20]
        assert '2026' in b[-1] and '8)' in b[-1]
        for j,name in enumerate(CASES):
            group=part[name]
            if name=='power':
                request=labels(p[3]);seen=numbered(p[4:]);dest=[]
            elif name=='trade':
                request=re.findall(r'\b2-[1-7]\b',t[9])
                assert request==[f'2-{i}' for i in range(1,8)]
                seen=[s.lstrip('"').split('.')[0] for s in t[10:] if re.match(r'^"?2-\d\.',s) and s!=t[20]]
                dest=['2-3']
            else:
                request=labels(group[0]);seen=numbered(group[1:])
                target=part[{'degree':'title','agency':'officer','deposit':'definitions','pool':'insurer'}[name]]
                dest=numbered(target[-1:])
            out.append(dict(id=j,case=name,language=lang,requested=' '.join(request),printed=' '.join(seen),
                            destination=' '.join(dest)))
        for name,dest in [('deposit','definitions'),('pool','insurer')]:
            quote=part[name][1][1:-2]
            assert quote.partition(') ')[2]==part[dest][-1].partition(') ')[2]
        assert [s.split('.')[0] for s in part['cargo'][1:] if re.match(r'^\d+\.',s)]==list('12345')
    return out

def main(law,pages=None,record=False):
    verify(law,LAW)
    rows,text=gather(law,pages)
    labels=audit(text)
    if record:
        if not pages:raise ValueError('Adilet pages required for recording')
        PIN.write_text(json.dumps(rows,indent=1)+'\n')
    pins=json.loads(PIN.read_text())
    if not pages:
        for r,s in zip(rows,pins,strict=True):r['anchor']=s['anchor']
    if rows!=pins:raise ValueError('Check the archival edition and the Adilet anchors before proceeding')
    checks=open_rows('number_checks')
    assert len(checks)==len(CASES)
    for i,c in enumerate(checks):
        assert c['target']==TARGETS[i]
        assert any(r['act']==c['source'] and r['language']=='rus' and r['section']==CASES[i] and
                   r['line']==int(c['command']) for r in rows)
    write('insertion_sources',rows)
    write('insertion_labels',labels)
    print('Pinned',len(rows),'source lines and replayed',len(checks),'numbering reviews in two languages')
if __name__=='__main__':main(Path(sys.argv[1]),Path(sys.argv[2]) if len(sys.argv)>2 else None,'--record' in sys.argv)
