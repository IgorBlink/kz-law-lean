from pathlib import Path
import re
for stem,ns in [('Kernel/Addresses','Addresses'),('Constitution','Constitution'),('ArchiveCases','ArchiveCases')]:
    text=Path('KzLaw',stem+'.lean').read_text()
    for name in re.findall('^theorem ([a-z0-9_]+) ',text,re.M):
        print('#print axioms KzLaw.'+ns+'.'+name)
for f in sorted(Path('KzLaw/Addresses').glob('B*.lean')):
    print('#print axioms KzLaw.Addresses.'+f.stem+'.checked')
