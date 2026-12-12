import json,unittest
from collections import Counter
from pathlib import Path
from fractions import Fraction
from test_calendar_en import js,read
from rules import digest
from mci import parse,UNIT
from mci_sources import PIN,TAX,SOC

class MonthlyIndex(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.rows=read('mci')
        cls.pending=read('mci_review')
        cls.sources=read('mci_sources')
        cls.data=json.loads(Path('results/mci.json').read_text())

    def test_numerals(self):
        for s,op,v in [
            ('не более двухсот пятидесяти тысяч мрп','le',250000),
            ('превышает 2 500-кратный размер мрп','gt',2500),
            ('не менее двухмиллионнократного месячного расчетного показателя','ge',2000000),
            ('менее 0,2 мрп','lt',Fraction(1,5)),
            ('1,75 мрп','amount',Fraction(7,4)),
            ('в размере трех месячных расчетных показателей','amount',3),
            ('1 000 - кратный размер мрп','amount',1000),
            ('полутора миллионократного размера мрп','amount',1500000),
            ('от 5 до 15 мрп','amount',15),
            ('в сто раз превышающую месячный расчетный показатель','amount',100),
            ('ста двадцатикратного размера мрп','amount',120),
            ('не может превышать 5 мрп','le',5)]:
            result=parse(s,UNIT.search(s))
            self.assertEqual(result[2:],(op,v.numerator,v.denominator),s)
        for s in ['к мрп','100 00 мрп','1.25 мрп','1/3 мрп','минус 2 мрп','5-10 мрп',
                  'три миллиона пять мрп','0 мрп','сто тысяч тысяч мрп','1,2,3 мрп']:
            self.assertIsNone(parse(s,UNIT.search(s)),s)

    def test_ids(self):
        self.assertEqual(len(self.rows),3128)
        self.assertEqual(self.data['mentions'],len(self.rows)+len(self.pending))
        self.assertEqual(Counter(r['reason'] for r in self.pending),{'repeated':4,'noAmount':154})
        self.assertEqual(Counter(r['op'] for r in self.rows),self.data['ops'])
        self.assertEqual(len({r['act'] for r in self.rows}),90)
        batches={}
        for i,r in enumerate(self.rows):
            self.assertEqual((r['id'],r['module'],r['offset']),(str(i),'M'+str(i//96),str(i%96)))
            self.assertEqual(len(r['phrase']),int(r['stop'])-int(r['first']))
            m=r['module']
            if m not in batches:
                lines=Path('KzLaw/MciData',m+'.lean').read_text().splitlines()
                batches[m]=[v.strip().rstrip(',]') for v in lines if v.startswith('  ⟨⟨')]
            ix='none' if r['index']=='-1' else 'some '+r['index']
            site=f"""⟨KzLaw.Acts.{r['act']}.«a{r['article']}», "{r['path']}", {ix}⟩"""
            rule=f"""⟨.{r['op']}, {r['num']}, {r['den']}⟩"""
            want=f"""⟨{site}, {r['parsed']}, {r['line']}, 0x{r['sha256']}, {r['first']}, {r['stop']}, {rule}⟩"""
            self.assertEqual(batches[m][i%96],want)

    def test_partition(self):
        key=lambda x:(x['act'],x['article'],x['index'])
        ledger={key(r):r['reading'] for r in read('coverage')}
        covered={key(x) for x in self.rows if x['index']!='-1'}
        self.assertEqual(len(covered),2509)
        self.assertFalse({ledger[k] for k in covered}&{'unmodelled','excluded','ambiguous-path'})
        self.assertEqual(ledger[SOC,'13',next(r['index'] for r in read('coverage')
                         if r['act']==SOC and r['article']=='13' and r['path']=='0/2')],'excluded')
        self.assertEqual(ledger[TAX,'667','45'],'manual-partial')

    def test_bilingual_evidence(self):
        pins=json.loads(PIN.read_text())
        self.assertEqual(len(pins),174)
        self.assertEqual(sum(r['block']!='' for r in self.sources),102)
        for r in self.sources:
            k='/'.join([r['language'],r['act'],r['key']])
            self.assertEqual(pins[k],[int(r['line']),r['sha256'],int(r['block']) if r['block'] else '',r['anchor']])
        for name,n,fields in [('mci_rates',25,['year','month','act','tenge','socialOnly']),
                              ('plate_fees',13,['row','tenths','codes']),('zone_rates',17,['row','first','second'])]:
            rows=read(name)
            self.assertEqual(len(rows),2*n)
            for x,y in zip(rows[:n],rows[n:],strict=True):
                self.assertEqual((x['language'],y['language']),('ru','kk'))
                for k in fields:self.assertEqual(x[k],y[k])

    def test_fee_partition(self):
        rows=read('plate_fees')
        codes=[x['codes'].split() for x in rows]
        self.assertEqual([len(ls) for ls in codes[:13]],[0,0,0,11,11,17,17,10,10,80,80,118,118])
        combined=[]
        for i in (3,5,7,9):
            combined.extend(codes[i])
            self.assertEqual(codes[i],codes[i+1])
            self.assertEqual(int(rows[i+1]['tenths'])-int(rows[i]['tenths']),570)
        self.assertEqual(len(set(combined)),118)
        self.assertEqual(sorted(combined),codes[11])
        self.assertEqual(codes[11],codes[12])
        vehicle=[r for r in self.rows if 70858<=int(r['parsed'])<=70870]
        for r,q in zip(vehicle,rows[:13],strict=True):
            self.assertEqual(Fraction(int(r['num']),int(r['den'])),Fraction(int(q['tenths']),10))

    @unittest.skipUnless(Path('build/lines.jsonl').exists(),'needs input corpus')
    def test_stream(self):
        indices=json.loads(Path('build/indices.json').read_text())
        slots={}
        for r in self.rows+self.pending:
            slots.setdefault(int(r['parsed']),[]).append(r)
        with open('build/lines.jsonl') as f:
            for j,t in enumerate(f,1):
                a,n,p,s=json.loads(t)
                marks=list(UNIT.finditer(s.lower().replace('ё','е')))
                rows=slots.pop(j,[])
                self.assertEqual(len(rows),len(marks),j)
                for r,m in zip(sorted(rows,key=lambda x:int(x['first'])),marks,strict=True):
                    start,stop=int(r['first']),int(r['stop'])
                    self.assertEqual((r['act'],r['article'],r['path'],int(r['index'])),(a,n,p,indices[j-1]))
                    self.assertEqual(r['sha256'],digest(s))
                    self.assertTrue(start<=m.start()<m.end()<=stop)
                    if 'phrase' in r:self.assertEqual(s[start:stop],r['phrase'])
        self.assertFalse(slots)

    def test_browser_data(self):
        en=js('english-data')
        self.assertEqual(en['mciStats'],self.data)
        self.assertEqual(en['mciSources'],self.sources)
        for field,name in [('carFees','plate_fees'),('mciRates','mci_rates')]:
            self.assertEqual(en[field],[x for x in read(name) if x['language']=='ru'])
        for x,y in zip(en['mci'],self.rows,strict=True):
            self.assertEqual(x,{k:y[k] for k in x})
