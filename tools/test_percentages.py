"""Offline percentage regressions. Number-only hits cannot increase coverage."""
import csv, json, re, unittest
from collections import Counter
from fractions import Fraction
from pathlib import Path
import percentages as pct
import percentage_sources as src

def table(name):
    with Path('results',name+'.csv').open() as fp:return list(csv.DictReader(fp))

class Percentages(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.rows=table('percentages')
        cls.review=table('percentage_review')
        cls.evidence=json.loads(src.FIXTURE.read_text())

    def test_comparisons(self):
        for s,op,v in [
            ('1. не менее пятидесяти одного процента','ge',51),
            ('более чем 0,1 процента','gt',Fraction(1,10)),
            ('менее чем 0,1 процента','lt',Fraction(1,10)),
            ('в размере 0,008 процента','rate',Fraction(1,125)),
            ('не может превышать 65 процентов','le',65),
            ('не должна быть ниже пятидесяти процентов','ge',50),
            ('двадцатью пятью и более процентами','ge',25),
            ('30 процентов и менее','le',30),
            ('не более 10%','le',10),('по ставке 0 процентов','rate',0)]:
            with self.subTest(s=s):
                (_,r),=pct.matches(s,'ru')
                self.assertEqual(r[:2],(op,v))
        for t in ['сумма пеней, процентов','пятьдесят процентов','до двадцати процентов',
                  'не набрал более пятидесяти процентов','на 50 процентов',
                  'не более 1 500 процентов','в размере 3.5 процента']:
            (_,r),=pct.matches(t,'ru')
            self.assertTrue(r is None or r[0]=='literal',t)

    def test_kazakh(self):
        for s,op,v in [('кемiнде 0,1 пайызына','ge',Fraction(1,10)),
                       ('0,08 пайызы мөлшерінде','rate',Fraction(2,25)),
                       ('кемінде жетпіс бес пайыз','ge',75),('елу және одан көп пайызы','ge',50),
                       ('отыз пайызынан аз','lt',30),('жетпіс бес пайыздан астамы','gt',75),
                       ('он пайызынан аспайтын','le',10)]:
            (_,r),=pct.matches(s,'kk')
            self.assertEqual(r[:2],(op,v),s)

    def test_row_binding(self):
        self.assertEqual(len(self.rows),1330)
        self.assertEqual(len({r['act'] for r in self.rows}),138)
        self.assertEqual(Counter(r['op'] for r in self.rows),dict(ge=592,gt=231,lt=70,le=192,rate=245))
        self.assertEqual(Counter(r['op'] for r in self.review),dict(literal=731,unread=456))
        self.assertEqual(len({(r['parsed'],r['first']) for r in self.rows+self.review}),2517)
        for k in range(0,len(self.rows),96):
            mod='P'+str(k//96)
            s=Path(f'KzLaw/PercentageData/{mod}.lean').read_text()
            lines=[l for l in s.splitlines() if l.startswith('  ⟨⟨')]
            for j,(r,l) in enumerate(zip(self.rows[k:k+96],lines,strict=True)):
                self.assertEqual((r['module'],r['offset']),(mod,str(j)))
                idx='none' if r['index']=='-1' else 'some '+r['index']
                self.assertIn('KzLaw.Acts.%s.«a%s», "%s", %s⟩'%(r['act'],r['article'],r['path'],idx),l)
                self.assertIn(', %s, %s, 0x%s, ⟨.%s, %s, %s⟩'%(r['parsed'],r['line'],r['sha256'],r['op'],r['n'],r['d']),l)
                self.assertGreater(int(r['line']),0)
                self.assertIn(r['phrase'],r['text'])
                self.assertEqual(len(r['phrase']),int(r['stop'])-int(r['first']))

    def test_coverage(self):
        def key(r):return r['act'],r['article'],r['index']
        keys=set(map(key,self.rows))
        self.assertEqual(len(keys),1062)
        cs=[r for r in table('coverage') if r['index']!='-1']
        covered={key(r) for r in cs if r['reading']=='percentage'}
        self.assertEqual(len(covered),289)
        self.assertTrue(covered<=keys)
        self.assertFalse(keys & {key(r) for r in cs if r['reading'] in ('unmodelled','excluded','ambiguous-path')})
        self.assertEqual(sum(r['reading']=='unmodelled' for r in cs),45554)
        self.assertEqual(sum(r['reading']!='excluded' for r in cs),143214)

    def test_pairs(self):
        pairs=table('percentage_pairs')
        self.assertEqual(Counter(r['status'] for r in pairs),dict(same=4,operator=2,value=1))
        self.assertEqual([int(r['row']) for r in pairs],[9,217,251,253,306,707,1033])
        body=Path('KzLaw/PercentageData.lean').read_text()
        for r in pairs:
            k=' '.join(r[x] for x in ('act','article','path'))
            original=self.rows[int(r['row'])]
            self.assertEqual(k,' '.join(original[x] for x in ('act','article','path')))
            self.assertEqual(r['archive'],original['comparison'])
            for lang,code in [('ru','rus'),('kk','kaz')]:
                e=self.evidence[k][code]
                self.assertEqual(r[lang+'Hash'],e['sha256'])
                self.assertIn('0x'+e['sha256'],body)
                self.assertEqual(r[lang+'Anchor'],e['id'])
                (_,q),=pct.matches(e['phrase'],lang)
                self.assertEqual((q[0],q[1]),(e['op'],Fraction(e['n'],e['d'])))
        self.assertEqual(self.evidence['Z2600000350 kaz']['id'],'z382')

    def test_english_and_imports(self):
        report=json.loads(Path('docs/english-data.js').read_text().split('=',1)[1].strip().removesuffix(';'))
        self.assertEqual(report['percentPairs'],table('percentage_pairs'))
        self.assertEqual(report['percentEvidence'],self.evidence)
        for r,v in zip(self.rows,report['percentages'],strict=True):
            self.assertEqual(v,{k:s for k,s in r.items() if k not in ('sha256','shard','kkHash')})
        self.assertIn('import KzLaw.Percentages',Path('KzLaw.lean').read_text().splitlines())
        self.assertIn('tools/check_percentages.py',Path('tools/rebuild.sh').read_text())
