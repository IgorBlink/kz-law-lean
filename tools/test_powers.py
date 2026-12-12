from pathlib import Path
from collections import Counter, defaultdict
from datetime import date,timedelta
import csv,itertools,json,unittest
import powers,publications as pub
from rules import digest

def load(name):
    return json.loads(Path('results',name+'.json').read_text())

class Powers(unittest.TestCase):
    def test_anchors(self):
        rows=pub.rows('dependencies')
        stats=load('dependencies')
        self.assertEqual(len(rows),22626)
        self.assertEqual(Counter(r['mode'] for r in rows),stats['modes'])
        self.assertEqual(Counter(r['target'] for r in rows),stats['targets'])
        positions=set()
        for i,r in enumerate(rows):
            a,b,c,d=map(int,[r['first'],r['stop'],r['at'],r['end']])
            self.assertTrue(0<=a<b and b+1==c<d<=int(r['length']))
            self.assertEqual(len(r['words']),d-a)
            self.assertEqual((r['module'],r['offset']),('P'+str(i//130),str(i%130)))
            if r['index']!='-1':positions.add((r['act'],r['article'],r['index']))
        self.assertEqual(len(positions),18551)
        marked={(r['act'],r['article'],r['index']) for r in pub.rows('coverage') if r['reading']=='dependency' and r['index']!='-1'}
        self.assertEqual(len(marked),12490)
        self.assertIn(('Z950002464_','43','0'),positions-marked)
        for i in ('0','1'):
            self.assertIn(('K2500000214','488',i),positions)
            self.assertNotIn(('K2500000214','488',i),marked)
        self.assertIn(('Z020000284_','95','4'),positions)
        self.assertNotIn(('Z020000284_','95','4'),marked)
        # Article 9-5(13) is now manual. Its separate power record is still present.
        self.assertIn(('Z030000474_','9-5','43'),positions)
        self.assertNotIn(('Z030000474_','9-5','43'),marked)
        self.assertFalse(marked-positions)

    @unittest.skipUnless(Path('build/lines.jsonl').exists(),'needs input corpus')
    def test_parsed_text(self):
        ix=json.loads(Path('build/indices.json').read_text())
        table=defaultdict(list)
        for r in pub.rows('dependencies'):table[int(r['parsed'])].append(r)
        with open('build/lines.jsonl') as f:
            for i,line in enumerate(f,1):
                if i not in table:continue
                a,n,p,t=json.loads(line)
                found=list(powers.extract(t))
                for r in table.pop(i):
                    self.assertEqual((a,n,p,str(ix[i-1]),digest(t)),tuple(r[k] for k in ('act','article','path','index','sha256')))
                    self.assertEqual(t[int(r['first']):int(r['end'])],r['words'])
                    self.assertIn((r['mode'],r['target'],*(int(r[k]) for k in ['first','stop','at','end'])),found)
        self.assertFalse(table)

    def test_independent_facts(self):
        data=load('power_cases')
        values=['missing','no','yes']
        for m in load('dependencies')['modes']:
            for a,b,c,d in itertools.product(values,repeat=4):
                out='outside' if a=='no' else 'checkScope' if a!='yes' else 'checkTarget' if b!='yes' else 'checkSource' if c!='yes' else dict(yes='supported',no='unmet',missing='needEvidence')[d]
                self.assertEqual(data['ask'][','.join((m,a,b,c,d))],out)
        for x,y in itertools.product(values,repeat=2):
            self.assertEqual(data['teachers'][x+','+y],'yes' if x==y=='yes' else 'no' if 'no' in [x,y] else 'missing')
        for i in range(32):
            op,special,required,adopted,ready=(i&(1<<k) for k in range(5))
            expected='pending' if not op else 'special' if special else 'direct' if not required else 'priorRules' if not adopted else 'combined' if ready else 'transition'
            self.assertEqual(data['route'][str(i)],expected)
            self.assertEqual(data['day'][str(i)],str(1<=i<=30).lower())

    def test_teacher(self):
        pair=[r for r in pub.rows('dependencies') if r['act']=='Z1900000293' and r['line']=='179']
        self.assertEqual([r['mode'] for r in pair],['approve','agree'])
        sites=Path('KzLaw/CaseSites.lean').read_text()
        for name,r in zip(('education','labour'),pair,strict=True):
            self.assertIn(f"def {name} := Powers.{r['module']}.entries[{r['offset']}]?",sites)
        roles=load('power_cases')['role']
        self.assertEqual(roles['secondary'],['16','270000'])
        self.assertEqual(roles['additional'],['18','240000'])
        self.assertEqual(roles['technical'],['18','-'])
        self.assertEqual({k for k,r in roles.items() if r[1]!='-'},{'secondary','additional'})

    def test_reject_bad_stamps(self):
        for text in ['110.01.2025','29.02.2025','31.04.2020','00.01.2022']:
            self.assertEqual(pub.stamp(text),('invalid',text,''))
        self.assertEqual(pub.stamp('2012.02.29')[2],'2012-02-29')
        self.assertEqual(pub.stamp('3 декабря 2014')[2],'2014-12-03')
        self.assertEqual(pub.stamp('2014 жылғы 3 желтоқсан')[2],'2014-12-03')
        self.assertEqual(pub.stamp('01.10.2018 и 02.11.2018')[0],'multiple')
        self.assertEqual(pub.stamp('№ 237 (28460)')[0],'undated')
        self.assertEqual(list(pub.imprints('Казахстанская правда; Ведомости 09.07.2021'))[0]['day'],'')

    def test_issue_groups(self):
        imprints=pub.rows('imprints')
        stats=load('publication')
        self.assertEqual(Counter(r['status'] for r in imprints),stats['mentions'])
        grouped=defaultdict(list)
        for r in imprints:
            if r['day'] and r['issue'] and r['serial']:grouped[r['outlet'],r['issue'],r['serial']].append((r['act'],r['day']))
        grouped={k:v for k,v in grouped.items() if len({d for _,d in v})>1}
        self.assertEqual(len(grouped),8)
        self.assertEqual(grouped['kk','237','28460'],[('Z1400000257','2014-12-03'),('Z1400000258','2014-11-25'),('Z1400000259','2014-11-25')])
        expected=set()
        for key,v in grouped.items():
            days=[date.fromisoformat(d) for _,d in v]
            for a,d in v:expected.add((*key,a,d,str((max(days)-min(days)).days)))
        got=[tuple(r[k] for k in ['outlet','issue','serial','act','day','spread']) for r in pub.rows('print_conflicts')]
        self.assertEqual(set(got),expected)
        self.assertEqual(len(got),34)

    def test_alternatives(self):
        rows=pub.rows('publication')
        self.assertEqual(len(rows),3771)
        self.assertEqual(sum(bool(r['before']) for r in rows),7)
        self.assertEqual(sum(r['state']=='different' for r in rows),34)
        self.assertEqual(sum(r['state']=='equal' for r in rows),1534)
        starts=changed=0
        for r in rows:
            ds=set()
            for k,key in [('ru','ifRussian'),('kk','ifKazakh'),('bank','ifElectronic')]:
                if not r[k] or r['shift']=='' or r[k]<r['header']:
                    self.assertEqual(r[key],'')
                else:
                    self.assertEqual(date.fromisoformat(r[key])-date.fromisoformat(r[k]),timedelta(days=int(r['shift'])))
                    ds.add(r[key])
            starts+=bool(ds);changed+=len(ds)>1
        self.assertEqual((starts,changed),(802,357))
