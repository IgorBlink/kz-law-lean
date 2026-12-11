"""Check release invariants on a plain checkout. No archive, services or credentials needed."""
import collections,csv,json,re,unittest
from pathlib import Path
import fragments

def table(name):
    with Path('results',name+'.csv').open() as fp:return list(csv.DictReader(fp))
def js(name):
    data=Path('docs/'+name+'.js').read_text()
    assert data.startswith('window.'+name+'=')
    return json.loads(data.split('=',1)[1].strip().removesuffix(';'))

class Release(unittest.TestCase):
    def test_structure(self):
        s=js('report')['summary']
        articles=js('articles')
        self.assertEqual(s['acts_in_force'],len(articles))
        self.assertTrue(all(articles.values()))
        self.assertEqual(s['articles'],sum(n!='body' and not n.startswith('annex') for a in articles.values() for n,*_ in a))
        self.assertEqual(s['appendices'],sum(n.startswith('annex') for a in articles.values() for n,*_ in a))
        eco={n:c for n,_,_,c in articles['K2100000400']}
        self.assertEqual([n for n in eco if n.startswith('annex')],['annex1','annex2','annex3','annex4'])
        self.assertLess(eco['418'],30)
        self.assertEqual(s['references_not_placed'],{})
        self.assertEqual(sum(s['faults'].values()),len(table('faults')))
        self.assertEqual(len(table('catalog')),len(js('report')['catalog']))
        self.assertEqual(len(table('catalog')),2934)
        self.assertEqual(sum(1 for r in table('catalog') if r['kk_sha256']),2662)
        self.assertIn('"Астана"',js('report')['catalog']['Z1500000438'][0])
        self.assertEqual([x[0] for x in articles['Z940005000_']],list(map(str,range(1,16))))
    def test_showcase(self):
        hits=js('report')['hits']
        self.assertEqual(len(hits),75)
        self.assertEqual(len(hits),len(table('crosscheck')))
        h=hits[23]
        self.assertEqual((h['citing_act'],h['citing_article'],h['cited_article'],h['cited_unit'],h['target'],h['source']),
                         ('K2500000214','510','439','1/3','same','same'))
        self.assertFalse(any(h['citing_article']=='body' for h in hits))
    def test_instruments(self):
        extra={r['id'] for r in table('catalog') if r['scope']=='catalogue'}
        rows=table('instruments')
        self.assertEqual(extra,{r['id'] for r in rows})
        self.assertEqual(len(rows),len(extra))
        for r in rows:self.assertEqual(bool(r['instruction']),bool(r['evidence']))
    def test_coverage(self):
        cov=js('report')['summary']['coverage']
        with open('results/coverage.csv') as f:
            counts=collections.Counter(r['reading'] for r in csv.DictReader(f) if r['index']!='-1')
        self.assertEqual(cov,counts)
        self.assertEqual(sum(cov.values()),js('report')['summary']['units'])
    def test_parser(self):
        def terms(s):return [(o,u,k) for m,o,u,k in fragments.read(s)]
        self.assertEqual(terms('не менее двадцати четырех календарных дней'),[('floor','calendarDay',24)])
        self.assertEqual(terms('не более 5 рабочих дней'),[('ceiling','workingDay',5)])
        self.assertEqual(terms('не более 1,5 месяцев'),[])
        self.assertEqual(terms('не вправе'),[('mustNot','',0)])
        self.assertEqual(terms('не обязан'),[('mayNot','',0)])
        self.assertEqual(terms('не менее чем на 5 дней'),[])
    def test_fragments(self):
        records=table('fragments')
        self.assertEqual(len(records),len(js('phrases')))
        self.assertEqual(len(records),len(set((r['line'],r['offset']) for r in records)))
        for i,r in enumerate(records):
            self.assertEqual((r['module'],int(r['row'])),('F'+str(i//180),i%180))
            self.assertEqual(bool(r['unit'] and r['number']),r['op'] in ('floor','ceiling'))
        if Path('build/lines.jsonl').exists():
            byline=collections.defaultdict(list)
            for r in records:byline[int(r['line'])].append(r)
            with open('build/lines.jsonl') as f:
                for line,s in enumerate(f,1):
                    if line not in byline:continue
                    a,n,p,t=json.loads(s)
                    for r in byline.pop(line):
                        self.assertEqual([a,n,p],[r['act'],r['article'],r['path']])
                        self.assertTrue(t.startswith(r['phrase'],int(r['offset'])))
            self.assertFalse(byline)
    def test_labour(self):
        rows=js('report')['questions']
        counts=json.loads(Path('results/labour_summary.json').read_text())
        for q in rows:q.pop("note")
        self.assertEqual(rows,json.loads(Path('results/labour.json').read_text()))
        self.assertEqual(len(rows),counts['questions'])
        self.assertEqual(len(rows),len(set(q['id'] for q in rows)))
        self.assertEqual(sum(len(q['provs']) for q in rows),counts['rules'])
        self.assertEqual(collections.Counter(q['status'] for q in rows),counts['by_status'])
        articles={p[0] for q in rows for p in q['provs']}
        self.assertEqual(articles,{r['article'] for r in table('labour_coverage')})
        self.assertEqual(len(articles),224)
    def test_cross_language(self):
        records=table('bilingual')
        self.assertEqual(collections.Counter(r['status'] for r in records),js('report')['summary']['bilingual'])
        self.assertTrue(all(r['ru_digits']==r['kk_digits'] and r['ru_line'] and r['kk_line'] for r in records if r['status']=='match'))
        self.assertEqual(sum(r['status']=='match' for r in records),956)
        fields=('article','point','printed_row','unit','rate')
        for r,k in zip(table('schedules'),table('kk_rates'),strict=True):
            r['point']=r['path']
            self.assertEqual([r[f] for f in fields],[k[f] for f in fields])
    def test_rates(self):
        data=js('report')['schedules']
        self.assertEqual(len(table('schedules')),334)
        dips=[]
        for name in ['steppe','desert','industry']:
            xs=data[name]
            self.assertEqual(len(xs),102 if name=='industry' else 101)
            dips.extend((name,i,a,b) for i,(a,b) in enumerate(zip(xs,xs[1:])) if a>=b)
        self.assertEqual(dips,[('industry',46,237979,234022)])
        bands=data['property']
        self.assertEqual(len(bands),16)
        for (l,h,b,r),(n,_,a,s) in zip(bands,bands[1:]):
            self.assertEqual(h,n)
            self.assertEqual(b*10000+(h-l)*r,a*10000)
            self.assertLessEqual(r,s)
        self.assertEqual(bands[-1],[450000000,None,2946600,200])
        for fees in data['registration']:
            for age in range(151):
                self.assertEqual(sum(l<=age and (h is None or age<h) for l,h,fee in fees),1)
    def test_review(self):
        reviews=js('report')['hits']
        self.assertTrue(all(r['review'] and r['comment'] for r in reviews))
        self.assertEqual(reviews[28]['review'],'Табличная строка')
        self.assertEqual(reviews[28]['citing_article'],'830')
        with open('results/review.csv',encoding='utf-8-sig') as f:
            for r,h in zip(csv.DictReader(f),reviews,strict=True):
                self.assertEqual((r['№'],r['Цитата'],r['Что проверить']),(h['index'],h['words'],h['comment']))
    @unittest.skipUnless(Path('build/indices.json').exists(),'needs input corpus')
    def test_occurrences(self):
        with open('build/acts.json') as f:
            units={(act['id'],art['num']):art['units'] for act in json.load(f) for art in act['arts']}
        with open('build/indices.json') as f:indices=json.load(f)
        visited=collections.defaultdict(set)
        with open('build/lines.jsonl') as f:
            for i,line in zip(indices,f,strict=True):
                act,n,p,t=json.loads(line)
                if i==-1:self.assertEqual(p,'')
                else:
                    self.assertGreaterEqual(i,0)
                    self.assertEqual(units[act,n][i][0],p)
                    visited[act,n].add(i)
        for k,v in units.items():self.assertEqual(len(visited[k]),len(v))
        for r in table('fragments'):
            self.assertEqual(int(r['index']),indices[int(r['line'])-1])
        with open('build/refs.jsonl') as f:
            refs=[json.loads(line) for line in f]
        for r in refs:
            a,n,p=r['src']
            i=r['src_index']
            self.assertEqual(p,'' if i==-1 else units[a,n][i][0])
            if r['verdict'] in ('ok','ambiguous-target') and r['checked']:
                count=sum(u==r['checked'] for u,s,j in units[r['dst_act'],r['art']])
                if r['verdict']=='ok':self.assertEqual(count,1)
                else:self.assertGreater(count,1)
    def test_edges(self):
        rs=table('edges')
        report=js('report')
        self.assertEqual(len(rs),report['summary']['references_proved_exact']+report['summary']['references_proved_at_article'])
        self.assertEqual(len(rs),len(set((r['theorem'],r['offset']) for r in rs)))
        self.assertEqual([list(r.values()) for r in rs if r['act']!=r['target']],report['edges'])
        counts=collections.Counter()
        for c in report['direct'].values():counts.update(c)
        self.assertEqual(counts,report['summary']['coverage'])
        proofs={}
        for r in rs:
            m,t=r['theorem'].rsplit('.',1)
            if m not in proofs:
                f=Path(m.replace('.','/')+'.lean').read_text()
                proofs[m]={'r'+i+'_ok':body.count('⟨⟨') for i,body in re.findall(r'def r(\d+) : List Ref := \[(.*?)\]\ntheorem',f,re.S)}
            self.assertLess(int(r['offset']),proofs[m][t])
        self.assertEqual(sum(sum(c.values()) for c in proofs.values()),len(rs))
        self.assertEqual(sum(r['reason']=='act not named' for r in table('skipped')),1129)
        self.assertEqual(sum(r['reason']=='ambiguous-target' for r in table('deferred')),13)
    def test_imports(self):
        todo=['KzLaw','Logic'];seen=set()
        while todo:
            m=todo.pop()
            if m in seen:continue
            seen.add(m)
            s=Path(m.replace('.','/')+'.lean').read_text()
            todo.extend(re.findall(r'^import ((?:Logic|KzLaw)[.\w]*)',s,re.M))
        files={str(p.with_suffix('')).replace('/','.') for d in ['Logic','KzLaw'] for p in Path(d).rglob('*.lean')}
        self.assertEqual(files,seen-{'Logic','KzLaw'})
if __name__=='__main__':unittest.main()
