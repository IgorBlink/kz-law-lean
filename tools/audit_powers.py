from pathlib import Path
import re
for stem,ns in [('Kernel/Powers','Powers'),('Kernel/Publication','Publication'),
                ('Wages','Wages'),('Kernel/WorkCalendar','WorkCalendar'),('Teachers','Teachers'),('Powers','Powers')]:
    text=Path('KzLaw',stem+'.lean').read_text()
    for name in re.findall('^theorem ([a-z0-9_]+) ',text,re.M):
        print('#print axioms KzLaw.'+ns+'.'+name)
for f in sorted(Path('KzLaw/Powers').glob('P*.lean')):
    for name in ('anchored','size'):
        print('#print axioms KzLaw.Powers.'+f.stem+'.'+name)
