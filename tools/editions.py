"""Pin the scope of both editions. Optional Adilet checks consume local HTML.
Do not infer a deletion from absence of a p element. Exclusions can be spans."""
from pathlib import Path
from collections import defaultdict,Counter
import html,json,re,sys
from age_sources import norm,open_rows
from catalog import LAW,verify,write
from rules import digest,POINT,SUB
from bilingual import heading
from percentage_sources import blocks

MARKET='Z030000474_'
FUND='Z030000423_'
EDIT='Z2600000352'
PIN=Path('tools/edition_evidence.json')
ROUTES={'9/2':['8/3','8/4','8/5','8/6','8/7'],'10/4':['8/1','8/3','8/4','8/7'],
        '13':['8/4','8/7','10/1','10/2','10/6','10/7','11/3','11/4']}

def patch(before,instruction):
    old,new=re.findall(r'"([^"]+)"',instruction)
    if before.count(old)!=1:raise ValueError(instruction)
    # In the two list edits the initial comma becomes a word separator.
    return before.replace(old,(' ' if old.startswith(',') else '')+new)

def addresses(text,language):
    if language=='rus':
        pat=r'подпункт\w*\s+([\d), и]+)\s+пункта (\d+)'
        groups=[(p,items) for items,p in re.findall(pat,text)]
    else:
        pat=r'(\d+)-тармағының ([\d), және]+)\s+тармақша'
        groups=re.findall(pat,text)
    return [p+'/'+q for p,items in groups for q in re.findall(r'(\d+)\)',items)]

def site(pages,act,language):
    return (pages/f'{act}-{language}.html').read_text()

def market(law,pages):
    evidence=[]
    for l,short in [('rus','ru'),('kaz','kk')]:
        ru=l=='rus'
        lawPath,=(law/short).rglob(MARKET+'.md')
        fundPath,=(law/short).rglob(FUND+'.md')
        old=[norm(s) for s in lawPath.read_text().splitlines()]
        course=234 if ru else 232
        fund=norm(fundPath.read_text().splitlines()[course-1])
        def record(what,act,v,line=0,anchor=''):
            evidence.append(dict(language=l,role=what,act=act,line=line,anchor=anchor,sha256=digest(v)))
        record('training',FUND,fund,course)
        start=846 if ru else 794
        edits={'gateway':13,'9/2':17,'10/4':30,'13':52 if ru else 50}
        for k,b in {'8/7':11,**edits}.items():
            line=start+2*b
            t=old[line-1]
            if k in ROUTES:assert addresses(t,l)==ROUTES[k],(l,k,addresses(t,l))
            record('archive '+k,MARKET,t,line)
        if not pages:continue
        amend=list(blocks(pages,EDIT,l))
        article=list(blocks(pages,MARKET,l))
        base=356 if ru else 357
        assert amend[145][2].startswith('14.') and amend[172][2].startswith('4)') and '9-5' in amend[172][2]
        assert amend[189][2].startswith('5)') and '9-6' in amend[189][2]
        assert '7)' in amend[181][2] and ('исключить' if ru else 'алып тасталсын') in amend[181][2]
        assert 'шестидесяти' in amend[767][2] if ru else 'алпыс' in amend[770][2]
        assert ('пятнадцатого, шестнадцатого и семнадцатого' if ru else
                'он бесінші, он алтыншы және он жетінші') in amend[768][2]
        for j in [145,*range(172,189),*range(766,778)]:
            record('edit '+str(j),EDIT,norm(amend[j][2]),anchor=amend[j][1])
        info=(pages/f'{EDIT}-{l}-info.html').read_text()
        pub,=[norm(html.unescape(re.sub('<[^>]*>',' ',r))) for r in re.findall(r'<tr\b[^>]*>(.*?)</tr>',info,re.S)
              if '21.08.2026' in r]
        assert re.findall(r'\d\d\.\d\d\.\d{4}',pub)==['21.08.2026']*2+['25.08.2026']
        record('publication',EDIT,pub)
        body=site(pages,MARKET,l)
        offset=body.index('id="'+article[base][1]+'"')
        stop=body.index('id="'+article[base+14][1]+'"',offset)
        section=body[offset:stop]
        note,=re.findall(r'7\) (?:исключен|алып тасталды)[^<]*23\.07\.2026.*?<br\s*/?>',section,re.S)
        assert EDIT in note and '352-VIII' in note
        record('exclusion',MARKET,norm(html.unescape(re.sub('<[^>]*>','',note))),anchor=article[base][1])
        assert [q[1] for _,_,s in article[base:base+14] if (q:=SUB.fullmatch(norm(s)))]==list('123456')
        for j in range(14):
            _,z,t=article[base+j]
            t=norm(t)
            record('amended 8 line '+str(j),MARKET,t,anchor=z or article[base][1])
            if j!=12:
                original=old[start-1+2*(j+(j>=11))]
                if ru and j==10:original=original.removesuffix(';')+'.'
                assert t==original,(l,j,t[:28])
        for k,j in zip(edits,[12,16,29,49],strict=True):
            _,z,t=article[base+j]
            before=old[start-1+edits[k]*2]
            actual=patch(before,amend[182+list(edits).index(k)][2])
            assert actual==norm(t),(l,k,actual[-165:],t[-165:])
            if k in ROUTES:assert addresses(actual,l)==[x for x in ROUTES[k] if x!='8/7']
            record('amended '+k,MARKET,actual,anchor=z or article[base+{12:0,16:14,29:25,49:49}[j]][1])
    return evidence

def webScopes(pages,keys):
    found=defaultdict(list)
    for a in sorted({a for a,n,p in keys}):
        for lang,short in [('rus','ru'),('kaz','kk')]:
            n=p=''
            for tag,anchor,t in blocks(pages,a,lang):
                t=norm(t)
                h=heading[short].match(t)
                if h:n=h[1];p='';continue
                q=POINT.match(t)
                if q:p=q[1]
                if (a,n,p) in keys:
                    found[keys[a,n,p],lang].append((anchor,t))
    # The Russian heading and paragraphs are separated with br elements.
    body=site(pages,FUND,'rus')
    part=body[body.index('<h3 id="z90"'):].split('</h3>',2)[1]
    russian=[norm(re.sub('<[^>]*>','',html.unescape(x))) for x in re.split('<br\s*/?>',part) if len(x.strip())>6]
    kazakh=list(blocks(pages,FUND,'kaz'))
    assert 'Z030000474_' in part and 'z1794' in part and '259-VIII' in russian[6]
    assert kazakh[104][0]=='h3'
    for l,words,anchor in [('rus',russian,'z1794'),('kaz',[norm(t) for _,_,t in kazakh[98:104]],'z451')]:
        assert [m[1] for t in words if (m:=POINT.match(t))]==['1','2']
        assert '9-4' in words[5] and not found.get(('2483',l))
        found['2483',l]=[(anchor,t) for t in words[:6]]
    return found

def compare(pages,g,raw,children,web):
    key=g['id'];a=g['act']
    skip={int(x['parsed'])-int(g['first']) for x in children if x['live']=='0'}
    live=[x['path'].split('/')[1] for x in children if x['live']=='1']
    row={}
    for l in ['rus','kaz']:
        seq=web[key,l];words=[t for _,t in seq]
        labels=[m[1] for t in words if (m:=SUB.fullmatch(t))]
        if key!='2483':
            assert labels==[x['path'].split('/')[1] for x in children] or labels==live
        if l=='rus':
            expected=labels
            if key=='2483':status='replaced'
            elif raw==words:status='matched'
            elif skip and [t for i,t in enumerate(raw) if i not in skip]==words:status='notes'
            else:status='changed'
            row.update(status=status)
        else:assert labels==expected
        if status=='notes':
            body=site(pages,a,l)
            start=body.index('id="'+seq[0][0]+'"')
            end=body.index(words[-1][:45],start)
            notes=re.findall(r'(\d+(?:-\d+)?)\) (?:исключен|алып тасталды)',body[start:end])
            assert notes==[x['path'].split('/')[1] for x in children if x['live']=='0']
        row[l+'Hash']=digest('\n'.join(words))
        row[l+'Anchor']=seq[0][0]
    return row

def collect(law,pages=None,record=False):
    verify(law,LAW)
    if record and not pages:raise ValueError('Adilet HTML required to update pins')
    saved={} if record else json.loads(PIN.read_text())
    groups=open_rows('parent_repairs')
    children=defaultdict(list)
    for r in open_rows('parent_items'):children[r['id']].append(r)
    with open('build/lines.jsonl') as f:stream=[norm(json.loads(s)[-1]) for s in f]
    keys={(g['act'],g['article'],g['parent']):g['id'] for g in groups}
    assert len(keys)==28
    web=webScopes(pages,keys) if pages else None
    rows=[]
    for i,g in enumerate(groups):
        raw=stream[int(g['first'])-1:int(g['last'])]
        date=re.search(r'^last_amended: ([0-9-]+)',(law/g['file']).read_text(),re.M)
        item=dict(id=g['id'],act=g['act'],article=g['article'],parent=g['parent'],archiveDate=date[1] if date else '',
                  archivedHash=digest('\n'.join(raw)))
        if pages:item.update(compare(pages,g,raw,children[g['id']],web))
        else:item.update({k:v for k,v in saved['groups'][i].items() if k not in item})
        rows.append(item)
    assert Counter(r['status'] for r in rows)==dict(matched=21,changed=4,replaced=1,notes=2)
    proof=market(law,pages)
    if pages:
        for r in proof:
            if r['role']=='training':assert digest(web['2483',r['language']][4][1])==r['sha256']
    else:
        assert proof==[r for r in saved['evidence'] if r['line']]
        proof=saved['evidence']
    pins=dict(groups=rows,evidence=proof)
    if record:PIN.write_text(json.dumps(pins,indent=1)+'\n')
    else:assert pins==saved
    write('edition_groups',rows)
    write('edition_sources',proof)
    print('Edition comparison',len(rows),'lists and',len(proof),'source checks')

if __name__=='__main__':
    args=sys.argv[1:]
    collect(Path(args[0]),Path(args[1]) if len(args)>1 else None,'--record' in args)
