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
        self.assertEqual(s['articles'],sum(n!='body' for a in articles.values() for n,*_ in a))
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
