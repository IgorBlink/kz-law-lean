import unittest
from collections import Counter
from test_calendar_en import read,js
from treaties import dates,compare,direction
from check_treaties import expected,clock
from datetime import date

class Treaties(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.rows=read('treaty_directions')
        cls.ids={r['act']:r for r in cls.rows}
        cls.src=read('treaty_sources')
        cls.headings=read('heading_readings')
        cls.web=js('english-data')

    def test_catalog(self):
        declared={r['id'] for r in read('catalog') if r['category'] in ['accession','ratification','denunciation']}
        self.assertEqual(set(self.ids),declared)
        self.assertEqual(len(self.rows),1164)
        self.assertEqual(len({r['key'] for r in self.rows}),1164)
        self.assertEqual(Counter(r['ru_action'] or r['kk_action'] for r in self.rows),
                         {'ratification':1105,'accession':53,'denunciation':2,'':4})
        self.assertFalse(set(self.ids)&{r['act'] for r in read('coverage')})

    def test_dates(self):
        for t,l,days,method in [
            ('1997 жылғы 18 ақпанда','kk',['1997-02-18'],'explicit'),
            ('1997 жылы 18 ақпанда','kk',['1997-02-18'],'explicit'),
            ('29 февраля 1900 года','ru',[],'invalid'),
            ('29 февраля 2000 года','ru',['2000-02-29'],'explicit'),
            ('Астанада 1 қарашада','kk',[],'none'),
            ('1992 жылғы 23 - 25 қарашада','kk',['1992-11-23','1992-11-25'],'endpoints'),
            ('1 и 5 декабря 2000 года','ru',['2000-12-01','2000-12-05'],'endpoints')]:
            self.assertEqual(dates(t,l),(days,method))

    def test_multiplicities(self):
        ru=dict(action='accession',dates='A A B')
        r=dict(action='accession',dates='B A A')
        self.assertEqual(compare(ru,r),'reordered')
        r['dates']='B A'
        self.assertEqual(compare(ru,r),'differentLists')
        r['dates']=''
        self.assertEqual(compare(ru,r),'incomplete')
        r['action']=''
        self.assertEqual(compare(ru,r),'oneSided')

    def test_split_year(self):
        r=self.ids['Z080000071_']
        for lang in ['ru','kk']:
            self.assertEqual(r[lang+'_method'],'sharedYear')
            self.assertEqual(r[lang+'_dates'],'2007-09-07 2007-11-01')
        self.assertEqual(r['comparison'],'sameOrder')

    def test_gaps(self):
        self.assertEqual(Counter(r['comparison'] for r in self.rows),
            dict(sameOrder=859,reordered=64,singleDifference=4,differentLists=2,incomplete=7,oneSided=224,neither=4))
        self.assertEqual({r['act'] for r in self.rows if r['comparison']=='neither'},
                         {'Z16000461_1','Z16000461_2','Z16000461_3','Z2100000027'})
        self.assertEqual({r['act'] for r in self.rows if r['comparison']=='singleDifference'},
                         {'Z960000021_','Z980000240_','Z980000271_','Z980000286_'})
        self.assertEqual(len(self.src),41)
        self.assertEqual(len({(r['act'],r['language']) for r in self.src}),14)

    def test_window(self):
        r=self.ids['Z980000271_']
        self.assertEqual((r['ru_dates'],r['kk_dates']),('1997-02-10','1997-02-18'))
        self.assertEqual([n for n in range(1,29) if clock(date(1997,2,n),r['ru_dates'])!=clock(date(1997,2,n),r['kk_dates'])],list(range(10,18)))
        self.assertEqual(clock(date(1997,2,18),None),'?')

    def test_lean_rows(self):
        self.assertEqual(Counter(t.split(',')[0] for t in expected(self.rows)),dict(entry=1164,events=11880,tax=24,conditions=64))

    def test_heading_review(self):
        src={(r['act'],r['article']):r for r in read('heading_sources')}
        coverage={(r['act'],r['article']):r['reading'] for r in read('coverage') if r['index']=='-1'}
        self.assertEqual(len(self.headings),37)
        self.assertEqual(len({(r['act'],r['article']) for r in self.headings}),35)
        for r in self.headings:
            k=r['act'],r['article']
            self.assertEqual(src[k]['sha256'],r['sha256'])
            self.assertEqual(coverage[k],'manual-partial')
        self.assertEqual([k for k,r in src.items() if r['status']=='sentence' and coverage[k]=='unmodelled'],[])
        self.assertEqual(coverage['Z930005000_','1'],'manual-partial')
        self.assertEqual(int(self.headings[22]['thousandRubles']),2420332074-1990704829)

    def test_recovered_start(self):
        r=read('starts')[458]
        self.assertEqual((r['act'],r['article'],r['path'],r['form'],r['kind']),('Z000000134_','25','0/2','embedded','publication'))
        pin,=[x for x in read('clemency_sources') if x['language']=='ru' and x['act']==r['act'] and x['article']=='26']
        self.assertEqual((r['sha256'],r['line']),(pin['lineHash'],pin['line']))

    def test_english(self):
        self.assertEqual(self.web['treaties'],dict(rules=self.rows,sources=self.src))
        self.assertEqual(self.web['headingReadings'],self.headings)
