from collections import Counter
from pathlib import Path
import json,unittest
from rules import digest
from age_sources import norm
from test_calendar_en import read,js
from starts import scope,explicit,trigger
from check_starts import expected
from start_sources import PIN,COURT,TAX

class Starts(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.rows=read('starts')
        cls.all=read('start_inventory')
        cls.review=read('start_review')
        cls.cover={(x['act'],x['article'],x['index']):x for x in read('coverage')}
        cls.en=js('english-data')

    def test_original_anchors(self):
        self.assertEqual(len(self.all),313)
        self.assertEqual(len(self.rows),459)
        self.assertEqual(len({r['key'] for r in self.rows}),459)
        old={r['act']:r for r in read('commencement') if r['proof']}
        self.assertEqual(self.all,self.en['startInventory'])
        self.assertEqual(Counter(r['form'] for r in self.all),
            dict(embedded=1,unmatched=87,fromDateReview=6,catalog=207,split=1,after=1,entry=10))
        self.assertEqual(len({(x['act'],x['target'],x['targetPath']) for x in self.rows}),459)
        self.assertEqual(Counter(x['reason'] for x in self.review),dict(wording=20,selector=28,timing=18,address=6))
        for r in self.all:
            a=r['act'];gs=[x for x in self.rows if x['act']==a]
            if r['general']=='':
                self.assertFalse(gs)
                continue
            g=self.rows[int(r['general'])]
            self.assertEqual(g,gs[0])
            self.assertEqual((g['qualified'],g['form']),(r['qualified'],r['form']))
            self.assertEqual(int(r['special']),len(gs)-1)
            self.assertEqual(int(r['unresolved']),sum(t['act']==a for t in self.review))
            if g['proof']:
                for name in ['proof','offset','qualified','line','kind','argument']:self.assertEqual(g[name],old[a][name])

    def test_rule_binding(self):
        declarations=[v for v in Path('KzLaw/StartData.lean').read_text().splitlines() if v.startswith('def r') and ' : Rule ' in v]
        for i,(x,ui,decl) in enumerate(zip(self.rows,self.en['starts'],declarations,strict=True)):
            self.assertEqual(x['id'],str(i))
            self.assertEqual(ui,{k:x[k] for k in ui})
            a=x['act'];c=self.cover[a,x['article'],x['index']]
            self.assertEqual(c['status'],'live')
            self.assertEqual(c['path'],x['path'])
            if x['target']:
                dst=self.cover[a,x['target'],x['targetIndex']]
                self.assertEqual((dst['path'],dst['status']),(x['targetPath'],'live'))
                self.assertEqual(x['qualified'],'1')
            values=[f"0x{x['key']}",json.dumps(a),json.dumps(x['article']),json.dumps(x['path']),x['line'],
                    trigger(x['kind'],x['argument']),str(x['qualified']=='1').lower(),str(bool(x['target'])).lower(),
                    json.dumps(x['target']),json.dumps(x['targetPath'])]
            self.assertEqual(decl,f'def r{i} : Rule := ⟨'+', '.join(values)+'⟩')

    def test_no_scope_leak(self):
        self.assertEqual(scope('пунктов 1 и 3, подпункта 5) пункта 4 статьи 18 и статей 20, 22',{}),
                         [('18','1'),('18','3'),('18','4/5'),('20',''),('22','')])
        self.assertEqual(scope('статей 7, 12 – 14 настоящего Закона',{}),[('7',''),('12',''),('13',''),('14','')])
        for s in ['статьи 12 и главы 2','части первой статьи 5','подпункта 1) части второй статьи 6',
                  'статей 7 – 3','статьи 1 и статьи 1','статьи 1 при условии','статьи 1,']:
            self.assertEqual(scope(s,{}),[])
        t='статьи 4, которая вводится в действие с 1 января 2027 года'
        self.assertEqual(explicit(t+'.',{})[1],('fixed','2027-01-01',[('4','')]))
        self.assertEqual(explicit(t+', если применимо.',{})[1],None)

    def test_section_boundaries(self):
        sections=read('section_resets')
        self.assertEqual(len(sections),188)
        self.assertEqual(len({r['act'] for r in sections}),8)
        self.assertEqual({(r['article'],r['before'],r['section']) for r in sections if r['act']==COURT},
                         {('66','10','3'),('67','10','3')})
        targets={(r['target'],r['targetPath']):r['argument'] for r in self.rows if r['act']==COURT}
        self.assertEqual(targets['44','4/6'],'2024-01-01')
        self.assertEqual(targets['44','4/7'],'2023-01-01')
        self.assertEqual({n for n,p in targets if n and int(n)>=55},set(map(str,range(55,66))))
        self.assertEqual({r['target'] for r in self.rows if r['act']==TAX and r['argument']=='2027-01-01'},
                         {'92'}|set(map(str,range(790,798))))

    def test_new_coverage(self):
        existing={(x['act'],x['article'],x['index']) for x in read('deadlines')}
        now={(x['act'],x['article'],x['index']) for x in self.rows}
        self.assertEqual(len(now),253)
        self.assertEqual(Counter(k[-1]=='-1' for k in now-existing if self.cover[k]['reading']=='time-window'),
                         {False:92,True:105})
        self.assertEqual({k for k in now if self.cover[k]['reading']=='unmodelled'},set())

    @unittest.skipUnless(Path('build/lines.jsonl').exists(),'requires archived text')
    def test_physical(self):
        with open('build/lines.jsonl') as f:lines=[json.loads(s) for s in f]
        ix=json.loads(Path('build/indices.json').read_text())
        for x in self.rows:
            if not int(x['parsed']):
                self.assertIn(x['act'],['Z060000113_','Z970000201_'])
                continue
            j=int(x['parsed'])-1
            a,n,p,t=lines[j]
            self.assertEqual((a,n,p,str(ix[j]),digest(norm(t))),tuple(x[k] for k in ('act','article','path','index','sha256')))
        index={(a['id'],x['num']):x for a in json.loads(Path('build/acts.json').read_text()) for x in a['arts']}
        for r in read('section_resets'):self.assertFalse(index[r['act'],r['article']]['chapter'])

    def test_pinned_editions(self):
        pins=json.loads(PIN.read_text());rs=read('start_sources')
        self.assertEqual(len(pins),68)
        self.assertEqual(len(rs),68)
        for r in rs:
            self.assertEqual(pins['/'.join(r[k] for k in ('language','act','role'))],
                             [int(r['line']),int(r['block']),r['anchor'],r['archived'],r['adilet']])
        self.assertEqual(len([r for r in rs if r['archived']]),31)
        self.assertEqual([(r['language'],r['role']) for r in rs if r['archived'] and r['archived']!=r['adilet']],[('kaz','first')])
        self.assertEqual([r['language'] for r in rs if r['role']=='added' and r['archived']],['kaz'])

    def test_removed(self):
        source=read('court_targets')
        self.assertEqual(len(source),110)
        self.assertEqual(Counter((x['article'],x['path']) for x in source if x['endExclusive']),
                         {('44','4/5'):2,('44','4/6'):2,('47','2/4'):2,('47','3'):2})
        self.assertEqual(self.en['courtEnds'],{x['id']:x['endExclusive'] for x in source if x['endExclusive']})
        for x in source:
            rule=self.rows[int(x['id'])]
            self.assertEqual((rule['act'],rule['target'],rule['targetPath']),(COURT,x['article'],x['path']))
            self.assertEqual(x['block']=='-1',bool(x['endExclusive']))

    def test_independent_cases(self):
        self.assertEqual(Counter(v.split(',')[0] for v in expected()),
                         dict(keys=459,date=14688,petition=12474,print=132,court=385))
