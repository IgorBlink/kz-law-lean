"""Regression checks for dated exclusions, missing bodies and source identity."""
from collections import Counter
import csv
from datetime import date
import hashlib
import json
from pathlib import Path
import unittest

import article_ends as ends
import case_sites
from check_amnesty import check

def rows(name):
    with Path('results',name+'.csv').open() as f:
        return list(csv.DictReader(f))

class History(unittest.TestCase):
    def test_dates(self):
        d=date(2026,1,1)
        self.assertTrue(ends.past(d,d,date(2026,1,2),date(2026,1,3)))
        for k in [d,date(2025,12,31)]:
            self.assertFalse(ends.past(d,d,k,date(2026,1,3)))
            self.assertFalse(ends.past(d,d,date(2026,1,3),k))
        self.assertFalse(ends.past(d,date(2026,1,2),date(2026,1,5),date(2026,1,4)))
        self.assertEqual(ends.read_note('> Статья 15. Действовала до 01.01.2026','ru'),('15',d,'article'))
        self.assertEqual(ends.read_note('> Ескерту. 15-бап 01.01.2026 дейін қолданыcта болды','kk'),('15',d,'article'))
        for s in ['> Пункт 3 статьи 15 действовал до 01.01.2026',
                  '> Статья 15 вводится в действие с 01.01.2026',
                  'Статья 15 действовала до 01.01.2026']:
            self.assertIsNone(ends.read_note(s,'ru'))
        with self.assertRaises(ValueError):
            ends.read_note('> Статья 15 действовала до 31.02.2026','ru')
        with self.assertRaises(ValueError):
            ends.notes('> Статья 15 действовала до 01.01.2026\n'*2,'ru')

    def test_ends_in_context(self):
        from tempfile import TemporaryDirectory
        with TemporaryDirectory() as base:
            path=Path(base)/'kk'/'law.md'
            path.parent.mkdir()
            act={'id':'law','captured':'2026-01-02'}
            for day in ['01.01.2026','01.01.2025']:
                path.write_text(f'last_amended: 2026-01-03\n> Ескерту. 15-бап {day} дейін қолданыста болды')
                for after in [True,False]:
                    note='> Статья 15 действовала до 01.01.2026'
                    text=('\n'+note if after else note+'\n')
                    body=[['1','Stored text',0]]
                    articles=[dict(num=n,status='in-force',units=[['1','in-force',0]],lines=body) for n in ['14','15','16']]
                    found=ends.collect(act,articles,'ru/law.md',text,path)
                    matched=day=='01.01.2026'
                    self.assertEqual(len(found),int(matched))
                    self.assertEqual([a['status'] for a in articles],
                        ['in-force','excluded' if matched else 'in-force','in-force'])
                    self.assertEqual(articles[1]['lines'],[['1','Stored text',0]])
                    self.assertEqual(articles[1]['units'][0][1],articles[1]['status'])

    def test_expiry_scope(self):
        records=rows('article_ends')
        self.assertEqual(Counter(x['form'] for x in records),{'noteOnly':1,'heading':7,'withBody':1})
        expected={(r['act'],r['article']) for r in records}
        self.assertEqual(len(expected),9)
        corpus=[r for r in rows('coverage') if (r['act'],r['article']) in expected]
        self.assertEqual(len(corpus),14)
        self.assertTrue(all(x['status']==x['reading']=='excluded' for x in corpus))
        self.assertEqual({x['path'] for x in corpus if x['index']!='-1'},{'1','2','2/1','2/2','2/3'})
        for f in ('fragments','dependencies','gates','remaining_lists','list_deferred','time_skips','clause_skips'):
            self.assertFalse(any((r['act'],r['article']) in expected for r in rows(f)), f)
        for r in records:
            self.assertLess(r['end'],min(r['ruDate'],r['kkDate']))
            for lang in ['ru','kk']:
                self.assertTrue(r[lang+'File'].endswith('/'+r['act']+'.md'))
                self.assertRegex(r[lang+'Hash'],r'^[0-9a-f]{64}$')
        self.assertEqual(next(r['article'] for r in records if r['form']=='noteOnly'),'15')

    def test_openings(self):
        data=rows('heading_sources')
        self.assertEqual(Counter(r['status'] for r in data),
            {'opening':156,'sentence':118,'future':4,'otherNumber':2})
        self.assertEqual(len({(r['act'],r['article'])for r in data}),280)
        self.assertEqual(Counter(r['mirrorHits'] for r in data),{'1':273,'0':5,'2':1,'4':1})
        self.assertEqual(sum(r['status']=='sentence' and r['mirrorHits']=='1' for r in data),116)
        table=Path('KzLaw/Headings.lean').read_text()
        for r in data:
            self.assertIn(f"""{r['act']}.«a{r["article"]}», {r["line"]}, 0x{r["sha256"]}""",table)
            self.assertEqual(r['noBody']=='1',r['status']!='opening')
            self.assertEqual(bool(r['noteLine']),r['status'] in ['future','otherNumber'])
        web=json.loads(Path('docs/english-data.js').read_text().split('=',1)[1].strip()[:-1])
        self.assertEqual(web['headings'],data)
        self.assertEqual(web['ends'],rows('article_ends'))

    def test_linked_sources(self):
        text=Path('KzLaw/CaseSites.lean').read_text()
        self.assertEqual(text.count('noncomputable def '),18)
        for sites,collection,key,ns in [(case_sites.GATES,'gates','kind','Exceptions'),
                (case_sites.ROLES,'dependencies','mode','Powers')]:
            source=rows(collection)
            for name,act,line,kind in sites:
                r,=[x for x in source if x['act']==act and x['line']==str(line) and x[key]==kind]
                self.assertIn(f"def {name} := {ns}.{r['module']}.entries[{r['offset']}]?",text)
        with self.assertRaises(ValueError):
            list(case_sites.resolve([],case_sites.GATES,'kind'))

    def test_historical_model(self):
        self.assertEqual(hashlib.sha256(Path('results/amnesty_sources.csv').read_bytes()).hexdigest(),
                         'c8fbfacad2ef78381b6a55ac6afb8e0aadadd81f5f05d543f682a6a9aca4d646')
        self.assertEqual([int(r['article'])for r in rows('amnesty_sources')],[1,2,3,4,5,11,12,13,14,18,19])
        checks=json.loads(Path('results/amnesty_checks.json').read_text())
        self.assertEqual((checks['conditions'],checks['cases']),(32,161280))
        self.assertEqual(sum(checks['outcomes'].values()),161280)
        self.assertEqual(check(18,5,6,'lesser',2),'-')
        self.assertEqual(check(18,5,7,'lesser',2),'5')
        self.assertEqual(check(18,6,7,'lesser',2),'2')
        self.assertEqual(check(18,5,7,'lesser',0),'-')
        for flag in [16,32]:
            self.assertEqual(check(18,6,7,'lesser',2+flag),'B')
        self.assertIn('import KzLaw.Amnesty',Path('KzLaw.lean').read_text().splitlines())
        self.assertIn('import KzLaw.ArticleEnds',Path('KzLaw.lean').read_text().splitlines())
