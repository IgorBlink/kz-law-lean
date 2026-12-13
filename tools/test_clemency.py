from collections import Counter
import unittest
from test_calendar_en import read,js
from check_clemency import check,expected
from clemency import expand
from clemency_sources import ACTS

class Clemency(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.rows=read('clemency_rules')
        cls.sources=read('clemency_sources')
        cls.times=read('clemency_timing')
        cls.data={(int(r['year']),int(r['article']),int(r['item'])):r for r in cls.rows}
        cls.refs={r['year']:r['targets'].split() for r in cls.times if r['kind']=='unserved'}

    def test_evidence(self):
        self.assertEqual(len(self.sources),276)
        self.assertEqual(len({(r['act'],r['language'],r['block']) for r in self.sources}),274)
        pins={(r['year'],r['article'],r['item'],r['language']):r for r in self.sources}
        self.assertEqual(len(pins),len(self.sources))
        for r in self.rows:
            for lang in ['ru','kk']:
                p=pins[r['year'],r['article'],r['item'],lang]
                self.assertEqual((r[lang+'Line'],r[lang+'Hash']),(p['line'],p['textHash']))
                self.assertLess(int(p['first']),int(p['last']))

    def test_reconstructed(self):
        tail=[self.data[k] for k in [(2000,25,2),(2000,25,3),(2000,26,0)]]
        self.assertEqual({r['path'] for r in tail},{'0/2'})
        self.assertEqual({r['ruLine'] for r in tail},{'202'})
        self.assertEqual([r['kkLine'] for r in tail],['202','204','206'])
        self.assertEqual([(int(r['ruFirst']),int(r['ruLast'])) for r in tail],[(0,199),(200,308),(309,377)])
        self.assertEqual(len({r['key'] for r in tail}),3)
        self.assertEqual(tail[-1]['terms'],'published')

    def test_coverage(self):
        marker={(r['act'],r['physical'],r['index']) for r in self.rows}
        self.assertEqual(len(marker),108)
        self.assertEqual(sum(k!='-1' for _,_,k in marker),28)
        coverage={(r['act'],r['article'],r['index']):r['reading'] for r in read('coverage')}
        self.assertEqual({coverage[k] for k in marker},{'manual-partial'})
        headings={(r['act'],r['article'],'-1') for r in read('heading_sources')
                  if r['act'] in ACTS.values() and r['status']=='sentence'}
        self.assertEqual(len(headings),74)
        self.assertTrue(headings<=marker)

    def test_clock(self):
        self.assertEqual(expand('2, 4 - 7, 9, 12 - 15'),[2,4,5,6,7,9,12,13,14,15])
        self.assertEqual(self.refs,{'1996':['12','13','14','17'],'1999':['11','12','13','14','15'],'2000':['8']})
        cuts=[(y,n) for (y,n,p),r in self.data.items() if not p and r['cut']]
        self.assertEqual(len(cuts),11)
        self.assertEqual([(y,n) for y,n in cuts if str(n) not in self.refs[str(y)]],[(1996,15)])

    def test_years(self):
        for y,n,v in [(1996,15,'Y.'),(1999,14,'Y100/3:50')]:
            self.assertEqual(check(self.data[y,n,0],self.refs,term=(60,10)),v)
        self.assertEqual(check(self.data[1996,10,0],self.refs,term=(60,20)),'N.')
        self.assertEqual(check(self.data[1999,9,0],self.refs,term=(60,20)),'Y.')

    def test_strict(self):
        r=self.data[1996,5,0]
        for s,out in [(54,'N.'),(55,'Y.'),(61,'?.')]:
            self.assertEqual(check(r,self.refs,term=(60,s)),out)
        self.assertEqual(check(r,self.refs,term=None),'?.')

    def test_earlier(self):
        r=self.data[2000,4,0]
        for a,out in enumerate(['?.','Y.','N.','!.']):
            self.assertEqual(check(r,self.refs,pick=(1,a)),out)
        self.assertEqual(check(r,self.refs,override=('listed',1)),'N.')
        self.assertEqual(check(self.data[2000,1,0],self.refs,override=('lesser',1)),'N.')

    def test_export(self):
        self.assertEqual(Counter(t.split(',')[0] for t in expected(self.rows,self.times)),
            dict(row=110,clock=6,evidence=7040,months=13860,missing=110,fact=1376,**{"except":584}))

    def test_web(self):
        self.assertEqual(js('english-data')['clemency'],dict(rules=self.rows,sources=self.sources,timing=self.times))
