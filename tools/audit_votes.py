import re
from pathlib import Path

names=[]
for stem,ns in [('Kernel/Ballots','Ballots'),('VoteRules','Ballots'),('MeetingSites','Meetings'),
                ('Meetings','Meetings'),('DealVotes','DealVotes')]:
    for name in re.findall(r'^theorem ([a-z0-9_]+) ',Path('KzLaw',stem+'.lean').read_text(),re.M):
        names.append('KzLaw.'+ns+'.'+name)
assert len(set(names))==len(names)==31
for name in names:print('#print axioms '+name)
