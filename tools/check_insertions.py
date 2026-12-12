"""Compare every Lean edit with the CSV and independently re-read each
payload from its original physical line interval. No current law inferred."""
from collections import Counter,defaultdict
from itertools import zip_longest,product
from pathlib import Path
import hashlib,json,sys,subprocess
from age_sources import open_rows
from rules import digest

def expected(records):
    for r in records:
        outcomes='BYOE?????' if r['operation']=='add' else 'BMYE?????'
        yield ','.join(['edit',str(int(r['key'],16)),r['source'],r['group'],r['command'],
            r['first'],r['last'],r['act'],r['article'],r['path'],r['operation'],
            str(int(r['newHash'],16)),outcomes])
    for g,d,c in product(range(41),range(31),range(21)):
        after=max(0,g-d)
        yield 'sale,%s,%s,%s'%(max(0,g-d-c),max(0,d-g),max(0,c-after))
    for a,b,c in product([False,True],repeat=3):
        yield 'criteria,%s,%s,%s'%tuple(str(x).lower() for x in (not a or b or c,a and (not b or c),a and b and not c))
        for k in range(6):
            yield 'value,%s,%s'%(3+4*b+k*c,min(k,3) if a and b else '?')

def normal(s):
    return ' '.join(s.replace('\\','').replace('&quot;','"').replace('«','"').replace('»','"').split())

def verify(law,rows):
    paths={r['source']:law/r['file'] for r in open_rows('amendment_inventory')}
    data=source=None
    with open('build/lines.jsonl') as f:
        stream=[(*row[:3],normal(row[3])) for line in f for row in [json.loads(line)]]
    starts=json.load(open('build/indices.json'))
    bykey=defaultdict(list);blocks={}
    for j,r in enumerate(rows):
        assert int(r['id'])==j
        if source!=r['source']:
            source=r['source']
            data=paths[source].read_text().splitlines()
        lo=int(r['first']);hi=int(r['last'])
        text=[normal(v) for v in data[lo-1:hi] if v.strip() and not v.lstrip().startswith('>')]
        if text[0].startswith('"'):text[0]=text[0][1:]
        if text[-1].endswith(('";', '".')):text[-1]=text[-1][:-2]
        assert len(text)==int(r['count']) and digest('\n'.join(text))==r['newHash'],(r['id'],'instruction')
        head=r['path'].split('/')[-1]+(')' if '/' in r['path'] else '.')
        assert text[0].split()[0]==head,(j,head,text[0][:15])
        target=r['act'],r['article'],r['path']
        bykey[r['source'],*target[1:]].append(j)
        blocks[j]=text
        if r['parsed']=='0':
            assert not r['snapshotHash'] and r['targetLines']=='0'
            continue
        at=int(r['parsed'])-1;length=int(r['targetLines'])
        actual=stream[at:at+length]
        assert actual[0][:3]==target and starts[at]==int(r['index'])
        assert all(z[:2]==target[:2] and (z[2]==target[2] or z[2].startswith(target[2]+'/')) for z in actual)
        assert all(z[2]!=target[2] or starts[at+i]==int(r['index']) for i,z in enumerate(actual))
        if at+length<len(stream):
            end=stream[at+length]
            assert end[:2]!=target[:2] or (end[2]!=target[2] and not end[2].startswith(target[2]+'/'))
        current=[z[-1] for z in actual]
        assert digest('\n'.join(current))==r['snapshotHash']
        common=0
        for x,y in zip(text,current):
            if x!=y:break
            common+=1
        cmp='same' if common==length==len(text) else 'shorter' if common==length else (
            'longer' if common==len(text) else 'leadOnly' if common else 'different')
        assert cmp==r['result']
    # Derive the cross-act matches again from the full strings.
    candidates=[]
    for group in bykey.values():
        for j in group:
            r=rows[j]
            at=int(r['parsed'])-1
            if at<0:continue
            target=[z[-1] for z in stream[at:at+int(r['targetLines'])]]
            hits=[q for q in group if rows[q]['act']!=r['act'] and rows[q]['group']!=r['group']
                  and blocks[j]!=target and blocks[q]==target]
            assert hits==list(map(int,r['nextMatch'].split()))
            if hits:candidates.append((j,hits))
    print('Independently replayed',len(rows),'operations. Cross-act matches',candidates)

if __name__=='__main__':
    r=open_rows('insertions')
    if len(sys.argv)>1:verify(Path(sys.argv[1]),r)
    out=subprocess.check_output(['lake','env','lean','--run','tools/ExportInsertions.lean'],text=True).splitlines()
    for i,(p,q) in enumerate(zip_longest(expected(r),out)):
        assert p==q,(i,p,q)
    print('Insertion checks',len(out),dict(Counter(v.split(',')[0] for v in out)))
