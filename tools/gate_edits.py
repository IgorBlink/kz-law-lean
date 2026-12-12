"""Replay specific, reviewed textual edits. Compare with a unique complete
line inside the same numbered article; do not accept a fuzzy match."""
from datetime import date,timedelta
from pathlib import Path
import json,csv,re,sys
from rules import digest,save
from exceptions import TERMS,treaty
from case_sites import GATES,resolve
from revised_times import siblings

# publication metadata, governing introduction lines including carve-outs,
# expected first day, article 1 point numbers to which those exceptions refer.
INTRO={
 256:('10.01.2026',3749,3755,'2026-07-11',[7,8,70,3]),
 270:('17.03.2026',323,327,'2026-05-17',[1,6,10,13]),
 306:('12.06.2026',3381,3389,'2026-07-01',[10,24,30,33,40,51,52,58,59,71,77,39,5,9,36]),
 343:('09.07.2026',2,2,'2026-09-08',[])}

# Source anchor -> act number, point/subpoint, act heading and instruction lines.
EDITS={
 'edit1':(306,'8/1',413,415,415),
 'edit2':(343,'3/1',17,18,20),
 'edit3':(306,'23/1',1495,1497,1497),
 'edit4':(306,'23/1',1495,1497,1497),
 'edit5':(306,'23/1',1495,1497,1497),
 'edit6':(256,'46/3',747,767,773),
 'edit7':(270,'7/1',203,205,207),
 'edit8':(256,'93/5',2021,2103,2109)}

def read(name):
    with open('results/'+name+'.csv') as f:return list(csv.DictReader(f))

def build(law,lex):
    src={r['act']:Path(r['file']).parent for r in read('source_index') if r['file']}
    catalog={r['id']:r for r in read('catalog')}
    rs=read('gates');ms=read('gate_matches')
    edits={j:EDITS[name] for name,_,_,j in resolve(rs,GATES,'kind') if name in EDITS}
    assert len(edits)==len(EDITS)
    assert {i for i,r in enumerate(rs) if r['kind'] in TERMS and ms[i]['status']=='different'}=={
        i for i in edits if rs[i]['kind'] in TERMS}
    for j,(num,unit,h,i,k) in edits.items():
        r=rs[j];a,n,p,t=(r[z] for z in ('act','article','path','body'))
        assert ms[j]['status']=='different'
        key='Z2600000'+str(num);other=num==343
        pub,x,y,start,exceptions=INTRO[num]
        f=src[key]/'статья-001.md' if other else Path('ru/zakony/2026/'+key+'.md')
        intro=src[key]/'статья-002.md' if other else f
        base=lex if other else law
        lines=(base/f).read_text().splitlines()
        first,sub=unit.split('/')
        heading=lines[h-1].replace('\\','')
        assert heading.startswith(first+'. В ') and catalog[a]['title'].lower() in heading.lower(),(a,heading)
        instructions=[line.replace('\\','') for line in lines[i-1:k] if line]
        assert instructions[0].startswith(sub+') ')
        rule=instructions[-1]
        if num in (306,343):
            assert 'по всему тексту' in instructions[0]
            pieces=re.findall(r'"([^"]+)"',rule)
            assert 'заменить соответственно словами' in rule and len(pieces)%2==0
            half=len(pieces)//2
            pairs=[(z,w)for z,w in zip(pieces[:half],pieces[half:],strict=True) if z in t]
            assert len(pairs)==1
            old,new=pairs[0]
            assert t.count(old)==1
            changed=t.replace(old,new)
        else:
            assert 'изложить в следующей редакции:' in ' '.join(instructions)
            assert ('статье '+n+':' in instructions[0] or 'статьи '+n+' ' in instructions[0]
                    or any(q.startswith('"Статья '+n+'.') for q in instructions))
            changed=rule.removeprefix('"').removesuffix('";').removesuffix('".')
            assert changed.startswith(p+'. ') and treaty(changed[len(p)+2:])=='priority'
            old=new=''
        matches=[(fn,ln) for fn,ln,s in siblings(a,n,src,lex) if s==changed]
        assert len(matches)==1,(a,changed[-60:],matches)
        fn,ln=matches[0]
        metadata=src[key]/'README.md'
        record=(lex/metadata).read_text().splitlines()[4]
        assert record.startswith('Опубликование:') and pub in record
        dates=re.findall(r'\b\d\d\.\d\d\.20\d\d\b',record)
        parse=lambda d:date.fromisoformat('-'.join(reversed(d.split('.'))))
        published=min(map(parse,dates))
        assert published==parse(pub)
        opening=(base/intro).read_text().splitlines()[x-1:y]
        if num==306:
            assert 'с 1 июля 2026 года' in opening[0]
            day=date(2026,7,1)
        elif num==256:
            assert 'шести месяцев' in opening[0]
            day=published.replace(month=published.month+6)+timedelta(days=1)
        else:
            assert 'шестидесяти календарных дней' in opening[0]
            day=published+timedelta(days=61)
        if num==343:
            assert first=='3' and sub=='1' and 'подпункта 4)' in opening[0] and 'подпункта 34)' in opening[0]
        else:assert int(first) not in exceptions
        assert day.isoformat()==start
        yield dict(row=j,act=a,article=n,path=p,before=r['sha256'],after=digest(changed),updated=changed,
                   earlier=r['kind'],later='priority' if not old else r['kind'],old=old,new=new,
                   law=key,unit=unit,origin='lex' if other else 'law',file=f.as_posix(),heading=h,
                   begin=i,command=k,second=fn,secondLine=ln,metadata=metadata.as_posix(),
                   intro=intro.as_posix(),first=x,last=y,published=published.isoformat(),start=start,
                   captured=catalog[a]['ru_date'],proof=digest('\n'.join([heading,*instructions,record,*opening])))

def main(law,lex):
    xs=list(build(law,lex))
    assert [[r['before'],r['after'],r['proof']] for r in xs]==json.loads(Path('tools/gate_edit_hashes.json').read_text())
    save('gate_edits',' '.join(xs[0]),(r.values() for r in xs))
    print('Verified gate changes',len(xs))

if __name__=='__main__':main(*map(Path,sys.argv[1:]))
