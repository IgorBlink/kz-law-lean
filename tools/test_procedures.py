"""Check scope, signed verb pairs, independent evidence and coverage."""
from collections import Counter
import json,unittest
from pathlib import Path
from test_calendar_en import read,js
from procedures import TRIGGER,parse,pair,WORDS
from procedure_sources import PIN,CASES,ACT,EDIT,cited,SITES
from check_procedures import outcomes

class Procedures(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.rules=read('procedures')
        cls.skip=read('procedure_review')
        cls.web=js('english-data')['procedures']
        cls.pairs=read('procedure_pairs')

    def test_qualifiers(self):
        for t,g,cond in [
          ('1. Если обращение получено, то дата определяется органом.','when','обращение получено'),
          ('Дата определяется органом, если обращение получено.','when','обращение получено'),
          ('Договор подписывается сторонами, кроме случаев отказа.','unless','случаев отказа'),
          ('Осмотр проводится не чаще одного раза в год.','limit',''),
          ('Согласие не требуется.','context','')]:
            m=TRIGGER.search(t)
            actual,a,b,l,h,x,y=parse(t,m)
            self.assertEqual((actual,t[x:y]),(g,cond))
            self.assertTrue(a<=l<=m.start()<m.end()<=h<=b)
        self.assertIsNone(TRIGGER.search('предоставляетсяли'))

    def test_reject(self):
        for t,expected in [
          ('Документ подается и регистрируется.','several'),
          ('Документ подается','unfinished'),
          ('Заявитель (документ подается) ожидает.','embedded'),
          ('Если акт готов, однако не подписан, акт направляется заявителю.','ambiguousGuard'),
          ('Копия, которая подписана ранее, направляется в срок.','scope'),
          ('Заявление не подается не в тот орган.','modifier'),
          ('Документ подписывается (срок.','unbalanced')]:
            self.assertEqual(parse(t,TRIGGER.search(t)),expected,t)

    def test_negation(self):
        self.assertEqual(pair('apply','қолданылмайды.'),('negative',0,13))
        self.assertEqual(pair('apply','қолданылады.')[0],'positive')
        self.assertEqual(pair('apply','қолданылады және қолданылмайды.'),('',0,0))
        self.assertEqual(pair('conduct','өткiзiлмейдi.')[0],'negative')
        self.assertEqual(outcomes('context','requirement','negative').count('W'),4)
        self.assertEqual(outcomes('context','admissible','negative').count('B'),4)
        self.assertEqual(outcomes('unless','apply','negative').index('O'),27)
        self.assertEqual(outcomes('when','apply','positive').index('A'),30)
        self.assertEqual(outcomes('limit','file','positive').count('+'),1)

    def test_ledger(self):
        rs=self.rules
        self.assertEqual((len(rs),len(self.skip),len({r['key'] for r in rs})),(15302,18162,15302))
        self.assertEqual(Counter(r['guard'] for r in rs),dict(context=14424,limit=425,when=396,unless=57))
        self.assertEqual(set(r['kind'] for r in rs),set(WORDS))
        self.assertEqual(sum(bool(r['kkSign']) for r in rs),6515)
        self.assertEqual(sum(r['kkLine']!='0' for r in rs),10135)
        self.assertEqual(len({r['act'] for r in rs}),281)
        self.assertEqual(self.web['held'],Counter(r['reason'] for r in self.skip))
        for i,(r,w) in enumerate(zip(rs,self.web['rules'],strict=True)):
            self.assertEqual(str(i),r['id'])
            self.assertEqual(w,{k:r[k] for k in w})

    def test_pairs(self):
        selected=[r for r in self.rules if r['kkSign'] and r['sign']!=r['kkSign']]
        self.assertEqual(self.web['pairs'],self.pairs)
        self.assertEqual(len(selected),8)
        self.assertEqual([r['key'] for r in selected],[r['key'] for r in self.pairs])
        self.assertEqual([r['act'] for r in self.pairs if r['reading']=='opposite'],[ACT])
        self.assertEqual(Counter(r['test'] for r in self.pairs),
            dict(frequency=4,elapsedDays=1,elapsedMonths=1,remainingYears=1,applicability=1))
        self.assertTrue(all(r['guard']=='limit' for r in selected if r['act']!=ACT))

    def test_ledger_sources(self):
        evidence=read('procedure_sources')
        self.assertEqual(len(evidence),50)
        self.assertEqual(evidence,self.web['evidence'])
        self.assertEqual(evidence,[{k:str(v) for k,v in r.items()} for r in json.loads(PIN.read_text())])
        self.assertEqual(len({(r['language'],r['act'],r['page']) for r in evidence}),50)
        self.assertEqual(len({(r['language'],r['act']) for r in evidence}),16)
        self.assertEqual(len([r for r in evidence if r['act']==EDIT]),8)
        for lang in ['rus','kaz']:
            with self.assertRaises(ValueError):cited('9. 16 17',lang)
        for r in self.pairs:
            self.assertEqual(len([x for x in evidence if x['section']=='case'+r['id']]),2)

    def test_targets(self):
        targets=read('trainee_targets')
        self.assertEqual(self.web['targets'],targets)
        self.assertEqual([(r['article'],r['path'],int(r['index'])) for r in targets],SITES)
        self.assertEqual(len({(r['article'],r['path']) for r in targets}),13)
        self.assertEqual([r['path'] for r in targets if r['baseline']=='1'],['3'])
        self.assertTrue(all(r['ru']=='applies' and r['kk']=='outside' for r in targets))

    def test_coverage(self):
        key=lambda r:(r['act'],r['article'],r['index'])
        cover={key(r):r['reading'] for r in read('coverage') if r['index']!='-1'}
        keys={key(r) for r in self.rules}
        self.assertEqual(len(keys),13401)
        self.assertFalse({k for k in keys if cover[k] in ('unmodelled','excluded','ambiguous-path')})
        self.assertTrue(all(cover[key(r)]=='manual-partial' for r in self.pairs))
        self.assertEqual(sum(r=='unmodelled' for r in cover.values()),50497)
