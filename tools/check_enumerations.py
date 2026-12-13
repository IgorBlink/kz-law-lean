"""Re-read physical source lines, replay the amendment and compare all Lean probes."""
from pathlib import Path
from itertools import product,zip_longest
from collections import Counter
import sys,subprocess,re,html
from rules import digest
from age_sources import open_rows
from catalog import LAW,verify,write
from treaty_sources import flat
from definitions import split

EFFECTS=dict(zip('definition exception forbidden outside mandatory permitted power grounds qualification purpose content method member activity'.split(),
                 'term blocked breach excluded omission licensed competence ground modifier aim field means included function'.split(),strict=True))

def sources(root,rows):
    verify(root,LAW)
    files={p.stem:p for p in (root/'ru').rglob('*.md')}
    prev=None
    for r in rows:
        if r['act']!=prev:
            prev=r['act'];lines=files[prev].read_text().splitlines()
        def read(k):return lines[int(r[k])-1].strip().replace('\\','').replace('&quot;','"')
        lead=read('headLine');item=read('line')
        assert digest(lead)==r['headHash'] and digest(item)==r['itemHash'],r['id']
        assert lead.endswith(':') and r['path']==(r['parent'] or '0')+'/'+item.split(')',1)[0]
        assert int(r['line'])>int(r['headLine']) and int(r['index'])>int(r['parentIndex'])
        left,right=split(item) if r['role']=='definition' else (lead,item)
        assert (digest(left),digest(right))==(r['lhs'],r['rhs'])
        assert digest('|'.join(v for k,v in r.items() if k not in ('key','id')))==r['key']

def oil(root,page=None,record=False):
    raw=flat(html.unescape(re.sub('<[^>]*>','',page.read_text()))) if page else ''
    pins=[]
    for l,typ,total,start,add in [('ru','zakony',18,279,6305),('kk','zandar',17,295,6309)]:
        def fetch(year,a):
            f=root/l/typ/str(year)/(a+'.md')
            return f.relative_to(root).as_posix(),[s.strip().replace('\\','') for s in f.read_text().splitlines()]
        old,src=fetch(2018,'Z1800000167')
        change,edit=fetch(2026,'Z2600000259')
        end=next(i for i in range(start,len(src)) if src[i].startswith('2. '))
        items=[(i+1,src[i]) for i in range(start,end) if re.match(r'^\d+\) ',src[i])]
        assert [int(t.split(')')[0]) for _,t in items]==list(range(1,total+1))
        def pin(label,f,i,t):
            pins.append(dict(language=l,part=str(label),file=f,line=str(i),sha256=digest(t)))
        pin('lead',old,start,src[start-1])
        for j,(i,t) in enumerate(items,1):pin(j,old,i,t)
        assert edit[6234].startswith('47. ') and '18)' in edit[add-3]
        article=6291 if l=='ru' else 6295
        assert edit[article-1].startswith('2) ') and '6' in edit[article-1]
        for j in (6235,article,add-2,add):pin('edit',change,j,edit[j-1])
        new=edit[add-1][1:-2];assert new.startswith('18) ')
        if l=='ru':assert items[-1][1]==new
        else:
            assert '18)' in src[348] and '259-VIII' in src[348]
            pin('note',old,349,src[348])
            for n,i in [(15,6303),(16,6305),(17,6307)]:
                before,after=re.findall('"([^"]+)"',edit[i-1])[:2]
                prev=items[n-1][1]
                assert prev.count(before)==1
                if page:assert raw.count(flat(prev.replace(before,after)))==1,n
                pin('replace',change,i,edit[i-1])
        if page:
            assert raw.count(flat(new))==1
            assert raw.count(flat(src[start-1]))==1
            for n,(_,s) in enumerate(items,1):
                if n==4 or (l=='kk' and n>=15):continue
                assert raw.count(flat(s))==1,(l,n)
    if record:write('enumeration_sources',pins)
    else:assert pins==open_rows('enumeration_sources')
    print('Source checks',len(pins),'Adilet comparison',bool(page))

def code(pos,neg):return '?NY!'[2*int(pos)+int(neg)]
def expected(rows):
    for i,r in enumerate(rows):
        assert str(i)==r['id']
        role=r['role'];answer=''
        for s,t in product(range(4),repeat=2):
            if role=='mandatory':t=(0,2,1,3)[t]
            answer+=code(s>1 and t>1,s%2 or t%2)
        yield ','.join(map(str,['item',i,r['act'],r['article'],r['parent'],int(r['parentIndex'])+1,r['path'],r['index'],
              int(r['key'],16),r['headLine'],r['line'],role,int(r['lhs'],16),int(r['rhs'],16),EFFECTS[role],answer+'.....']))
    for c,s,x,y,z in product(range(2),range(4),range(4),range(4),range(4)):
        pos=[a>=2 for a in (x,y,z)];neg=[a%2 for a in (x,y,z)]
        yield 'scope,'+code(any(pos),c and all(neg))+code(c and all(pos),any(neg))+code(s>1 and c and all(neg),s%2 or any(pos))
    for mask,i in product(range(128),range(18)):
        before=(mask&7)==7 and i==0
        after=before and mask!=127
        yield f'oil,{mask},{i},{str(before).lower()},{str(after).lower()}'

if __name__=='__main__':
    rules=open_rows('enumerations')
    if len(sys.argv)>1:
        root=Path(sys.argv[1])
        sources(root,rules);oil(root,Path(sys.argv[2]) if len(sys.argv)>2 else None)
    got=subprocess.check_output(['lake','env','lean','--run','tools/ExportEnumerations.lean'],text=True).splitlines()
    for i,(a,b) in enumerate(zip_longest(expected(rules),got)):
        assert a==b,(i,a,b)
    print('Enumeration comparisons',len(got),Counter(s.split(',')[0] for s in got))
