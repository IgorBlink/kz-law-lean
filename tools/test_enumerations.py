import unittest
from collections import Counter
from test_calendar_en import read,js
from check_enumerations import expected,EFFECTS
from enumerations import classify

class Enumerations(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.rows=read('enumerations')
        cls.held=read('enumeration_review')

    def test_partition(self):
        key=lambda r:(r['act'],r['article'],r['index'])
        got,held=({key(r) for r in part} for part in (self.rows,self.held))
        self.assertEqual([len(got),len(held),len(got|held)],[18522,10983,29505])
        self.assertEqual(len(set(r['key'] for r in self.rows)),len(got))
        counts={key(r):r for r in read('coverage')}
        self.assertEqual(held,{k for k,r in counts.items() if '/' in r['path'] and r['reading']=='unmodelled'})
        for r in self.rows:
            self.assertEqual(counts[key(r)]['reading'],'list-rule')
            k=(r['act'],r['article'],r['parentIndex'])
            self.assertEqual(counts[k]['path'],r['parent'])
            self.assertNotIn(counts[k]['reading'],['unmodelled','ambiguous-path','excluded'])
        # The Tax Code gained 1,142 limbs and 177 previously uncovered heads.
        self.assertEqual(len([k for k in got if k[0]=='K2500000214']),1142)
        self.assertEqual(set(r['role'] for r in self.rows),set(EFFECTS))
        self.assertEqual(len({r['act'] for r in self.rows}),277)

    def test_attachment(self):
        for cue,result in [('Полномочия прекращаются при:','grounds'),
                           ('К компетенции органа относятся:','power'),
                           ('Орган обязан:','mandatory'),
                           ('Не допускается:','forbidden'),
                           ('Вправе:','permitted'),
                           ('Запрещены, за исключением случаев проведения:','exception')]:
            self.assertEqual(classify(cue,'1) действия;')[0],result)
        for cue in ['Пожалуйста:','Не только запрещено:','Лица вправе и обязаны:',
                    'Орган обязан принять решение.','В следующей редакции:']:
            self.assertIsInstance(classify(cue,'1) действия;'),str)
        self.assertEqual(classify('Основные понятия:','1) деньги без определения;'),'split')

    def test_case(self):
        pins=read('enumeration_sources')
        self.assertEqual(len(pins),49)
        self.assertEqual([sum(r['language']==l and r['part'].isdigit() for r in pins) for l in ('ru','kk')],[18,17])
        self.assertEqual([r['line'] for r in pins if r['part']=='edit' and r['line'] in ('6305','6309')],['6305','6309'])
        self.assertEqual([v for v in expected([]) if v.startswith('oil,') and v.endswith('true,false')],['oil,127,0,true,false'])
        self.assertEqual(Counter(x.split(',')[0] for x in expected(self.rows)),{'item':18522,'oil':2304,'scope':512})

    def test_web(self):
        web=js('english-data')['enumerations']
        self.assertEqual(len(web['paths']),277)
        for r,item in zip(self.rows,web['rules'],strict=True):
            self.assertEqual(item,[r[k] for k in ('act','article','path','index','parentIndex','headLine','line','role')])
            self.assertTrue(web['paths'][item[0]].endswith('/'+item[0]+'.md'))
