"""Test whether replacing just a single interval reproduces an entire line.
Never infer that the latest indexed text applies to a specific transaction."""
from pathlib import Path
from collections import defaultdict
import csv,sys,json,re
from deadlines import extract
from rules import digest,save
from clock_sources import segments

def rows(name):
    with open('results/'+name+'.csv') as f:return list(csv.DictReader(f))

def siblings(a,n,dirs,lex):
    lead,*parts=n.split('-')
    for name in ('статья-'+'-'.join([lead.zfill(3),*parts])+'.md','преамбула.md'):
        f=lex/dirs[a]/name
        if not f.exists():continue
        for num,start,_,lines in segments(f):
            if num==n:
                for line,t in enumerate(lines,start):yield f.relative_to(lex).as_posix(),line,t

def compare(rs,other):
    for j,(r,m) in enumerate(zip(rs,rows('time_matches'),strict=True)):
        if m['status']!='noExactLine' or m['sections']!='1':continue
        a=r['act'];n=r['article'];s=r['body']
        left=s[:int(r['start'])];right=s[int(r['stop']):]
        for path,line,t in other(a,n):
            if not t.startswith(left) or not t.endswith(right):continue
            for start,stop,_,kind,count,rel,anchor in extract(t):
                if left!=t[:start] or right!=t[stop:]:continue
                if rel!=r['relation'] or anchor!=r['anchor'] or (kind,count)==(r['scale'],int(r['qty'])):continue
                yield j,r,t,kind,count,path,line

# Manually reviewed edit instructions, target-act heading, publication
# source and the complete exception block of the introduction provision.
EDITS={
 3118:('Z2600000256','69/16','law','ru/zakony/2026/Z2600000256.md',1251,1343,3749,3755,'10.01.2026','2026-07-11'),
 3286:('Z2600000352','21/2','lex','статья-001.md',283,285,1,12,'21.08.2026','2026-10-21'),
 3408:('Z2600000352','21/28','lex','статья-001.md',283,375,1,12,'21.08.2026','2026-10-21')}

def build(law,lex):
    dirs={r['act']:Path(r['file']).parent for r in rows('source_index') if r['file']}
    rs=rows('deadlines')
    changes=list(compare(rs,lambda a,n:siblings(a,n,dirs,lex)))
    assert sorted(x[0] for x in changes)==sorted(EDITS),'review new or retired time edits'
    for j,r,t,kind,count,file,line in changes:
        key,unit,origin,name,h,i,x,y,published,start=EDITS[j]
        folder=dirs[key]
        source=(folder/name if origin=='lex' else Path(name))
        intro=folder/'статья-002.md' if origin=='lex' else source
        root=lex if origin=='lex' else law
        words=(root/source).read_text().splitlines()
        target=words[h-1].replace('\\','')
        instruction=words[i-1].replace('\\','')
        point,sub=unit.split('/')
        assert target.startswith(point+'. В Закон') and instruction.startswith(sub+') ')
        assert 'статьи '+r['article']+' ' in instruction
        before,after=re.findall('"([^"]+)"',instruction)
        assert r['body'].count(before)==1
        assert r['body'].replace(before,after,1)==t
        rules=(root/intro).read_text().splitlines()[x-1:y]
        assert len(rules)==y-x+1 and not any(re.search(r'\bпункта '+point+r'\b',s) for s in rules)
        info=(lex/folder/'README.md').read_text().splitlines()[4]
        assert info.startswith('Опубликование:') and published in info
        yield dict(row=j,act=r['act'],article=r['article'],path=r['path'],old=r['sha256'],
            new=digest(t),newScale=kind,newCount=count,changedFile=file,changedLine=line,
            law=key,unit=unit,source=origin,file=source.as_posix(),target=h,at=i,words=instruction,
            before=before,after=after,intro=intro.as_posix(),first=x,last=y,published=published,start=start,
            proof=digest('\n'.join([target,instruction,info,*rules])))

def main(law,lex):
    xs=list(build(law,lex))
    if xs!=json.loads(Path('tools/revised_time_hashes.json').read_text()):
        raise ValueError('Time edits have changed')
    save('revised_times',' '.join(xs[0]),(r.values() for r in xs))
    print('Exact interval replacements',len(xs))

if __name__=='__main__':main(*map(Path,sys.argv[1:]))
