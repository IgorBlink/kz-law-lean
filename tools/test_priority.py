import csv,datetime,json,unittest
from collections import Counter
from pathlib import Path
from check_priority import split,SEQUENCES
from priority_sources import OLD,NEW,EVIDENCE,stop
from test_calendar_en import read,js

class Priority(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.rows=read('bank_repeal')
        cls.info=json.loads(Path('results/priority.json').read_text())
        cls.evidence=json.loads(EVIDENCE.read_text())
        cls.sources=read('priority_sources')

    def test_full_coverage(self):
        with open('results/coverage.csv') as f:
            rows=[r for r in csv.DictReader(f) if r['act']==OLD]
        key=lambda r:(r['article'],r['path'],r['index'])
        self.assertEqual(list(map(key,rows)),list(map(key,self.rows)))
        self.assertEqual(len(rows),1836)
        for x,r in zip(rows,self.rows,strict=True):
            self.assertEqual(x['status']=='excluded',r['tag']=='excluded')
            self.assertEqual(r['repeal'],dict(march='2026-03-19',july='2026-07-01',
                             january='2027-01-01',mixed='',excluded='')[r['tag']])
            for l in ('rus','kaz'):
                j=self.evidence[l][r['article']]
                self.assertIn(f'{OLD}/{l}/{j}',self.evidence)
        self.assertEqual(self.info['articles'],Counter(r['tag'] for r in self.rows if r['index']=='-1'))
        self.assertEqual(self.info['positions'],Counter(r['tag'] for r in self.rows if r['index']!='-1'))
        self.assertEqual(self.info['positions'],dict(march=1329,july=204,january=86,excluded=65,mixed=2))

    def test_mixed_boundaries(self):
        d={(r['article'],r['path']):r['tag'] for r in self.rows}
        self.assertEqual({n for (n,p),t in d.items() if not p and t=='mixed'},{'16','16-3','17','50'})
        self.assertEqual({p for (n,p),t in d.items() if p and t=='mixed'},{'2','4'})
        for a,p,k in [('50','4/6','july'),('50','4/1','march'),('50','7-2','january'),
                      ('16','2/1','july'),('16','2/1-1','july'),('16','2/2','march'),
                      ('17','4/1','july'),('16-3','2/2','july'),('16','3-1','march'),
                      ('59-3','','july'),('60','','march'),('61-6','','july'),('68','','march')]:
            self.assertEqual(d[a,p],k)
        self.assertEqual(stop('7-2','61-7','4','excluded'),'excluded')
        self.assertEqual(stop('2','16','2/10','in-force'),'march')
        self.assertEqual(stop('4','50','4/60','in-force'),'march')
        self.assertEqual(set(self.evidence['rus']),set(self.evidence['kaz']))
        self.assertLess(self.evidence['rus']['76'],self.evidence['rus']['76-1'])
        self.assertGreater(self.evidence['kaz']['76'],self.evidence['kaz']['76-1'])

    def test_clock(self):
        stamps=[r['day'] for r in read('imprints') if r['act']==NEW]
        day=datetime.date.fromisoformat(min(stamps))
        self.assertEqual(day+datetime.timedelta(days=61),datetime.date(2026,3,19))
        self.assertEqual(stamps.count(day.isoformat()),2)

    def test_proof_locations(self):
        self.assertEqual(len(self.sources),65)
        self.assertEqual(len(self.evidence),443)
        for r in self.sources:
            for l,block,anchor,digest in [('rus','block','anchor','sha256'),('kaz','kazBlock','kazAnchor','kazHash')]:
                key=r['act']+'/'+l+'/'+r[block]
                self.assertEqual([r[anchor],r[digest]],self.evidence[key])
        ranked=[r for r in self.sources if r['bucket']]
        self.assertEqual(len(ranked),40)
        labels=['overduePrincipal','overdueInterest','penalty','principal','interest','overdueFees',
                'fees','costs','tax','lateCharge','fine','customs']
        for k,seq in zip(('oldBank','oldLate','oldMortgage','newBank','micro','taxDebt','customsDebt'),SEQUENCES,strict=True):
            rows=[r for r in ranked if r['rule']==k]
            self.assertEqual(self.info['orders'][k],[labels[n-1] for n in seq])
            self.assertEqual([r['bucket'] for r in rows],self.info['orders'][k])
            self.assertEqual(len(set(r['index'] for r in rows)),len(seq))
        old=[r for r in ranked if r['act']==OLD and r['article']=='34']
        self.assertEqual([r['path'] for r in old[:7]],[r['path'] for r in old[7:]])
        self.assertEqual([int(r['index']) for r in old],list(range(26,40)))
        self.assertEqual([r['bucket'] for r in old if r['path']=='7-1/3'],['penalty','principal'])

    def test_amounts(self):
        for cash,penalty in [(0,0),(40000,0),(40001,1),(50000,8000),(72999,1),(73000,0)]:
            x=split(cash,[30000,10000,8000,20000,5000,0,0])
            y=split(cash,[30000,10000,20000,5000,8000,0,0])
            self.assertEqual(x[2]-y[4],penalty)
            self.assertEqual(sum(x),sum(y))

    def test_view(self):
        data=js('english-data')['priority']
        self.assertEqual(data['orders'],self.info['orders'])
        self.assertEqual(data['bank'],[[r['article'],r['path'],r['index'],r['tag']] for r in self.rows])
        for f in ['KzLaw.lean','tools/gen_lean.py']:
            self.assertIn('import KzLaw.PriorityCases',Path(f).read_text())
        for script in ['priority_sources','check_priority']:
            self.assertIn('tools/'+script+'.py',Path('tools/rebuild.sh').read_text())
