"""Emit #print axioms directives for every fiscal theorem, including each data chunk."""
import re
from pathlib import Path

def names():
    for path in (Path('KzLaw/Kernel/Budget.lean'),Path('KzLaw/Kernel/Subtotals.lean'),
                 *sorted(Path('KzLaw').glob('Budget*.lean')),Path('KzLaw/Fiscal.lean'),
                 *sorted(Path('KzLaw/Fiscal').glob('Y*.lean'))):
        namespace=None
        for l in path.read_text().splitlines():
            if l.startswith('namespace '):namespace=l.split()[1]
            if l.startswith('end '):namespace=None
            m=re.match(r'^theorem (\w+)',l)
            if m:
                assert namespace
                yield namespace+'.'+m[1]
if __name__=='__main__':
    for name in names():print('#print axioms '+name)
