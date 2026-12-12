"""Bind the manual comparison to the exact pinned source spans and export
Lean's decision tables. No substitutions from secondary sources or live APIs."""
from pathlib import Path
import csv,sys,hashlib,json,subprocess

SOURCES=[
 ('ru/kodeksy/K1500000375.md',593,627),('kk/kodekster/K1500000375.md',605,633),
 ('ru/kodeksy/K1500000375.md',4313,4323),('ru/kodeksy/K1500000414.md',953,955),
 ('ru/kodeksy/K1500000414.md',981,989),('ru/kodeksy/K2500000214.md',24964,25036),
 ('kk/kodekster/K2500000214.md',24966,25022),('ru/zakony/2025/Z2500000239.md',87,87)]
VALUES=[
 ('annual',360,'601','613',r'превышающем (\d+)-кратный',r'(\d+) еселенген мөлшер.нен асатын'),
 ('month',300,'24978','24966',r'не превышает (\d+)-кратный',r'(\d+) еселенген мөлшерінен аспайтын'),
 ('rate',0,'25000','24988',r'ставки в размере (\d+) процентов',r'(\d+) пайыз'),
 ('individual',25,'25014','25002',r'не позднее (\d+) числа',r'(\d+)-інен кешіктірілмей'),
 ('agent',15,'25034','25022',r'не позднее (\d+) числа',r'(\d+)-інен кешіктірмей')]

def pins(root):
    ans=[]
    for f,lo,hi in SOURCES:
        part='\n'.join((root/f).read_text().splitlines()[lo-1:hi])
        ans.append([f,lo,hi,hashlib.sha256(part.encode()).hexdigest()])
    return ans

def main(root):
    import re
    bound=pins(root)
    if bound!=json.loads(Path('tools/business_hashes.json').read_text()):
        raise ValueError('Review the business rules after a source revision')
    rows=[]
    for key,num,ru,kk,rpat,kpat in VALUES:
        first,second=(0,1) if key=='annual' else (5,6)
        for src,at,pattern in [(first,ru,rpat),(second,kk,kpat)]:
            f=SOURCES[src][0]
            t=(root/f).read_text().splitlines()[int(at)-1]
            found=re.findall(pattern,t)
            if found!=[str(num)]:raise ValueError((f,at,pattern,found))
            rows.append([key,f[:2],f,at,num,hashlib.sha256(t.encode()).hexdigest()])
    with open('results/business_sources.csv','w',newline='') as fp:
        writer=csv.writer(fp,lineterminator='\n')
        writer.writerow('key lang file line value sha256'.split())
        writer.writerows(rows)
    output=subprocess.check_output(['lake','env','lean','--run','tools/ExportLists.lean'],text=True)
    data={'item':{},'fold':{},'annual':{},'month':{}}
    for line in output.splitlines():
        mode,*rest=line.split(',')
        if mode=='limits':
            data['limits']=list(map(int,rest))
            continue
        cut=-3 if mode=='annual' else -1
        key='/'.join(rest[:cut])
        assert key not in data[mode]
        data[mode][key]=rest[-3:] if mode=='annual' else rest[-1]
    assert data['limits']==[4325,360*4325,300*4325]
    assert [len(data[k]) for k in ('item','fold','annual','month')]==[90,18,60,12]
    Path('results/transitions.json').write_text(json.dumps(data,indent=1)+'\n')
    print('Checked source spans',len(bound),'bilingual rows',len(rows),'tables',list(data))

if __name__=='__main__':main(Path(sys.argv[1]))
