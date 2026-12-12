"""Pin bilingual domestic travel evidence. Order 545 is external and
manually transcribed, not a sixth statute in the coverage totals."""
from pathlib import Path
import csv,sys,json,hashlib,subprocess

SOURCES=[
 ('general','Z940007000_','13','1994',505,521,490,506),
 ('train','Z010000266_','67','2001',1668,1676,1728,1736),
 ('bus','Z030000476_','20','2003',1176,1188,1084,1096),
 ('ship','Z020000284_','112','2002',2567,2573,2466,2472),
 ('river','Z040000574_','52','2004',2060,2064,1780,1784)]
def evidence(root):
    for mode,act,article,year,r,s,k,l in SOURCES:
        for lang,folder,lo,hi in [('ru','zakony/'+('unknown' if year=='1994' else year),r,s),('kk','zandar/'+year,k,l)]:
            p=f'{lang}/{folder}/{act}.md'
            lines=(root/p).read_text().splitlines()[lo-1:hi]
            assert len(lines)==hi-lo+1 and lines[0] and lines[-1]
            yield [mode,act,article,lang,p,lo,hi,hashlib.sha256('\n'.join(lines).encode()).hexdigest()]

def main(root):
    sources=list(evidence(root))
    pinned=json.loads(Path('tools/passenger_hashes.json').read_text())
    if sources!=pinned:raise ValueError('Review changed travel provisions')
    with open('results/passenger_sources.csv','w',newline='') as f:
        w=csv.writer(f,lineterminator='\n')
        w.writerow('mode act article lang file first last sha256'.split())
        w.writerows(sources)
    data={k:{} for k in ['test','related','travel','rule']}
    out=subprocess.check_output(['lake','env','lean','--run','tools/ExportConditions.lean'],text=True)
    for line in out.splitlines():
        name,key,*vals=line.split(',')
        assert key not in data[name]
        data[name][key]=vals[0] if len(vals)==1 else [{'false':False,'true':True,'unknown':None}[x] for x in vals]
    assert list(map(len,data.values()))==[18,144,380,152]
    Path('results/decisions.json').write_text(json.dumps(data,indent=1)+'\n')

if __name__=='__main__':main(Path(sys.argv[1]))
