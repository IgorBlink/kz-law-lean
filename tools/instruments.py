"""Index supplementary acts by operation. Keep unresolved operative clauses explicitly unknown."""
import csv, datetime, json, re, sys
from pathlib import Path
from catalog import records, write

patterns={
 'amendment':('amend',r'внести\b'),
 'ratification':('ratify',r'ратифицировать\b'),
 'accession':('join',r'(?:республике казахстан )?присоединиться\b'),
 'denunciation':('denounce',r'денонсировать\b'),
 'repeal':('repeal',r'признать (?:утративш\w+ силу|недействующ\w+)'),
 'commencement':('enact',r'ввести в действие\b'),
 'transfer':('transfer',r'установить (?:размер|объем) гарантированного трансферта'),
 'budget':('budget',r'утвердить республиканский бюджет'),
 'suspension':('suspend',r'приостановить\b')}
def first(body):
    for line in body.splitlines():
        if not line.strip() or line.startswith(('>','# ')):continue
        if re.match(r'^(?:пресс-релиз|\(официальный перевод\))',line,re.I):continue
        line=re.sub(r'^(?:#+\s*)?Статья 1(?:\s*\.|$)\s*','',line,flags=re.I)
        if line:return line
    return ''
def stamp(d):return datetime.date.fromisoformat(d).strftime('%Y%m%d')
def main(folder):
    catalog={x['id']:x for x in csv.DictReader(open('results/catalog.csv')) if x['scope']=='catalogue'}
    rows=[];terms=[]
    for a,t,d,_,s in records(folder/'ru'):
        if a not in catalog:continue
        c=catalog[a];topic=c['category']
        action,expr=patterns[topic]
        phrase=first(s.split('\n---\n',1)[1])
        found=re.match(expr,phrase,re.I)
        kk='(some '+stamp(c['kk_date'])+')' if c['kk_date'] else 'none'
        instr='(some .'+action+')' if found else 'none'
        assert re.fullmatch(r'[A-Z0-9_]+',a)
        terms.append(f'  ⟨"{a}", .{action}, {instr}, {stamp(d)}, {kk}⟩')
        rows.append(dict(id=a,topic=topic,instruction=action if found else '',evidence=found[0] if found else ''))
    assert len(rows)==len(catalog)
    out=Path('KzLaw/Instruments.lean')
    body=['import KzLaw.Kernel.Instrument','','namespace KzLaw.Instruments','open KzLaw.Instrument']
    for i in range(0,len(rows),120):
        k=i//120
        body+=['',f'noncomputable def batch{k} : List Entry := [',',\n'.join(terms[i:i+120])+']',
               f'theorem batch{k}_ok : batch{k}.all Entry.consistent = true := by decide +kernel']
    body.extend(['','end KzLaw.Instruments',''])
    out.write_text('\n'.join(body))
    write('instruments',rows)
    print('operative verb',sum(bool(x['instruction']) for x in rows),'of',len(rows))
if __name__=='__main__': main(Path(sys.argv[1]))
