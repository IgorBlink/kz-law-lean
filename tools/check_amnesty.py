"""Independently verify all exported cases. Thresholds compare exact fractions."""
import csv, json, subprocess
from collections import Counter
from fractions import Fraction
from pathlib import Path

def check(t,s,r,category,bits):
    if not (t>0 and 0<=s<=r<=t):return 'I'
    listed,window,first,papers,other,objects=[bool(bits & (1<<i)) for i in range(6)]
    if objects or other:return 'B'
    if listed and not papers:return 'D'
    part=Fraction(s,t)
    if category=='lesser' and listed:return '1'
    if category=='lesser' and part>=Fraction(1,3):return '2'
    if category=='serious' and listed and part>=Fraction(1,3):return '3'
    if category=='serious' and first and part>=Fraction(1,2):return '4'
    if r>t-12 and window:return '5'
    return '-'

def main():
    actual=subprocess.check_output(['lake','env','lean','--run','tools/ExportAmnesty.lean'],text=True)
    groups={};seen=set();counts=Counter()
    for row in csv.reader(actual.splitlines()):
        if row[0]=='group':
            groups[int(row[1])]=row[2]
            continue
        t,s,r=map(int,row[:3]);c=row[3].split('.')[-1]
        assert c in ('lesser','serious','other')
        assert (t,s,r,c) not in seen
        seen.add((t,s,r,c))
        expected=''.join(check(t,s,r,c,i) for i in range(64))
        assert expected==row[4],(row,expected)
        counts.update(expected)
    assert groups=={i:str(i>0).lower() for i in range(32)}
    assert seen=={(t,s,r,c) for t in [0,1,2,3,5,11,12,13,17,18,36] for s in range(t+2)
                 for r in {max(s-1,0),s,s+1,max(t-12,0),max(t-11,0),t,t+1}
                 for c in ('lesser','serious','other')}
    assert set(counts)==set('IBD12345-')
    result=dict(conditions=len(groups),cases=sum(counts.values()),outcomes=counts)
    Path('results/amnesty_checks.json').write_text(json.dumps(result,sort_keys=True,indent=2)+'\n')
    print('Amnesty model',result)
if __name__=='__main__':main()
