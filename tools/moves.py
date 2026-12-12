"""Check one adjacent block swap inside a line, using only the two pinned local archives.
Read the parsed corpus. Never repair either archive.
Positions in both raw files are one-based. The three split offsets are zero-based
Unicode code points in the parsed first text. The same pair can have other cuts.
"""
import collections, csv, hashlib, json, re, sys
from pathlib import Path
from urllib.parse import quote

lawRev='9f09e0847651bbee25e5ffb88db2cc112ab3c5d4'
lexRev='2c50249bf73b75efd94902e7e641f8d0b2831c7b'
def sha(t):
    return hashlib.sha256(t.encode()).hexdigest()

def cuts(s,t):
    if len(s)!=len(t) or s==t:return
    if collections.Counter(s)!=collections.Counter(t):return
    first=next(i for i in range(len(s)) if s[i]!=t[i])
    end=next(i+1 for i in range(len(s)-1,-1,-1) if s[i]!=t[i])
    # Even the swapped blocks can start or end with common text. Try every
    # interval containing all differences, starting with the shortest.
    for left in range(first,-1,-1):
        for right in range(end,len(s)+1):
            a,b=s[left:right],t[left:right]
            k=(a+a).find(b,1,len(a)*2-1)
            if 0<k<len(a):
                mid=left+k
                assert s[:left]+s[mid:right]+s[left:mid]+s[right:]==t
                return left,mid,right

def url(prefix,path,line):
    return 'https://github.com/'+prefix+'/'+quote(str(path))+'#L'+str(line)

# The scope of the amendment commands was checked by hand. Never apply a
# replacement merely because a similar string appears in a different act.
def reason(a,n,p,loc,s,t,c,actText):
    if a=='Z970000094_':
        assert (n,p,loc,c)==('22','1',1011,(91,105,282))
        assert s[91:105]=='пользоваться ж' and 'допользоваться жпускается' in t
        return 'split_word','','','',''
    if a=='K2100000400':point,heading,command=8,413,417
    elif a=='K2600000253':point,heading,command=11,969,971
    elif a=='Z1500000383':
        point,heading=56,2605
        command={('5','1/1'):2621,('20','2'):2631}[n,p]
        if command==2621:assert 'в пункте 1 статьи 5' in actText[2619-1]
    elif a=='Z1500000401':
        point,heading=58,2657
        command={('13','3',553):2679,('17','5',901):2701}[n,p,loc]
        if command==2679:
            assert 'в статье 13' in actText[2667-1] and 'в пункте 3' in actText[2675-1]
    elif a=='Z970000127_':
        point,heading,command=19,1389,1391
        assert (n,p)==('1','0/1')
    else:raise ValueError(a)
    assert actText[heading-1].replace('\\','').startswith(f'{point}. В ')
    line=actText[command-1]
    if point in (8,11):assert 'по всему тексту' in line
    old,new=line.split(' заменить ')
    quoted=lambda x:re.findall('"([^"]+)"',x)
    pairs=list(zip(quoted(old),quoted(new),strict=True))
    ok=[(u,v) for u,v in pairs if s.count(u)==1 and s.replace(u,v)==t]
    assert len(ok)==1 and ok[0][1].startswith('столицы, ') and ok[0][0].endswith(', столицы')
    return '306-VIII',point,heading,command,url('LawCodex/kz/blob/'+lawRev,'ru/zakony/2026/Z2600000306.md',command)

def check(law,lex,dest):
    repo=Path('.');temp=Path('build')
    from rules import physical,locate
    from clock_sources import segments
    with (repo/'results/source_index.csv').open(encoding='utf8') as f:
        acts={r['act']:r for r in csv.DictReader(f) if r['scope']=='in-force'}
    with (repo/'results/catalog.csv').open(encoding='utf8') as f:
        hashes={r['id']:r['ru_sha256'] for r in csv.DictReader(f)}
    source={f.stem:f for f in (law/'ru').rglob('*.md') if f.stem in acts}
    positions=collections.defaultdict(list)
    with (temp/'lines.jsonl').open(encoding='utf8') as lines:
        for j,line in enumerate(lines,1):
            a,n,p,s=json.loads(line)
            if a in acts:positions[a].append((j,n,p,s))
    counts=collections.Counter(acts=len(acts))
    out=csv.writer(dest,lineterminator='\n')
    out.writerow('act article path parsed file line second secondLine a b c length firstSHA secondSHA source target snapshot reason point heading command amendment before after'.split())
    with (repo/'results/catalog.csv').open(encoding='utf8') as f:
        dates={r['id']:r['ru_date'] for r in csv.DictReader(f)}
    amendment=law/'ru/zakony/2026/Z2600000306.md'
    assert hashlib.sha256(amendment.read_bytes()).hexdigest()==hashes['Z2600000306']
    actText=amendment.read_text().splitlines()
    for a,r in sorted(acts.items()):
        f=source[a]
        assert hashlib.sha256(f.read_bytes()).hexdigest()==hashes[a],a
        records=positions[a]
        counts['parsed']+=len(records)
        if not r['file']:
            counts['no_act']+=len(records);continue
        counts['paired_acts']+=1
        bynum=collections.defaultdict(list)
        for fn in sorted((lex/r['file']).parent.glob('*.md')):
            for n,line,_,ls in segments(fn):
                bynum[n].extend((fn.relative_to(lex),i,t) for i,t in enumerate(ls[1:],line+1) if t)
        physicalLines=None
        for j,n,p,s in records:
            if not re.fullmatch(r'\d+(?:-\d+)*',n):
                counts['outside']+=1;continue
            if not bynum.get(n):
                counts['no_text']+=1;continue
            counts['compared']+=1
            if any(s==t for _,_,t in bynum[n]):
                counts['exact']+=1;continue
            options=[]
            for second,number,t in bynum[n]:
                c=cuts(s,t)
                if c:options.append((second,number,t,c))
            if not options:
                counts['unresolved']+=1;continue
            if len(options)!=1:
                counts['multiple']+=1;continue
            if physicalLines is None:physicalLines=physical(f)
            loc=locate(physicalLines,[s])
            if not loc:
                counts['ambiguous_source']+=1;continue
            second,number,t,(u,v,w)=options[0]
            counts['swaps']+=1
            file=f.relative_to(law)
            proof=reason(a,n,p,loc[0],s,t,(u,v,w),actText)
            counts[proof[0]]+=1
            if proof[0]=='306-VIII' and dates[a]>'2026-07-01':counts['after_july_1']+=1
            out.writerow([a,n,p,j,file,loc[0],second,number,u,v,w,len(s),sha(s),sha(t),
                          url('LawCodex/kz/blob/'+lawRev,file,loc[0]),
                          url('lexifina/kazakhstan-law/blob/'+lexRev,second,number),dates[a],*proof,s,t])
    assert counts['parsed']==sum(counts[k] for k in ['outside','no_act','no_text','compared'])
    assert counts['compared']==sum(counts[k] for k in ['exact','unresolved','multiple','ambiguous_source','swaps'])
    assert counts['swaps']==30 and counts['306-VIII']==29 and counts['split_word']==1
    Path('results/moves.json').write_text(json.dumps(counts,sort_keys=True,indent=1)+'\n')
    print('Moves:',counts)

if __name__=='__main__':
    if not __debug__:raise SystemExit('Assertions required')
    with open('results/moves.csv','w',newline='') as out:
        check(Path(sys.argv[1]),Path(sys.argv[2]),out)
