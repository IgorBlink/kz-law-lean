"""Obligation ledger, polarity, evidence, debt and English viewer regressions."""
import unittest
from collections import Counter
from test_calendar_en import read,js
from obligations import allocation,SCAN,normal
from check_obligations import expected,POLARITY

class Obligations(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.rules=read('obligations')
        cls.held=read('obligation_review')
        cls.web=js('english-data')['obligations']

    def test_directions(self):
        for phrase,key in [
            ('несет ответственность','liability'),('влечет ответственность','liability'),
            ('не несет ответственности','noLiability'),('не освобождает от ответственности','noRelease'),
            ('освобождается от ответственности','release'),('возмещается','refund'),
            ('не возмещается','noRefund'),('за счет собственных средств','self'),
            ('за счет средств местного бюджета','budget'),('за плату','paid'),
            ('без взимания платы','free'),('несет солидарную ответственность','joint')]:
            t=normal('3. Действие '+phrase+'.')
            m,=SCAN.finditer(t)
            self.assertEqual(m.lastgroup,key)
            self.assertEqual(allocation(t,m),(3,len(t)-1))
        self.assertEqual(set(POLARITY),{r['action'] for r in self.rules}-{'condition'})

    def test_held(self):
        for t,why in [
            ('Вред возмещается и плата не взимается.','multiple'),
            ('Участник может нести расходы за свой счет.','scope'),
            ('Лицо не подлежит ответственности.','scope'),
            ('Выплата производится за счет увеличения оборота.','method'),
            ('Выплата производится за счет','incomplete')]:
            t=normal(t)
            self.assertEqual(allocation(t,SCAN.search(t)),why)

    def test_inventory(self):
        self.assertEqual([len(self.rules),len(self.held)],[4182,1549])
        self.assertEqual(len({r['key'] for r in self.rules}),4182)
        self.assertEqual(len({r['act'] for r in self.rules}),294)
        self.assertEqual(len({(r['parsed'],r['cue'],r['action']) for r in self.rules+self.held}),5731)
        self.assertEqual(len(read('obligation_files')),299)
        self.assertEqual(sum(int(r['note']) for r in self.rules),42)
        self.assertEqual(sum(int(r['kkLine'])>0 for r in self.rules),2183)

    def test_conditions(self):
        conditions=[r for r in self.rules if r['action']=='condition']
        self.assertEqual(len(conditions),885)
        for r in conditions:
            self.assertEqual((r['index'],r['path']),('-1',''))
            self.assertEqual(int(r['after'])+1,int(r['start']))
            self.assertLess(int(r['start']),int(r['stop']))

    def test_coverage(self):
        addr=lambda r:(r['act'],r['article'],r['index'])
        cover={addr(r):r['reading'] for r in read('coverage')}
        markers={addr(r) for r in self.rules}
        self.assertEqual(Counter(i=='-1' for a,n,i in markers),{True:1028,False:2680})
        self.assertFalse({cover[k] for k in markers}&{'excluded','ambiguous-path','unmodelled'})
        for n,i in [('286','-1'),('287','0'),('287','1'),('287','2'),('288','-1'),('289','1')]:
            self.assertEqual(cover['K940001000_',n,i],'manual-partial')
        self.assertEqual(sum(v=='unmodelled' and i!='-1' for (a,n,i),v in cover.items()),45554)

    def test_comparisons(self):
        self.assertEqual(Counter(x.split(',')[0] for x in expected(self.rules)),dict(rule=4182,pair=338,debt=5600))

    def test_pinned(self):
        rows=read('debt_sources')
        self.assertEqual(Counter(r['language'] for r in rows),{'kk':22,'ru':22})
        self.assertEqual([(r['article'],r['part']) for r in rows[:22]],[(r['article'],r['part']) for r in rows[22:]])
        self.assertEqual(self.web['evidence'],rows)

    def test_viewer(self):
        self.assertEqual(Counter(r['reason'] for r in self.held),self.web['held'])
        for r,v in zip(self.rules,self.web['rules'],strict=True):
            self.assertEqual({k:r[k] for k in v},v)
            self.assertIn(v['act'],self.web['paths'])
