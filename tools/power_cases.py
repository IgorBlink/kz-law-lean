"""Compare a local, optional capture of both official pages. Never publish it."""
from pathlib import Path
from rules import digest
from insolvency import paras
import sys, json, subprocess, csv
from collections import defaultdict

def anchors(law,base):
    out=[]
    for lang,folder,spans in [
        ('rus','ru/zakony',[(213,262),(375,383),(1221,1221),(1247,1287),(1299,1315),(1339,1345),(173,201)]),
        ('kaz','kk/zandar',[(217,266),(395,403),(1189,1234),(1255,1298),(1305,1324),(1345,1351),(161,204)])]:
        for art,(first,last) in zip(['7','11','34','35-1','37','42','8'],spans,strict=True):
            ident='2019/Z1900000293' if art=='8' else '2016/Z1600000480'
            path=folder+'/'+ident+'.md'
            s=(law/path).read_text().splitlines()[first-1:last]
            assert len(s)==last-first+1
            out.append(dict(file=path,first=first,last=last,article=art,lang=lang,sha256=digest('\n'.join(s))))
    if base:
        for lang,spans in [('rus',[(8,8),(46,49),(59,60),(112,112)]),('kaz',[(8,8),(50,53),(63,64),(116,116)])]:
            s=paras((base/('V2000020622-'+lang+'.html')).read_text())
            for item,(a,b) in zip(['basis','9','13','35'],spans,strict=True):
                if item!='basis':assert s[a].startswith(item+'.')
                out.append(dict(url='https://adilet.zan.kz/'+lang+'/docs/V2000020622',article=item,
                    lang=lang,paragraph=a,through=b,sha256=digest('\n'.join(s[a:b+1]))))
    return out

def main(law,base=None):
    pinned=json.loads(Path('tools/power_hashes.json').read_text())
    assert anchors(law,base)==[r for r in pinned if base or 'file' in r]
    lines=subprocess.check_output(['lake','env','lean','--run','tools/ExportPowers.lean'],text=True)
    data=defaultdict(dict)
    for kind,*row in csv.reader(lines.splitlines()):
        key=','.join(row[:1] if kind=='role' else row[:-1])
        assert key not in data[kind]
        data[kind][key]=row[1:] if kind=='role' else row[-1]
    assert {k:len(v) for k,v in data.items()}==dict(ask=729,teachers=9,route=32,role=8,day=32)
    Path('results/power_cases.json').write_text(json.dumps(data,indent=1)+'\n')
    print('Lean cases',sum(map(len,data.values())), 'pinned source ranges',len(pinned),
          'external paragraphs rechecked' if base else 'external captures not supplied')

if __name__=='__main__':
    if not __debug__:raise RuntimeError('Enable assertions')
    main(*map(Path,sys.argv[1:]))
