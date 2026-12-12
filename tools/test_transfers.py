"""Independent arithmetic and source checks for the transfer schedules."""
from collections import Counter,defaultdict
import json,unittest
from pathlib import Path
from transfers import key,ACTS,CODE,PIN,NAMES,parse_table
from check_transfers import expected
from test_calendar_en import read,js

class GeneralTransfers(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.meta=json.loads(Path('results/transfers.json').read_text())
        cls.ui=js('english-data')['transfer']
        cls.pins=json.loads(PIN.read_text())
        cls.amounts=read('transfer_amounts')
        cls.book=defaultdict(list)
        for r in cls.amounts:
            k=int(r['year']),r['kind'],r['language'],int(r['direction'])
            cls.book[k].append((int(r['region']),int(r['thousands'])))
        cls.tables=defaultdict(dict)
        for r in read('transfer_annexes'):
            k=int(r['annex']),int(r['section'])
            cls.tables[k][int(r['region'])]=tuple(int(r[str(y)]) if r[str(y)] else None for y in range(2026,2029))

    def test_jurisdiction(self):
        self.assertEqual(key('Алматы облысына','kk'),4)
        self.assertEqual(key('Алматы қаласынан','kk'),18)
        self.assertEqual(key('города Алматы','ru'),18)
        self.assertEqual(key('Алматинская область','ru'),4)
        self.assertEqual(key('Нұр-Сұлтан қаласынан','kk'),22)
        self.assertEqual(key('города Астаны','ru'),19)
        self.assertRaises(AssertionError,key,'города Атырауской','ru')
        self.assertRaises(ValueError,key,'Region?','ru')
        self.assertEqual(NAMES,self.ui['regions'])

    def test_schedules(self):
        self.assertEqual(len(self.book),184)
        self.assertEqual(Counter(r['kind'] for r in self.amounts),{'plan':916,'annual':830})
        self.assertEqual(Counter(r['language'] for r in self.amounts),{'ru':873,'kk':873})
        for (year,k,l,d),entries in self.book.items():
            self.assertEqual(len(entries),len(dict(entries)))
            self.assertEqual(entries[0],(0,sum(x for _,x in entries[1:])))
            self.assertEqual(dict(entries),dict(self.book[year,'plan','ru',d]))
            self.assertEqual(dict(entries),dict(self.book[year,k,'kk',d]))
            if k=='plan':
                source=self.pins[ACTS[(year-2005)//3]+'/'+l][1][(d-1)*3+(year-2005)%3]
                self.assertEqual(list(map(list,entries)),source)
            if l=='ru':
                displayed=self.ui['years'][str(year)][k]['lines'][str(d)]
                self.assertEqual(displayed,list(map(list,entries)))
            if k=='annual':
                self.assertEqual(entries!=self.book[year,'plan',l,d],2011<=year<=2014 and d==2)
        for year in range(2005,2029):
            a,b=[dict(self.book[year,'plan','ru',d]) for d in [1,2]]
            self.assertEqual(a.keys()&b.keys(),{0})
            self.assertEqual('annual' in self.ui['years'][str(year)],year<=2026)

    def test_movement(self):
        self.assertEqual(dict(self.book[2027,'plan','ru',2])[12],78578470)
        self.assertEqual(dict(self.book[2028,'plan','ru',1])[12],1248369)
        for direction in (1,2):
            self.assertNotIn(13,dict(self.book[2028,'plan','ru',direction]))
        self.assertEqual(self.tables[1,0][13][2],21392029)
        self.assertEqual(self.tables[4,0][13],(2376000,2267000,None))
        self.assertEqual(self.tables[5,0][13],(None,4295498,4725048))

    def test_tables(self):
        self.assertEqual(set(self.tables),{(n,k) for n,length in enumerate([29,9,1,1,1],1) for k in range(length)})
        self.assertEqual(sum(map(len,self.tables.values())),853)
        self.assertEqual(sum(x is not None for d in self.tables.values() for xs in d.values() for x in xs),1960)
        def subtotal(values):
            nonblank=[v for v in values if v is not None]
            return sum(nonblank) if nonblank else None
        for (annex,part),d in self.tables.items():
            for lang in ('ru','kk'):
                t=self.pins[f'annex/{lang}/{annex}'][1][part]
                self.assertEqual(d,{code:tuple(vals) for _,code,vals in t})
            for j in range(3):
                self.assertEqual(d[0][j],subtotal(v[j] for n,v in d.items() if n))
            if part==0 and annex<=2:
                for code,entries in d.items():
                    for j,budget in enumerate(entries):
                        self.assertEqual(budget,subtotal(section[code][j] for (n,p),section in self.tables.items()
                                            if n==annex and p!=0 and code in section))
        for k,index in ((4,1),(5,8)):
            self.assertEqual(self.tables[k,0],self.tables[2,index])
        extra=[sum(x or 0 for x in vals) for vals in zip(self.tables[4,0][0],self.tables[5,0][0])]
        self.assertEqual(extra,[36382500,140103727,121314304])
        self.assertEqual(sum(extra),297800531)

    def test_table_safety(self):
        rows=[['','','2026 год','2027 год','2028 год'],['','Всего','0','','']]
        names=['Абай','Акмолинская','Актюбинская','Алматинская','Атырауская','Западно-Казахстанская',
               'Жамбылская','Жетісу','Карагандинская','Костанайская','Кызылординская','Мангистауская',
               'Павлодарская','Северо-Казахстанская','Туркестанская','Ұлытау','Восточно-Казахстанская',
               'город Алматы','город Астана','город Шымкент']
        rows.extend([[str(i),s,'0','',''] for i,s in enumerate(names,1)])
        self.assertEqual(parse_table(4,rows,'ru')[0][1][2],[0,None,None])
        with self.assertRaises(AssertionError):parse_table(4,rows[:-1],'ru')
        rows[-1][1]=names[-2]
        with self.assertRaises(AssertionError):parse_table(4,rows,'ru')

    def test_inputs(self):
        sources=read('transfer_sources')
        self.assertEqual(len(sources),246)
        self.assertEqual(Counter(s['kind'] for s in sources),
                         {'LawCodex':78,'Lexifina':48,'Annual':88,'Budget Code':26,'Expenses':5,'Term':1})
        for x in sources:
            self.assertGreaterEqual(int(x['last']),int(x['first']))
            self.assertRegex(x['sha256'],'^[0-9a-f]{64}$')
        variants=[(s['language'],s['first']) for s in sources if s['kind']=='Budget Code' and s['adilet']!=s['sha256']]
        self.assertEqual(variants,[('kk','4271')])
        for r in read('transfer_annexes'):
            code=r['annex']+'/'+r['section']
            if code in self.ui['tables']:
                values=[int(r[str(y)]) if r[str(y)] else None for y in range(2026,2029)]
                self.assertEqual(values+[int(r['line'])],self.ui['tables'][code][r['region']])
        self.assertEqual(Counter(s.split(',')[0] for s in expected()),{'flow':1056,'net':48,'route':18,'minimum':29400})

    def test_coverage(self):
        coverage=read('coverage')
        self.assertFalse(any(r['act']==ACTS[6] for r in coverage))
        ids={(r['act'],r['article'],r['path']) for r in coverage if r['reading']=='manual-partial'}
        targets={(a,str(n),str(p)) for a in ACTS if a!=ACTS[6] for n in (1,2) for p in range(1,4)}
        targets.update((CODE,n,p) for n,p in [('79','1'),('79','2'),('79','3'),('80','1')])
        self.assertEqual(len(targets),46)
        self.assertFalse(targets-ids)
        for name in ('KzLaw.lean','tools/gen_lean.py'):
            self.assertIn('import KzLaw.TransferCases',Path(name).read_text())
