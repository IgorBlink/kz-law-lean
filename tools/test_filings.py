"""Test the documentary reading against the source ledger, proof inputs and viewer."""
from collections import Counter,defaultdict
from pathlib import Path
import json,unittest
from test_calendar_en import read,js
from rules import digest
from filings import classify,frame
from filing_sources import PIN,ACT
from check_filings import profile,expected

def pos(r):return r['act'],r['article'],int(r['index'])

class Filings(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.groups=read('filings')
        cls.items=read('filing_items')
        cls.kids=defaultdict(list)
        for r in cls.items:cls.kids[int(r['group'])].append(r)
        cls.ui=js('english-data')

    def test_partition(self):
        prior=read('scope_review')
        left=read('filing_review')
        keys=lambda rows:Counter((r['parsed'],pos(r)) for r in rows)
        self.assertEqual(keys(prior),keys(left)+keys(self.groups))
        self.assertFalse(keys(left)&keys(self.groups))
        stats=json.loads(Path('results/filings.json').read_text())
        self.assertEqual(stats,self.ui['filingStats'])
        self.assertEqual(stats,dict(groups=114,items=623,acts=57,modes={'all':109,'any':5},
            kinds=Counter(g['kind'] for g in self.groups),taxItems=4,skipped=7224,
            reasons=Counter(g['reason'] for g in left),batches=7,excluded=10))
        self.assertEqual(len({g['act'] for g in self.groups}),stats['acts'])
        self.assertEqual(sum(int(g['excluded']) for g in self.groups),10)
        self.assertEqual(Counter(g['mode'] for g in self.groups),stats['modes'])
        self.assertEqual(len(self.items),len(set(map(pos,self.items))))
        for name in ('list_items','relation_items','scope_items'):
            self.assertFalse(set(map(pos,self.items))&set(map(pos,read(name))))

    def test_rejections(self):
        for lead in ['К заявлению могут прилагаться следующие документы:',
                     'К заявлению не прилагаются:', 'Заявитель вправе представить один из следующих документов:',
                     'Предоставляются земли:', 'Паспорт содержит, например:',
                     'Декларацию о доходах и имуществе представляют:',
                     'Заявитель представляет только один из следующих документов:',
                     'В заявлении, как правило, указываются:', 'В заявлении указываются.']:
            self.assertIsInstance(classify(lead),str,lead)
        self.assertEqual(classify('В заявлении указываются:')['mode'],'all')
        self.assertEqual(classify('Лицо представляет один из следующих документов:')['mode'],'any')

    def test_proof_inputs(self):
        modules=defaultdict(list)
        pins=json.loads(Path('tools/filing_titles.json').read_text())
        for i,(g,view) in enumerate(zip(self.groups,self.ui['filings'],strict=True)):
            self.assertEqual(int(g['group']),i)
            self.assertEqual({k:g[k] for k in ('mode','kind','cue')},classify(g['lead']))
            self.assertEqual(digest(g['lead']),g['sha256'])
            self.assertTrue(g['lead'].endswith(g['cue']+':'))
            kids=self.kids[i]
            self.assertEqual(len(kids),int(g['live']))
            key=' '.join(g[k] for k in ('act','article','parsed'))
            self.assertEqual(pins.pop(key),[g['title'],g['mode'],digest(''.join(r['sha256'] for r in kids))])
            self.assertEqual({k:g[k] for k in view if k!='items'},{k:v for k,v in view.items() if k!='items'})
            previous=pos(g)[2]
            line=int(g['line'])
            for row,item in zip(kids,view['items'],strict=True):
                self.assertEqual(pos(row)[:2],pos(g)[:2])
                self.assertGreater(pos(row)[2],previous)
                self.assertGreater(int(row['line']),line)
                previous=pos(row)[2];line=int(row['line'])
                self.assertEqual(row['sha256'],digest(g['lead']+'\n'+row['body']))
                self.assertEqual(row['path'],(g['parent'] or '0')+'/'+row['body'].split(')',1)[0])
                self.assertEqual([row[k] for k in ('path','index','line','body')],item)
            batch=modules[g['module']]
            self.assertEqual(int(g['offset']),len(batch))
            batch.append(frame(g,kids))
        self.assertFalse(pins)
        self.assertEqual(len(modules),7)
        for name,records in modules.items():
            self.assertIn(',\n'.join(records),Path('KzLaw/FilingData',name+'.lean').read_text())
        for f in ('KzLaw.lean','tools/gen_lean.py'):
            self.assertIn('import KzLaw.FilingCases',Path(f).read_text())

    def test_cross_language(self):
        pin=json.loads(PIN.read_text())
        rows=read('filing_sources')
        self.assertEqual(len(rows),86)
        self.assertEqual(len(pin),86)
        for lang in ['rus','kaz']:
            selected=[r for r in rows if r['language']==lang]
            self.assertEqual(Counter(r['article'] for r in selected),{'6':17,'7':15,'19':11})
            self.assertEqual(len({r['anchor'] for r in selected}),43)
            for r in selected:
                self.assertEqual(r['act'],ACT)
                self.assertEqual(bool(r['mirror']),lang=='rus')
                self.assertEqual(pin.pop(lang+'/'+r['article']+'/'+r['path']),[r['anchor'],r['sha256']])
        self.assertFalse(pin)
        for i,n in [(82,'7'),(83,'19')]:
            g=self.groups[i]
            self.assertEqual((g['act'],g['article'],g['module'],int(g['offset'])),(ACT,n,'F4',i-70))
            hashes={r['path']:r['sha256'] for r in rows if r['language']=='rus' and r['article']==n}
            self.assertEqual(hashes['1' if n=='7' else 'lead'],g['sha256'])
            for item in self.kids[i]:self.assertEqual(hashes[item['path']],digest(item['body']))
        self.assertEqual([r['path'] for r in self.kids[83]],['0/'+str(i) for i in range(1,12) if i!=5])

    def test_scenario_inputs(self):
        self.assertEqual(len(self.ui['profiles']),144)
        for key,values in self.ui['profiles'].items():
            n,e,r,g=map(int,key.split('/'))
            self.assertEqual(tuple(values),profile(n,bool(e),bool(r),[None,False,True][g]))
        self.assertEqual(self.ui['profiles']['11/0/0/0'],['RRE-EEREER-','K'])
        self.assertEqual(self.ui['profiles']['1/1/1/2'],['R'*11,'RE'])
        self.assertEqual(Counter(x.split(',')[0] for x in expected()),{'list':7812,'profile':144,'grounds':2048})

    def test_unique_credit(self):
        coverage={pos(r):r['reading'] for r in read('coverage') if r['index']!='-1'}
        self.assertEqual(Counter(coverage[pos(i)] for i in self.items),
            {'list-rule':574,'manual-partial':19,'dependency':18,'fragment':10,'age':1,'percentage':1})
        self.assertEqual(coverage[ACT,'19',4],'excluded')
        manual=[k for k,v in coverage.items() if k[0]==ACT and k[1] in ('6','7','19') and v=='manual-partial']
        self.assertEqual(Counter(k[1] for k in manual),{'6':13,'7':13,'19':10})
