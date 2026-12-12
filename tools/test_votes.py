"""Independent checks of the voting register, including every source occurrence."""
import unittest,csv,json,hashlib,re
from collections import Counter,defaultdict
from pathlib import Path
import ballot_rules as reg
import vote_cases as calc
import meeting_sites as sites

def rows(s):
    with open('results/'+s+'.csv') as f:return list(csv.DictReader(f))
def key(x):return x['act'],x['article'],x['index']
class Votes(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.src=rows('ballot_sources')
        cls.tests=rows('ballot_rules')
        cls.sites=rows('meeting_sites')
        cls.data=json.loads(Path('docs/english-data.js').read_text().split('=',1)[1].strip()[:-1])
    def test_search_and_review(self):
        self.assertEqual(len(self.src),300)
        self.assertEqual(len({x['act'] for x in self.src}),69)
        self.assertEqual(Counter(x['status'] for x in self.src),
            dict(mapped=227,process=26,context=19,baseOpen=17,crossReference=11))
        self.assertEqual(len({x['act'] for x in self.tests}),57)
        self.assertEqual(Counter(x['purpose'] for x in self.tests),dict(assent=221,attendance=23,initiative=3))
        self.assertEqual(len(self.tests),247)
        byId=defaultdict(list)
        for i,r in enumerate(self.tests):
            self.assertEqual(i,int(r['test']))
            x=self.src[int(r['id'])]
            self.assertEqual(key(x),key(r))
            self.assertEqual(x['path'],r['path'])
            self.assertIn(r['cut'],calc.RATIOS)
            byId[int(r['id'])].append(tuple(r[k] for k in ('purpose','base','cut','branch')))
        tests,skips=reg.assignments()
        self.assertEqual(tests,byId)
        for i,(r,web) in enumerate(zip(self.src,self.data['ballots'],strict=True)):
            self.assertEqual(int(r['id']),i)
            self.assertEqual(r['status'],skips.get(i,'mapped'))
            self.assertEqual(int(r['components']),len(byId[i]))
            self.assertEqual({**r,'tests':list(map(list,byId[i]))},web)
    def test_entrypoint(self):
        root=Path('KzLaw.lean').read_text().splitlines()
        self.assertEqual(root.count('import KzLaw.DealVotes'),1)
        self.assertIn('import KzLaw.Meetings',Path('KzLaw/DealVotes.lean').read_text().splitlines())
        imports=Path('KzLaw/Meetings.lean').read_text().splitlines()
        for m in ['VoteRules','MeetingSites']:
            self.assertIn('import KzLaw.'+m,imports)

    def test_lean_inputs(self):
        literals=[x.strip().rstrip(',]') for x in Path('KzLaw/VoteRules.lean').read_text().splitlines() if x.startswith('  ⟨')]
        for r,v in zip(self.tests,literals,strict=True):
            src=self.src[int(r['id'])]
            a,n,i=key(r)
            ix='none' if i=='-1' else 'some '+i
            addr=f'⟨KzLaw.Acts.{a}.«a{n}», "{r["path"]}", {ix}⟩'
            self.assertEqual(v,f'⟨{addr}, {r["id"]}, {src["line"]}, 0x{src["sha256"]}, .{r["purpose"]}, .{r["base"]}, .{r["cut"]}⟩')
        reviewed={key(r) for r in self.tests+self.sites}
        self.assertEqual((len(reviewed),sum(k[-1]!='-1' for k in reviewed)),(266,260))
        with open('results/coverage.csv') as f:
            positions={key(r):r['reading'] for r in csv.DictReader(f) if key(r) in reviewed}
        self.assertEqual(set(positions),reviewed)
        self.assertEqual(set(positions.values()),{'manual-partial'})
        self.assertEqual(len(self.sites),66)
        self.assertEqual({(r['act'],r['article'],r['path']) for r in self.sites},
            {(a,str(n),p) for a,sections in sites.SECTIONS.items() for n,ps in sections.items() for p in ps.split()})
        ranges=rows('meeting_sources')
        self.assertEqual(len(ranges),28)
        self.assertEqual({(r['act'],r['article'],r['language']) for r in ranges},
            {(a,str(n),lang) for a,sections in sites.SECTIONS.items() for n in sections for lang in ('ru','kk')})
        for r in ranges:
            self.assertLess(int(r['first']),int(r['last']))
            self.assertRegex(r['sha256'],'^[0-9a-f]{64}$')
    def test_ratios(self):
        summary=json.loads(Path('results/ballot_checks.json').read_text())
        self.assertEqual(self.data['ratios'],summary['ratios'])
        self.assertEqual(summary['cases'],calc.TOTAL)
        self.assertEqual(sum(summary['cases'].values()),212692)
        for c,(a,b,strict) in self.data['ratios'].items():
            for n in [*range(1,301),10**32+1]:
                k=calc.need(n,c)
                self.assertTrue(0<k<=n)
                self.assertTrue((k-1)*b<n*a+int(strict)<=k*b)
        self.assertEqual([calc.need(6,c) for c in ['majority','half','twoThirds','aboveTwoThirds']],[4,3,4,5])
        self.assertEqual([calc.need(60,c) for c in ['majority','threeQuarters']],[31,45])
    def test_land(self):
        self.assertEqual(calc.land(9,5,6,3,4),'split')
        self.assertEqual(calc.land(9,5,7,4,4),'split')
        self.assertEqual(calc.land(9,5,6,2,4),'attendance')
        self.assertEqual(calc.land(9,7,6,3,4),'impossible')
        ranges=rows('commission_ranges')
        self.assertEqual(len(ranges),799)
        actual={(int(x['members']),int(x['present'])):(int(x['firstSplit']),int(x['lastSplit'])) for x in ranges}
        expected={}
        for n in range(9,102,2):
            for a in range(n+1):
                ys=[y for y in range(a+1) if a*3>=2*n and y>a-y and y<=n-y]
                if ys:
                    self.assertGreaterEqual(n-a,2)
                    expected[n,a]=(ys[0],ys[-1])
        self.assertEqual(actual,expected)
    def test_company(self):
        self.assertEqual(calc.route(130),['overlap','true','true'])
        self.assertEqual(calc.route(134)[0],'majorMeeting')
        self.assertEqual(calc.route(131)[0],'outside')
        self.assertEqual(calc.poll(40,60,25,0),'onlyTwo')
        self.assertEqual(calc.poll(40,60,19,35),'onlyThree')
        self.assertEqual(calc.poll(0,100,0,60),'emptyClass')
        self.assertEqual(calc.poll(40,60,41,0),'invalid')
        self.assertEqual(calc.size(24,24),['ordinary','ordinary'])
        self.assertEqual(calc.size(25,24),['board','meeting'])
        self.assertEqual(calc.size(49,100),['board','meeting'])
        self.assertEqual(calc.size(50,0),['meeting','meeting'])
        self.assertEqual(calc.quorum(10000,1500)[8],'enough')
        self.assertEqual(calc.quorum(9999,1500)[8],'checkCharter')
        self.assertEqual(calc.quorum(10000,1499)[8],'insufficient')
        self.assertEqual(calc.quorum(10000,1500)[4],'noRepeat')
        self.assertEqual(calc.channel(57),'inPerson')
        self.assertEqual(calc.channel(59),'check')
    @unittest.skipUnless(Path('build/lines.jsonl').exists(),'needs input corpus')
    def test_pinned_passages(self):
        hits=[]
        ix=json.loads(Path('build/indices.json').read_text())
        with open('build/lines.jsonl') as f:
            for i,(s,j) in enumerate(zip(f,ix,strict=True),1):
                a,n,p,body=json.loads(s)
                if any(root in body.lower() for root in ('большинств','кворум','единогласн')):
                    hits.append((a,n,p,j,i,body))
        for r,(a,n,p,j,i,t) in zip(self.src,hits,strict=True):
            self.assertEqual((a,n,p,j,i),(r['act'],r['article'],r['path'],int(r['index']),int(r['parsed'])))
            self.assertRegex(r['excerpt'],reg.PAT)
            self.assertIn(r['excerpt'].strip('…'),t)
            self.assertLessEqual(len(r['excerpt']),182)
            self.assertEqual(r['sha256'],hashlib.sha256(t.encode()).hexdigest())
        self.assertEqual(hashlib.sha256(json.dumps(hits,ensure_ascii=False).encode()).hexdigest(),reg.STREAM)
