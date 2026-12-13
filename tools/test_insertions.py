"""Guard the amendment parser, review queue and offline viewer."""
from collections import Counter,defaultdict
from pathlib import Path
import json,unittest
from test_calendar_en import read,js
from insertions import command,commands,sections,assess
from check_insertions import expected

class Insertions(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.ops=read('insertions')
        cls.acts=read('amendment_inventory')
        cls.hold=read('insertion_hold')
        cls.data=js('english-data')['edits']

    def test_point_context(self):
        c='дополнить подпунктом 1-1) следующего содержания:'
        self.assertEqual(command(c,'5','6'),('add','5','6/1-1'))
        self.assertEqual(command('статью 7 '+c,'5','6'),('add','7','0/1-1'))
        self.assertIsNone(command(c,'5','?'))
        self.assertIsNone(command(c,'','6'))
        self.assertIsNone(command(c.replace(')',''),'5','6'))
        self.assertIsNone(command(c.replace('подпунктом','пунктом'),'5','6'))
        self.assertIsNone(command('дополнить пунктом 3 следующего содержания:','4','1'))
        self.assertEqual(command('пункт 1 статьи 2 изложить в следующей редакции:','9',''),('replace','2','1'))

    def test_group_boundary(self):
        directive='подпункты 18-4) и 22) изложить в следующей редакции:'
        plan=commands(directive,'3','')
        self.assertEqual(plan,[('replace','3','0/18-4'),('replace','3','0/22')])
        self.assertFalse(commands(directive.replace('22','18-4'),'3',''))
        self.assertFalse(commands(directive.replace(' и ',' – '),'3',''))
        def check(*lines):
            return sections(list(enumerate(lines,1)),0,plan)[0]
        self.assertEqual(check('"18-4) A;','22) B".'),'ok')
        self.assertEqual(check('"18-4) A";','"22) B".'),'ok')
        self.assertEqual(check('"18-3) A;','22) B".'),'number')
        self.assertEqual(check('"18-4) A";','22) B".'),'boundary')
        self.assertEqual(check('"18-4) A;','22) B'),'unfinished')
        self.assertEqual(check('"18-4) A;','22) B;','23) C".'),'compound')

    def test_full_block(self):
        self.assertEqual(assess(['A'],['A']),'same')
        self.assertEqual(assess(['A','B'],['A','C']),'leadOnly')
        self.assertEqual(assess(['A'],['A','C']),'longer')
        self.assertEqual(assess(['A','C'],['A']),'shorter')
        self.assertEqual(assess(['B','C'],['A','C']),'different')

    def test_inventory(self):
        self.assertEqual(len(self.acts),1384)
        self.assertEqual([sum(int(a[k]) for a in self.acts) for k in
                          ('quoted','acceptedQuotes','operations','deferred')],[42093,17180,21460,24913])
        self.assertEqual(len(set((x['source'],x['line']) for x in self.hold)),24913)
        count=Counter(r['source'] for r in self.ops)
        held=Counter(r['source'] for r in self.hold)
        for r in self.acts:
            self.assertEqual(int(r['quoted']),int(r['acceptedQuotes'])+held[r['source']])
            self.assertEqual(int(r['operations']),count[r['source']])
        self.assertEqual(len(count),612)
        self.assertEqual(len({r['act'] for r in self.ops}),243)
        self.assertEqual(len({(r['act'],r['article'],r['path']) for r in self.ops}),18811)
        self.assertEqual(Counter(r['operation'] for r in self.ops),dict(add=10129,replace=11331))
        self.assertEqual(Counter(r['result'] for r in self.ops),dict(same=11326,different=5327,
            noAddress=2121,oldUnit=1639,leadOnly=338,oldArticle=257,shorter=246,noArticle=105,longer=91,multiple=10))

    def test_dates_and_matches(self):
        days={r['source']:r['date'] for r in self.acts}
        blocks=defaultdict(list)
        for r in self.ops:
            blocks[r['act'],r['article'],r['path'],r['newHash']].append(r)
        for r in self.ops:
            d=days[r['source']]
            options=blocks.get((r['act'],r['article'],r['path'],r['snapshotHash']),[])
            ids=[s['id'] for s in options if d and d<days[s['source']] and r['result']!='same']
            self.assertEqual(ids,r['laterText'].split())
        self.assertEqual(sum(bool(x['laterText']) for x in self.ops),1667)
        self.assertEqual([(x['id'],x['nextMatch']) for x in self.ops if x['nextMatch']],[('19744','19745')])
        r,s=self.ops[19744:19746]
        self.assertEqual(r['snapshotHash'],s['newHash'])
        self.assertNotEqual(r['newHash'],s['newHash'])
        self.assertEqual((r['source'],r['group'],s['source'],s['group']),('Z2500000205','18','Z2500000205','19'))

    def test_viewer_and_replay(self):
        self.assertEqual(len(self.ops),len(self.data['ops']))
        self.assertEqual(len({r['key'] for r in self.ops}),21460)
        self.assertEqual(self.acts,self.data['acts'])
        for i,(r,display) in enumerate(zip(self.ops,self.data['ops'],strict=True)):
            self.assertEqual(i,int(r['id']))
            self.assertTrue(0<int(r['command'])<int(r['first'])<=int(r['last']))
            self.assertEqual(display,[r[k] for k in 'source group command first last operation act article path result nextMatch laterText'.split()])
            self.assertEqual(r['result']=='same',r['newHash']==r['snapshotHash'])
        self.assertEqual(sum(1 for _ in expected(self.ops)),48207)

    def test_numbering_sources(self):
        pins=json.loads(Path('tools/insertion_evidence.json').read_text())
        self.assertEqual([{k:str(v) for k,v in r.items()} for r in pins],self.data['sources'])
        self.assertEqual(len(pins),156)
        self.assertEqual(len({r['act'] for r in pins}),11)
        self.assertEqual(self.data['warnings'],read('number_checks'))
        labels=self.data['labels']
        self.assertEqual(labels,read('insertion_labels'))
        self.assertEqual(len(labels),12)
        for lang,errors in [('rus',[0,1,2,3,4,5]),('kaz',[0,1,3,5])]:
            self.assertEqual([int(x['id']) for x in labels if x['language']==lang and x['requested']!=x['printed']],errors)
        seen={(r['source'],r['command']) for r in self.ops}
        self.assertTrue(all((r['source'],r['command']) not in seen for r in self.data['warnings']))

    def test_ship_model(self):
        positions={r['path']:r['reading'] for r in read('coverage') if r['act']=='Z020000284_'
                   and r['article']=='95' and r['index']!='-1'}
        self.assertTrue(all(positions[k]=='manual-partial' for k in '12345'))
        self.assertEqual(js('report')['summary']['coverage']['manual-partial'],1510)
