import json,re,unittest
from pathlib import Path
from collections import Counter
from test_calendar_en import read,js
from series import series,refs
from editions import patch,addresses,ROUTES,MARKET,FUND,PIN
from rules import digest
from check_editions import ORIGINAL,AFTER,expected

class Editions(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.chains=read('series')
        cls.scopes=read('edition_groups')
        cls.pins=json.loads(PIN.read_text())
        cls.coverage={(r['act'],r['article'],r['index']):r for r in read('coverage')}
        cls.en=js('english-data')

    def test_series_locations(self):
        self.assertEqual(self.en['series'],self.chains)
        self.assertEqual(len(self.chains),16)
        self.assertEqual(len({x['act'] for x in self.chains}),9)
        previous={(r['act'],r['article'],r['index'],r['target_path']) for r in read('edges')
                  if r['act']==r['target'] and r['article']==r['target_article'] and r['level']=='exact'}
        lean=Path('KzLaw/Series.lean').read_text().splitlines()
        total=added=0
        for i,r in enumerate(self.chains):
            a,n,ix=r['act'],r['article'],r['index']
            qs=r['targets'].split()
            self.assertEqual(refs(r['phrase']),qs)
            missing=[q for q in qs if (a,n,ix,q) not in previous]
            self.assertEqual(missing,r['additional'].split())
            total+=len(qs);added+=len(missing)
            pairs=[(r['path'],ix)]+list(zip(qs,r['indices'].split(),strict=True))
            entries=', '.join(f'("{p}", {k})' for p,k in pairs)
            self.assertIn(f'def chain{i} : List (String × Nat) := [{entries}]',lean)
            for p,k in pairs:
                row=self.coverage[a,n,k]
                self.assertEqual((row['path'],row['status']),(p,'live'))
                self.assertNotEqual(row['reading'],'ambiguous-path')
        self.assertEqual((total,added),(71,41))

    def test_no_cross_product(self):
        phrase='подпунктах 1), 2-1) пункта 3 и подпункте 4) пункта 5 настоящей статьи'
        item,=series(phrase)
        self.assertEqual(refs(item[0]),['3/1','3/2-1','5/4'])
        for invalid in ['"'+phrase+'"',phrase.replace('настоящей статьи','статьи 5'),phrase.replace('5 настоящей','5–7 настоящей')]:
            self.assertFalse(list(series(invalid)))

    @unittest.skipUnless(Path('build/lines.jsonl').exists(),'needs parsed archive')
    def test_source_offsets(self):
        with open('build/lines.jsonl') as f:
            rows={int(x['parsed']):x for x in self.chains};seen=set()
            for i,line in enumerate(f,1):
                a,n,p,t=json.loads(line)
                for match in series(t):
                    x=rows[i];seen.add(i)
                    self.assertEqual((a,n,p,digest(t)),(x['act'],x['article'],x['path'],x['sha256']))
                    self.assertEqual((match.start(),match.end(),match[0]),(int(x['start']),int(x['stop']),x['phrase']))
        self.assertEqual(seen,set(rows))

    def test_archive_flags(self):
        self.assertEqual(self.pins['groups'],self.scopes)
        self.assertEqual(self.en['editions'],self.scopes)
        self.assertEqual([(x['id'],x['act'],x['article'],x['parent']) for x in self.scopes],
                         [(x['id'],x['act'],x['article'],x['parent']) for x in read('parent_repairs')])
        self.assertEqual({r['id'] for r in self.scopes if r['status']=='notes'},{'1799','1814'})
        self.assertEqual({r['id'] for r in self.scopes if r['status']=='changed'},{'2383','2606','2805','4441'})
        self.assertEqual([r['id'] for r in self.scopes if r['status']=='replaced'],['2483'])
        for r in self.scopes:
            self.assertEqual(r['archivedHash']==r['rusHash'],r['status']=='matched')
            for name in ['archivedHash','rusHash','kazHash']:self.assertRegex(r[name],r'^[a-f0-9]{64}$')

    def test_evidence(self):
        rows=read('edition_sources')
        self.assertEqual(rows,[{k:str(v) for k,v in r.items()} for r in self.pins['evidence']])
        self.assertEqual(Counter(r['language'] for r in rows),{'rus':56,'kaz':56})
        self.assertEqual(len({(r['language'],r['role']) for r in rows}),112)
        for l in ['rus','kaz']:
            block={r['role']:r for r in rows if r['language']==l}
            self.assertEqual([block['edit '+str(i)]['anchor'] for i in range(172,189)],
                             ['z'+str(i-(4 if l=='rus' else 1)) for i in range(172,189)])
            self.assertEqual(block['training']['act'],FUND)
            self.assertTrue(block['exclusion']['anchor'])
            for key in ROUTES:
                self.assertNotEqual(block['archive '+key]['sha256'],block['amended '+key]['sha256'])

    def test_paragraph_boundaries(self):
        self.assertEqual(self.chains[9]['targets'],ORIGINAL[2])
        for k,s,t in zip(ROUTES,ORIGINAL,AFTER,strict=True):
            self.assertEqual(ROUTES[k],s.split())
            self.assertEqual(set(s.split())-set(t.split()),{'8/7'})
        self.assertIn('10/7',AFTER[2])
        self.assertEqual(addresses(self.chains[9]['phrase'],'rus'),ROUTES['13'])
        self.assertEqual(addresses('8-тармағының 4) тармақшасында, 10-тармағының 7) тармақшасында','kaz'),['8/4','10/7'])
        self.assertEqual(patch('3), 4) и 7)','", 4) и 7)" "и 4)"'),'3) и 4)')
        for x in ['absent','copy copy']:
            with self.assertRaises(ValueError):patch(x,'"copy" "text"')

    def test_partial_coverage(self):
        for act,n,paths in [(MARKET,'9-5',{'8/7','9/2','10/4','13'}),(FUND,'4-1',{'1'})]:
            labels={x['path'] for (a,article,_),x in self.coverage.items() if a==act and article==n and x['reading']=='manual-partial'}
            self.assertTrue(paths<=labels)
        self.assertEqual(Counter(x.split(',')[0] for x in expected()),
                         dict(line=19,date=4158,copy=18,subset=304,course=9894))
