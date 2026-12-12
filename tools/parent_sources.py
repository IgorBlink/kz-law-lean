"""Pin the bilingual bank reporting example and all 28 recovered list boundaries.
Optional local HTML checks the same passages against Adilet. No web access in a rebuild."""
import json,re,sys
from pathlib import Path
from age_sources import norm,open_rows
from catalog import verify,LAW,write
from rules import digest
from percentage_sources import blocks

ORDER='V2500037396';CHANGE='V2600040244'
TAX='K2500000214';BUDGET='Z2500000239'
PIN=Path('tools/parent_evidence.json')
def collect(law,pages=None,record=False):
    verify(law,LAW)
    saved={} if record else json.loads(PIN.read_text())
    pins={'groups':{r['parsed']:r['sha256'] for r in open_rows('parent_repairs')},'lines':{}}
    assert len(pins['groups'])==28
    rows=[]
    for l,short in [('rus','ru'),('kaz','kk')]:
        ru=l=='rus'
        def store(act,k,line,block,anchor,t,archive=''):
            key=l+'/'+k
            pins['lines'][key]=[act,line,block,anchor,digest(t)]
            rows.append(dict(language=l,role=k,act=act,line=line,block=block,anchor=anchor,
                             archive=archive,sha256=digest(t)))
        for act in [TAX,BUDGET]:
            path,=(law/short).rglob(act+'.md')
            raw=[norm(t) for t in path.read_text().splitlines()]
            web=list(blocks(pages,act,l)) if pages else []
            loc=([('bank'+str(i),(1631 if ru else 1627)+2*i,(802 if ru else 801)+i) for i in range(76)]
                 if act==TAX else [('minimum',81,36),('index',87,39)])
            for k,line,b in loc:
                t=raw[line-1]
                if web:
                    _,anchor,v=web[b]
                    assert t==norm(v),(act,k,short,t[:60],v[:60])
                else:anchor=saved['lines'][l+'/'+k][3]
                if k in ('minimum','index'):assert ('85 000' if k=='minimum' else '4 325') in t
                store(act,k,line,b,anchor,t)
        if not pages:
            for k in ('originalStart','original','initialForm','amended','currentForm','change','start','publication'):
                key=l+'/'+k
                a,line,b,anchor,sha=saved['lines'][key]
                pins['lines'][key]=[a,line,b,anchor,sha]
                rows.append(dict(language=l,role=k,act=a,line=line,block=b,anchor=anchor,
                    archive='12.11.2025' if k in ('originalStart','original','initialForm') else '',sha256=sha))
            continue
        texts={}
        for name,checks in [(ORDER+'-old',[('originalStart',22),('original',376 if ru else 371),
                                           ('initialForm',425 if ru else 421)]),
                            (ORDER,[('amended',343 if ru else 374),('currentForm',382 if ru else 425)]),
                            (CHANGE,[('change',314 if ru else 369),('start',25 if ru else 26)])]:
            web=list(blocks(pages,name,l))
            for k,b in checks:
                _,anchor,t=web[b];t=norm(t);texts[k]=t
                store(name.split('-')[0],k,'',b,anchor,t,'12.11.2025' if name.endswith('-old') else '')
        assert texts['amended']==texts['change'] and texts['initialForm']==texts['currentForm']
        assert ('1 января 2026' if ru else '2026 жылғы 1 қаңтар') in texts['originalStart']
        for k,count in [('original','12'),('change','360')]:
            assert re.findall(r'\d+',texts[k])==['2','1','3','100']+([count,'1'] if ru else ['1',count])
            assert ('превышает' if ru else 'асатын') in texts[k]
        assert ('ежеквартально' if ru else 'тоқсан сайын') in texts['currentForm'] and '15' in texts['currentForm']
        assert texts['start'].startswith('4. ' if ru else '3. ')
        assert ('десяти календарных дней' if ru else 'күнтізбелік он күн') in texts['start']
        assert [t.split('.')[0] for _,_,t in web[:27] if re.match(r'^\d+\. ',t)]==['1','2','4' if ru else '3']
        source=(pages/f'{CHANGE}-{l}-info.html').read_text()
        pub,=re.findall(r'[^<>]{1,140}30\.10\.2026[^<>]*',source)
        store(CHANGE,'publication','','','',norm(pub))
    assert len(pins['lines'])==len(rows)==172
    if record:
        assert pages
        PIN.write_text(json.dumps(pins,sort_keys=True,indent=1)+'\n')
    else:assert saved==pins
    write('parent_sources',rows)
    print('Bank evidence',len(rows),'source checks, 28 recovered spans')

if __name__=='__main__':
    args=sys.argv[1:]
    collect(Path(args[0]),Path(args[1]) if len(args)>1 else None,'--record' in args)
