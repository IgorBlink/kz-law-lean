"""Compare the Lean export with the reviewed line map and truth tables."""
import csv, subprocess
from collections import Counter
from pathlib import Path

def main():
    with Path('results/ombudsman.csv').open() as fp:
        dates = {int(x['paragraph']): [x[k] for k in ('julyKK','septemberRU','amended')]
                 for x in csv.DictReader(fp)}
    assert set(dates)==set(range(1,223))
    out=subprocess.check_output(['lake','env','lean','--run','tools/ExportOmbudsman.lean'],text=True)
    seen=set()
    for kind,idx,*row in csv.reader(out.splitlines()):
        b=int(idx)
        n=int(row[0]) if kind=='review' else None
        key=kind,b,n
        assert key not in seen
        seen.add(key)
        if kind=='date':
            assert [v.split('.')[-1] for v in row]==dates.get(b,['outside']*3), key
        elif kind=='intake':
            mask=[b&1,b&14,not b&16,b&32 and not b&64]
            assert row==[' '.join(str(i+1) for i,x in enumerate(mask) if x)],key
        else:
            assert kind=='review'
            active=[i+1 for i in range(8) if b&(1<<i)]
            expected='-'
            if n in active:
                expected={3:'2 true false',5:'2 false true',6:'2 false true'}.get(n,'2 false false')
            assert row[1:]==[' '.join(map(str,active)),expected], key
    assert seen==({('date',b,None) for b in range(224)} |
                  {('intake',b,None) for b in range(128)} |
                  {('review',b,n) for b in range(256) for n in range(10)})
    print('Ombudsman checks',dict(Counter(k for k,_,_ in seen).most_common()))
if __name__=='__main__':main()
