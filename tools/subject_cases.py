"""Cross-check the model inputs against the two repositories and Lean exports."""
import csv,json,sys,subprocess
from pathlib import Path
from collections import Counter
from rules import save,digest
from revised_times import siblings,rows

# Existing definition ID and physical Kazakh line. RU uses the term register.
PAIRS={1844:44,2713:78,2724:100,2733:142,3134:170,3461:66,3737:36,3741:44,3742:48,
       4171:71,4522:51,4591:103,4597:133,4598:135,4608:159,4610:167,4615:177,4616:181,
       5123:37,5150:91,5198:189,6020:175,6719:95}
GAS='Z1200000532'
def evidence(law,lex):
    terms=rows('term_text')
    dirs={r['act']:Path(r['file']).parent for r in rows('source_index') if r['file']}
    paths={s:{p.stem:p for p in (law/s).rglob('*.md')} for s in ['ru','kk']}
    def records(key,a,n,p,x,y):
        label=p.split('/')[-1]+(')' if '/' in p else '.')+' '
        for lang,i in [('ru',x),('kk',y)]:
            f=paths[lang][a]
            raw=f.read_text().splitlines()[i-1]
            text=raw.replace('\\','')
            assert text.startswith(label),(a,n,p,i,text[:52])
            if lang=='ru':
                ru=text
                if n=='8':assert '10 миллионов кубических метров и более в год' in text
            elif n=='8':assert '10 миллион текше метр және одан көп' in text
            yield [key,a,n,p,lang,f.relative_to(law).as_posix(),i,digest(raw),text]
        hits=[(fn,j) for fn,j,t in siblings(a,n,dirs,lex) if t==ru]
        assert len(hits)==1,(key,a,n,p,hits)
        yield [key,a,n,p,'lex',*hits[0],digest(ru),ru]
    for k,y in PAIRS.items():
        r=terms[k]
        assert r['scope']=='act'
        yield from records(k,r['act'],r['article'],r['path'],int(r['line']),y)
    yield from records('threshold',GAS,'8','4-1',425,481)

def main(law,lex):
    src=list(evidence(law,lex))
    assert [r[:-1] for r in src]==json.loads(Path('tools/subject_hashes.json').read_text())
    save('subject_sources','termId act article path lang file line hash body',src)
    examples=list(csv.reader(subprocess.check_output(
        ['lake','env','lean','--run','tools/ExportSubjects.lean'],text=True).splitlines()))
    assert len({(op,key) for op,key,_ in examples})==len(examples)==99866
    print('Checked',len(src),'source lines',len(examples),'scenarios',Counter(x[0] for x in examples))
    save('subject_examples','operation inputs result',examples)

if __name__=='__main__':main(*map(Path,sys.argv[1:]))
