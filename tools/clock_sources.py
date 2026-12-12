"""Find article headings even when an archive stores them in a preamble.
Never merge numbered occurrences, silently repair headings or infer validity."""
import sys,re,csv,json
from collections import Counter,defaultdict
from pathlib import Path
from rules import digest,save

HEAD=re.compile(r'^Статья ([1-9][0-9]*(?:-[0-9]+)*)(?:\.|\s|$)')

def segments(file):
    lines=file.read_text().splitlines()
    heads=[(i,m[1]) for i,t in enumerate(lines) if (m:=HEAD.match(t))]
    for j,(i,n) in enumerate(heads):
        end=heads[j+1][0] if j+1<len(heads) else len(lines)
        yield n,i+1,end,lines[i:end]

def match(root):
    with open('results/source_index.csv') as f:dirs={r['act']:r for r in csv.DictReader(f)}
    with open('results/deadlines.csv') as f:rs=list(csv.DictReader(f))
    needed=defaultdict(set)
    for r in rs:needed[r['act'],r['article']].add(r['body'])
    index=[];seen=Counter();found=defaultdict(list)
    def record(a,n,f,line,lines):
        if (a,n) not in needed:return
        seen[a,n]+=1
        for i,t in enumerate(lines):
            if t in needed[a,n]:found[a,n,t].append((f.relative_to(root).as_posix(),line+i))
    for a,r in dirs.items():
        if not r['file']:continue
        f=(root/r['file']).with_name('преамбула.md')
        if not f.is_file():continue
        for n,lo,hi,lines in segments(f):
            record(a,n,f,lo,lines)
            index.append([a,n,r['scope'],f.relative_to(root).as_posix(),lo,hi,digest('\n'.join(lines))])
    counts=Counter(tuple(x[:2]) for x in index)
    save('preamble_headers','act article scope file first last sha256 occurrences',([*x,counts[tuple(x[:2])]] for x in index))
    for a,n in sorted(needed):
        if not dirs[a]['file']:continue
        lead,*rest=n.split('-')
        name='статья-'+'-'.join([lead.zfill(3),*rest])+'.md'
        f=(root/dirs[a]['file']).with_name(name)
        if not f.is_file():continue
        for article,lo,hi,lines in segments(f):
            if article==n:record(a,n,f,lo,lines)
    matches=[]
    for i,r in enumerate(rs):
        a,n=r['act'],r['article']
        hits=found[a,n,r['body']]
        if not dirs[a]['file']:status='noKey'
        elif not seen[a,n]:status='noHeading'
        elif not hits:status='noExactLine'
        elif len(hits)!=1 or seen[a,n]!=1:status='ambiguous'
        else:status='preamble' if hits[0][0].endswith('преамбула.md') else 'article'
        loc=hits[0] if status in ('preamble','article') else ('','')
        matches.append([i,a,n,r['path'],r['sha256'],status,seen[a,n],len(hits),*loc])
    save('time_matches','row act article path sha256 status sections hits file line',matches)
    stats=dict(keys=len({x[0] for x in index}),headers=len(index),single=sum(k==1 for k in counts.values()),
               scopes=dict(Counter(x[2] for x in index)),cases=dict(Counter(x[5] for x in matches)))
    Path('results/time_matches.json').write_text(json.dumps(stats,indent=1)+'\n')
    print(stats)

if __name__=='__main__':match(Path(sys.argv[1]))
