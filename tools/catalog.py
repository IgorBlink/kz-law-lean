"""Audit the two pinned inputs and match structural findings to a second edition.
Only computed indexes and short source snippets are published, not source repositories.
"""
import csv,json,re,hashlib,sys,subprocess,collections
from pathlib import Path

def unquote(value):
    # Remove just the outer pair, preserving a quoted name at the end of a title.
    if len(value)>=2 and value[0]==value[-1]=='"':
        return value[1:-1].replace(r'\"','"')
    return value

LAW='9f09e0847651bbee25e5ffb88db2cc112ab3c5d4'
LEX='2c50249bf73b75efd94902e7e641f8d0b2831c7b'
def verify(path,sha):
    def git(*args):return subprocess.check_output(['git','-C',str(path),*args],text=True).strip()
    if git('rev-parse','HEAD')!=sha or git('status','--porcelain'):
        raise ValueError(f'Expected clean reference checkout at {sha}')
def write(name,rows):
    with Path('results',name+'.csv').open('w',newline='') as out:
        w=csv.DictWriter(out,list(rows[0]),lineterminator='\n')
        w.writeheader();w.writerows(rows)

def records(folder):
    for f in sorted(folder.rglob('*.md')):
        raw=f.read_bytes()
        s=raw.decode()
        h=s[4:].split('\n---\n')[0]
        meta=dict((k,unquote(v.split('  #')[0].strip())) for k,v in re.findall('^([a-z_]+): (.*)$',h,re.M))
        yield meta['identifier'],meta['title'].replace(r'\"','"'),meta.get('last_amended',''),hashlib.sha256(raw).hexdigest(),s

def classification(t):
    t=t.lower().lstrip('" ')
    if t.startswith('о внесении'):return 'amendment'
    if t.startswith('о приостановлении'):return 'suspension'
    if t.startswith('о признании'):return 'repeal'
    if t.startswith('о ратификации'):return 'ratification'
    for stem,k in [('ратификац','ratification'),('присоединени','accession'),('денонсац','denunciation'),('признании','repeal'),('внесении','amendment'),('приостановлении','suspension'),('бюджете','budget'),('трансферте','transfer'),('введении','commencement')]:
        if stem in t:return k
    return 'other'

def clean(s):
    return re.sub('[^а-яa-z0-9]+','',s.lower().replace('ё','е'))
def compare(lex,acts):
    # Only a unique direct match by act and article can resolve a location.
    folders=collections.defaultdict(list)
    for f in sorted(lex.glob('*/*/**/README.md')):
        m=re.search(r'adilet.zan.kz/(?:rus|kaz)/docs/([A-Za-z0-9_]+)',f.read_text())
        if m:folders[m[1]].append(f.parent)
    files={}
    def article(a,n):
        if a not in files:
            index=collections.defaultdict(list)
            for d in folders[a]:
                for f in d.rglob('статья-*.md'):
                    m=re.fullmatch(r'статья-0*(\d+(?:-\d+)*)\.md',f.name)
                    if m:index[m[1]].append(f)
            files[a]=index
        group=files[a][n]
        return group[0] if len(group)==1 else None
    def loc(f):
        return f.relative_to(lex).as_posix() if f else ''
    def match(f,s):
        if not f:return 'unavailable'
        return 'same' if clean(s) in clean(f.read_text()) else 'different'
    original=collections.defaultdict(list)
    for l in open('build/lines.jsonl'):
        a,n,p,t=json.loads(l)
        original[a,n].append(t)
    rows=[]
    for i,r in enumerate(csv.DictReader(open('results/faults.csv')),1):
        a,n=r['citing_act'],r['citing_article']
        b,m=r['cited_act'],r['cited_article']
        src=article(a,n);dst=article(b,m)
        source=match(src,r['words'])
        target=match(dst,' '.join(original[b,m])) if original[b,m] else 'unavailable'
        if dst and r['verdict']=='missing-article':target='found-in-other'
        if not dst and files[b] and not files[b][m]:target='not-indexed'
        rows.append(dict(index=i,source=source,target=target,source_path=loc(src),target_path=loc(dst)))
    write('crosscheck',rows)
    return set(folders)

def main(law,lex):
    verify(law,LAW); verify(lex,LEX)
    acts={x['id']:x for x in json.load(open('build/acts.json'))}
    other=compare(lex,acts)
    kk={a:(d,h) for a,t,d,h,s in records(law/'kk')}
    rows=[]
    for a,t,d,h,s in records(law/'ru'):
        if a=='Z2500000239':
            body=s.split('## Статья 7.')[1].split('## Статья 8.')[0]
            for i,n in [(1,'85 000'),(4,'4 325'),(5,'50 851')]:
                assert re.search(r'^'+str(i)+r'\\?\).*?'+n+r' тенге',body,re.M)
        k=acts[a]['kind'] if a in acts else classification(t)
        state=acts[a]['status'] if a in acts else 'catalogue'
        kd,kh=kk.get(a,('',''))
        rows.append(dict(id=a,category=k,scope=state,title=t,ru_date=d,kk_date=kd,ru_sha256=h,kk_sha256=kh,second_index=int(a in other)))
    assert len(rows)==len({r['id'] for r in rows})==2934 and not set(kk)-{r['id'] for r in rows}
    write('catalog',rows)
    print(collections.Counter(r['scope'] for r in rows))
if __name__=='__main__': main(*map(Path,sys.argv[1:]))
