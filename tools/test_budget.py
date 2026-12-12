"""Independent arithmetic and provenance checks, without either archive."""
import json, unittest
from collections import Counter,defaultdict
from pathlib import Path
from budgets import read_table, article, schema, lean_table
from budget_tree import lean_chunks, tree, positions
from budget_site import report
import audit_budget

def table(name):return read_table('budget_'+name)

class Budgets(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.figs=table('figures')
        cls.nodes=table('lines')
        cls.cases=table('checks')
        cls.flags=table('flags')
        cls.blocks=table('blocks')
        cls.by=defaultdict(dict)
        for r in cls.figs:
            cls.by[int(r['year']),int(r['part']),r['lang']][r['field']]=int(r['tenge'])

    def test_complete_vectors(self):
        catalog={r['id']:r for r in read_table('catalog') if r['category']=='budget'}
        self.assertEqual(set(catalog),{r['act'] for r in self.figs})
        self.assertEqual(len(self.figs),1580)
        self.assertEqual(len(self.by),192)
        for k,fields in self.by.items():self.assertEqual(list(fields),schema(*k[:2]))
        self.assertEqual(sum(map(len,self.by.values())),len(self.figs))
        data=[]
        for row in self.figs:
            v=row.copy()
            for key in ('year','part','multiplier','tenge','count'):v[key]=int(row[key])
            self.assertEqual(v['count']*v['multiplier'],v['tenge'])
            self.assertTrue(v['file'].endswith('/'+v['act']+'.md'))
            self.assertEqual(int(v['period']),v['year']+max(0,v['part']-1))
            data.append(v)
        self.assertEqual(lean_table(data),Path('KzLaw/Budgets.lean').read_text())
        self.assertEqual([(r['year'],r['lang'],r['field']) for r in self.figs if r['multiplier']=='1'],
                         [('2006','kk','operating')])
        self.assertEqual({(r['year'],r['lang']) for r in self.figs if r['scale']=='inferred'},
                         {('1994','ru'),('1994','kk'),('1999','ru')})

    def test_leading_year_and_units(self):
        s=['Статья 1. Бюджет на 1994 год по доходам 72 318','','039 тыс.тенге, расходы 92 975 645 тыс. тенге, дефицит 20 657 606 тыс. тенге.']
        x=list(article(s,1994,'ru'))
        self.assertEqual(x[0][:5],('income',1,3,72318039,1000))
        self.assertEqual(x[-1][3],-20657606)
        single=list(article([s[0],s[1],s[2].replace('тыс.тенге','тенге')],1994,'ru'))
        self.assertEqual(single[0][4],1)
        with self.assertRaises(AssertionError):list(article([s[0],s[1],s[2].split('дефицит')[0]],1994,'ru'))

    def test_totals_from_lean(self):
        expected={}
        for (y,p,l),d in self.by.items():
            key=(y,p,l)
            if l=='ru':
                for k,n in d.items():expected[y,p,'ru-kk',k]=n-self.by[y,p,'kk'][k]
            if not p:
                for k,n in d.items():
                    other=self.by[y,1,l]
                    if k in other:expected[y,p,l+'-annex',k]=n-other[k]
            # Write equations independently from the Lean interpreter.
            calc=d['income']-d['costs']
            if 1997<=y<=2004:calc+=d['transfers']
            if 1999<=y<=2004:calc+=d['recovery']-d['loans']
            if 'net' in d:calc-=d['net']
            if 'assets' in d:calc-=d['assets']
            expected[*key,'balance']=d['balance']-calc
            if 'funding' in d:expected[*key,'funding']=d['funding']+d['balance']
            if 'bank' in d:expected[*key,'funding']=d['bank']+d['debt']+d['balance']
            if 'operating' in d:expected[*key,'operating']=d['operating']-d['income']+d['costs']
            if 'tax' in d:
                expected[*key,'income']=d['income']-sum(d.get(k,0) for k in ('nonTax','tax','capitalSale','transfers','special'))
                expected[*key,'assets']=d['assets']-d['purchase']+d.get('sale',0)
                expected[*key,'net']=d['net']-d['loans']+d['recovery']
            if 'outlays' in d:
                expected[*key,'outlays']=d['outlays']-d['costs']-d['loans']
                expected[*key,'receipts']=d['receipts']-d['income']-d['transfers']-d['recovery']
        rows=table('totals')
        actual={(int(t['year']),int(t['part']),t['check'],t['field']):int(t['residual']) for t in rows}
        self.assertEqual(len(rows),1692)
        self.assertEqual(len(actual),len(rows))
        self.assertEqual(expected,actual)
        self.assertEqual(Counter(y for (y,p,l,k),v in actual.items() if v),{1999:3,2006:3})

    def test_rowspan_and_safety(self):
        q=[(1,'<tr><td rowspan="2" colspan="2">1</td><td>2</td></tr>'),
           (2,'<tr><td>3</td></tr>'),(3,'<tr><td>4</td></tr>')]
        self.assertEqual(positions(q),{1:[0,2],2:[2],3:[0]})
        block=(2026,'ru',1,'costs')
        a=dict(first=10,count=50)
        c=[(11,'|01|||a|50|'),(12,'||002||b|50|'),(13,'|||003|c|50|')]
        self.assertEqual(tree(block,a,c)[-1].path,(1,2,3))
        self.assertEqual(tree(block,a,c+[(14,c[-1][1])]),'duplicate')
        self.assertEqual(tree(block,a,c[:1]+[(12,'|1|002||b|50|')]+c[2:]),'merged')
        self.assertEqual(tree(block,a,c[:-1]+[(13,'|||003|c|5O|')]),'numeric')
        self.assertEqual(tree(block,a,[c[0],c[2],c[1]]),'skipped-level')

    def test_each_operand_is_located(self):
        self.assertEqual((len(self.cases),len(self.nodes),len(self.blocks)),(34182,46879,440))
        self.assertEqual(sum(b['status']=='checked' for b in self.blocks),390)
        self.assertEqual(sum(int(b['rows']) for b in self.blocks if b['status']=='checked'),len(self.nodes))
        nodes={};coord={}
        for r in self.nodes:
            nodes[r['year'],r['lang'],r['line']]=(r['part'],r['section'],r['path'],int(r['amount']))
            coord[r['year'],r['lang'],r['part'],r['section'],r['path']]=r['line']
        self.assertEqual(len(nodes),len(self.nodes))
        self.assertEqual(len(coord),len(self.nodes))
        for r in self.figs:
            if r['part']!='0':nodes[r['year'],r['lang'],r['first']]=(r['part'],r['field'],'',int(r['count']))
        ids=[];parts=Counter()
        for i,t in enumerate(self.cases,1):
            y,l,n=t['year'],t['lang'],t['line']
            actual=nodes[y,l,n]
            self.assertEqual(actual,(t['part'],t['section'],t['path'],int(t['amount'])))
            terms=list(map(int,t['terms'].split()))
            self.assertEqual(int(t['id']),i)
            self.assertEqual(actual[-1]-sum(terms),int(t['difference']))
            if int(t['difference']):ids.append(i)
            if t['kind']=='pair':
                self.assertEqual(l,'ru')
                self.assertEqual(nodes[y,'kk',t['refs']],(*actual[:3],terms[0]))
                self.assertEqual(len(terms),1)
            else:
                for j,(v,ref) in enumerate(zip(terms,t['refs'].split(),strict=True)):
                    p,k,addr,num=nodes[y,l,ref]
                    self.assertEqual((p,k,addr.rpartition('/')[0]),actual[:3])
                    self.assertEqual(-num if t['kind']=='net' and j else num,v)
                    parts[y,l,ref]+=1
        self.assertEqual(len(parts),len(self.nodes))
        self.assertEqual(set(parts.values()),{1})
        self.assertEqual(ids,[int(r['id']) for r in self.flags])

    def test_regeneration_includes_entry(self):
        self.assertIn('import KzLaw.BudgetCases',Path('KzLaw.lean').read_text().splitlines())
        self.assertIn(r'import KzLaw.BudgetCases\n',Path('tools/gen_lean.py').read_text())
        self.assertIn('python3 tools/budgets.py',Path('tools/rebuild.sh').read_text())

    def test_proof_inputs(self):
        self.assertEqual(len(set(audit_budget.names())),398)
        tests=[]
        for t in self.cases:
            r=t.copy()
            for k in ('id','year','difference'):r[k]=int(r[k])
            tests.append(r)
        chunks=[]
        for y in range(2008,2027):
            lean,parts=lean_chunks(y,tests)
            chunks.extend(parts)
            self.assertEqual(lean,Path(f'KzLaw/Fiscal/Y{y}.lean').read_text())
        self.assertEqual(chunks and [i for r in chunks for i in range(r['first'],r['last']+1)],list(range(1,len(tests)+1)))
        self.assertEqual(table('proofs'),[{k:str(v) for k,v in r.items()} for r in chunks])

    def test_unique_solution(self):
        data=report()
        self.assertEqual(json.loads(json.dumps(data)),json.loads(Path('docs/budget-data.js').read_text().split('=',1)[1].strip()[:-1]))
        self.assertEqual((len(data['flags']),len(data['sums']),len(data['skipped'])),(42,72,50))
        self.assertEqual(Counter(r['fit'] for r in data['flags']),{'ru':27,'kk':4,'':11})
        self.assertEqual([r['id'] for r in data['flags'][:2]],[7578,2359])
        for r in data['flags']:
            self.assertEqual(r['a']-r['b'],r['diff'])
            if not r['fit']:continue
            x=r['a' if r['fit']=='ru' else 'b']
            for lang in ('ru','kk'):
                pair=r[lang]
                parent=pair['parent']
                self.assertEqual(parent['total'],sum(v if i!=pair['line'] else x for i,c,v in parent['terms']))
                if pair['own']:self.assertEqual(x,sum(v for _,_,v in pair['own']['terms']))

    def test_fiscal_history(self):
        pins=table('sources')
        self.assertTrue(all(len(r['sha256'])==64 for r in pins))
        for name in ('changes','transfers'):
            for r in table(name):
                self.assertTrue(any(r['act']==p['act'] and r['lang']==p['lang'] and r['line']==p['first'] for p in pins))
        self.assertEqual(len(table('changes')),46)
        self.assertEqual(len(table('transfers')),27)
        self.assertEqual(len([r for r in table('transfers') if r['usdTenths']]),9)
