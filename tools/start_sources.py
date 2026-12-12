"""Compare the archived source with local Adilet HTML. Store hashes only."""
from pathlib import Path
import json,html,re,sys
from age_sources import norm,open_rows
from rules import digest
from percentage_sources import blocks
from catalog import verify,LAW,write

TAX='K2500000214'
COURT='Z2200000153'
EDIT='Z2600000305'
PRINT={'Z090000165_':((547,200),(558,203),'16.07.2009','15 шілде'),
       'Z090000155_':((911,395),(938,393),'07.05.2009','8 мамыр'),
       'Z1100000401':((619,269),(619,269),'05.02.2011','8 ақпан')}
PIN=Path('tools/start_evidence.json')

def metadata(pages,a,l):
    raw=(pages/f'{a}-{l}-info.html').read_text()
    rows=[norm(html.unescape(re.sub('<[^>]*>',' ',t))) for t in re.findall(r'<tr\b[^>]*>(.*?)</tr>',raw,re.S)]
    row,=[t for t in rows if 'официальном опубликовании' in t or 'ресми түрде жариялау' in t]
    return row


def courtChecks(pages,l,rules):
    from bilingual import heading
    from rules import POINT,SUB
    from collections import defaultdict
    found=defaultdict(list);n=p=''
    for j,(_,z,t) in enumerate(blocks(pages,COURT,l)):
        t=norm(t)
        # The Russian page places the heading of article 29 inside chapter 6.
        if l=='rus' and t.startswith('Глава 6.') and 'Статья 29.' in t:t=t[t.index('Статья 29.'):]
        h=heading['ru' if l=='rus' else 'kk'].match(t)
        if h:
            n=h[1];p='';found[n,''].append((j,z,t));continue
        m=POINT.match(t)
        if m:p=m[1];found[n,p].append((j,z,t))
        sub=SUB.fullmatch(t)
        if sub:found[n,(p or '0')+'/'+sub[1]].append((j,z,t))
    body=(pages/f'{COURT}-{l}.html').read_text()
    pins=[]
    for r in rules:
        key=r['target'],r['targetPath']
        if key in WITHDRAWN:
            assert not found[key]
            z,label=WITHDRAWN[key];j=-1
            mark=body.split('name="'+z+'"></a>',1)[1].split('<br>',1)[0]
            t=norm(html.unescape(re.sub('<[^>]+>','',mark)))
            assert t.startswith(label) and '01.07.2026' in t and '305-VIII' in t
            assert ('исключен' if l=='rus' else 'алып тасталды') in t.lower() and EDIT in mark
        else:
            (j,z,t),=found[key]
        pins.append([r['id'],r['key'],j,z,digest(t)])
    return pins

WITHDRAWN={('44','4/5'):('z320','5)'),('44','4/6'):('z322','6)'),
           ('47','2/4'):('z353','4)'),('47','3'):('z357','3.')}

def targetEvidence(pages,record):
    targetFile=Path('tools/court_targets.json')
    saved={} if record else json.loads(targetFile.read_text())
    rules=[r for r in open_rows('starts') if r['act']==COURT and r['target']]
    assert len(rules)==55
    grouped={};rows=[]
    for l in ('rus','kaz'):
        pins=courtChecks(pages,l,rules) if pages else saved[l]
        grouped[l]=pins
        for x,(idx,k,j,z,sha) in zip(rules,pins,strict=True):
            assert (idx,k)==(x['id'],x['key'])
            removed=(x['target'],x['targetPath']) in WITHDRAWN
            assert (j==-1)==removed
            rows.append(dict(id=idx,article=x['target'],path=x['targetPath'],language=l,block=j,anchor=z,
                             sha256=sha,endExclusive='2026-07-01' if removed else ''))
    if record:targetFile.write_text(json.dumps(grouped,indent=1)+'\n')
    else:assert grouped==saved
    write('court_targets',rows)

def collect(law,pages=None,record=False):
    verify(law,LAW)
    if record and not pages:raise ValueError('Supply saved Adilet pages')
    saved={} if record else json.loads(PIN.read_text())
    pins={};out=[]
    for l,short in [('rus','ru'),('kaz','kk')]:
        ru=l=='rus'
        for a in [*PRINT,TAX,COURT,EDIT]:
            lines=[]
            if a!=EDIT:
                file,=(law/short).rglob(a+'.md')
                lines=[norm(t.lstrip('# ')) for t in file.read_text().splitlines()]
            web=list(blocks(pages,a,l)) if pages else []
            def check(what,line,j):
                source=lines[line-1] if line else ''
                key=f'{l}/{a}/{what}'
                if pages:
                    anchor,t=web[j][1:] if j>=0 else ('',metadata(pages,a,l))
                    t=norm(t)
                    if line:
                        if (l,a,line)==('kaz',COURT,1081):
                            assert ''.join(source.split())==''.join(t.split())
                        else:assert t==source,(key,source[:60],t[:60])
                    pin=[line,j,anchor,digest(source) if source else '',digest(t)]
                else:
                    pin=saved[key]
                    assert pin[:2]==[line,j] and pin[3]==(digest(source) if line else '')
                pins[key]=pin
                out.append(dict(act=a,language=l,role=what,line=line,block=j,anchor=pin[2],
                                archived=pin[3],adilet=pin[4]))
            if a in PRINT:
                check('start',*PRINT[a][0 if ru else 1])
                check('publication',0,-1)
                if pages:
                    info=metadata(pages,a,l)
                    assert all(x in info for x in PRINT[a][2:]) and 'Казахстанская правда' in info and 'Егемен' in info
            if a==TAX:
                for i in range(4):check('schedule'+str(i),(27942 if ru else 27939)+2*i,(17701 if ru else 17697)+i)
            if a==COURT:
                schedule=([(797,400),(949,483),(959,488),(961,489),(0,492),(967,493),(969,494),(971,495),(973,496)]
                          if ru else [(879,401),(1053,484),(1065,489),(1067,490),(1073,493),(1077,494),(1079,495),(1081,496),(1083,497)])
                for label,(line,j) in zip(['chapter','last','section','transition','added','article','base','first','second'],schedule,strict=True):
                    check(label,line,j)
                check('publication',0,-1)
                assert any(s.startswith('last_amended: '+('2025-11-13' if ru else '2026-08-18')) for s in lines)
                if pages:
                    assert metadata(pages,a,l).count('07.11.2022')==3
                    addition=web[492 if ru else 493][2]
                    assert (norm(addition) in lines)==(not ru)
                    assert [(z,t[:9]) for tag,z,t in web[488+(not ru):490+(not ru)] if tag[0]=='h']
            if a==EDIT:
                for j in [514,601,618,620,641,644,647,650,699,700,878,879,880,881]:
                    k=j+(0 if ru else 5)
                    check('amend'+str(j),0,k)
                if pages:
                    assert web[514+(not ru)*5][2].startswith('6. ')
                    assert web[699+(not ru)*5][2].startswith('30) ') and '66' in web[699+(not ru)*5][2]
                    assert norm(web[700+(not ru)*5][2])=='"'+norm(addition)+'".'
                    assert '1 июля 2026' in web[878][2] if ru else '2026 жылғы 1 шілде' in web[886][2]
                    if ru:
                        groups=re.findall(r'(?<!под)пункта (\d+)', ' '.join(t for _,_,t in web[879:882]))
                        assert '6' not in groups and set(groups)=={'1','4','8'}
    if record:PIN.write_text(json.dumps(pins,indent=1)+'\n')
    else:assert saved==pins
    targetEvidence(pages,record)
    write('start_sources',out)
    print('Start evidence',len(out),'checks',sum(bool(r['archived']) for r in out),'archive comparisons')
if __name__=='__main__':
    args=sys.argv[1:]
    collect(Path(args[0]),Path(args[1]) if len(args)>1 else None,'--record' in args)
