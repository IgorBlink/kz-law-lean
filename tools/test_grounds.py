"""Independent tests of list bounds and of the tables used by the reader."""
import csv, json, unittest
from collections import Counter
from itertools import product
from pathlib import Path
from rules import check_run, classify
from conditions import role
from insolvency import compact, PIN

def rows(book):
    with open('results/'+book+'.csv') as f:
        return list(csv.DictReader(f))

class Grounds(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.d=json.loads(Path('results/insolvency.json').read_text())

    def test_interrupted_run(self):
        art={'units':[['1','in-force',0],['1/1','in-force',1],['1/2','in-force',2]]}
        lines=[('1',0,'1. Заявитель обязан:',1),('1/1',1,'1) указать адрес.',2),
               ('1',0,'Укажите также индекс;',3),('1/2',2,'2) приложить справку.',4),
               ('1',0,'Пояснение после перечня.',5)]
        def recover(v):
            src=({v[0][2]:[0]},[(i,t[2]) for i,t in enumerate(lines,1)])
            return check_run(art,v,0,src)
        pos,found=recover(lines)
        self.assertEqual(pos,[1,2,4])
        self.assertEqual(found[0][2],lines[1][2]+'\n'+lines[2][2])
        self.assertEqual(found[-1][2],lines[3][2])
        self.assertEqual(recover(lines[:2]+[('1',0,'Пояснение заменено.',3)]+lines[3:]),'source')
        self.assertEqual(recover(lines[:2]+lines[3:]),'nesting')
        next_list=lines[:2]+[('1',0,'Другие основания:',3)]+lines[3:]
        self.assertEqual(len(recover(next_list)[1]),1)
        self.assertEqual(recover(lines[:2]+[('1',0,'3) сдвиг;',3)]+lines[3:]),'nested-context')

    def test_context_registry(self):
        for book,heads,tot,groups in [('list_items','lists',608,177),('relation_items','relations',749,205)]:
            seq=rows(book)
            self.assertEqual(sum(x['body'].count('\n') for x in seq),tot)
            multi=[x for x in seq if '\n' in x['body']]
            self.assertEqual(len(set(x['group'] for x in multi)),groups)
            self.assertTrue(all(x['guarded']=='1' for x in multi))
            counts=Counter(x['group'] for x in seq)
            for g in rows(heads):
                self.assertEqual(counts[g['group']],int(g['live']))
        expected={('K1700000125','113','1-1'):5,('K2500000214','782','1'):3,
                  ('Z950002444_','24','1'):8,('Z1200000056','25-2','1'):12,
                  ('Z2200000178','5','1'):4,('Z2200000178','6','2'):5}
        got={(x['act'],x['article'],x['parent']):int(x['live']) for b in ['lists','relations'] for x in rows(b)}
        for key,count in expected.items():self.assertEqual(got[key],count)

    def test_choice(self):
        self.assertEqual(classify('При соответствии в совокупности следующим условиям:')[0],'every')
        self.assertEqual(role('суд принимает одно из следующих решений'),'oneChoice')
        self.assertIsNone(role('суд принимает не менее чем одно из следующих решений'))
        self.assertEqual(role('соответствие одному или нескольким из следующих признаков'),'oneOrMore')
        self.assertEqual(role('порядок применяется за исключением следующих случаев'),'carveout')
        self.assertIsNone(role('стороны не включают в себя'))
        for size in range(1,8):
            for facts in product([None,True,False],repeat=size):
                n,k=facts.count(True),facts.count(None)
                def outcome(test):
                    values=[test(n+sum(bits)) for bits in product([0,1],repeat=k)]
                    return 'yes' if all(values) else 'no' if not any(values) else 'missing'
                self.assertEqual(self.d['choice'][min(n,2)*3+min(k,2)],
                                 [outcome(lambda x:x==1),outcome(lambda x:x>=1)])

    def test_all_states(self):
        self.assertEqual(len(self.d['stage']),1536)
        for i,v in enumerate(self.d['stage']):
            n,amount=divmod(i,3)
            scope,other,owns,quiet,aid,done,clean,long,remaining=[bool(n&(1<<j)) for j in range(9)]
            out=scope and not other and amount>0 and (long or
                (amount==1 and not owns and (quiet or aid) and done and clean))
            listed=amount==2 or (amount==1 and owns)
            common=scope and clean and (not amount or quiet and done) and (not other or remaining)
            self.assertEqual(v,''.join('1' if b else '0' for b in
                             (out,common and (listed or other),common and listed and other)))
        self.assertEqual(self.d['params'],[4325,4325*1600,6920200])
        self.assertEqual([x for x in range(6919900,6920300) if (x<=4325*1600)!=(x<=6920200)],
                         list(range(6920001,6920201)))

    def test_consent(self):
        self.assertEqual(self.d['outcome'],['refuse','refuse','unresolved','publish','unresolved','publish'])
        self.assertEqual(self.d['service'],['0' if ok and consent!=1 and own else '1'
                                            for ok,consent,own in product(range(2),range(3),range(2))])
        self.assertEqual(self.d['months'],['6','6','6','6','6','1','6','6'])
        self.assertEqual(len(self.d['end']),64)
        for n,r in enumerate(self.d['end']):
            active=[j for j in range(1,6) if n&(1<<j) and (not n&1 or j in (2,4))]
            self.assertEqual(r,'1' if active else '0')

    def test_pinned(self):
        d=json.loads(PIN.read_text())
        self.assertEqual(len(d['sources']),99)
        self.assertEqual(len(d['external']),11)
        self.assertEqual(d['matches'],dict(literal=78,**{'duration-amendment':2,'pawnshop-amendment':1,'portal-wording':4}))
        source=rows('insolvency_sources')
        self.assertEqual([[str(x) for x in r] for r in d['sources']],[list(x.values()) for x in source])
        self.assertEqual(sum(bool(x['mirror']) for x in source),40)
        self.assertNotEqual(compact('и при наличии'),compact('или при наличии'))
        self.assertNotEqual(compact('4 325'),compact('4 352'))

    def test_site(self):
        s=Path('docs/report.js').read_text()
        self.assertEqual(json.loads(s.split('=',1)[1].strip().removesuffix(';'))['insolvency'],self.d)
        self.assertIn('import KzLaw.PersonalInsolvency',Path('KzLaw.lean').read_text())
        self.assertIn('import KzLaw.PersonalInsolvency',Path('tools/gen_lean.py').read_text())
