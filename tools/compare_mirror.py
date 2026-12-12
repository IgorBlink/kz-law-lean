"""Optional, separate third-source audit. Input is the GitHub recursive tree
JSON saved at the pinned revision plus 5 ordinary files in a local directory.
Never download or execute material. This does not determine legal status."""
from pathlib import Path
from collections import Counter
import hashlib,json,csv,re,sys

PIN='1f9dfafdad2a252b5287a76f1f5aef4c2955c709'
BASE='https://github.com/kazakhstan-law/codes/blob/'+PIN+'/'
def verify(data,sha):
    h=hashlib.sha1(b'blob '+str(len(data)).encode()+b'\0'+data)
    if h.hexdigest()!=sha:raise ValueError('Wrong mirror blob')

def main(directory,output):
    tree=json.loads((directory/'espi-tree.json').read_text())
    if tree['truncated'] or tree['sha']!=PIN:raise ValueError('Wrong revision or incomplete tree')
    files={x['path']:x['sha'] for x in tree['tree'] if x['type']=='blob'}
    with open('results/source_index.csv') as f:keys={x['act']:x['state'] for x in csv.DictReader(f)}
    lines=[]
    for p in sorted(files):
        if not p.startswith(('00-constitution/','01-const-laws/','02-codes/','03-laws/')) or not p.endswith('/meta.yaml'):continue
        if p=='00-constitution/meta.yaml':
            data=(directory/'espi-constitution.yaml').read_bytes()
            verify(data,files[p])
            key=re.search(r'^key: (\w+)$',data.decode(),re.M)[1]
        else:key=p.split('/')[-2].split('-')[-1]
        assert re.fullmatch(r'[A-Z][A-Za-z0-9_]+',key)
        lines.append([key,p.split('/')[0],keys.get(key,'unmatched'),files[p],BASE+p])
    assert len(lines)==len({r[0] for r in lines})==402
    with open('results/siblings.csv') as fp:records=list(csv.DictReader(fp))
    witnesses=[]
    for i,n,positions,key,section in [(0,29,[481,489],'K2600000253','002'),(1,134,[379,389],'Z1100000413','005')]:
        for lang,folder in [('ru','rus'),('kk','kaz')]:
            path,=[p for p in files if p.endswith(f'{key}/{folder}/sec{section}.md')]
            data=(directory/f'espi-{lang}-{n}.md').read_bytes()
            verify(data,files[path])
            raw=data.decode().splitlines()
            matches=[x for x in records if x['source']==lang and x['pair']==str(i)]
            for at,x in zip(positions,matches,strict=True):
                label,body=re.fullmatch(r'(\d+(?:-\d+)*)\)\s*(.+)',raw[at-1].strip()).groups()
                assert (x['label'],x['body'])==(label,body)
                witnesses.append([key,n,label,lang,files[path],x['sha256'],BASE+path+'#L'+str(at)])
    output.mkdir(exist_ok=True,parents=True)
    for name,head,rows in [('mirror_index','key section match metaBlob url',lines),
                           ('mirror_witnesses','key article label language blob bodyHash url',witnesses)]:
        with (output/(name+'.csv')).open('w',newline='') as fp:
            w=csv.writer(fp,lineterminator='\n');w.writerow(head.split());w.writerows(rows)
    print(Counter(x[2] for x in lines),'matched sentences',len(witnesses))

if __name__=='__main__':main(*map(Path,sys.argv[1:]))
