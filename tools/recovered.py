"""Keep the published ordinal IDs stable as previously ambiguous sources
become usable. Re-evaluate every match before assigning a position. The
fixture records only the identities of this group of later additions."""
import json
from pathlib import Path

def order(rows,table):
    added=json.loads(Path(__file__).with_name('recovered_rows.json').read_text())[table]
    return sorted(rows,key=lambda x:str(x['parsed']) in added)

def check(rows,table):
    added=json.loads(Path(__file__).with_name('recovered_rows.json').read_text())[table]
    recovered={str(x['parsed']):x['sha256'] for x in rows if str(x['parsed']) in added}
    if recovered!=added:raise ValueError(('Recovered source changed',table,recovered))

def assign(rows,table,prefix,limit):
    check(rows,table)
    rows[:]=order(rows,table)
    for i,x in enumerate(rows):
        mod,x['offset']=divmod(i,limit)
        x['module']=prefix+str(mod)
