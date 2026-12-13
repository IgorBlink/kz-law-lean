import json,unittest
from collections import Counter
from pathlib import Path
from test_calendar_en import js,read
from rules import digest
from ages import candidates
from age_sources import FIX
from check_ages import months,valid

class Ages(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.tests=read('ages')
        cls.review=read('age_review')
        cls.stats=json.loads(Path('results/ages.json').read_text())

    def test_expressions(self):
        for text,expected in [
            ('не достигший восемнадцатилетнего возраста',('below',0,216)),
            ('достигшее возраста двадцати одного года',('atLeast',0,252)),
            ('не моложе восемнадцати лет',('atLeast',0,216)),
            ('до достижения им возраста полутора лет',('below',0,18)),
            ('в возрасте от одного года до шести лет включительно',('through',12,72)),
            ('в возрасте до сорока лет включительно',('inclusive',0,480)),
            ('в возрасте от 2 до 15 лет',('range',24,180)),
            ('по достижении 61,5 года',('atLeast',0,738)),
            ('в возрасте от семнадцати лет шести месяцев до двадцати шести лет',('range',210,312))]:
            self.assertEqual(candidates(text),[(0,len(text),*expected)],text)
        for text in ['сроком до 18 лет','с 1 января 2028 года','по достижении пенсионного возраста',
                     'до достижения возраста, определенного статьей 10','в возрасте от семнадцати лет трех месяцев',
                     'в возрасте до 1998 года','в возрасте от 12 до 8 лет','не старше пяти лет']:
            self.assertEqual(candidates(text),[],text)

    def test_register(self):
        self.assertEqual(len(self.tests),740)
        self.assertEqual(len({x['act'] for x in self.tests}),105)
        lines={r['parsed'] for r in self.tests}
        self.assertEqual(len(lines),657)
        self.assertFalse(lines&{x['parsed'] for x in self.review})
        self.assertEqual(Counter(x['reason'] for x in self.review),dict(repeated=6,noRule=472))
        self.assertEqual(Counter(x['comparison'] for x in self.tests),
                         dict(same=578,several=4,noArticle=152,different=6))
        self.assertEqual(Counter(x['op'] for x in self.tests),self.stats['ops'])
        self.assertEqual(len({(r['parsed'],r['first']) for r in self.tests}),740)
        batches={}
        for i,r in enumerate(self.tests):
            self.assertEqual((int(r['id']),r['module'],int(r['offset'])),(i,'A'+str(i//80),i%80))
            self.assertEqual(len(r['phrase']),int(r['stop'])-int(r['first']))
            m=r['module']
            if m not in batches:
                data=Path('KzLaw/AgeData',m+'.lean').read_text().splitlines()
                batches[m]=[v.strip().rstrip(',]') for v in data if v.startswith('  ⟨⟨')]
            ix='none' if r['index']=='-1' else 'some '+r['index']
            site=f"""⟨KzLaw.Acts.{r['act']}.«a{r['article']}», "{r['path']}", {ix}⟩"""
            rule=f"""⟨.{r['op']}, {r['low']}, {r['months']}⟩"""
            want=f"""⟨{site}, {r['parsed']}, {r['line']}, 0x{r['sha256']}, {r['first']}, {r['stop']}, {rule}⟩"""
            self.assertEqual(batches[m][i%80],want)

    def test_partition(self):
        def key(x):return x['act'],x['article'],x['index']
        covered={key(x) for x in self.tests if x['index']!='-1'}
        ledger={key(x):x['reading'] for x in read('coverage') if x['index']!='-1'}
        self.assertEqual(len(covered),554)
        tagged={k for k,v in ledger.items() if v=='age'}
        self.assertTrue(tagged<=covered)
        self.assertEqual(len(tagged),296)
        self.assertFalse({ledger[k] for k in covered}&{'excluded','unmodelled','ambiguous-path'})
        self.assertEqual(len(ledger),148713)
        self.assertEqual(Counter(ledger.values()),json.loads(Path('results/coverage.json').read_text()))

    @unittest.skipUnless(Path('build/lines.jsonl').exists(),'needs input corpus')
    def test_archive(self):
        indices=json.loads(Path('build/indices.json').read_text())
        with open('build/lines.jsonl') as f:raw=list(map(json.loads,f))
        for x in self.tests+self.review:
            j=int(x['parsed'])-1
            a,n,p,t=raw[j]
            self.assertEqual((a,n,p,indices[j],digest(t)),(x['act'],x['article'],x['path'],int(x['index']),x['sha256']))
            if 'phrase' not in x:continue
            b,e=int(x['first']),int(x['stop'])
            self.assertEqual(t[b:e],x['phrase'])
            self.assertIn((b,e,x['op'],int(x['low']),int(x['months'])),candidates(t))

    def test_evidence(self):
        proofs=json.loads(FIX.read_text())
        self.assertEqual(len(proofs),107)
        src=read('pension_sources')
        self.assertEqual(Counter(r['comparison'] for r in src),dict(same=75,systemTerm=2,letter=1))
        for x in src:
            k='K2300000224/'+x['language']+'/'+x['block']
            self.assertEqual(proofs[k][:2],[x['anchor'],x['published']])
            self.assertEqual(x['sha256']==x['published'],x['comparison']=='same')
        edits=read('scientist_edits')
        self.assertEqual([x['sha256'] for x in edits[:3]],[r['sha256'] for r in self.tests[697:700]])
        for x in edits:
            self.assertNotEqual(x['sha256'],x['published'])
            self.assertIn([x['anchor'],x['published'],None],proofs.values())
            self.assertIn([x['editAnchor'],x['editHash'],None],proofs.values())
        self.assertEqual(len(edits),6)

    def test_months(self):
        self.assertIsNone(months(valid(1900,2,29),valid(2000,2,29)))
        self.assertIsNone(months(valid(2001,1,1),valid(2000,2,29)))
        self.assertEqual(months(valid(2000,2,29),valid(2018,2,28)),216)
        self.assertEqual(months(valid(2000,8,31),valid(2004,2,29)),42)

    def test_viewer(self):
        model=js('english-data')
        self.assertEqual(model['ages'],self.tests)
        self.assertEqual(model['ageEdits'],read('scientist_edits'))
        self.assertEqual(model['ageStats'],self.stats)
        for file in ('tools/gen_lean.py','KzLaw.lean'):
            self.assertIn('import KzLaw.AgeCases',Path(file).read_text())
