"""Hand-reviewed bilingual source spans and an independent RU file per case."""
import sys,subprocess,json,csv
from pathlib import Path
from rules import digest,save

CASES=[
 ('Z1600000480','14',413,427,431,445,2,9),
 ('K2000000350','64',1509,1511,1505,1507,5,6),
 ('K2000000350','65',1551,1555,1547,1551,2,4),
 ('K2000000350','76',1777,1785,1777,1785,2,6),
 ('K1400000231','48',845,849,839,843,366,368),
 ('K1400000231','409',8435,8435,8437,8437,3593,3593),
 ('K1400000231','411',8457,8457,8459,8459,3604,3604),
 ('K2100000400','95',2571,2571,2707,2707,4,4)]

def evidence(law,lex):
    with open('results/source_index.csv') as f:
        index={r['act']:Path(r['file']).parent for r in csv.DictReader(f)}
    sources=[]
    for a,n,r,s,k,l,t,u in CASES:
        rows={}
        for lang,i,j in [('ru',r,s),('kk',k,l),('lex',t,u)]:
            if lang=='lex':
                path=index[a]/('преамбула.md' if a=='K1400000231' else f'статья-{int(n):03}.md')
                root=lex
            else:
                root=law
                sub=({'ru':'kodeksy','kk':'kodekster'} if a.startswith('K') else
                     {'ru':'zakony/2016','kk':'zandar/2016'})[lang]
                path=Path(lang,sub,a+'.md')
            xs=(root/path).read_text().splitlines()[i-1:j]
            assert len(xs)==j-i+1 and xs[0] and xs[-1]
            rows[lang]=[x.replace('\\','') for x in xs if x]
            sources.append([a,n,lang,path.as_posix(),i,j,digest('\n'.join(xs))])
        assert rows['ru']==rows['lex'],(a,n)
    return sources

def main(law,lex):
    src=evidence(law,lex)
    if src!=json.loads(Path('tools/time_hashes.json').read_text()):
        raise ValueError('Review changed source spans for time cases')
    save('time_sources','act article source file first last sha256',src)
    data={}
    out=subprocess.check_output(['lake','env','lean','--run','tools/ExportTime.lean'],text=True)
    for line in out.splitlines():
        name,key,*vals=line.split(',')
        mapping=data.setdefault(name,{})
        assert key not in mapping
        mapping[key]=vals[0] if len(vals)==1 else vals
    counts={k:len(v) for k,v in data.items()}
    assert counts==dict(first=9,day=504,admin=28,work=140,court=704,eco=324,cmp=15,move=288),counts
    print('Time predicates',counts)
    Path('results/time_cases.json').write_text(json.dumps(data,indent=1)+'\n')
if __name__=='__main__':main(*map(Path,sys.argv[1:]))
