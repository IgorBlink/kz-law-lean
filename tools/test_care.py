"""Cross-check the second definition pass, its provenance and the viewer."""
from collections import Counter
from pathlib import Path
from test_calendar_en import js,read
import json,unittest
import restrictions

class Care(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.terms=read('term_text')
        cls.items=read('restrictions')
        cls.stats=json.loads(Path('results/restrictions.json').read_text())
        cls.evidence=json.loads(Path('tools/care_evidence.json').read_text())

    def test_partition(self):
        review=read('restriction_review')
        def keys(rows):
            ids={int(r['termId']) for r in rows}
            self.assertEqual(len(rows),len(ids))
            for r in rows:
                t=self.terms[int(r['termId'])]
                for k in ('act','article','path','index'):self.assertEqual(r[k],t[k])
            return ids
        kept,remaining=keys(self.items),keys(review)
        self.assertFalse(kept&remaining)
        self.assertEqual(kept|remaining,keys(read('subject_skips')))
        self.assertEqual((len(kept),len(remaining),len(self.terms)),(1249,3046,6893))
        self.assertEqual(self.stats,dict(rules=1249,acts=197,alternatives=19,parentLinks=54,
                         deferred=3046,kinds=dict(relative=386,modifier=859,exception=4),
                         skips=Counter(r['reason'] for r in review)))
        self.assertEqual(len({r['act'] for r in self.items}),self.stats['acts'])
        self.assertEqual(Counter(r['cue'] for r in self.items),self.stats['kinds'])

    def test_text_boundaries(self):
        parents=alternatives=0
        for r in self.items:
            i=int(r['termId'])
            t=self.terms[i]
            self.assertEqual(t['scope'],'act')
            for k in ('file','line','parsed','term','sha256'):self.assertEqual(r[k],t[k])
            self.assertEqual((r['module'],int(r['offset'])),('R'+str(i//100),i%100))
            base=r['head']
            if r['alternative']:
                alternatives+=1
                self.assertIn(r['join'],('или','либо','и (или)'))
                base+=' '+r['join']+' '+r['alternative']
            else:self.assertFalse(r['join'])
            start=int(r['start'])
            self.assertEqual(t['body'][start:],r['test'])
            middle=t['body'][len(base):start]
            self.assertEqual(t['body'][:len(base)],base)
            if r['cue']=='exception':self.assertIn(middle,(', за исключением ',', кроме '))
            else:self.assertEqual(middle,', ')
            self.assertEqual(restrictions.parse(t['body']),(r['head'],r['join'],r['alternative'],r['cue'],r['test'],start))
            for k,f in [('parent','head'),('alternativeParent','alternative')]:
                j=int(r[k])
                if j==-1:continue
                parents+=1
                self.assertNotEqual(i,j)
                self.assertGreaterEqual(j,0)
                p=self.terms[j]
                self.assertEqual((p['act'],p['scope'],p['term']),(r['act'],'act',r[f].casefold()))
        self.assertEqual((parents,alternatives),(54,19))

    def test_generated_modules(self):
        by={int(r['termId']):r for r in self.items}
        for j in range(69):
            src=Path('KzLaw/Restrictions',f'R{j}.lean').read_text().splitlines()
            code=[s.removesuffix(',').removesuffix(']') for s in src if s.startswith(('  some ⟨','  none'))]
            self.assertEqual(code,[restrictions.item(by.get(i)) for i in range(j*100,min((j+1)*100,len(self.terms)))])
        for f in ('KzLaw.lean','tools/gen_lean.py'):self.assertIn('import KzLaw.Care',Path(f).read_text())

    def test_source_history(self):
        rows=read('care_sources')
        self.assertEqual(len(rows),75)
        self.assertEqual(Counter(r['state'] for r in rows),
                         {'same':65,'archive':5,'replaced':3,'deleted':1,'deletion-note':1})
        self.assertEqual([r['line'] for r in rows if r['state']=='replaced'],['726','734','748'])
        seen=set()
        for r in rows:
            self.assertRegex(r['original'],r'^[0-9a-f]{64}$')
            if not r['later']:continue
            self.assertEqual(r['original']==r['later'],r['state']=='same')
            key={'ru':'rus','kk':'kaz'}[r['lang']]+' '+r['reading']
            seen.add(key)
            self.assertEqual(self.evidence[key],dict(sha=r['later'],anchor=r['anchor']))
        self.assertEqual(seen,set(self.evidence)-{'publication'})
        self.assertEqual(len(seen),68)
        self.assertEqual(self.evidence['publication']['date'],'2025-12-05')

    def test_viewer(self):
        eng=js('english-data')
        terms=js('report')['termsView']
        self.assertEqual(eng['restrictionStats'],self.stats)
        self.assertEqual(eng['carePublication'],self.evidence['publication'])
        for x,r in zip(eng['restrictions'],self.items,strict=True):
            self.assertEqual(x,{k:r[k] for k in ('termId','head','join','alternative','cue','start','parent','alternativeParent')})
            t=terms[int(r['termId'])]
            self.assertEqual(t[:3],[r['act'],r['article'],r['path']])
            self.assertEqual(t[5],r['term'])
            self.assertEqual(t[6][int(x['start']):],r['test'])
