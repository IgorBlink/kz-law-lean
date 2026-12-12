"""Trace the two edits at Act 259 art 1(25)(19). Inputs are two pinned
repositories. Optional public HTML captures are verified without changing results."""
import csv, hashlib, html, re, sys
from pathlib import Path
from datetime import date, timedelta
from catalog import verify, LAW, LEX, write

ACT='Z2600000259'
TARGET='Z030000474_'
EDIT='Z2600000352'
EARLY='пятого, тринадцатого – двадцать восьмого и семьдесят восьмого'
EXTRA=', сто тридцать шестого'
OLD='сорокового – двести двадцатого'
NEW='сорокового – семьдесят седьмого, семьдесят девятого – сто тридцать пятого, сто тридцать седьмого – двести двадцатого'
KK='бесінші, он үшінші – жиырма сегізінші және жетпіс сегізінші'
KEXTRA=', бір жүз отыз алтыншы'
KOLD='қырқыншы – екі жүз жиырмасыншы'
KNEW='қырқыншы – жетпіс жетінші, жетпіс тоғызыншы – бір жүз отыз бесінші, бір жүз отыз жетінші – екі жүз жиырмасыншы'
HEADS={3:22,13:23,27:24,29:25,33:26,38:27,41:28,58:29,108:30,137:31,164:32,172:33,221:34}

def digest(b):
    return hashlib.sha256(b).hexdigest()

def table(name):
    with Path('results',name+'.csv').open() as f:
        return list(csv.DictReader(f))

def normalize(s):
    return re.sub(r'[\s\\\u00ad\u200b]+','',s)

def lines(path):
    return ['']+path.read_text().splitlines()

def check_pages(folder,lang,block):
    def page(act):
        name=folder/f'omb-{lang}-{act}.html'
        txt=name.read_text()
        values=[normalize(html.unescape(re.sub('<[^>]*>',' ',s))) for s in txt.splitlines()]
        print(name.name,digest(name.read_bytes()))
        return list(filter(bool,values))
    act=page(ACT)
    parts=[normalize(x) for x in block]
    assert act.count(parts[0])==1
    k=act.index(parts[0])
    assert act[k:k+222]==parts
    target=page(TARGET)
    for n in (78,136):
        candidates=[i for i,x in enumerate(target) if x==parts[n-1] and '01.07.2026' in target[i-1]]
        assert len(candidates)==1
        i=candidates[0]
        assert '01.01.2027' in target[i-2] and ('15-29' if n==78 else '15-30') in target[i-4]
    edit=page(EDIT)
    if lang=='rus':
        lists=[s+' подпункта 19) пункта 25' for s in (EARLY+EXTRA,NEW)]
        words=[['семьдесят восьмого',EXTRA],[OLD,NEW],['третьего пункта 31 статьи 1','30 июня 2026']]
    else:
        lists=['19) тармақшасының '+s+' абзацтарын' for s in (KK+KEXTRA,KNEW)]
        words=[['жетпіс сегізінші',KEXTRA],[KOLD,KNEW],['31-тармағының үшінші абзацын','30 маусымнан']]
    for s,prefix,when in zip(lists,['3)','6)'],(['1 июля 2026','1 января 2027'] if lang=='rus'
                                              else ['2026 жылғы 1 шілде','2027 жылғы 1 қаңтар'])):
        assert sum(l.startswith(prefix) and normalize(s) in l and normalize(when) in l for l in act)==1
    for pair in words:
        assert any(all(normalize(t) in x for t in pair) for x in edit)
    print(lang,'verified 222 lines, two date lists, both amendment edits and both target notes')

def schedule(i,early,late):
    return { (True,True):'both', (True,False):'july',
             (False,True):'january', (False,False):'general' }[i in early,i in late]

def main(law,lex,pages=None):
    verify(law,LAW)
    verify(lex,LEX)
    catalog={x['id']:x for x in table('catalog')}
    index={x['act']:x for x in table('source_index')}
    pub={x['act']:x for x in table('publication')}
    for key,day,start in [(ACT,'2026-01-17','2026-03-19'),(EDIT,'2026-08-21','2026-10-21')]:
        assert pub[key]['ru']==pub[key]['kk']==day
        assert pub[key]['sha256']==index[key]['sha256']==digest((lex/index[key]['file']).read_bytes())
        assert (date.fromisoformat(day)+timedelta(days=61)).isoformat()==start
    folder=(lex/index[EDIT]['file']).parent
    amendment=lines(folder/'статья-019-5.md')
    commencement=lines(folder/'статья-002.md')
    assert amendment[179].startswith('31. В Закон Республики Казахстан от 16 января 2026 года')
    assert catalog[ACT]['title'] in amendment[179] and amendment[180]=='в пункте 1 статьи 2:'
    assert amendment[181]=='подпункт 3) после слов "семьдесят восьмого" дополнить словами "'+EXTRA+'";'
    assert amendment[182]==f'в подпункте 6) слова "{OLD}" заменить словами "{NEW}".'
    assert 'шестидесяти календарных дней после дня его первого официального опубликования' in commencement[2]
    assert [l for l in commencement[3:6] if '31' in l]==[
        '2) абзаца третьего пункта 31 статьи 1, который вводится в действие с 30 июня 2026 года;']
    assert commencement[6].startswith('2. Установить')
    blocks={}
    for lang,subdir in [('rus','ru/zakony'),('kaz','kk/zandar')]:
        def get(key,year,stamp):
            path=law/subdir/str(year)/(key+'.md')
            keylang=subdir[:2]
            assert digest(path.read_bytes())==catalog[key][keylang+'_sha256']
            assert catalog[key][keylang+'_date']==stamp
            return lines(path)
        ru=lang=='rus'
        src=get(ACT,2026,'2026-09-07' if ru else '2026-07-04')
        dst=get(TARGET,2003,'2026-09-09' if ru else '2026-06-12')
        assert src[1657].startswith('25\\.') and '2003' in src[1657]
        assert src[2641].startswith('19\\)') and src[3085].startswith('26\\.')
        block=[s for s in src[2641:3085] if s]
        assert len(block)==222 and block==src[2641:3085:2]
        for i,a in HEADS.items():
            assert block[i-1].startswith(f'Статья 15-{a}.' if ru else f'15-{a}-бап.')
        blocks[lang]=block
        if ru:
            assert EARLY+EXTRA+' подпункта 19) пункта 25' in src[7393] and 'с 1 июля 2026' in src[7393]
            assert OLD+' подпункта 19) пункта 25' in src[7403] and 'с 1 января 2027' in src[7403]
            assert 'шестидесяти календарных дней' in src[7387] and '352-VIII' in src[7401]
            for n,line in [(78,2488),(136,2498)]:
                assert dst[line]==block[n-1] and '01.07.2026' in dst[line-2]
                assert '01.01.2027' in dst[line-4]
            assert 'Абзац второй подпункта 4 пункта 5 статьи 15-29' in dst[2486]
            assert 'Часть четвертая пункта 5 статьи 15-30' in dst[2496]
            for start,count,point in [(177,4,5),(209,8,12)]:
                assert block[start-1].startswith(str(point)+'\\.')
                for j in range(count):
                    assert block[start+j].startswith(str(j+1)+'\\)')
        else:
            assert '19) тармақшасының '+KK+' абзацтарын' in src[7397] and '1 шілдеден' in src[7397]
            assert '19) тармақшасының '+KOLD+' абзацтарын' in src[7403] and '1 қаңтардан' in src[7403]
            assert '15-29-бап 01.06.2026, 01.01.2027' in dst[2382] and '15-30-бап 01.01.2027' in dst[2388]
        if pages:
            check_pages(pages,lang,block)
    pair,=[r for r in table('paragraphs') if (r['owner'],r['point'],r['sub'])==(ACT,'25','19')]
    early=set(map(int,pair['left_parts'].split()))
    late=set(map(int,pair['right_parts'].split()))
    assert early=={5,*range(13,29),78,136} and late==set(range(40,221))
    revised={*range(40,78),*range(79,136),*range(137,221)}
    assert late-revised=={78,136} and not revised- late
    rows=[]
    article=''
    for i,(ru,kk) in enumerate(zip(blocks['rus'],blocks['kaz'],strict=True),1):
        if i in (2,40):
            article=''
        if i in HEADS:
            article='15-'+str(HEADS[i])
        key={78:'5/4 paragraph 2',136:'5 paragraph 4',218:'12 notice',
             219:'12 refiling',220:'12 recommendation'}.get(i,'')
        if 178<=i<=181:
            key=f'5/{i-177}'
        if 210<=i<=217:
            key=f'12/{i-209}'
        rows.append(dict(paragraph=i,ruLine=2639+2*i,kkLine=2639+2*i,article=article,detail=key,
                         julyKK=schedule(i,early-{136},late),septemberRU=schedule(i,early,late),
                         amended=schedule(i,early,revised),ruSha256=digest(ru.encode()),kkSha256=digest(kk.encode())))
    write('ombudsman',rows)
    print('Verified',len(rows),'pairs of source lines and 3 versions of the commencement lists')

if __name__=='__main__':
    main(*map(Path,sys.argv[1:]))
