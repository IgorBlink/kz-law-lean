"""Review same-act headwords separately from terms shared between acts.
The duplicate count is exact for the extracted strings, never for synonyms."""
import csv,json,subprocess,sys
from collections import defaultdict
from pathlib import Path
from definitions import split
from rules import physical,locate,digest,save

ID='Z040000588_'
LAW='ru/zakony/2004/'+ID+'.md'
KAZ='kk/zandar/2004/'+ID+'.md'
LEX='законы/2004/588-об-электроэнергетике/'
CHANGE='ru/zakony/2023/Z2300000223.md'

def evidence(law,lex):
    for n,p,i,k,j in [('1','0/19',151,122,41),('1','0/20-3',159,130,45),
                      ('19-1','5',3187,3008,35),('19-1','5/15',3237,3048,55),('19-1','6',3259,3070,64)]:
        ext=LEX+'статья-'+('001' if n=='1' else '019-1')+'.md'
        for src,root,f,h in [('ru',law,LAW,i),('kk',law,KAZ,k),('lex',lex,ext,j)]:
            line=(root/f).read_text().splitlines()[h-1]
            text=line.replace('\\','')
            assert text.startswith(p.split('/')[-1]+(') ' if '/' in p else '. '))
            if src=='ru':ru=text
            if src=='lex':assert ru==text
            if n=='1':
                assert ('операциялық тәуліктер' if src=='kk' else 'операционные сутки') in text
                if p=='0/20-3' and src=='ru':added=text
            if n=='19-1' and p!='5':
                assert ('операциялық тәулік басталғанға дейін' if src=='kk' else 'до начала операционных суток') in text
            yield [n,p,src,f,h,text,digest(line)]
    lines=(law/CHANGE).read_text().splitlines()
    assert lines[1470].startswith('69') and 'Об электроэнергетике' in lines[1470]
    assert lines[1472].endswith('в статье 1:')
    assert 'дополнить подпунктами' in lines[1476] and '20-3)' in lines[1476]
    assert lines[1486].removesuffix('";')==added
    for h in [1471,1473,1477,1487]:
        t=lines[h-1]
        yield ['1','69/1','amendment',CHANGE,h,t.replace('\\',''),digest(t)]

def rows(law):
    paths={p.stem:p for p in (law/'ru').rglob('*.md')}
    with open('results/definitions.csv') as fp:idx={int(r['line']):r for r in csv.DictReader(fp)}
    owner=None
    with open('build/lines.jsonl') as fp:
        for i,s in enumerate(fp,1):
            if i not in idx:continue
            r=idx.pop(i)
            a,n,p,raw=json.loads(s)
            name,body=split(raw)
            assert (a,n,p,name,digest(body))==tuple(r[k] for k in ('act','article','path','term','sha256'))
            if a!=owner:owner=a;source=physical(paths[a])
            match=locate(source,[raw])
            yield [a,n,p,r['index'],i,paths[a].relative_to(law).as_posix(),
                   match[0] if match else '',r['scope'],name,body,digest(body),r['module'],r['row']]
    assert not idx

def main(law,lex):
    xs=list(rows(law))
    same=defaultdict(list)
    for x in xs:same[x[0],x[8]].append(x)
    repeated={k:v for k,v in same.items() if len(v)>1}
    assert set(repeated)=={(ID,'операционные сутки')},'review repeated headwords'
    pair=repeated[ID,'операционные сутки']
    assert [(r[1],r[2],r[6],r[7]) for r in pair]==[('1','0/19',151,'act'),('1','0/20-3',159,'act')]
    save('term_text','act article path index parsed file line scope term body sha256 module row',xs)
    d=list(evidence(law,lex))
    if [r[-1] for r in d]!=json.loads(Path('tools/operating_hashes.json').read_text()):
        raise ValueError('Changed sources for operating day')
    save('operating_sources','article path source file line text sha256',d)
    export=subprocess.check_output(['lake','env','lean','--run','tools/ExportDay.lean'],text=True)
    scope,clock=[],[]
    for line in export.splitlines():
        tag,*rest=line.split(',')
        assert tag in ('scope','clock')
        (scope if tag=='scope' else clock).append(rest)
    assert (len(scope),len(clock))==(8,3606)
    save('operating_scope','purchase supplier paid advance literal inherited',scope)
    save('operating_clock','start minute scheduled current',clock)
    print('Headwords:',len(xs),'located:',sum(bool(x[6]) for x in xs),
          'act/term keys:',len(same),'repeated:',len(repeated))

if __name__=='__main__':main(*map(Path,sys.argv[1:]))
