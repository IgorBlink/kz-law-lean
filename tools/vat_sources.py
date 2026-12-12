"""Pin the two Tax Code texts, a second archive and two guidance notes.
The HTML comparison is optional. Only fingerprints and anchors are stored."""
from pathlib import Path
import html,json,re,sys
from tax_tables import sections,CODE
from percentage_sources import blocks
from catalog import LAW,LEX,verify,write
from rules import digest

ARTICLES={64:8,99:20,100:1,101:12,102:7,447:5,449:12}
FIX=Path('tools/vat_evidence.json')
GUIDANCE={
    'ulytau':('https://www.gov.kz/org/kgd-ulytau/press/news/details/1313947?lang=ru',
              'До совершения сделки, если заранее известно, что она приведет к превышению установленного порога.'),
    'kostanay':('https://www.gov.kz/org/kgd-kostanay/press/news/details/1299692?lang=ru',
                'Если планируется сделка, которая приведет к превышению, — заявление подается до ее совершения.')}
def normal(t):return ' '.join(t.replace('\u200b','').split())

def published(pages):
    records={}
    for lang in ['rus','kaz']:
        data=list(blocks(pages,CODE,lang))
        for n,length in ARTICLES.items():
            j,=[i for i,x in enumerate(data) if x[-1].startswith((f'Статья {n}. ',f'{n}-бап. '))]
            for k in range(1,length+1):
                tag,anchor,body=data[j+k]
                assert tag=='p'
                records[f'{lang}-{n}-{k}']=[anchor,digest(body)]
    for region,(url,text) in GUIDANCE.items():
        raw=(pages/(region+'.html')).read_text()
        body=normal(html.unescape(re.sub('<[^>]*>',' ',raw)))
        assert text in body
        if region=='ulytau':assert '43 250 000' in body
        records[region]=[url,digest(text)]
    return records

def main(law,lex,pages=None):
    verify(law,LAW);verify(lex,LEX)
    ref=json.loads(FIX.read_text())
    if pages:
        assert published(pages)==ref
        print('Matched 130 Adilet paragraphs and two regional releases')
    out=[]
    for region,(url,text) in GUIDANCE.items():assert ref[region]==[url,digest(text)]
    for lang,sub,year in [('rus','ru/kodeksy','ru/zakony'),('kaz','kk/kodekster','kk/zandar')]:
        path=f'{sub}/{CODE}.md'
        articles=sections(law/path)
        for n,num in ARTICLES.items():
            assert len(articles[n])==num
            other=f'кодексы/2025/налоговый-кодекс/статья-{n:03}.md'
            if lang=='rus':mirror=(lex/other).read_text().splitlines()
            for k,(line,t) in enumerate(articles[n],1):
                anchor,sha=ref[f'{lang}-{n}-{k}']
                assert digest(normal(t))==sha
                if lang=='rus':
                    found,=[i for i,s in enumerate(mirror,1) if s==t]
                out.append(dict(lang=lang,article=n,position=k,file=path,line=line,sha256=sha,anchor=anchor,
                                mirror=other if lang=='rus' else '',mirrorLine=found if lang=='rus' else ''))
        assert '10 000' in normal(articles[99][13][1])
        assert ('до достижения' if lang=='rus' else 'жеткенге дейін') in articles[100][0][1]
        assert ('сделки, превышающей' if lang=='rus' else 'асатын мәміле') in articles[101][7][1]
        assert ('пяти рабочих дней' if lang=='rus' else 'бес жұмыс күнінен') in articles[101][6][1]
        budget=(law/year/'2025/Z2500000239.md').read_text().splitlines()
        found,=[s for s in budget if s.startswith('4\\)') and '4 325' in s]
        assert ('месячный расчетный показатель' if lang=='rus' else 'айлық есепт') in found
    write('vat_sources',out)
    print('VAT sources',len(out),'in two languages, 65 secondary matches')

if __name__=='__main__':main(*map(Path,sys.argv[1:]))
