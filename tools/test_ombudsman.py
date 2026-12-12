"""Release invariants that need no source archives."""
import json
from collections import Counter
from pathlib import Path
import unittest
from ombudsman import table

class Ombudsman(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.rows=table('ombudsman')

    def test_date_lists(self):
        def ids(k,v):
            return [int(r['paragraph']) for r in self.rows if r[k]==v]
        self.assertEqual(ids('julyKK','both'),[78])
        self.assertEqual(ids('septemberRU','both'),[78,136])
        self.assertEqual(ids('amended','both'),[])
        self.assertEqual(ids('amended','july'),[5,*range(13,29),78,136])
        self.assertEqual(Counter(r['amended'] for r in self.rows),
                         dict(july=19,january=179,general=24))
        self.assertEqual(ids('amended','general')[-2:],[221,222])

    def test_sources(self):
        self.assertEqual([int(r['paragraph']) for r in self.rows],list(range(1,223)))
        for i,r in enumerate(self.rows):
            self.assertEqual(int(r['ruLine']),2641+2*i)
            self.assertEqual(r['ruLine'],r['kkLine'])
            for lang in ('ru','kk'):
                self.assertRegex(r[lang+'Sha256'],'^[a-f0-9]{64}$')
        self.assertEqual(self.rows[77]['detail'],'5/4 paragraph 2')
        self.assertEqual(self.rows[135]['detail'],'5 paragraph 4')
        self.assertEqual({r['detail'] for r in self.rows if r['article']=='15-33' and r['detail']},
                         {*(f'5/{i}' for i in range(1,5)),*(f'12/{i}' for i in range(1,9)),
                          '12 notice','12 refiling','12 recommendation'})

    def test_viewer(self):
        s=Path('docs/english-data.js').read_text()
        web=json.loads(s.split('=',1)[1].strip().removesuffix(';'))
        self.assertEqual(web['ombudsman'],[{k:v for k,v in r.items() if not k.endswith('Sha256')} for r in self.rows])

    def test_imports(self):
        self.assertEqual(Path('KzLaw.lean').read_text().splitlines().count('import KzLaw.Ombudsman'),1)
        self.assertIn('import KzLaw.VersionCases',Path('KzLaw/Ombudsman.lean').read_text().splitlines())
        self.assertIn('tools/check_ombudsman.py',Path('tools/rebuild.sh').read_text())
