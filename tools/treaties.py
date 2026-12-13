"""Index express directions in the treaty-related records outside the numbered model.
Do not infer the history, validity or present status of the underlying instruments.
"""
from collections import Counter
from datetime import date
from pathlib import Path
import re,sys
from catalog import verify,LAW,write
from age_sources import open_rows
from rules import digest

KINDS={'ratification','accession','denunciation'}
RU=re.compile(r'^(?:пресс-релиз +)?(?:(?:статья +)?1 *\. +)?(?:(?P<ratification>ратифицировать)|(?P<accession>республике казахстан присоединиться к)|(?P<denunciation>денонсировать))(?: |$)')
KK=re.compile(r'\b(?:(?P<ratification>ратификациялансын|бекітілсін)|(?P<accession>қосылсын)|(?P<denunciation>күші жойылсын|денонсациялансын))\b')
MONTHS={'ru':'января февраля марта апреля мая июня июля августа сентября октября ноября декабря'.split(),
        'kk':'қаңтар ақпан наурыз сәуір мамыр маусым шілде тамыз қыркүйек қазан қараша желтоқсан'.split()}
def normal(t):
    return ' '.join(t.lower().replace('i','і').replace('ё','е').replace('ə','ә').replace('–','-').split())

def dates(text,lang):
    """Keep multiplicities. Compare endpoints of explicit ranges, without filling the intervening days."""
    t=normal(text)
    months=MONTHS[lang]
    m='('+'|'.join(months)+')'
    day=r'(?<!\d)(\d{1,2})(?: *(?:-|и|және) *(\d{1,2}))? +'
    year=r'(?<!\d)(\d{4}) +'
    ru=lang=='ru'
    reg=(day+m+r' +'+year+'г' if ru else year+r'(?:жылғы|жылы) +'+day+m)
    out=[];mode='explicit'
    for x in re.finditer(reg,t):
        d,e,name,y=x.groups() if ru else (x[2],x[3],x[4],x[1])
        if e:mode='endpoints'
        for k in [d,e] if e else [d]:
            try:out.append(date(int(y),months.index(name)+1,int(k)).isoformat())
            except ValueError:return [],'invalid'
    # Two notes dated in different cities. Each language states their shared year only once.
    if ru and 'брюсселе 7 сентября и астане 1 ноября 2007 года' in t:
        assert out==['2007-11-01']
        out.insert(0,'2007-09-07');mode='sharedYear'
    if not ru and 'брюссельде 2007 жылғы 7 қыркүйекте және астанада 1 қарашада' in t:
        assert out==['2007-09-07']
        out.append('2007-11-01');mode='sharedYear'
    return out,mode if out else 'none'

def parts(src):
    lines=src.splitlines()
    start=lines.index('---',1)+1
    return [(j+1,t.strip().lstrip('# ').replace('\\','').replace('&quot;','"')) for j,t in enumerate(lines)
            if j>=start and t.strip()]

def direction(src,lang):
    if not src:return 'missing'
    seq=parts(src)[1:20]
    if lang=='ru':
        hits=[(i,m) for i,(j,t) in enumerate(seq) if j<=42 and (m:=RU.match(normal(t)))]
        if not hits:return 'unrecognized'
        start,m=hits[0]
        span=[];complete=False
        for n,t in seq[start:start+10]:
            if t.startswith(('Президент','Статья 2','>','|')):
                if t.startswith('| Президент'):complete=True
                break
            span.append((n,t))
            if t.endswith(('.',':')):
                complete=True;break
        if not complete or not span:return 'end'
    else:
        hits=[(i,m) for i,(j,t) in enumerate(seq) if j<=48 and (m:=KK.search(normal(t)))]
        if not hits:return 'unrecognized'
        end,m=hits[0];start=0
        for i,(n,s) in enumerate(seq[:end]):
            if s.startswith(('>','|','БАСПАСӨЗ РЕЛИЗ','(20')) or s.endswith(('.',':')):start=i+1
        span=seq[start:end+1]
    t=' '.join(s for _,s in span)
    if len(t)<30:return 'short'
    values,method=dates(t,lang)
    return dict(action=m.lastgroup,first=span[0][0],last=span[-1][0],sha256=digest(t),
                dates=' '.join(values),method=method)

def read_span(src,lo,hi):
    return ' '.join(t for j,t in parts(src) if int(lo)<=j<=int(hi))

def compare(ru,kk):
    if not ru['action'] or not kk['action']:return 'oneSided' if ru['action'] or kk['action'] else 'neither'
    if ru['action']!=kk['action']:return 'differentAction'
    a=ru['dates'].split();b=kk['dates'].split()
    if not a or not b:return 'incomplete'
    if sorted(a)==sorted(b):return 'sameOrder' if a==b else 'reordered'
    return 'singleDifference' if len(a)==len(b)==1 else 'differentLists'

def collect(law):
    verify(law,LAW)
    cat={r['id']:r for r in open_rows('catalog') if r['category'] in KINDS}
    files={(lang,p.stem):p for lang in ['ru','kk'] for p in (law/lang).rglob('*.md') if p.stem in cat}
    table=[]
    for a in sorted(cat):
        assert cat[a]['scope']=='catalogue'
        out=dict(act=a,category=cat[a]['category'])
        both=[]
        for l in ('ru','kk'):
            p=files.get((l,a));src=p.read_text() if p else ''
            assert (digest(src) if p else '')==cat[a][l+'_sha256']
            data=direction(src,l)
            if isinstance(data,str):
                data=dict(action='',first='',last='',sha256='',dates='',method=data)
            else:
                assert digest(read_span(src,data['first'],data['last']))==data['sha256']
            both.append(data)
            out[l+'_file']=p.relative_to(law).as_posix() if p else ''
            out.update({l+'_'+k:v for k,v in data.items()})
        out['comparison']=compare(*both)
        table.append(dict(id=len(table),key=digest('|'.join(map(str,out.values()))),**out))
    write('treaty_directions',table)
    return table

def stats(rows):
    print('Treaty directions',len(rows),Counter(r['comparison'] for r in rows))
    for l in ('ru','kk'):print(l,Counter(r[l+'_action'] for r in rows),Counter(r[l+'_method'] for r in rows))

def passage(r,l):
    def v(k):return r[l+'_'+k]
    if not v('action'):return 'none'
    ds=v('dates').replace('-','').replace(' ',',')
    return 'some ⟨{},{},0x{},.{},[{}]⟩'.format(v('first'),v('last'),v('sha256'),v('action'),ds)

def emit(rows):
    body=['-- Generated by tools/treaties.py','import KzLaw.Kernel.Treaty','',
          'namespace KzLaw.TreatyData','open KzLaw.Treaty','set_option maxRecDepth 4096',
          'set_option maxHeartbeats 5000000','']
    names=[]
    for i in range(0,len(rows),24):
        data=rows[i:i+24];name=f'b{i//24}';names.append(name)
        body.append(f'def {name} : List Entry := [')
        body.append(',\n'.join('  ⟨"{act}",0x{key},.{category},\n    {ru},\n    {kk}⟩'.format(
          **r,ru=passage(r,'ru'),kk=passage(r,'kk')) for r in data)+']')
        expect=','.join('.'+r['comparison'] for r in data)
        body.append(f'theorem valid{i//24} : {name}.all Entry.checked = true ∧')
        body.append(f'    {name}.map Treaty.compare = [{expect}] := by decide +kernel\n')
    body.append('def rows : List Entry := ['+', '.join(names)+'].flatten')
    body.append('end KzLaw.TreatyData\n')
    Path('KzLaw/TreatyData.lean').write_text('\n'.join(body))

if __name__=='__main__':
    table=collect(Path(sys.argv[1]))
    stats(table)
    emit(table)
