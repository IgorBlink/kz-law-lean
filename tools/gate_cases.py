"""Reconcile conditional rows with Lexifina, verify RU / KK locations and
export the full finite case tables. Requires only local pinned snapshots."""
import csv,json,re,sys,subprocess
from collections import Counter,defaultdict
from pathlib import Path
from rules import digest,save
from exceptions import TERMS
from clock_sources import segments

BOOK='K940001000_'
BOTH=[
 ('K2600000000','5','3',96,95),
 ('Z1600000480','6','2',205,211),
 ('Z050000054_','20-1','',442,446),
 ('K1500000414','2','3',253,269),('K1500000414','2','3b',255,271),
 ('K1400000235','1','4',73,67),('Z020000345_','3','2',118,116),
 (BOOK,'339','1',4441,4447),(BOOK,'339','1b',4443,4449),(BOOK,'339','2',4445,4451),
 (BOOK,'339','3',4447,4453),(BOOK,'339','4',4449,4455),(BOOK,'340','',4455,4461),
 (BOOK,'342','1',4465,4471),(BOOK,'345','1',4491,4497),(BOOK,'345','2',4493,4499),
 (BOOK,'348','1',4511,4517)]

def evidence(law):
    paths={s:{p.stem:p for p in (law/s).rglob('*.md')} for s in ('ru','kk')}
    for a,n,p,x,y in BOTH:
        for s,i in [('ru',x),('kk',y)]:
            file=paths[s][a]
            text=file.read_text().splitlines()
            raw=text[i-1]
            v=raw.replace('\\','')
            if p.isdigit():assert v.startswith(p+'. '),(a,n,p,s,v)
            if p.endswith('b'):assert not v[0].isdigit()
            assert v and not v.startswith(('#','>'))
            yield [a,n,p,s,file.relative_to(law).as_posix(),i,digest(raw),v]
    for a,n,p,ii in [(BOOK,'339','note',[35]),('Z2600000306','1','1',[27,29]),
                     ('Z2600000306','2','1',[3381,3383,3385,3387,3389])]:
        file=paths['ru'][a];lines=file.read_text().splitlines()
        for i in ii:
            raw=lines[i-1]
            yield [a,n,p,'edit',file.relative_to(law).as_posix(),i,digest(raw),raw.replace('\\','')]

def compare(lex,rows):
    needed=defaultdict(set)
    for r in rows:needed[r['act'],r['article']].add(r['body'])
    with open('results/source_index.csv') as f:files={r['act']:r['file'] for r in csv.DictReader(f)}
    matches=defaultdict(list);heads=Counter()
    for a in sorted({r['act'] for r in rows}):
        if not files[a]:continue
        for f in sorted((lex/files[a]).parent.glob('*.md')):
            for n,i,_,ls in segments(f):
                if (a,n) not in needed:continue
                heads[a,n]+=1
                for j,t in enumerate(ls,i):
                    if t in needed[a,n]:matches[a,n,t].append((f.relative_to(lex).as_posix(),j))
    for j,r in enumerate(rows):
        a,n,t=r['act'],r['article'],r['body']
        found=matches[a,n,t]
        key='matched' if len(found)==1 else ('ambiguous' if found else
             'notIndexed' if not files[a] else 'noHeading' if not heads[a,n] else 'different')
        yield [j,r['sha256'],key,len(found),*(found[0] if len(found)==1 else ('',''))]

def verify_edit(data):
    note,heading,rule,start,*exceptions=[r[-1] for r in data if r[3]=='edit']
    assert 'Гражданский кодекс' in heading and '(Общая часть)' in heading and heading.startswith('1. ')
    assert 'с 1 июля 2026 года' in start and '01.07.2026' in note and '306-VIII' in note
    assert len(exceptions)==4 and all(v.startswith(str(j)+') ') for j,v in enumerate(exceptions,1))
    assert not any(re.search(r'пункт(?:а|ов|у|е)? 1 статьи 1\b',v) for v in exceptions)
    items=re.findall(r'"([^"]+)"',rule)
    assert items==re.findall(r'"([^"]+)"',note) and len(items)==14
    assert items[0]=='законодательными актами' and items[7]=='законами'
    current=next(r[-1] for r in data if r[:4]==[BOOK,'339','2','ru'])
    # Wording also printed at https://www.gov.kz/org/energo/documents/details/14084?lang=ru .
    older='2. Для перехода к другому лицу прав кредитора не требуется согласия должника, если иное не предусмотрено законодательными актами или договором.'
    assert older.replace(items[0],items[7])==current
    return [older,current]

def main(law,lex):
    data=list(evidence(law))
    assert [r[:-1] for r in data]==json.loads(Path('tools/gate_hashes.json').read_text())
    edit=verify_edit(data)
    save('gate_sources','act article path lang file line hash body',data)
    with open('results/gates.csv') as f:rows=list(csv.DictReader(f))
    for a,n,p,s,file,i,h,v in data:
        if s=='ru' and (a not in (BOOK,'K2600000000') or n=='339' and p in ('2','3')):
            assert any((r['act'],r['article'],r['path'],int(r['line']),r['body'])==
                       (a,n,p.removesuffix('b'),i,v) for r in rows)
    matched=list(compare(lex,rows))
    save('gate_matches','row sha256 status hits file line',matched)
    result=subprocess.check_output(['lake','env','lean','--run','tools/ExportGates.lean'],text=True)
    table=list(csv.reader(result.splitlines()))
    assert len(table)==25232==len({(k,args) for k,args,_ in table})
    save('gate_examples','operation inputs result',table)
    metrics=dict(matches=Counter(m[2] for m in matched),
                 treaties=Counter(m[2] for r,m in zip(rows,matched,strict=True) if r['kind'] in TERMS),
                 scenarios=Counter(k for k,_,_ in table),wording=edit)
    Path('results/gate_cases.json').write_text(json.dumps(metrics,indent=1,ensure_ascii=False)+'\n')
    print('General and treaty matches',metrics['matches'],metrics['treaties'])

if __name__=='__main__':main(Path(sys.argv[1]),Path(sys.argv[2]))
