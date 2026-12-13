"""Regression cases for extraction, address matching and evidence."""
from collections import Counter
import unittest
from grouped import SELF,read as parse
from check_grouped import outcomes
from test_calendar_en import read,js

def references(text,path='2/3'):
    return [parse(text,m,'19',path) for m in SELF.finditer(text)]

class Grouped(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.groups=read('grouped')
        cls.targets=read('grouped_targets')
        cls.deferred=read('grouped_review')
        cls.web=js('english-data')['grouped']

    def test_shared_parent(self):
        result,=references('В случаях, указанных в подпунктах 1), 3) и 5) пункта 2 и пункте 4 статьи 7 настоящего Закона.')
        self.assertEqual(result[2:4],('cases','series'))
        self.assertEqual(result[4], [('7',q,False) for q in ['2/1','2/3','2/5','4']])

    def test_relative_and_separate(self):
        x,y=references('В соответствии с подпунктом 1) настоящего пункта и в порядке, указанном в пункте 4 настоящей статьи.')
        self.assertEqual(x[4],[('19','2/1',False)])
        self.assertEqual(y[4],[('19','4',False)])
        self.assertEqual(references('подпункту 5) настоящего пункта','0/2'),['noParent'])

    def test_multi_article(self):
        r,=references('за исключением случаев, предусмотренных подпунктом 3) пункта 1 статьи 7-2 или пунктом 4 статьи 9 настоящего Кодекса')
        self.assertEqual(r[2:],('exception','alternative',[('7-2','1/3',False),('9','4',False)]))
        r,=references('статьи 15 и 17 настоящего Конституционного закона')
        self.assertEqual(r[4],[('15','',False),('17','',False)])

    def test_ambiguous(self):
        for text in ['статьями 1 – 4','части второй пункта 2 статьи 1','подпункте 2) пунктов 4 и 6 статьи 10',
                     'пунктом 1 статей 3 и 5','статьями 5 и 5','статьи 1, 2 и статьи 1','«пунктом 3 статьи 4',
                     'подпунктом 1) и пунктом 2 статьи 5','абзаца третьего пункта 1 статьи 2']:
            with self.subTest(text=text):
                self.assertIsInstance(references(text+' настоящего Закона')[0],str)

    def test_negative_scope(self):
        a,=references('Не в соответствии с пунктом 1 настоящей статьи')
        self.assertEqual(a[2],'link')
        b,=references('Положения пункта 4 настоящей статьи не применяются в отношении лиц')
        self.assertEqual(b[2],'disapply')

    def test_marker_inventory(self):
        self.assertEqual(len(self.groups),10072)
        self.assertEqual(len(self.groups)+len(self.deferred),21304)
        self.assertEqual(len({r['key'] for r in self.groups}),10072)
        self.assertEqual(len(self.targets),15938)
        self.assertEqual(sum(int(r['eligible']) for r in self.groups),3028)
        self.assertEqual(Counter(d['status'] for d in self.targets if int(d['firstSeen'])),
            dict(live=2043,articleRemoved=11,removed=8,absent=8))
        self.assertEqual(sum(int(r['unresolved'])>0 for r in self.groups),67)

    def test_case_bindings(self):
        for i,act,n,s,missing in [(6641,'Z000000126_','48',15,3),(8100,'Z1100000380','11',13,0)]:
            r=self.groups[i]
            self.assertEqual((r['act'],r['article'],int(r['size']),int(r['unresolved'])),(act,n,s,missing))
            self.assertEqual(outcomes(r),'.'*44)
        self.assertEqual(len(read('insurance_sources')),50)
        self.assertEqual([(r['article'],r['path']) for r in read('insurance_targets') if not r['index']],
                         [('55-1','1'),('55-4','1/4'),('55-4','2/7')])
        self.assertIn('O10O01',outcomes(self.groups[17]))

    def test_viewer(self):
        self.assertEqual(len(self.web['rules']),len(self.groups))
        self.assertEqual(self.web['held'],Counter(x['reason'] for x in self.deferred))
        self.assertEqual([d for r in self.web['rules'] for d in r['targets']],
                         [[r[k] for k in 'article path index status baseline firstSeen'.split()] for r in self.targets])
        self.assertEqual(len(self.web['paths']),293)

    def test_coverage(self):
        cover={(r['act'],r['article'],r['index']):r['reading'] for r in read('coverage') if r['index']!='-1'}
        for r in self.groups:
            if r['eligible']=='1' and r['index']!='-1':
                self.assertNotIn(cover[r['act'],r['article'],r['index']],['unmodelled','ambiguous-path','excluded'])
        self.assertEqual(Counter(cover.values())['unmodelled'],50293)
