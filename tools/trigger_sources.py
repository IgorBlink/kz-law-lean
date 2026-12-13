"""Audit source hashes and two versions of the microfinance reference.
Optionally replay the archived public pages in addition to the offline pins.
"""
import sys, subprocess, csv, hashlib, re, html, itertools
from percentage_sources import blocks
from pathlib import Path
C='K1500000377';E='Z040000588_';M='Z1200000056';F='Z030000474_';B='Z2600000259';H='Z1500000405'
L='K1500000414'
checks={L:[(1223,1295),(1225,1297),(1255,1327),(1279,1351),(1281,1353),(1305,1381),(1307,1383)],
 C:[(4049,3991),(4051,3993),(4057,3999),(4063,4005),(4065,4007),(4105,4047),(4111,4053),(4113,4055)],
 E:[(1405,1354),(1413,1362),(1765,1690),(1829,1750)],
 M:[(929,929),(947,947),(975,975),(977,977),(979,979),(981,981),(983,983),(985,985),(989,989)],
 F:[(472,436),(620,580),(640,600)], B:[(4205,4205),(4207,4207),(4227,4227)],
 H:[(315,309),(351,345),(975,961)]}
A='Z2600000352'
def normalize(t):
 return ' '.join(t.lstrip('#> ').replace('\\','').replace('&quot;','"').replace('i','і').replace('\u200b','').split())

from catalog import verify,LAW
from age_sources import open_rows
from collections import defaultdict

def audit(law,pages):
    verify(law,LAW)
    locations=[]
    pins=[] if pages else open_rows('trigger_sources')
    for pos,(lang,code) in enumerate([('ru','rus'),('kk','kaz')]):
        ru=lang=='ru'
        files={a:next((law/lang).rglob(a+'.md')) for a in checks}
        archives={a:f.read_text().splitlines() for a,f in files.items()}
        sections={a:list(blocks(pages,a,code)) for a in [*checks,A]} if pages else {}
        def add(a,n,section,idx,z,t):
            locations.append([a,code,str(n) if n else '',section,str(idx),z,
                hashlib.sha256(t.encode()).hexdigest(),'https://old.adilet.zan.kz/'+code+'/docs/'+a+('#'+z if z else '')])
        for a,ls in checks.items():
            last=-1
            for pair in ls:
                n=pair[pos]
                t=normalize(archives[a][n-1])
                if not pages:
                    row=pins[len(locations)]
                    add(a,n,row['source'],row['position'],row['anchor'],t)
                    continue
                if (a,n) in [(E,1829),(E,1750),(H,351),(H,345)]:
                    lines=(pages/(a+'-'+code+'.html')).read_text().splitlines()
                    (j,s),=[(j,s) for j,s in enumerate(lines,1) if t==normalize(html.unescape(re.sub('<[^>]+>','',s)))]
                    assert 'class="note"' in s and ('01.07.2023' if a==E else '01.01.2024') in t
                    z=re.search('name="([^"]+)"',s)
                    add(a,n,'htmlLine',j,z[1] if z else '',t)
                    continue
                matches=[(j,z) for j,(_,z,u) in enumerate(sections[a]) if normalize(u)==t and j>last]
                if a==C and n==3993:matches=[m for m in matches if m[0]==last+1]
                (j,z),=matches
                last=j
                add(a,n,'block',j,z,t)
        consent=['с согласия работника','с письменного согласия','без его согласия','Не требует согласия','без согласия работника'] if ru else [
            'келісімімен','жазбаша','келісімінсіз','келісімі','келісімінсіз']
        for i,term in zip([0,2,3,5,6],consent,strict=True):assert term in archives[L][checks[L][i][pos]-1]
        old=normalize(archives[M][948])
        assert old==normalize(archives[B][4226])
        assert [int(m[1]) for t in archives[M][929:988] if (m:=re.match(r'^(\d+)\. ',normalize(t)))]==list(range(1,9))
        assert ('пункте 9 настоящей статьи' if ru else '9-4-бабының 9-тармағында') in old
        add(M,949,'archive',949,'',old)
        owner,edit=(255,287)
        if not pages:
            header='20. В Закон Республики Казахстан от 26 ноября 2012 года "О микрофинансовой деятельности":' if ru else '20. "Микроқаржылық қызмет туралы" 2012 жылғы 26 қарашадағы Қазақстан Республикасының Заңына:'
            operation='8) в части второй пункта 5 статьи 14 цифру "9" заменить цифрой "7";' if ru else (
                '8) 14-баптың 5-тармағының екінші бөлігіндегі "9-тармағында" деген сөздер "7-тармағында" деген сөздермен ауыстырылсын;')
            sections[A]={owner:('p','z251' if ru else 'z254',header),edit:('p','z283' if ru else 'z286',operation)}
        for n in [owner,edit]:
            _,z,t=sections[A][n]
            add(A,None,'block',n,z,normalize(t))
        assert sections[A][owner][2].startswith('20. ') and '2012' in sections[A][owner][2]
        assert sections[A][edit][2]==('8) в части второй пункта 5 статьи 14 цифру "9" заменить цифрой "7";' if ru else
          '8) 14-баптың 5-тармағының екінші бөлігіндегі "9-тармағында" деген сөздер "7-тармағында" деген сөздермен ауыстырылсын;')
        before,after=('пункте 9 настоящей статьи','пункте 7 настоящей статьи') if ru else ('9-4-бабының 9-тармағында','9-4-бабының 7-тармағында')
        n=439 if ru else 436
        if not pages:sections[M]={n-1:('p','',archives[M][946]),n:('p','z3659' if ru else '',old.replace(before,after))}
        assert normalize(sections[M][n-1][2])==normalize(archives[M][946])
        _,z,t=sections[M][n]
        assert old.count(before)==1 and old.replace(before,after)==normalize(t)
        add(M,None,'consolidated',n,z,normalize(t))
        assert ('трех лет' if ru else 'үш жыл') in archives[M][976]
        assert all(('двух лет' if ru else 'екі жыл') in archives[M][i] for i in (978,980))
        assert ('не требуется' if ru else 'талап етілмейді') in archives[M][982]
        assert ('девяносто' if ru else 'тоқсан') in archives[F][619 if ru else 579]
    return locations

def review():
    groups=open_rows('grouped')
    result=[];hits=defaultdict(list)
    for d in open_rows('grouped_targets'):
        if d['firstSeen']!='1' or d['status']=='live':continue
        r=groups[int(d['group'])]
        category={'925':'parent candidate','928':'parent candidate','929':'parent candidate',
          '6641':'excluded articles','7481':'exclusion note','7483':'exclusion note',
          '8304':'amended number and different scope','8945':'expiry note'}.get(r['id'],'check timing')
        assert (category=='check timing')==(r['transition']=='1')
        if r['transition']=='0':hits[r['id']].append((d['article'],d['path']))
        result.append([r['act'],r['article'],r['path'],r['index'],r['line'],r['id'],d['article'],d['path'],
            d['status'],category,'../docs/index.html#citationGroup/'+r['id']])
    assert len(result)==27
    assert hits=={'925':[('272','0/3')],'928':[('272','0/6')],'929':[('272','0/7')],
        '6641':[('55-1','1'),('55-4','1/4'),('55-4','2/7')],'7481':[('12','4')],'7483':[('12','4')],
        '8304':[('14','9')],'8945':[('14','2/10')]}
    return result

if __name__=='__main__':
    rows=audit(Path(sys.argv[1]),Path(sys.argv[2]) if len(sys.argv)>2 else None)
    for name,head,items in [('trigger_sources','act language archiveLine source position anchor normalizedSHA256 page',rows),
        ('grouped_followup','act article path index line group targetArticle targetPath status initialReview viewer',review())]:
        f=Path('results',name+'.csv')
        if '--record' in sys.argv and not f.exists():
            with f.open('x',newline='') as stream:
                w=csv.writer(stream,lineterminator='\n');w.writerow(head.split());w.writerows(items)
        with f.open() as stream:assert list(csv.reader(stream))==[head.split()]+items
    result=subprocess.check_output(['lake','env','lean','--run','tools/ExportGroupReview.lean'],text=True).splitlines()
    assert len(result)==2178
    for output,(b,o,r,y,m) in zip(result,itertools.product(range(2),range(3),range(3),range(11),range(11)),strict=True):
        meets=(y>=3 and m>=1) if r==0 else y>=2
        assert output==('?' if not b or m>y else 'E' if o else 'Y' if meets else 'N')
    print(len(rows),'locations, 27 links, 2178 input combinations checked.')
