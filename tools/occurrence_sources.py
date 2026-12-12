"""Verify amendment, consolidated provisions and five citations in two
languages, plus the source and candidate lines for the remaining links.
Use --pages to repeat the comparison against local Adilet HTML files."""
import argparse,csv,json,re
from collections import defaultdict
from pathlib import Path
from catalog import LAW,verify
from rules import digest
from percentage_sources import blocks

FIX=Path('tools/occurrence_evidence.json')
ACT='Z980000220_'

def lines():
    for lang,offset in [('rus',0),('kaz',1)]:
        for i in range(14):yield ACT,lang,177-offset+2*i
        for i in range(13):yield 'Z1100000524',lang,2581-2*offset+2*i
        for i in range(2):yield 'Z1200000056',lang,555+2*i
        for i in range(3):yield 'Z1700000062',lang,149+2*offset+2*i
    with open('results/occurrence_refs.csv') as fp:refs=list(csv.DictReader(fp))
    used={r['group'] for r in refs}
    with open('results/occurrences.csv') as fp:
        for r in refs+[x for x in csv.DictReader(fp) if x['group'] in used]:
            yield r['act'],'rus',int(r['line'])

def check(law,pages=None,record=False):
    verify(law,LAW)
    files={('rus' if lang=='ru' else 'kaz',p.stem):p for lang in ('ru','kk')
           for p in (law/lang).rglob('*.md')}
    evidence=[];prev=None
    known={} if record else {(r['act'],r['language'],r['line']):r for r in json.loads(FIX.read_text())}
    for a,l,i in sorted(set(lines())):
        if (a,l)!=prev:
            file=files[l,a];src=file.read_text().splitlines();prev=a,l
            if pages:
                byText=defaultdict(list)
                for k,(_,anchor,s) in enumerate(blocks(pages,a,l)):byText[s].append((k,anchor))
        text=' '.join(src[i-1].replace('\\','').replace('&quot;','"').replace('\u200b','').split())
        if pages:
            assert len(byText[text])==1,(a,l,i,byText[text],text[:65])
            block,anchor=byText[text][0]
        else:
            saved=known[a,l,i];block=saved['block'];anchor=saved['anchor']
        evidence.append(dict(act=a,language=l,file=file.relative_to(law).as_posix(),
                             line=i,sha256=digest(text),block=block,anchor=anchor))
        if a in (ACT,'Z1100000524'):
            start=(179 if l=='rus' else 178) if a==ACT else (2581 if l=='rus' else 2579)
            k=(i-start)//2
            mark='1.' if k==-1 else '2.' if k in (0,12) else str(k)+')'
            assert text.startswith(mark+' '),(a,l,i,mark)
        if a in ('Z1200000056','Z1700000062'):assert '12-1' in text
    if record:
        assert pages and not FIX.exists()
        FIX.write_text(json.dumps(evidence,sort_keys=True,indent=1)+'\n')
    assert evidence==json.loads(FIX.read_text())
    print('Verified article and citation passages',len(evidence),'against', 'Adilet and archive' if pages else 'pinned archive and saved digests')

if __name__=='__main__':
    cli=argparse.ArgumentParser()
    cli.add_argument('law',type=Path)
    cli.add_argument('--pages',type=Path)
    cli.add_argument('--record',action='store_true')
    args=cli.parse_args()
    check(args.law,args.pages,args.record)
