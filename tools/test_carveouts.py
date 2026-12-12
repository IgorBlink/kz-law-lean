"""Scope, source and regression checks for Articles 42 and 43."""
from collections import Counter
import json,unittest
from test_calendar_en import read,js
from carveouts import CUE,parse,LOCAL
from check_carveouts import truth
from recount_sources import PIN,changes,ACT,EDIT,BEFORE,AFTER

class Carveouts(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.rows=read('carveouts')
        cls.hold=read('carveout_review')
        cls.web=js('english-data')['carveouts']

    def test_deferral(self):
        for t,why in [
            ('Кроме того, орган уведомляет заявителя.','discourse'),
            ('Лица, кроме детей, кроме учащихся.','compound'),
            ('Состав (кроме членов.','unbalanced'),
            ('«Состав, кроме членов».','embedded'),
            ('Состав кроме членов.','placement'),
            ('Лица, кроме граждан из.','unfinished'),
            ('Лица, кроме граждан, а также жители.','uncertainEnd'),
            ('Лица, кроме взрослых, детей, студентов.','manyCuts'),
            ('Лица, кроме','unfinished')]:
            self.assertEqual(parse(t,CUE.search(t)),why,t)
        self.assertIsNone(CUE.search('исключаяся'))

    def test_scope(self):
        for t,kind,words in [
            ('2. Состав (кроме членов) определен.','bracket','членов'),
            ('Состав, кроме членов.','tail','членов'),
            ('Лица, кроме детей, могут обратиться.','middle','детей'),
            ('Лица, кроме детей, указанных в законе.','expanded','детей, указанных в законе'),
            ('Голоса, за исключением '+LOCAL+';','nested',LOCAL)]:
            k,lo,end,a,b,c,d,x,y=parse(t,CUE.search(t))
            self.assertEqual((k,t[a:b]),(kind,words))
            self.assertEqual(t[x:y],'маслихатов' if kind=='nested' else '')

    def test_facts(self):
        simple,nested=truth(False),truth(True)
        self.assertEqual(len(simple),192)
        for i in range(64):
            self.assertEqual(simple[3*i+1:3*i+3],'--')
        for base,c in enumerate('?NY!'):
            for cut in range(4):
                i=3*(16*base+4*cut)
                self.assertEqual(nested[i+6],c)
                self.assertEqual(nested[i+3],simple[i+3])
        self.assertEqual(simple[96:144:12],'?YN!')

    def test_inventory(self):
        rs=self.rows
        self.assertEqual(Counter(r['kind'] for r in rs),dict(expanded=1291,bracket=939,tail=862,middle=188,nested=1))
        self.assertEqual((len(rs),len(self.hold),len({r['key'] for r in rs})),(3281,2948,3281))
        self.assertEqual(len({r['act'] for r in rs}),237)
        self.assertEqual(sum(r['kkLine']!='0' for r in rs),2653)
        self.assertEqual(len(self.web['paths']),263)
        self.assertEqual(self.web['held'],Counter(r['reason'] for r in self.hold))
        self.assertEqual((self.web['held']['unlocated'],self.web['held']['repeated']),(3,52))
        for i,(r,q) in enumerate(zip(rs,self.web['rules'],strict=True)):
            self.assertEqual(str(i),r['id'])
            self.assertEqual(q,{k:r[k] for k in q})
        self.assertEqual((rs[1544]['act'],rs[1544]['kind'],rs[1544]['line']),(ACT,'nested','1340'))

    def test_edition(self):
        evidence=read('recount_sources')
        self.assertEqual(len(evidence),150)
        self.assertEqual(evidence,self.web['evidence'])
        self.assertEqual(self.web['versions'],read('recount_edits'))
        self.assertEqual(evidence,[{k:str(v) for k,v in r.items()} for r in json.loads(PIN.read_text())])
        for lang in ['rus','kaz']:
            rows={(r['edition'],r['section']):r['sha256'] for r in evidence if r['language']==lang}
            self.assertIn((EDIT,'delete'),rows)
            self.assertIn((AFTER,'removed'),rows)
            for name,old in [('recount','before7'),('box','box')]:
                self.assertEqual(rows[ACT,name],rows[AFTER,name])
                self.assertNotEqual(rows[BEFORE,old],rows[AFTER,name])
            patch,=[r for r in self.web['versions'] if r['language']==lang]
            self.assertEqual((patch['oldHash'],patch['newHash']),(rows[BEFORE,'before7'],rows[AFTER,'recount']))

    def test_cite_preserved(self):
        phrase='(Сенат)'
        for citation,ru in [('пунктами 1 и 2 настоящей статьи',True),('осы баптың 1 және 2-тармақтарында',False)]:
            self.assertEqual(changes('7-1. '+phrase+' '+citation,phrase,ru),'7-1. '+citation)
            with self.assertRaises(AssertionError):changes('7-1. '+phrase,phrase,ru)

    def test_coverage(self):
        site=lambda r:(r['act'],r['article'],r['index'])
        coverage={site(r):r['reading'] for r in read('coverage') if r['index']!='-1'}
        keys={site(r) for r in self.rows}
        self.assertEqual(len(keys),3065)
        self.assertFalse({k for k in keys if coverage[k] in ('ambiguous-path','excluded','unmodelled')})
        self.assertEqual(coverage[ACT,'43','1'],'excluded')
        self.assertEqual(coverage[ACT,'43','22'],'manual-partial')
