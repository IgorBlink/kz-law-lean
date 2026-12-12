"""Check the Lean output with exact fractional calculations and an independent transcription."""
from bisect import bisect_left
from collections import Counter
from fractions import Fraction
from pathlib import Path
import csv
import json
import subprocess

def allocation(n,d):
    remaining = Fraction(n)
    result = []
    for weight in (25,5,10,10,10,10):
        value = min(remaining, Fraction(weight*d,100))
        remaining -= value
        result.append(value)
    result.append(remaining)
    amount = sum(rate*part for rate,part in zip([0,10,20,30,40,50,60],result,strict=True))/100
    return [v*100 for v in result]+[max(0,100*n-25*d),amount*10000]

def oil(t,p):
    i = bisect_left([250000,500000,1000000,2000000,3000000,4000000,5000000,7000000,10000000], t)
    old = [5,7,8,9,10,11,12,13,15,18][i]
    row = [19,19,19,26,30,33,35,36,38,40,42,43,46,47,48,51,52,54,53]
    val = old-5+row[p//10-2] if p in range(20,201,10) else '-'
    return [old,val, val if t<=10000000 else '-']

def main():
    raw = subprocess.check_output(['lake','env','lean','--run','tools/ExportTax.lean'],text=True)
    counts = Counter()
    seen = set()
    for kind,*v in csv.reader(raw.splitlines()):
        counts[kind] += 1
        n = int(v.pop(0))
        if kind == 'excise':
            expected = [n*x for x in (2805,2850,187,180)]
        else:
            d = int(v.pop(0))
            expected = {'bands':allocation,'oil':oil}[kind](n,d)
            seen.add((kind,n,d))
        assert v == list(map(str,expected)), (kind,n,v,expected)
    assert counts == {'excise':8,'oil':6360,'bands':12609},counts
    assert len(seen)==counts['oil']+counts['bands']
    Path('results/tax_checks.json').write_text(json.dumps(counts,indent=2,sort_keys=True)+'\n')
    print('Independent Lean comparisons',dict(counts))

if __name__ == '__main__':
    main()
