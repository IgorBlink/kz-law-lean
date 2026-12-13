"""Signed trigger, ledger, dashboard and experience model regressions."""
from collections import Counter
import unittest
from test_calendar_en import read,js
from check_triggers import probes,meet
from triggers import TRIGGER,CUES,normal,parse

class Triggers(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.rules=read('triggers')
        cls.held=read('trigger_review')
        cls.web=js('english-data')['triggers']

    def test_form(self):
        for t,sign,form in [('с письменного согласия','positive','written'),('при отсутствии согласия','absent','plain'),
                ('с предварительного письменного согласия','positive','priorWritten'),
                ('без его согласия','optional','plain'),('не требует согласия','dispensed','plain')]:
            line='3. Действие '+t+' одного из участников.'
            m,=TRIGGER.finditer(normal(line))
            self.assertEqual(CUES[m[0]],('consent',sign,form))
            a,b,c,d=parse(line,m)
            self.assertEqual((a,b,line[c:d]),(3,len(line)-1,'одного из участников'))

    def test_nested_and_unsafe(self):
        for t in ['Действие (с согласия сторон) возможно.', 'Операция без согласия сторон не допускается.',
                  'Действие не по запросу клиента.', 'При получении документов:', 'Лицо при наличии.',
                  'Действие «по запросу получателя» разрешается.']:
            m,=TRIGGER.finditer(normal(t))
            self.assertIsInstance(parse(t,m),str,t)

    def test_distinct_signs(self):
        self.assertEqual(probes('optional','plain')[:22],'.'*22)
        self.assertEqual(probes('optional','plain')[22+8:22+12],'?YN!')
        self.assertEqual(probes('optional','plain')[44+8:44+12],'YYYY')
        self.assertEqual(probes('positive','priorWritten')[19:22],'NN?')
        self.assertEqual(probes('positive','written')[19:22],'NY?')
        self.assertEqual(meet(2,3),3)
        self.assertEqual(meet(2,0),0)

    def test_totals(self):
        self.assertEqual(len(self.rules),17513)
        self.assertEqual(len(self.rules)+len(self.held),21107)
        self.assertEqual(len({r['key'] for r in self.rules}),len(self.rules))
        self.assertEqual(len({(r['act'],r['article'],r['index']) for r in self.rules}),14796)
        self.assertEqual(Counter(r['sign'] for r in self.rules),dict(positive=16227,absent=859,optional=421,dispensed=6))
        self.assertEqual(Counter(r['form'] for r in self.rules),dict(plain=17372,priorWritten=2,prior=1,written=138))
        self.assertEqual(len({r['act'] for r in self.rules}),288)

    def test_source_pairs(self):
        data=read('trigger_sources')
        self.assertEqual(len(data),82)
        self.assertEqual({r['language'] for r in data},{'rus','kaz'})
        for r in data:self.assertEqual(len(r['normalizedSHA256']),64)
        self.assertEqual(sum(r['act']=='K1500000414' for r in data),14)
        pin={(r['language'],r['archiveLine']):r for r in data if r['act']=='K1500000414'}
        for i,n,p,mode in [(2378,'38','2','positive'),(2380,'40','4','positive'),(2382,'42','1','optional'),
                          (2385,'45','1','dispensed'),(2387,'45','2','optional')]:
            r=self.rules[i]
            self.assertEqual((r['act'],r['article'],r['path'],r['sign']),('K1500000414',n,p,mode))
            self.assertEqual(pin['rus',r['line']]['normalizedSHA256'],r['sha256'])
            self.assertIn(('kaz',r['kkLine']),pin)

    def test_followup(self):
        cases=read('grouped_followup')
        self.assertEqual(Counter(r['initialReview'] for r in cases),
            {'check timing':17,'parent candidate':3,'excluded articles':3,'exclusion note':2,
             'expiry note':1,'amended number and different scope':1})
        self.assertEqual([r['targetPath'] for r in cases if r['group']=='8304'],['9'])
        self.assertEqual(self.web['references'],cases)

    def test_coverage(self):
        cover={(r['act'],r['article'],r['index']):r['reading'] for r in read('coverage') if r['index']!='-1'}
        for r in self.rules:
            self.assertNotIn(cover[r['act'],r['article'],r['index']],['unmodelled','ambiguous-path','excluded'])
        self.assertEqual(sum(r=='unmodelled' for r in cover.values()),45554)
        for i in ['11','12','13','14']:self.assertEqual(cover['Z1200000056','14',i],'manual-partial')

    def test_viewer(self):
        self.assertEqual(self.web['held'],Counter(x['reason'] for x in self.held))
        self.assertEqual(len(self.web['rules']),len(self.rules))
        for r,view in zip(self.rules,self.web['rules'],strict=True):
            self.assertEqual(view,{k:r[k] for k in view})
        self.assertEqual(self.web['evidence'],read('trigger_sources'))
