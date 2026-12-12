"""Pin the reviewed text. Optional comparison against local copies of five public pages.
Uses only local files. See GROUNDS.md for names and source links."""
import csv, html, json, re, subprocess, sys
from pathlib import Path
from collections import Counter
from rules import save, digest

ACT='Z2200000178'
ORDER='V2300031976'
PIN=Path('tools/insolvency_hashes.json')

def compact(t):
    return ''.join(t.replace('\\','').replace('«','"').replace('»','"').split())

def portal(t):
    return t.replace('электронного','цифрового').replace('электрондық','цифрлық')

def evidence(law,lex):
    with open('results/source_index.csv') as f:
        other=Path(next(r['file'] for r in csv.DictReader(f) if r['act']==ACT)).parent
    data=[]
    def read(lang,y,act):
        path=Path('ru/zakony' if lang=='ru' else 'kk/zandar')/str(y)/(act+'.md')
        return path.as_posix(),(law/path).read_text().splitlines()
    for lang in ['ru','kk']:
        ru=lang=='ru'
        file,ls=read(lang,2022,ACT)
        for art,lo,hi in [(1,59,61),(3,81,81),(5,105,127),(6,133,153),(16,449,453),
                          (17,459,461 if ru else 459),(18,485 if ru else 483,505 if ru else 503)]:
            second=(other/f'статья-{art:03}.md') if ru and art!=1 else None
            if second:mirror=list(map(compact,(lex/second).read_text().splitlines()))
            for n in range(lo,hi+1,2):
                v=ls[n-1]
                assert v and not v.startswith(('>','#'))
                b=None
                if second:
                    assert mirror.count(compact(v))==1,(art,n)
                    b=mirror.index(compact(v))+1
                data.append(['law',lang,file,n,str(art),digest(v),str(second or ''),b or ''])
        for k,(year,act,coords) in enumerate([
                (2024,'Z2400000097',[2316,2322] if ru else [2321,2327]),
                (2025,'Z2500000205',[2877,2881] if ru else [2883,2887]),
                (2026,'Z2600000259',[6495,6503] if ru else [6499,6507]),
                (2025,'Z2500000239',[79,87])]):
            name,raw=read(lang,year,act)
            for i,n in enumerate(coords):
                t=raw[n-1];assert t
                data.append([('edit97','edit205','edit259','budget')[k],lang,name,n,
                             ('18','18','1' if i==0 else '17','7')[k],digest(t),'',''])
            first,last=[raw[n-1] for n in coords]
            if k==0:
                assert '1)' in first and '1), 2)' in last
                assert compact(ls[496 if ru else 494]) in compact(last)
            if k==1:
                assert compact(ls[488 if ru else 486]) in compact(last)
                assert compact(portal(ls[486 if ru else 484])) in compact(portal(first))
            if k==2:
                assert 'ломбард' in first
                if ru:assert compact(ls[460]) in compact(portal(last))
            if k==3:assert '2026' in first and '4325' in compact(last)
    return data

def paras(t):
    return [' '.join(html.unescape(re.sub('<[^>]*>',' ',v)).split()) for v in
            re.findall('<(?:p|h[1-5])(?: [^>]*)?>(.*?)</(?:p|h[1-5])>',t,re.I|re.S)]

def official(law,base,records):
    stats=Counter();external=[]
    for lang,ext in [('ru','rus'),('kk','kaz')]:
        t=(base/f'{ACT}-{ext}.html').read_text()
        pages=list(map(compact,paras(t)))
        for kind,l,file,no,article,h,*_ in records:
            if l!=lang or kind not in ['law','edit259']:continue
            if kind=='edit259' and article!='17':continue
            p=(law/file).read_text().splitlines()[no-1]
            assert digest(p)==h
            check=p;status='literal'
            if kind=='edit259':
                check=p.removesuffix('";').removeprefix('"')
                if lang=='ru':check=portal(check)
                status='duration-amendment'
            elif lang=='kk' and no==59:
                words='микроқаржылық қызметті жүзеге асыратын ұйымдардың'
                assert words in p
                check=p.replace(words,words+' (ломбардтарды қоспағанда)',1)
                status='pawnshop-amendment'
            elif lang=='kk' and no in [449,459,485,497]:
                check=portal(p);status='portal-wording'
            assert compact(check) in pages,(kind,lang,no,check[:60])
            stats[status]+=1
        parts=paras((base/f'{ORDER}-{ext}.html').read_text())
        for i,key in [(31,'basis'),(42,'exception'),(55,'publication'),(57,'duration'),(121,'grounds')]:
            v=parts[i+(0 if lang=='ru' else 3)]
            external.append([ORDER,lang,key,digest(v)])
    kgd=html.unescape((base/'kgd-236736.html').read_text())
    facts=[compact(re.sub(r'<[^>]+>',' ',v)) for v in re.findall('<li[^>]*>(.*?)</li>',kgd,re.S)]
    cited=[v for v in facts if '1600МРП' in v and '2026' in v and '6920200тенге' in v]
    assert len(cited)==1
    external.append(['236736','ru','notice',digest(cited[0])])
    return external,dict(stats)

def export():
    data={k:[] for k in ['stage','end','outcome','service','months','choice']}
    for s in subprocess.check_output(['lake','env','lean','--run','tools/ExportGrounds.lean'],text=True).splitlines():
        k,*v=s.split(',')
        if k=='params':data[k]=list(map(int,v))
        else:data[k].append(v[0] if len(v)==1 else v)
    assert [len(v) for v in data.values()]==[1536,64,6,12,8,9,3]
    assert data['params']==[4325,6920000,6920200]
    return data

def main(law,lex,base=None):
    records=evidence(law,lex)
    pinned=json.loads(PIN.read_text())
    if records!=pinned['sources']:raise ValueError('Insolvency excerpt changed')
    if base:
        external,stats=official(law,base,records)
        if external!=pinned['external'] or stats!=pinned['matches']:raise ValueError('Web evidence changed')
        print('Five saved pages verified',stats)
        return
    save('insolvency_sources','role lang file line article sha256 mirror second',records)
    data=export()
    Path('results/insolvency.json').write_text(json.dumps(data,indent=1)+'\n')
    print('Insolvency:',len(records),'rows;',sum(bool(x[-1]) for x in records),'mirror matches;',
          len(data['stage']),'filing cases')
if __name__=='__main__':
    if not __debug__:raise RuntimeError('Enable assertions')
    main(*map(Path,sys.argv[1:]))
