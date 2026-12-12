"""Check published data without access to source clones, web pages or a Lean installation."""
from collections import Counter
import csv
import json
from pathlib import Path
import re
import unittest

from tax_cases import allocation, oil
from tax_tables import signature, tokens, align

class TaxTables(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        with open('results/tax_table_rows.csv') as f:
            cls.rows=list(csv.DictReader(f))
        cls.data=json.loads(Path('results/tax_tables.json').read_text())
        cls.src=Path('KzLaw/TaxRows.lean').read_text()

    def test_table_addresses(self):
        self.assertEqual(len(set(r['article'] for r in self.rows)),30)
        self.assertEqual(len(set(r['ruLine'] for r in self.rows)),1423)
        kk=[int(r[k]) for r in self.rows for k in ('kkLine','kkContinuation') if r[k]]
        self.assertEqual(len(kk),1435)
        self.assertEqual(len(set(kk)),len(kk))
        self.assertEqual(sum(int(r['emptyTail']) for r in self.rows),38)
        self.assertEqual(sum(int(r['cells']) for r in self.rows),5137)
        self.assertEqual(Counter(r['status'] for r in self.rows),
                         {'different':2,'same':1264,'reordered':33,'no digits':124})
        inputs=re.findall(r'^  \((\d+), "([0-9.,;|]*)", "([0-9.,;|]*)"\)',self.src,re.M)
        for (i,ru,kk),r in zip(inputs,self.rows,strict=True):
            self.assertEqual((i,ru,kk),(r['ruLine'],r['ruTokens'],r['kkTokens']))
            self.assertEqual(ru!=kk,r['status']=='different')
            for side in (ru,kk):
                self.assertEqual(side.count('|')+1,int(r['cells']))

    def test_differences(self):
        diffs=[r for r in self.rows if r['ruTokens']!=r['kkTokens']]
        self.assertEqual([(r['article'],r['ruLine'],r['kkLine']) for r in diffs],
                         [('537','18579','18567'),('537','18581','18569')])
        self.assertEqual(self.data['excise'],[[2805,2850],[187,180]])
        for r,rates in zip(diffs,self.data['excise'],strict=True):
            for key,rate in zip(('ruTokens','kkTokens'),rates,strict=True):
                self.assertEqual(int(r[key].split('|')[-1].split(';')[-1]),rate)

    def test_grid(self):
        d=self.data
        self.assertEqual(d['prices'],list(range(20,201,10)))
        self.assertEqual(d['kkUpper'],d['bounds']+[10000000])
        rows=[r for r in self.rows if r['article']=='778' and r['format']=='html'][2:]
        for i,(row,cells) in enumerate(zip(rows,d['matrix'],strict=True)):
            self.assertEqual(int(row['kkContinuation']),26623+i)
            self.assertEqual(row['ruTokens'],row['kkTokens'])
            self.assertEqual(list(map(int,row['ruTokens'].split('|'))),[i+1,d['kkUpper'][i],*cells])
            t=1 if i==0 else d['bounds'][i-1]+1
            for price,rate in zip(d['prices'],cells,strict=True):
                self.assertEqual(oil(t,price),[d['old'][i],rate,rate if i<9 else '-'])
            self.assertEqual([j for j in range(18) if cells[j+1]<cells[j]],[17])
            self.assertEqual(cells[-2]-cells[-1],1)
        self.assertEqual(oil(10000001,195),[18,'-','-'])

    def test_levels(self):
        self.assertEqual(self.data['widths'],[25,5,10,10,10,10])
        self.assertEqual(self.data['percents'],[0,10,20,30,40,50,60])
        row=[r for r in self.rows if r['article']=='808'][-1]
        for k in ('ruTokens','kkTokens'):
            self.assertEqual(row[k].split('|')[2],'2;2;761')
        self.assertEqual(allocation(25,100),[2500]+[0]*8)
        self.assertEqual(allocation(80,100),[2500,500,1000,1000,1000,1000,1000,5500,205000])
        self.assertEqual(allocation(1,3)[-1],350)
        self.assertEqual(allocation(1,0)[-1],6000)

    def test_regeneration(self):
        self.assertEqual(Path('KzLaw.lean').read_text().splitlines().count('import KzLaw.Tax'),1)
        self.assertIn('import KzLaw.TaxRows',Path('KzLaw/Tax.lean').read_text().splitlines())
        for k,v in self.data.items():
            self.assertEqual(json.loads(re.search(r'^def '+k+r' : .* := (.*)$',self.src,re.M)[1]),v)
        english=json.loads(Path('docs/english-data.js').read_text().split('=',1)[1].strip()[:-1])
        self.assertEqual(english['tax'],self.data)
        self.assertEqual(json.loads(Path('results/tax_checks.json').read_text()),
                         {'bands':12609,'excise':8,'oil':6360})

    def test_extractor(self):
        self.assertEqual(tokens('10 000 000 t at 3,25%'),['10000000','3,25'])
        self.assertEqual(signature(['5 and 2','9']),signature(['2 and 5','9']))
        self.assertNotEqual(signature(['2','3']),signature(['3','2']))
        self.assertNotEqual(signature(['5','']),signature(['5 5','']))
        self.assertNotEqual(signature(['5','']),signature(['5']))
        with self.assertRaises(AssertionError):
            list(align({(781,'html'):[(1,['2'])]}, {(781,'html'):[(2,['2','99'])]}))
