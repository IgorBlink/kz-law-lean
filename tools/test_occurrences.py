import json,unittest
from collections import Counter,defaultdict
from pathlib import Path
from test_calendar_en import js,read
from rules import digest
from occurrences import align
from occurrence_sources import FIX,lines

class Occurrences(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.rows=read('occurrences')
        cls.groups=read('occurrence_groups')
        cls.refs=read('occurrence_refs')
        cls.mentions=read('affiliate_mentions')
        cls.stats=json.loads(Path('results/occurrences.json').read_text())

    def test_partition(self):
        def key(x):return x['act'],x['article'],x['path'],x['index']
        repeated=[key(r) for r in read('coverage') if r['reading']=='ambiguous-path']
        self.assertEqual(Counter(repeated),Counter(map(key,self.rows)))
        self.assertEqual(len(set(repeated)),1233)
        self.assertEqual(len(set(x[:2] for x in repeated)),169)
        self.assertEqual(len(set(x[0] for x in repeated)),78)
        self.assertEqual(len(self.groups),571)
        self.assertEqual(Counter(r['kind'] for r in self.groups),
                         dict(distinctLeads=562,incomplete=2,points=1,sharedLead=6))
        self.assertEqual(Counter(r['comparison'] for r in self.rows),
                         dict(same=817,several=71,noArticle=314,different=31))
        grouped=defaultdict(list)
        for x in self.rows:
            grouped[x['group']].append(x)
            self.assertEqual(digest(x['text']),x['sha256'])
            self.assertLess(int(x['leadLine'] or 0),int(x['line']))
            if x['tableRow']:self.assertGreater(int(x['tableRow']),int(x['line']))
        for i,g in enumerate(self.groups):
            xs=grouped[str(i)]
            self.assertEqual(len(xs),int(g['count']))
            self.assertEqual((g['module'],g['offset']),('G'+str(i//24),str(i%24)))
            self.assertEqual([int(x['ordinal']) for x in xs],list(range(1,len(xs)+1)))
            for field in ['index','line','parsed']:
                nums=[int(x[field]) for x in xs]
                self.assertEqual(nums,sorted(set(nums)))

    def test_citation_cues(self):
        self.assertEqual(Counter(r['mode'] for r in self.refs),dict(open=10,table13=2,firstPart=1))
        self.assertEqual(len([r for r in read('deferred') if r['reason']=='ambiguous-target']),13)
        evidence={(r['act'],r['language'],str(r['line'])):r for r in json.loads(FIX.read_text())}
        self.assertEqual(len(evidence),86)
        self.assertEqual(set(evidence),{(a,l,str(i)) for a,l,i in lines()})
        for r in self.refs:
            xs=[x for x in self.rows if x['group']==r['group']]
            for z in [r]+xs:
                self.assertEqual(z['sha256'],evidence[z['act'],'rus',z['line']]['sha256'])
            if r['mode']=='table13':
                self.assertIn('строке 13 таблицы',r['quote'])
                self.assertEqual([x['index'] for x in xs if x['tableRow']],['1'])
                self.assertEqual(r['suggestion'],'1')
            elif r['mode']=='firstPart':
                self.assertIn('части первой',r['quote'])
                self.assertEqual(r['suggestion'],'2')
                self.assertEqual(xs[0]['index'],'2')
                self.assertNotEqual(xs[0]['leadLine'],xs[1]['leadLine'])
            else:self.assertFalse(r['suggestion'])

    def test_duplicated_point(self):
        self.assertEqual([(x['index'],x['line']) for x in self.rows if x['group']=='291'],
                         [('1','179'),('13','203')])
        self.assertEqual([x['line'] for x in self.mentions],['555','557','149','151','153'])
        self.assertEqual(Counter(x['reference'] for x in self.mentions),{'10':1,'11':1,'12':3})
        for r in self.mentions:
            link=self.refs[int(r['reference'])]
            self.assertEqual((link['group'],link['mode'],link['suggestion']),('291','open',''))
        xs=[r for r in read('coverage') if r['act']=='Z980000220_' and r['article']=='12-1' and r['index']!='-1']
        self.assertEqual(Counter(x['reading'] for x in xs),{'ambiguous-path':2,'manual-partial':12})

    def test_alignment(self):
        index=defaultdict(list,{'a':[0,2],'b':[1],'c':[3]})
        src=index,list(enumerate('abac',1))
        self.assertEqual(align(src,['b','c']),[2,4])
        self.assertRaises(AssertionError,align,src,['a','a','a'])
        self.assertRaises(AssertionError,align,src,['a'])

    def test_preserved_order(self):
        # Prefix digests cover the complete previous sequence of source hashes.
        for name,n,expected in [
            ('clauses',6673,'971ac3810805ecde951baaeaf08c28b2503a107402dad201dad64330dc0c36f9'),
            ('deadlines',4155,'1025f03401aedd81c16efc6e09610b885cd5a50c99591086eb99d0a31b070ce1'),
            ('relations',3290,'f52507b4f4c4b73e0a2a0d7fe0d4f82df9e32e743ca9213ec88122f32ce742cf'),
            ('dependencies',22620,'f1543ace563d5cdb6a365878cbbdb2ff3e7a8272667b389829da73152b77b68f'),
            ('percentages',1329,'cca4c11407c9d7cf9e76d32ec8dbec477e71e439f5348a0b330a8c6b7f0e51b8'),
            ('relation_items',20403,'4dd5531c0b5131f1594ce027cc2d57690d532263d6a1d075dad77d38b52f75dc')]:
            self.assertEqual(digest(''.join(r['sha256'] for r in read(name)[:n])),expected,name)

    @unittest.skipUnless(Path('build/lines.jsonl').exists(),'needs input corpus')
    def test_source_text(self):
        with open('build/lines.jsonl') as fp:raw=list(map(json.loads,fp))
        self.assertEqual(len(raw),200578)
        self.assertEqual(digest(''.join(x[3]+'\n' for x in raw)),
                         'ab5e9523c04d96e8c158cadbe2f0ce1839706d871477f6ddc86914327dafcabf')
        for x in self.rows+self.refs+self.mentions:
            a,n,p,t=raw[int(x['parsed'])-1]
            self.assertEqual((a,n,p,digest(t)),(x['act'],x['article'],x['path'],x['sha256']))
        keys={(r[0],r[1]) for r in raw}
        self.assertTrue({('K940001000_','147'),('Z2200000153','23'),('Z2200000153','29')}<=keys)
        self.assertEqual(raw[16299][2],'n/2/3')
        self.assertEqual(raw[46551][2],'4')

    def test_viewer(self):
        model=js('english-data')
        self.assertEqual(model['duplicateStats'],self.stats)
        self.assertEqual([len(x['places']) for x in model['duplicates']],[int(x['count']) for x in self.groups])
        self.assertEqual([len(x['lines']) for x in model['duplicates'][291]['links']],[1,1,3])
        for file in ('tools/gen_lean.py','KzLaw.lean'):
            self.assertIn('import KzLaw.Affiliates',Path(file).read_text())
