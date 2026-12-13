"""Check signed list extraction, coverage, two source editions and the viewer."""
from collections import Counter,defaultdict
from pathlib import Path
import csv,json,unittest
from test_calendar_en import read,js
from rules import digest
import scope_lists as sc
import vat_sources as vat

class VAT(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.groups=read('scope_lists')
        cls.items=read('scope_items')
        cls.stats=json.loads(Path('results/scope_lists.json').read_text())
        cls.eng=js('english-data')
        cls.children=defaultdict(list)
        for x in cls.items:cls.children[int(x['group'])].append(x)

    def test_partition(self):
        prior=read('remaining_lists')
        left=read('scope_review')
        ids=lambda rows:{int(r['parsed']) for r in rows}
        self.assertEqual(len(prior),7650)
        self.assertFalse(ids(self.groups)&ids(left))
        self.assertEqual(ids(prior),ids(self.groups)|ids(left))
        self.assertEqual(self.stats,dict(groups=312,items=2094,negative=103,acts=118,taxItems=344,batches=24,
              excluded=137,skipped=7338,kinds=Counter(g['kind'] for g in self.groups),reasons=Counter(r['reason'] for r in left)))
        self.assertEqual(len(self.groups),312)
        self.assertEqual(len(self.items),2094)
        self.assertEqual(len({r['act'] for r in self.groups}),118)
        self.assertEqual(sum(int(g['negative']) for g in self.groups),103)
        self.assertEqual(sum(int(g['excluded']) for g in self.groups),137)
        self.assertEqual(sum(x['act']==vat.CODE for x in self.items),344)
        key=lambda r:(r['act'],r['article'],r['index'])
        new={key(x) for x in self.items}
        self.assertEqual(len(new),len(self.items))
        self.assertFalse(new&{key(x) for x in read('list_items')+read('relation_items')})
        counts={key(x):x['reading'] for x in read('coverage')}
        # The 22 agenda items retain their generated list model. The current
        # coverage map gives priority to the explicit Article 42 vote tests.
        housing={k for k in new if k[:2]==('Z970000094_','42')}
        self.assertEqual(len(housing),22)
        self.assertTrue(all(counts[k]=='manual-partial' for k in housing))
        ballot={k for k in new if k[:2]==('Z950002464_','43')}
        self.assertEqual(ballot,{('Z950002464_','43',str(i)) for i in range(16,20)})
        self.assertTrue(all(counts[k]=='manual-partial' for k in ballot))
        self.assertEqual(Counter(counts[k] for k in new-housing-ballot),{'relation':2044,'manual-partial':24})
        self.assertEqual(counts[vat.CODE,'848','0'],'time-window')
        self.assertEqual(sum(r=='unmodelled' and a==vat.CODE and i!='-1' for (a,n,i),r in counts.items()),3072)

    def test_polarity(self):
        for lead in ('1. Не могут являться:', 'Заявители не являются и не признаются:',
                     'Не менее двух из следующих лиц подлежат:', 'Понятия применяются в следующем значении:',
                     'К участникам не относятся, если изменились:', 'Участники не только учитываются:'):
            self.assertIsInstance(sc.classify(lead),str,lead)
        for lead,k,n in [('3. Регистрации не подлежат:','subject',1),('В состав группы входят:','member',0),
                         ('От уплаты взносов освобождаются:','relief',0),('Правила не применяются:','application',1)]:
            parts=sc.classify(lead)
            self.assertEqual((parts['kind'],parts['negative']),(k,n))
        for g in self.groups:
            t=g['lead']
            self.assertEqual(sc.classify(t),{k:(int(g[k]) if k in ['start','stop','negative'] else g[k])
                                             for k in ('kind','negative','verb','start','stop')})
            self.assertEqual(g['verb'],t[int(g['start']):int(g['stop'])])
            self.assertEqual(g['verb'].lower().startswith('не '),bool(int(g['negative'])))
            self.assertEqual(g['sha256'],digest(t))

    def test_anchors(self):
        modules=defaultdict(list)
        self.assertEqual(self.eng['scopeStats'],self.stats)
        for j,(g,ui) in enumerate(zip(self.groups,self.eng['scopeLists'],strict=True)):
            rows=self.children[j]
            self.assertEqual((int(g['group']),int(g['live'])),(j,len(rows)))
            self.assertEqual(int(g['offset']),len(modules[g['module']]))
            modules[g['module']].append(sc.frame(g,rows))
            before=int(g['line']);prev=int(g['index'])
            self.assertEqual({k:v for k,v in ui.items() if k!='items'},
                 {k:g[k] for k in ('act','article','parent','line','lead','kind','negative','file','module','offset','verb')})
            for r,x in zip(rows,ui['items'],strict=True):
                self.assertEqual(x,[r['path'],int(r['index']),int(r['line']),r['body']])
                self.assertEqual([r['act'],r['article']],[g['act'],g['article']])
                self.assertEqual(r['path'].split('/')[0],g['parent'] or '0')
                self.assertTrue(r['body'].startswith(r['path'].split('/')[-1]+')'))
                self.assertEqual(digest(g['lead']+'\n'+r['body']),r['sha256'])
                self.assertGreater(int(r['line']),before)
                self.assertGreater(int(r['index']),prev)
                before=int(r['line']);prev=int(r['index'])
        self.assertEqual(len(modules),24)
        for name,code in modules.items():
            raw=Path('KzLaw/ScopeData',name+'.lean').read_text()
            self.assertEqual(raw.split('List Frame := [\n')[1].split(']\ntheorem checked')[0],',\n'.join(code))
        for p in ['KzLaw.lean','tools/gen_lean.py']:self.assertIn('import KzLaw.VAT',Path(p).read_text())

    def test_independent_sources(self):
        evidence=json.loads(vat.FIX.read_text())
        rows=read('vat_sources')
        self.assertEqual(len(rows),130)
        self.assertEqual(len(evidence),132)
        self.assertEqual(len({(x['lang'],x['article'],x['position']) for x in rows}),130)
        for x in rows:
            self.assertEqual(evidence['-'.join(x[k] for k in ['lang','article','position'])],[x['anchor'],x['sha256']])
            self.assertEqual(x['lang']=='rus',bool(x['mirror'] and x['mirrorLine']))
            self.assertRegex(x['sha256'],r'^[a-f0-9]{64}$')
        for k,(url,t) in vat.GUIDANCE.items():
            self.assertEqual(evidence[k],[url,digest(t)])
            self.assertEqual(self.eng['vatNotes'][k],url)
        g=self.groups[80]
        self.assertEqual([g[k] for k in ['act','article','parent','module','offset','negative','line']],
                         [vat.CODE,'99','3','S4','19','1','3361'])
        self.assertEqual([x['path'] for x in self.children[80]],['3/'+str(i) for i in range(1,6)])
        self.assertEqual(g['sha256'],evidence['rus-99-6'][1])
        for i,x in enumerate(self.children[80],7):self.assertEqual(digest(x['body']),evidence[f'rus-99-{i}'][1])
