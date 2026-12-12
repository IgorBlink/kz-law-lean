"""Verify selected published clauses without bundling downloaded pages.
The fixture contains hashes of normalized paragraphs and local numeric tests."""
import html, json, re, sys
from pathlib import Path
from percentages import matches, heading, digest, MARKER, normal
from catalog import write

CASES=['K030000442_ 92 4/3','K1700000125 28 2','K1700000125 160 3','K1700000125 162 3',
       'K2300000224 58 1','Z010000266_ 5-2 2','Z1200000532 14 7/4']
FIXTURE=Path('tools/percentage_evidence.json')
def blocks(folder,act,lang):
    raw=(folder/f'{act}-{lang}.html').read_text()
    for m in re.finditer(r'<(p|h[1-6])\b([^>]*)>(.*?)</\1>',raw,re.S|re.I):
        anchor=re.search(r'\bid="([^"]+)"',m[2])
        previous=re.search(r'<a name="([^"]+)"></a>\s*$',raw[max(0,m.start()-70):m.start()])
        if not anchor:anchor=previous
        t=' '.join(html.unescape(re.sub('<[^>]*>','',m[3])).replace('\u200b','').split())
        if t:yield m[1],anchor[1] if anchor else '',t

def select(folder,act,lang,article,path):
    found=[];parent='';active=False
    for tag,anchor,t in blocks(folder,act,lang):
        h=heading['ru' if lang=='rus' else 'kk'].match(t)
        if h:
            active=h[1]==article;parent='';section=anchor
            continue
        if not active or tag!='p':continue
        mark=MARKER.match(t)
        if not mark:continue
        if mark[2]=='.':parent=p=mark[1]
        else:p=(parent or '0')+'/'+mark[1]
        if p==path:found.append((anchor or section,t))
    if len(found)!=1:raise ValueError((act,lang,article,path,len(found)))
    return found[0]

def evidence(folder):
    out={}
    for key in CASES:
        act,article,path=key.split()
        pair={}
        for lang in ('rus','kaz'):
            anchor,t=select(folder,act,lang,article,path)
            if act=='K2300000224':
                assert '0,04' in t and ('1 число' if lang=='rus' else '1-і') in t
            if act=='Z1200000532':
                _,lead=select(folder,act,lang,article,'7')
                assert ('не распространяются' in lead if lang=='rus' else 'қолданылмайды' in t)
            if act=='Z010000266_':
                assert ('запрещается' if lang=='rus' else 'тыйым салынады') in t
            parts=[o for _,o in matches(t,'ru' if lang=='rus' else 'kk') if o]
            assert len(parts)==1,(key,lang,parts)
            op,q,i,j=parts[0]
            pair[lang]=dict(id=anchor,sha256=digest(t),op=op,n=q.numerator,d=q.denominator,phrase=t[i:j])
        out[key]=pair
    for lang in ('rus','kaz'):
        paragraphs=[(a,s) for tag,a,s in blocks(folder,'Z2600000350',lang) if tag=='p']
        intro='железнодорожном транспорте' if lang=='rus' else 'Теміржол көлігі туралы'
        i,=[k for k,(_,v) in enumerate(paragraphs) if v.startswith('12. ') and intro in v]
        amend=paragraphs[i:i+4]
        assert '5-2' in amend[1][1]
        exact=('в пункте 2 слова "девяноста процентов плюс одна голосующая акция" заменить словами "семидесяти пяти процентов акций"'
               if lang=='rus' else '2-тармақтағы "тоқсан пайыздан кем плюс бір дауыс беретін акциясы" деген сөздер "кемінде жетпіс бес пайыз акциялары" деген сөздермен ауыстырылсын')
        assert amend[-1][1].rstrip(';.')==exact,amend[-1]
        out['Z2600000350 '+lang]=dict(id=amend[-1][0],sha256=digest('\n'.join(t for a,t in amend)))
    return out

def audit(tests):
    e=json.loads(FIXTURE.read_text())
    records=[]
    for i,t in enumerate(tests):
        if t['comparison'] not in ('operator','value'):continue
        key=' '.join(t[k] for k in ('act','article','path'))
        a,b=e[key]['rus'],e[key]['kaz']
        def triple(x):return x['op'],x['n'],x['d']
        state='same' if triple(a)==triple(b) else 'operator' if triple(a)[1:]==triple(b)[1:] else 'value'
        assert a['id'] and b['id']
        records.append(dict(row=i,act=t['act'],article=t['article'],path=t['path'],archive=t['comparison'],
                            ruAnchor=a['id'],kkAnchor=b['id'],ruPhrase=a['phrase'],kkPhrase=b['phrase'],
                            ruHash=a['sha256'],kkHash=b['sha256'],observed='2026-12-12',status=state))
    assert [' '.join(r[k] for k in ('act','article','path')) for r in records]==CASES
    write('percentage_pairs',records)
    return records

if __name__=='__main__':
    facts=evidence(Path(sys.argv[1]))
    assert facts==json.loads(FIXTURE.read_text()),'The official text or anchors differ from the recorded capture'
    print('Verified 14 official percentage clauses and both amending passages')
