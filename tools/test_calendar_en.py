import unittest,csv,json,re
from pathlib import Path
from collections import Counter
from datetime import date,timedelta
from work_days import DATES,schedule

def read(stem):
    with Path('results',stem+'.csv').open(encoding='utf-8-sig') as f:return list(csv.DictReader(f))
def js(stem):
    return json.loads(Path('docs',stem+'.js').read_text().split('=',1)[1].strip()[:-1])

class CalendarEnglish(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.model=js('report')
        cls.eng=js('english-data')
        cls.cal=cls.eng['calendar']

    def test_entire_year(self):
        rows=read('work_days')
        self.assertEqual(len(rows),1460)
        plan=json.loads(Path('tools/production_plan.json').read_text())
        self.assertEqual(self.cal['days'],[d.isoformat() for d in DATES])
        for w,baseline in [('five',246),('six',298)]:
            versions=[]
            for v,n in [('published',baseline),('july',baseline+1)]:
                expected=schedule(plan,v,w)
                subset=[r for r in rows if r['week']==w and r['version']==v]
                days=[r['state'] for r in subset]
                self.assertEqual(days,expected)
                self.assertEqual(days,self.cal['states'][v+'-'+w])
                self.assertEqual(days.count('work'),n)
                self.assertEqual([r['day'] for r in subset],self.cal['days'])
                versions.append(days)
                last=''
                for r in subset:
                    if r['state']=='work':last=r['day']
                    self.assertEqual(r['previousOrSame'],last)
            self.assertEqual([d.isoformat() for d,l,r in zip(DATES,*versions,strict=True)
                              if (l=='work')!=(r=='work')],['2026-08-31'])

    def test_endpoints(self):
        def nth(key,start,n):
            days=[s for s,t in zip(self.cal['days'],self.cal['states'][key],strict=True) if s>start and t=='work']
            return days[n-1] if n<=len(days) else None
        for v in ['july','published']:
            self.assertEqual(nth(v+'-six','2026-08-26',3),'2026-08-29')
            self.assertIsNone(nth(v+'-five','2026-12-31',1))
        self.assertEqual(nth('july-five','2026-08-26',3),'2026-08-31')
        self.assertEqual(nth('published-five','2026-08-26',3),'2026-09-01')
        self.assertEqual(nth('july-five','2026-08-27',3),'2026-09-01')
        self.assertEqual(nth('july-five','2026-03-20',1),'2026-03-26')
        self.assertEqual(nth('july-six','2026-03-20',1),'2026-03-25')
        self.assertEqual(nth('july-five','2026-05-26',1),'2026-05-28')

    def test_windows(self):
        rows=read('work_windows')
        cases={i:r for i,r in enumerate(self.model['intervals']) if r[8]=='work' and r[10]=='upper'}
        self.assertEqual(list(cases),[int(r['interval']) for r in rows])
        self.assertEqual(len(rows),1886)
        self.assertEqual(len(set(r['act'] for r in rows)),167)
        for r in rows:
            x=cases[int(r['interval'])]
            self.assertEqual([x[j] for j in (0,1,2,4,9,11,13,14)],
                [r['act'],r['article'],r['path'],int(r['line']),int(r['days']),r['anchor'],r['module'],int(r['offset'])])
        self.assertEqual([sum(int(r['changed'+w]) for r in rows) for w in '56'],[24001,20057])
        self.assertEqual(cases[546][:3],['K1500000414','113','4'])
        self.assertEqual(cases[536][:3],['K1500000414','61','3'])

    def test_english_navigation(self):
        self.assertIn('lang="en"',Path('docs/index.html').read_text())
        # Source-language search folds two equivalent spellings. Audit text shown to readers.
        code=Path('docs/english.js').read_text().replace("replaceAll('ё','е')","")
        self.assertFalse(re.search('[а-яА-ЯёЁ]',code))
        self.assertFalse(re.search('[а-яА-ЯёЁ]',Path('docs/index.html').read_text()))
        self.assertEqual(set(self.eng['titles']),set(self.model['atlas']))
        self.assertEqual(len(self.eng['titles']),313)
        self.assertEqual(len(self.eng['questions']),340)
        self.assertEqual(len(set(m for x in self.model['questions'] for m in x['measures'])),430)
        for q,(name,inputs),export in zip(self.model['questions'],self.eng['questions'],read('labour_en'),strict=True):
            self.assertEqual(len(inputs),len(q['measures']))
            self.assertEqual([export['label'],export['question'],export['inputs']],[name,q['id'],' | '.join(inputs)])
            self.assertFalse(re.search('[а-яА-Я]',name+''.join(inputs)))
        self.assertFalse(re.search('[а-яА-Я]',Path('README.md').read_text().split('## Reproduce')[0]))

    def test_english_exports(self):
        rows=read('coverage_en')
        self.assertEqual(len(rows),3778)
        self.assertEqual({r['identifier'] for r in rows},set(self.model['sources']))
        self.assertEqual(sum(bool(r['shortEnglishLabel']) for r in rows),313)
        self.assertEqual(sum(int(r['withoutExclusion'] or 0) for r in rows),143221)
        self.assertEqual(sum(int(r['unmodelled'] or 0) for r in rows),66344)
        for key,n in self.model['summary']['coverage'].items():
            self.assertEqual(sum(int(r[key] or 0) for r in rows),n)
        self.assertEqual(sum(int(r['flaggedReferences'] or 0) for r in rows),75)
        for r,x in zip(read('review_en'),self.model['hits'],strict=True):
            self.assertEqual((r['number'],r['source'],r['target'],r['finding']),
                (x['index'],x['citing_act'],x['cited_act'],self.eng['labels'][x['verdict']]))
