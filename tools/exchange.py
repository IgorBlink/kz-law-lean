"""Trace art.14, art.30, the Civil Code and the precise insertion by 320-VIII.
These spans and the first publication are explicit review inputs."""
import json,re,subprocess,sys
from pathlib import Path
from rules import digest,save

SECTIONS=[
 ('Z100000274_','14',381,387,385,391),
 ('Z100000274_','30',699,719,703,723),
 ('K940001000_','173',2555,2555,2553,2553),
 ('K940001000_','175',2575,2575,2573,2573),
 ('K940001000_','238',3281,3281,3285,3285),
 ('K990000409_','452',465,465,468,468),
 ('K990000409_','454',479,485,482,488),
 ('Z2600000320','1/10/3',479,479,None,None),
 ('Z2600000320','2',536,536,None,None)]

def evidence(law,lex):
    rows=[];spans={}
    def read(root,key,num,lang,file,start,end,source):
        lines=(root/file).read_text().splitlines()[start-1:end]
        assert len(lines)==end-start+1 and lines[0] and lines[-1]
        rows.append([source,key,num,lang,file,start,end,digest('\n'.join(lines))])
        spans[source,key,num,lang]=[s.replace('\\','') for s in lines if s and s[0]!='>']
    for key,num,a,b,c,d in SECTIONS:
        for lang,lo,hi in [('ru',a,b),('kk',c,d)]:
            if lo is None:continue
            if key[0]=='K':folder={'ru':'kodeksy','kk':'kodekster'}[lang]
            else:folder={'ru':'zakony','kk':'zandar'}[lang]+('/2010' if key=='Z100000274_' else '/2026')
            read(law,key,num,lang,f'{lang}/{folder}/{key}.md',lo,hi,'law')
    for num,hi in [('14',5),('30',10)]:
        read(lex,'Z100000274_',num,'ru',f'законы/2010/274-IV-о-защите-прав-потребителей/статья-{int(num):03}.md',2,hi,'lex')
    old=spans['law','Z100000274_','30','ru']
    new=spans['lex','Z100000274_','30','ru']
    patch=spans['law','Z2600000320','1/10/3','ru'][0]
    phrase=re.fullmatch(r'3\) подпункт 6\) части первой пункта 1 статьи 30 дополнить словами "([^"]+)";',patch)[1]
    assert old[6].endswith('.') and old[6].startswith('6) ')
    changed=old.copy()
    changed[6]=old[6][:-1]+phrase+'.'
    assert changed==new
    assert spans['law','Z100000274_','14','ru']==spans['lex','Z100000274_','14','ru']
    lean=Path('KzLaw/Exchange.lean').read_text()
    for name,s in [('former',old[6][:-1]),('addition',phrase),('amended',new[6])]:
        assert 'def '+name+' := "'+s+'"' in lean
    return rows

def main(law,lex):
    rows=evidence(law,lex)
    if rows!=json.loads(Path('tools/exchange_hashes.json').read_text()):
        raise ValueError('Review changed exchange sources')
    save('exchange_sources','source act article lang file first last sha256',rows)
    data={}
    out=subprocess.check_output(['lake','env','lean','--run','tools/ExportClauses.lean'],text=True)
    for s in out.splitlines():
        tag,key,*xs=s.split(',')
        dst=data.setdefault(tag,{})
        assert key not in dst
        dst[key]=xs[0] if len(xs)==1 else xs
    assert {k:len(v) for k,v in data.items()}==dict(clause=1134,kind=42,proof=12,state=128,base=81,
        refund=9,read=12,exceptional=768,clock=768)
    Path('results/exchange.json').write_text(json.dumps(data,indent=1)+'\n')

if __name__=='__main__':main(*map(Path,sys.argv[1:]))
