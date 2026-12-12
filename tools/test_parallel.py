"""Source-bound alternatives and adjacent amendments in two languages."""
from collections import Counter
import json,tempfile,unittest
from pathlib import Path
from parallel import CHANGE,TARGETS,PARTS,KK,RU,FAMILIES,choose,indexed,passages,PIN
from test_calendar_en import read,js
from check_parallel import expected

class ParallelTexts(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.s=read('connectives')
        cls.g=read('paired_terms')
        cls.shared=read('shared_passages')
        cls.cover={(x['act'],x['article'],x['index']):x for x in read('coverage')}
        cls.en=js('english-data')['parallel']

    def test_markers(self):
        for t in ['и (или)','и(или)','И ( или )']:
            self.assertEqual(len(RU.findall(t)),1)
        for t in ['средствами (или)','приостановлении (или)','и/или','и (или же)']:
            self.assertIsNone(RU.search(t))
        for t in ['және (немесе)','жəне (немесе)','мен (немесе)','және (не)']:
            self.assertEqual(len(KK.findall(t)),1)
        for t in ['және (және)','қаламмен (немесе)','және','немесе']:
            self.assertIsNone(KK.search(t))

    def test_duplicate_addresses(self):
        with tempfile.TemporaryDirectory() as d:
            p=Path(d)/'sample.md'
            p.write_text('### Статья 1. X\n1. P\n1) X\n1. Y\n2) Z\n### Статья 2. X\n1. A\n### Статья 2. Y\n2. B')
            self.assertEqual(indexed(p,'ru'),{})
            p.write_text('### Статья 1. X\n1. P\n1) X\n1) Y\n2) Z\n')
            self.assertEqual(set(indexed(p,'ru')),{('1','1'),('1','1/2')})

    def test_phrase_boundaries(self):
        def parse(a,b):
            return choose(a,b,RU.search(a),KK.search(b))
        a='Считаются физические и (или) юридические лица.'
        b='жеке және (немесе) заңды тұлғалар'
        n,l,r,t,u,v,w=parse(a,b)
        self.assertEqual((n,t,w),(4,'физические и (или) юридические лица',b))
        self.assertEqual((a[l:r],b[u:v]),(t,w))
        self.assertIsNone(parse(a,b.replace('заңды','басқа')))
        self.assertIsNone(parse(a.replace('физические','нефизические'),b))
        self.assertIsNone(parse(a.replace('лица','признаки'),b))

    def test_partition(self):
        self.assertEqual(len(self.s),12601)
        self.assertEqual(sum(int(x['ruCount']) for x in self.s),16164)
        self.assertEqual(Counter(x['comparison'] for x in self.s),
            dict(oneEach=6972,several=1799,unpaired=617,continuation=2914,repeated=72,differentCount=227))
        for r in self.s:
            self.assertGreater(int(r['ruLine']),0)
            if r['comparison']=='differentCount':
                self.assertTrue(r['kkLine'])
                self.assertNotEqual(r['ruCount'],r['kkCount'])
        self.assertEqual(self.en['states'],dict(Counter(x['comparison'] for x in self.s)))

    def test_pair_integrity(self):
        self.assertEqual(len(self.g),1321)
        self.assertEqual(len({r['act'] for r in self.g}),148)
        self.assertEqual(len({r['family'] for r in self.g}),len(FAMILIES))
        self.assertEqual(len({r['key'] for r in self.g}),len(self.g))
        self.assertEqual(len({r['source'] for r in self.g}),len(self.g))
        for i,r in enumerate(self.g):
            s=self.s[int(r['source'])]
            self.assertEqual(int(r['id']),i)
            self.assertEqual(s['comparison'],'oneEach')
            for k in ['act','article','index','path','parsed','ruLine','kkLine']:
                self.assertEqual(r[k],s[k])
            x=r['ruText'];y=r['kkText']
            self.assertEqual(int(r['ruStop'])-int(r['ruFirst']),len(x))
            self.assertEqual(int(r['kkStop'])-int(r['kkFirst']),len(y))
            self.assertEqual(choose(x,y,RU.search(x),KK.search(y)),(int(r['family']),0,len(x),x,0,len(y),y))
            self.assertEqual(self.en['terms'][i],{k:v for k,v in r.items() if k not in ('key','shard')})

    def test_coverage(self):
        self.assertEqual(len({(r['act'],r['article'],r['index']) for r in self.g}),len(self.g))
        for r in self.g:
            c=self.cover[r['act'],r['article'],r['index']]
            self.assertEqual(c['path'],r['path'])
            self.assertNotIn(c['reading'],['excluded','unmodelled','ambiguous-path'])
        self.assertEqual(sum(r['reading']=='unmodelled' and r['index']!='-1' for r in self.cover.values()),58298)

    def test_new_tax_positions(self):
        pairs={(r['article'],r['path']):r for r in self.g if r['act']=='K2500000214'}
        for art,path in [('21','0/7'),('23','3'),('49','2'),('53','4/1'),('94','3'),
                         ('114','3/3'),('193','1'),('216','1'),('332','3/11'),('493','2/1'),
                         ('493','2/13'),('635','1'),('638','0/4')]:
            r=pairs[art,path]
            self.assertEqual(self.cover[r['act'],art,r['index']]['reading'],'fragment')

    def test_pins(self):
        pins=read('parallel_sources')
        self.assertEqual(len(pins),56)
        self.assertEqual(pins,self.en['evidence'])
        for r,q in zip(pins,json.loads(PIN.read_text()),strict=True):
            self.assertEqual(r,{k:str(v) for k,v in q.items()})
            self.assertTrue(r['file'].endswith(r['act']+'.md'))
            if r['act']==CHANGE:
                self.assertEqual(r['anchor'],'z'+str(797+9*(int(r['path'])-18)+int(r['slot'])+6))
        for n,p in [('11','2'),('47','2/5')]:
            r,=[r for r in self.s if (r['act'],r['article'],r['path'])==('K2000000350',n,p)]
            self.assertEqual(r['comparison'],'differentCount')

    def test_three_matching_lines(self):
        by={(r['lang'],r['act'],r['path'],r['slot']):r['content'] for r in read('parallel_sources')}
        checks=read('insurance_comparison')
        self.assertEqual(checks,self.en['insurance'])
        self.assertEqual(len(checks),12)
        for r in checks:
            a=r['act'];lang=r['lang'];slot=str(PARTS.index(r['path']))
            self.assertEqual(r['source'],by[lang,a,r['path'],slot])
            self.assertEqual(r['expected'],by[lang,CHANGE,str(18+TARGETS.index(a)),slot])
            self.assertEqual(r['adjacent'],by[lang,CHANGE,str(19-TARGETS.index(a)),slot])
            self.assertNotEqual(r['expected'],r['adjacent'])
            misplaced=lang=='rus' and a==TARGETS[0]
            self.assertEqual(r['result'],'neighbor' if misplaced else 'assigned')
            self.assertEqual(r['source'],r['adjacent'] if misplaced else r['expected'])

    def test_maximal_runs(self):
        def run(a,n='1',length=3):
            return [(a,n,str(i),i,str(i)*50) for i in range(length)]
        a,b=run('A',length=5),run('B',length=5)
        self.assertEqual([(i,j,len(seq)) for i,j,seq in passages(a+b)],[(0,5,5)])
        self.assertEqual(list(passages(a+a)),[])
        self.assertEqual(list(passages(a+[b[0],None,*b[2:4]])),[])
        self.assertEqual(list(passages(a+[b[0],*run('B','2')[1:]])),[])
        self.assertEqual(len(list(passages(run('A')+run('B')))),1)
        rows=run('A')+run('B')
        for i in (0,3):rows[i]=(*rows[i][:-1],'0'*49)
        self.assertEqual(list(passages(rows)),[])

    def test_archived_passages(self):
        self.assertEqual(self.shared,self.en['shared'])
        self.assertEqual(len(self.shared),483)
        for r in self.shared:
            for side in ('left','right'):
                ids=list(map(int,r[side+'Lines'].split()))
                self.assertEqual(ids,sorted(set(ids)))
                self.assertEqual(len(ids),int(r['lines']))
                self.assertTrue(r[side+'File'].endswith(r[side+'Act']+'.md'))
        r,=[r for r in self.shared if r['leftAct']==TARGETS[0] and r['leftArticle']=='4']
        self.assertEqual((r['rightAct'],r['rightArticle'],r['characters']),(TARGETS[1],'4','314'))
        self.assertEqual((r['leftLines'],r['rightLines']),('98 100 102','90 92 94'))

    def test_distinct_contexts(self):
        self.assertEqual([(r['id'],r['act']) for r in self.g if r['family'] in ('30','31')],
                         [('630','Z040000574_'),('1101','Z1900000212')])
        self.assertEqual(Counter(x.partition(',')[0] for x in expected()),
            dict(pair=1321,scope=11889,logic=36,extra=27,aim=16,match=27))
