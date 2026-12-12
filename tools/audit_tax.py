"""Keep each tax proof in the repository axiom audit."""
from pathlib import Path
import re

names=[]
for path,ns in [('TaxRows','Input.'),('Tax','')]:
    for name in re.findall(r'^theorem (\w+)\b',Path('KzLaw',path+'.lean').read_text(),re.M):
        names.append('KzLaw.Tax.'+ns+name)
assert len(set(names)) == len(names) == 26
for name in names:
    print('#print axioms '+name)
