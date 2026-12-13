"""Check release invariants on a plain checkout. No archive, services or credentials needed."""
import collections,csv,json,re,unittest
from pathlib import Path
import fragments,definitions,hashlib
from test_budget import Budgets
from test_grounds import Grounds
from test_addresses import Addresses
from test_powers import Powers
from test_calendar_en import CalendarEnglish
from test_votes import Votes
from test_tax import TaxTables
from test_history import History
from test_ombudsman import Ombudsman
from test_percentages import Percentages
from test_care import Care
from test_vat import VAT
from test_occurrences import Occurrences
from test_ages import Ages
from test_citations import CitationCases
from test_priority import Priority
from test_filings import Filings
from test_transfers import GeneralTransfers
from test_mci import MonthlyIndex
from test_parents import ParentTests
from test_editions import Editions
from test_starts import Starts
from test_parallel import ParallelTexts
from test_insertions import Insertions
from test_modalities import Modalities
from test_carveouts import Carveouts
from test_treaties import Treaties
from test_enumerations import Enumerations
from test_clemency import Clemency
from test_obligations import Obligations
from test_triggers import Triggers
from test_grouped import Grouped
from test_procedures import Procedures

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
    def test_definitions(self):
        rs=table('definitions')
        s=js('report')['summary']['definitions']
        self.assertEqual(s['candidates'],len(rs))
        self.assertEqual(s['terms'],len({r['term'] for r in rs}))
        self.assertEqual(s['acts'],len({r['act'] for r in rs}))
        self.assertEqual(s['scopes'],collections.Counter(r['scope'] for r in rs))
        self.assertEqual(s['shared'],len(js('report')['shared']))
        self.assertEqual(s['different'],sum(int(r['distinct_texts'])>1 for r in table('shared_terms')))
        self.assertEqual(definitions.split('1) имя (далее – А) – значение;'),('имя (далее – а)','значение'))
        self.assertIsNone(definitions.split('2) пункт без определения;'))
        for i,r in enumerate(rs):
            self.assertEqual((r['module'],int(r['row'])),('D'+str(i//100),i%100))
        if Path('build/lines.jsonl').exists():
            byline={int(r['line']):r for r in rs}
            with open('build/lines.jsonl') as f:
                for i,line in enumerate(f,1):
                    if i not in byline:continue
                    r=byline.pop(i)
                    a,n,p,t=json.loads(line)
                    term,definition=definitions.split(t)
                    self.assertEqual((a,n,p,term),(r['act'],r['article'],r['path'],r['term']))
                    self.assertEqual(r['sha256'],hashlib.sha256(definition.encode()).hexdigest())
            self.assertFalse(byline)
    def test_family(self):
        if not Path('build/lines.jsonl').exists():self.skipTest('needs input corpus')
        units=collections.defaultdict(list)
        with open('build/lines.jsonl') as f:
            for s in f:
                a,n,p,t=json.loads(s)
                if a=='K2300000224' and n in ['90','91']:units[n,p].append(t)
        self.assertIn('независимо от факта совместного проживания',units['90','8'][0])
        self.assertEqual([s.split(' – ')[1].split()[0] for s in units['91','1'] if ' – ' in s],
                         ['16,03','20,04','24,05','28,06','4'])
    def test_trigger_reader(self):
        from effects import read,decide
        self.assertEqual(read('с 29 февраля 2028 года.'),('fixed','2028-02-29','.'))
        self.assertIsNone(read('с 29 февраля 2027 года.'))
        self.assertEqual(read('по истечении десяти календарных дней после дня его первого официального опубликования.'),
                         ('afterDays','10','.'))
        self.assertIsNone(read('по истечении десяти календарных дней со дня его официального опубликования.'))
        self.assertEqual(read('по истечении шести месяцев после его первого официального опубликования.'),
                         ('afterMonths','6','.'))
        sent='Настоящий Закон вводится в действие с 1 января 2030 года.'
        self.assertEqual(decide('> '+sent)[0],'not-found')
        self.assertEqual(decide('## Статья 2. '+sent)[0],'candidate')
        self.assertEqual(decide(sent+'\n'+sent)[0],'multiple')
        self.assertEqual(decide(sent+'».')[0],'quoted')
        self.assertEqual(decide(sent[:-1])[0],'incomplete')
    def test_commencement(self):
        from datetime import date
        report=js('report')
        clauses=table('commencement')
        self.assertEqual([x['act'] for x in clauses],[r['id'] for r in table('catalog')])
        self.assertEqual(collections.Counter(x['status'] for x in clauses),report['summary']['openings']['status'])
        definite=[r for r in clauses if r['status']=='candidate']
        self.assertEqual(collections.Counter(x['kind'] for x in definite),report['summary']['openings']['trigger'])
        lean=Path('KzLaw/Commencement.lean').read_text()
        self.assertEqual(lean.count('  ⟨"'),len(definite))
        for i,r in enumerate(definite):
            self.assertEqual((r['proof'],int(r['offset'])),('KzLaw.Commencement.checked'+str(i//100),i%100))
            ordinal='some '+str(date.fromisoformat(r['argument']).toordinal()) if r['kind']=='fixed' else 'none'
            self.assertIn('  ⟨"'+r['act']+'", '+r['line']+', ',lean)
            self.assertEqual(report['timeline']['triggers'][r['act']][2],r['kind'])
            if r['kind']=='fixed':self.assertIn(', '+ordinal+'⟩',lean)
        self.assertTrue(all(r['kind']==r['argument']==r['proof']=='' for r in clauses if r['status']!='candidate'))
    def test_boundaries(self):
        from datetime import date
        from period_audit import is_barrier,contains
        data=js('report')['timeline']
        self.assertEqual(data['bounds'],table('boundaries'))
        self.assertEqual([int(b['index']) for b in data['bounds']],list(range(len(data['bounds']))))
        self.assertEqual(data['clashes'],table('date_conflicts'))
        r,=data['clashes']
        self.assertEqual([r[k] for k in ('act','article','path','qualifier','direction')],
                         ['K2500000214','337','2/13','part1','stop'])
        self.assertEqual((date.fromisoformat(r['until_exclusive'])-date.fromisoformat(r['from'])).days,731)
        for lang in ['ru','kk']:
            self.assertEqual([(x['path'],x['until_exclusive']) for x in data['traces'] if x['language']==lang],
                             [('2/1','2027-01-01'),('2/3','2029-01-01')])
        for b in data['bounds']:
            self.assertEqual(is_barrier(b,b['day']),b['direction']=='stop')
            self.assertEqual(contains(b,b['path']),not b['qualifier'])
        self.assertFalse(contains({'path':'2/1','qualifier':''},'2/10'))
        self.assertTrue(contains({'path':'2','qualifier':''},'2/10'))
        self.assertFalse(contains({'path':'2/13','qualifier':'part1'},'2/13'))
        self.assertFalse(contains({'path':'2/13','qualifier':''},'2'))
        self.assertEqual([b['article'] for b in data['bounds'] if b['chapter']=='90'],list(map(str,range(790,798))))
    def test_edge_dates(self):
        from period_audit import contains,is_barrier
        data=js('report')['timeline']
        self.assertEqual(data['edges'],table('edge_dates'))
        bs=collections.defaultdict(list)
        for b in data['bounds']:bs[b['act'],b['article']].append(b)
        expected=set()
        for r in table('edges'):
            for pos,a,n,p in [('source',r['act'],r['article'],r['path']),('target',r['target'],r['target_article'],r['target_path'])]:
                for b in bs[a,n]:
                    if contains(b,p):expected.add((r['theorem'],r['offset'],pos,b['index'],b['day']))
        self.assertEqual({(e['theorem'],e['offset'],e['side'],e['boundary'],e['date']) for e in data['edges']},expected)
        self.assertEqual(len(expected),len(data['edges']))
        for day,counts in js('report')['summary']['time']['examples'].items():
            barriers={b['index'] for b in data['bounds'] if not b['qualifier'] and is_barrier(b,day)}
            self.assertEqual(len(barriers),counts['bounds'])
            self.assertEqual(len({(x[0],x[1]) for x in expected if x[3] in barriers}),counts['edges'])
    def test_notice_semantics(self):
        import notice
        self.assertEqual(notice.identity('---\nnumber: "166-VІ ЗРК"\ndate: 2018-07-02\n---\n'),
                         ('2018-07-02','166-VI'))
        self.assertNotEqual(notice.number('166-V'),notice.number('166-VI'))
        self.assertEqual(notice.description('с 29.02.2028'),('fixed','2028-02-29'))
        self.assertEqual(notice.description('с 29.02.2027'),('unknown',''))
        self.assertEqual(notice.description('с 01.01.2027 для отдельных случаев'),('unknown',''))
        obs=('fixed','2017-01-01')
        base=dict(status='candidate',kind='fixed',argument='2016-01-01',qualified='0')
        self.assertEqual(notice.classify(obs,base),'different')
        self.assertEqual(notice.classify(obs,{**base,'qualified':'1'}),'qualification')
        self.assertEqual(notice.classify(obs,{**base,'kind':'afterMonths','argument':'6'}),'needs-anchor')
        self.assertEqual(notice.classify(obs,None),'no-clause')
    def test_notice_groups(self):
        notes=table('notices')
        clauses={r['act']:r for r in table('commencement')}
        groups=table('notice_groups')
        stats=js('report')['summary']['notices']
        self.assertEqual(len(notes),stats['count'])
        self.assertEqual(len(groups),stats['clusters'])
        self.assertEqual(collections.Counter(r['lookup'] for r in notes),stats['lookup'])
        self.assertEqual(collections.Counter(r['comparison'] for r in notes),stats['labels'])
        self.assertEqual(len({(r['act'],r['physical_line'],r['offset']) for r in notes}),len(notes))
        self.assertEqual(collections.Counter(r['group_id'] for r in notes),{g['group_id']:int(g['count']) for g in groups})
        for r in notes:
            g=groups[int(r['group_id'])]
            self.assertTrue(all(r[k]==g[k] for k in ['cited','kind','argument','comparison']))
            self.assertEqual(bool(r['cited']),r['lookup']=='unique')
            if r['cited']:
                c=clauses[r['cited']]
                self.assertEqual((g['base_kind'],g['base_argument'],g['base_proof'],g['base_offset']),
                                 (c['kind'],c['argument'],c['proof'],c['offset']))
            if r['comparison']=='agrees':
                self.assertEqual((g['base_kind'],g['base_argument']),(r['kind'],r['argument']))
        rev=table('labour_revisions')
        self.assertEqual({(r['act'],r['physical_line']) for r in rev},
                         {(r['act'],r['physical_line']) for r in notes if r['comparison']=='different'})
        self.assertEqual([(r['article'],r['unit']) for r in rev],
                         [('1','1/64'),('26','1/4'),('30','1/6'),('57','1/1'),('60','0/3')])
        self.assertTrue(all(r['effective']=='2017-01-01' for r in rev))
        if Path('build/lines.jsonl').exists():
            with open('build/lines.jsonl') as fp:
                paths={(n,p):t for s in fp for a,n,p,t in [json.loads(s)]
                       if a=='K1500000414' and n=='204' and p.startswith('2/')}
            for r in rev:
                self.assertIn('статьи '+r['article']+' ',paths['204',r['source_unit']])
                self.assertIn('подпункт '+r['unit'].split('/')[1]+')',paths['204',r['source_unit']])
    def test_exception_grammar(self):
        from amendments import selectors,paragraphs,clean,exception,exceptions
        self.assertEqual(selectors('подпункта 5) пункта 1 и пункта 2'),[(1,5,None),(2,0,None)])
        self.assertEqual(selectors('пунктов 1 и 2, подпунктов 3) - 5) пункта 4'),
                         [(1,0,None),(2,0,None),(4,3,None),(4,4,None),(4,5,None)])
        self.assertEqual(selectors('абзацев второго и третьего подпункта 6), подпункта 11) пункта 24'),
                         [(24,6,(2,3)),(24,11,None)])
        self.assertEqual(selectors('подпункта 4) пункта 1 в части размера'),[])
        self.assertEqual(selectors('подпунктов 3) и 4)'),[])
        self.assertEqual(selectors('пунктов 7 - 4'),[])
        self.assertEqual(paragraphs('сорокового - двести двадцатого'),tuple(range(40,221)))
        self.assertEqual(paragraphs('девяностого второго - девяносто шестого'),())
        self.assertEqual(paragraphs('девяносто второго - девяносто шестого'),tuple(range(92,97)))
        self.assertIsNone(exception('пункта 1 статьи 1, который вводится в действие с 1 января 2026 года и действует до 1 января 2027 года.'))
        # A full stop must not swallow the second numbered 9).
        phrase='9) пункта 4 статьи 1, который вводится в действие с 1 января 2027 года.'
        self.assertEqual(len(list(exceptions(['за исключением:',phrase,'',phrase,'2. Приостановить:',phrase],1))),2)

    def test_address_pairing(self):
        from amendments import identify,commands,clean, target_article
        d=collections.defaultdict(list)
        a={'id':'ACT','title':'Трудовой кодекс Республики Казахстан','kind':'code'}
        d['2015-11-23'].append(a)
        title='Трудовой кодекс Республики Казахстан от 23 ноября 2015 года:'
        self.assertEqual(identify(clean(title),d),'ACT')
        self.assertEqual(identify(clean(title.replace('23','24')),d),'')
        self.assertEqual(identify(clean(title.replace('Трудовой','Другой')),d),'')
        edits=['Статья 1. Внести изменения в следующие законодательные акты:',r'1\. В '+title,
               '1) в статье 23:', '"1. Новый текст:', '2) в статье 91:', '3) конец.";',
               '2) пункт 4 статьи 87 дополнить частью второй следующего содержания:']
        self.assertEqual(commands(edits,8,d)[1][2][2],[(7,'87')])
        self.assertEqual(target_article(['##### Статья 42-1. Текст','> Подпункт 1) ...'],2),'42-1')
        d['2015-11-23'].append(a)
        self.assertEqual(identify(clean(title),d),'')

    def test_amendment_evidence(self):
        report=js('report')
        am=report['amendments']
        obs=table('overrides')
        notes=[r for r in table('notices') if r['comparison']=='qualification']
        exceptions=table('exceptions')
        edits=table('instructions')
        for name in ('overrides','exceptions','instructions','paragraphs','repeated_numbers'):
            self.assertEqual(am[name],[list(r.values()) for r in table(name)])
        self.assertEqual(len(obs),len(notes))
        stats=report['summary']['overrides']
        self.assertEqual(collections.Counter(r['match'] for r in obs),stats['labels'])
        self.assertEqual(len(exceptions),stats['exceptions'])
        self.assertEqual(sum(int(r['selectors'])>0 for r in exceptions),stats['parsed'])
        self.assertEqual({r[k] for r in obs for k in ('act','cited')},set(am['paths']))
        proofs=Path('KzLaw/Amendments.lean').read_text().splitlines()
        witness=[s for s in proofs if s.startswith('  ⟨KzLaw.Notices.batch')]
        seen=0
        for r,note in zip(obs,notes):
            self.assertEqual((r['line'],r['offset']),(note['physical_line'],note['offset']))
            self.assertTrue(all(r[k]==note[k] for k in ('act','cited','kind','argument')))
            self.assertEqual(bool(r['proof']),r['match']=='article')
            if not r['proof']:continue
            e=exceptions[int(r['exception'])]
            c=edits[int(r['instruction'])]
            self.assertEqual((e['owner'],e['kind'],e['argument']),(r['cited'],r['kind'],r['argument']))
            self.assertEqual((c['target'],c['article'],c['paragraph'],c['exception']),
                             (r['act'],r['article'],'0',r['exception']))
            self.assertTrue(0<int(c['heading'])<int(c['command'])<int(e['opening'])<=int(e['first']))
            batch,pos=divmod(seen,45)
            self.assertEqual((r['proof'],r['index']),(f'KzLaw.Amendments.checked{batch}',str(pos)))
            g,j=divmod(int(note['group_id']),60)
            self.assertIn(f'Notices.batch{g}[{j}]?, {r["line"]}, "{r["act"]}", "{r["article"]}"',witness[seen])
            seen+=1
        self.assertEqual(seen,len(witness))
        self.assertEqual(seen,2545)
        self.assertEqual({(r['act'],r['article'],r['argument'],edits[int(r['instruction'])]['command'])
                          for r in obs if r['cited']=='Z2600000295'},
                         {('K1500000414','23','2027-01-01','51'),('K2000000360','87','2027-01-01','171')})

    def test_paragraph_evidence(self):
        pairs=table('paragraphs')
        ex=table('exceptions')
        stats=js('report')['summary']['overrides']
        self.assertEqual(len({(r['owner'],r['point'],r['sub']) for r in pairs}),stats['multi'])
        self.assertEqual(collections.Counter(r['status'] for r in pairs),stats['pairs'])
        for r in pairs:
            l,h=(ex[int(r[k])] for k in ('left','right'))
            self.assertEqual(l['owner'],h['owner'])
            self.assertEqual(l['owner'],r['owner'])
            self.assertNotEqual((l['kind'],l['argument']),(h['kind'],h['argument']))
            a,b=(set(map(int,r[k].split())) for k in ('left_parts','right_parts'))
            overlap=set(map(int,r['overlap'].split()))
            self.assertEqual(overlap,a&b)
            self.assertEqual(r['status'],'unknown' if not a or not b else 'overlap' if a&b else 'disjoint')
        self.assertEqual([(r['owner'],r['overlap']) for r in pairs if r['overlap']],
                         [('Z1400000269','2 8 17'),('Z2600000259','78 136')])
        self.assertEqual([(r['sub'],r['line']) for r in table('repeated_numbers')],[('9','6859'),('9','6861')])
        for row in table('amendment_paths'):
            self.assertTrue(re.fullmatch(r'ru/[\w-]+/(?:(?:\d{4}|unknown)/)?[A-Z]\w+\.md',row['path']))

    def test_list_syntax(self):
        from rules import classify
        for lead,result in [('Покупатель вправе:','permit'),('Исполнители не вправе:','forbid'),
                            ('Не допускается:','forbid'),('4. Участники обязаны:','require'),
                            ('Работник имеет право на:','right'),('10-2. Акт должен содержать:','contents'),
                            ('К компетенции комиссии относятся:','competence'),
                            ('К основаниям относятся:','member'),
                            ('При наличии хотя бы одного из следующих условий:','someOf'),
                            ('Должны соответствовать одновременно всем следующим критериям:','every')]:
            self.assertEqual(classify(lead)[0],result)
        for t in ('Участники не обязаны:','Работник имеет право не исполнять:',
                  'Должностное лицо не должно:', 'Допускается только одно из следующих условий:',
                  'Одно из следующих решений:', 'Министерство:', 'Права работника:',
                  'Проверяющие вправе только в следующих случаях:', 'Орган обязан в случае:',
                  'Покупатель вправе, если:', 'К мерам не относятся:', 'За исключением членов, лица обязаны:'):
            self.assertIsNone(classify(t),t)

    def test_closed_run(self):
        from rules import locate,check_run
        art={'units':[['1','in-force',0],['1/1','in-force',1],['1/2','excluded',1],['1/3','in-force',1]]}
        ls=[('1',0,'1. Стороны обязаны:',1),('1/1',1,'1) первое;',2),
            ('1/2',2,'2) исключен.',3),('1/3',3,'3) третье.',4)]
        def origin(lines):
            return ({lines[0][2]:[0]},[(i*2,r[2]) for i,r in enumerate(lines,2)])
        src=origin(ls)
        self.assertEqual(check_run(art,ls,0,src)[0],[4,6,8,10])
        self.assertEqual(check_run(art,ls[:2]+ls[3:],0,src),'position')
        self.assertEqual(check_run(art,ls[:-1]+[('1/3',3,'3) третье:',4)],0,src),'unfinished')
        self.assertIsNone(locate(({ls[0][2]:[0,4]},src[1]*2),[r[2] for r in ls]))
        art['units'][-1][-1]=2
        self.assertEqual(check_run(art,ls,0,src),'nesting')
        art['units'][-1][-1]=1
        art['units'].append(['1/1','in-force',2])
        self.assertEqual(check_run(art,ls,0,src),'ambiguous-child')

    def test_list_registry(self):
        from rules import classify,digest
        groups=table('lists');items=table('list_items')
        doc=js('report')
        stats=doc['summary']['lists']
        self.assertEqual(len(groups),stats['groups'])
        self.assertEqual(len(items),stats['items'])
        self.assertEqual(len(set((r['act'],r['article'],r['index']) for r in items)),len(items))
        self.assertEqual(len({r['act'] for r in items}),stats['acts'])
        self.assertEqual(len({(r['act'],r['article']) for r in items}),stats['addresses'])
        self.assertEqual(sum(int(r['excluded']) for r in groups),stats['excluded'])
        self.assertEqual(sum(int(r['guarded']) for r in items),stats['guarded'])
        self.assertEqual(collections.Counter(r['kind'] for r in groups),stats['groupsByKind'])
        self.assertEqual(collections.Counter(r['reason'] for r in table('list_deferred')),stats['deferred'])
        cov={(r['act'],r['article'],r['index']):r['reading'] for r in table('coverage')}
        by=collections.defaultdict(list)
        for x in items:
            by[int(x['group'])].append(x)
            self.assertIn(cov[x['act'],x['article'],x['index']],('list-rule','manual-partial'))
        self.assertEqual(collections.Counter(groups[int(x['group'])]['kind'] for x in items),stats['kinds'])
        blocks={}
        for i,(g,site) in enumerate(zip(groups,doc['ruleGroups'],strict=True)):
            self.assertEqual(i,int(g['group']))
            self.assertEqual(digest(g['lead']),g['sha256'])
            self.assertEqual(classify(g['lead']),(g['kind'],g['prefix'],g['connector']))
            self.assertEqual(int(g['live']),len(by[i]))
            self.assertTrue(all(str(site[h])==g[h] for h in ('act','article','parent','line','kind','file','lead','excluded','module','offset')))
            mod=g['module']
            if mod not in blocks:
                lean=Path('KzLaw/Lists',mod+'.lean').read_text()
                self.assertIn('theorem sourced : groups.all Group.valid = true',lean)
                blocks[mod]=lean.split('\n  ⟨⟨KzLaw.Acts.')[1:]
            block=blocks[mod][int(g['offset'])]
            loc='none' if g['index']=='-1' else 'some '+g['index']
            self.assertTrue(block.startswith(f'{g["act"]}.«a{g["article"]}», "{g["parent"]}", {loc}⟩, {g["line"]}, 0x{g["sha256"]}, .{g["kind"]}, ['))
            self.assertEqual(block.count('\n    ⟨'),len(by[i]))
            prev=int(g['line'])
            for j,(x,show) in enumerate(zip(by[i],site['items'],strict=True)):
                self.assertEqual([x['path'],int(x['line']),int(x['guarded']),x['body'],int(x['index'])],show)
                self.assertEqual((x['act'],x['article']),(g['act'],g['article']))
                self.assertEqual(x['path'].split('/')[0],g['parent'] or '0')
                self.assertEqual(x['sha256'],digest(g['lead']+'\n'+x['body']))
                self.assertGreater(int(x['line']),prev);prev=int(x['line'])
                label=x['path'].split('/')[1]
                self.assertIn(f'⟨"{label}", {x["index"]}, {x["line"]}, {"true" if x["guarded"]=="1" else "false"}, 0x{x["sha256"]}⟩',block.splitlines()[j+1])
        self.assertEqual(sum(map(len,blocks.values())),len(groups))
        self.assertEqual(len(items),14451)
        self.assertEqual(len(groups),2237)

    @unittest.skipUnless(Path('build/lines.jsonl').exists(),'needs input corpus')
    def test_list_sources(self):
        tableLists=table('lists')
        wanted={int(r['parsed']):(r['act'],r['article'],r['parent'],r['lead'],int(r['index'])) for r in tableLists}
        for r in table('list_items'):
            key=int(r['parsed'])
            self.assertNotIn(key,wanted)
            first,*context=r['body'].split('\n')
            wanted[key]=(r['act'],r['article'],r['path'],first,int(r['index']))
            g=tableLists[int(r['group'])]
            for j,body in enumerate(context,1):
                self.assertNotIn(key+j,wanted)
                wanted[key+j]=(r['act'],r['article'],g['parent'],body,int(g['index']))
        indices=json.loads(Path('build/indices.json').read_text())
        with open('build/lines.jsonl') as f:
            for i,line in enumerate(f,1):
                if i in wanted:self.assertEqual((*json.loads(line),indices[i-1]),wanted.pop(i))
        self.assertFalse(wanted)

    def test_tables_from_lean(self):
        from itertools import product
        d=js('report');t=d['transitions']
        self.assertEqual(t,json.loads(Path('results/transitions.json').read_text()))
        facts=('missing','yes','no')
        for k,g,a in product(d['summary']['lists']['kinds'],facts,facts):
            got=t['item']['/'.join([k,g,a])]
            if g=='missing':self.assertEqual(got,'pending')
            if g=='no':self.assertEqual(got,'outside')
            self.assertEqual(got=='breach',g=='yes' and (k,a) in [('require','no'),('forbid','yes')])
            if g=='yes' and k in ('right','permit','exemption'):
                self.assertEqual(got,{'right':'claim','permit':'permitted','exemption':'exempt'}[k])
        for kind in ('every','someOf'):
            def combine(a,b):return t['fold']['/'.join((kind,a,b))]
            for xs in product(facts,repeat=4):
                first='yes' if kind=='someOf' else 'no'
                last='no' if kind=='someOf' else 'yes'
                expected=first if first in xs else 'missing' if 'missing' in xs else last
                self.assertEqual(combine(combine(combine(xs[0],xs[1]),xs[2]),xs[3]),expected)
                self.assertEqual(combine(xs[0],combine(xs[1],combine(xs[2],xs[3]))),expected)
        self.assertEqual(t['limits'],[4325,1557000,1297500])
        self.assertEqual(t['annual']['none/confirmedSpecial/false/true'],['true','yes','overlap'])
        self.assertEqual(t['annual']['none/uncertain/false/true'],['true','missing','needsReview'])
        self.assertEqual(t['annual']['temporary/other/false/false'][0],'false')
        self.assertEqual(t['annual']['permanent/other/false/false'][0],'true')
        for staff,ok,high in product(['none','temporary','permanent'],['true','false'],['true','false']):
            self.assertEqual(t['month']['/'.join([staff,ok,high])]=='true',staff=='none' and ok=='true' and high=='false')
        self.assertEqual(table('business_sources'),d['business'])
        for name,v in [('annual',360),('month',300),('rate',0),('agent',15),('individual',25)]:
            self.assertEqual([(r['lang'],int(r['value'])) for r in d['business'] if r['key']==name],[('ru',v),('kk',v)])

    def test_expression_boundaries(self):
        from conditions import qualifier,classify
        from status_words import GONE,FOOT_UNIT
        for s in ('7) (исключен - N 72 от 08.07.2005 г.)','3) - 5) исключены Законом',
                  '3) — 5-1) утратили силу','2. ИсключенаЗаконом РК','4. (исключён)'):
            self.assertTrue(FOOT_UNIT.match(s))
        for s in ('исключение из правила','исключения по тексту','приостановление','за исключением'):
            self.assertIsNone(GONE.match(s))
        self.assertEqual(classify('1. В акте проверки указываются:',''),'field')
        self.assertEqual(classify('Правительство Республики Казахстан:',''),'functionOf')
        for s in ['В акте могут указываться:', 'В акте не указываются:', 'Правительство вправе:',
                  'В случаях, если:', 'В акте, за исключением справки, указываются:']:
            self.assertIsNone(classify(s,''))
        for t in ['4) выполнить действие, если дата наступила, либо выбрать иное;',
                  '1) сделать, если применимо, кроме случаев отказа;',
                  '2) действие в порядке, установленном законом;',
                  '7) если требуется, направить акт;', '2) прерванная фраза, кроме случая:']:
            self.assertIsNone(qualifier(t))
        for t,s in [('1) подать документ, если есть заявление;','onlyIf'),
                    ('3) при наличии согласия – перечислить сумму.','onlyIf'),
                    ('7) предоставить сведения, за исключением приложений;','unless')]:
            q=qualifier(t)
            self.assertEqual(q['sign'],s)
            self.assertEqual(t[q['first']:q['stop']],q['words'])
        self.assertEqual(table('faults')[40]['verdict'],'excluded')
        self.assertEqual(table('faults')[40]['cited_unit'],'1/7')

    def test_second_pass(self):
        from conditions import classify,qualifier,digest
        from status_words import FOOT_UNIT
        doc=js('report')
        groups=table('relations');items=table('relation_items');tests=table('conditions')
        stats=doc['summary']['conditions']
        self.assertEqual([len(groups),len(items),len(tests),len(table('remaining_lists'))],[3291,20409,322,7650])
        self.assertEqual(stats['items'],len(items))
        self.assertEqual(stats['signs'],collections.Counter(r['sign'] for r in tests))
        self.assertEqual(stats['kinds'],collections.Counter(groups[int(x['group'])]['kind'] for x in items))
        original={r['parsed'] for r in table('list_deferred')}
        used={r['parsed'] for r in groups}
        left={r['parsed'] for r in table('remaining_lists')}
        self.assertFalse(used&left)
        self.assertEqual(used|left,original)
        old=table('list_items')
        identity=lambda x:(x['act'],x['article'],x['index'])
        cov={identity(x):x['reading'] for x in table('coverage') if x['index']!='-1'}
        self.assertEqual(len(set(map(identity,items+old))),len(items+old))
        bygroup=collections.defaultdict(list)
        for x in items:
            bygroup[int(x['group'])].append(x)
            self.assertIn(cov[identity(x)],['manual-partial','relation'])
        for i,(g,shown) in enumerate(zip(groups,doc['relations'],strict=True)):
            self.assertEqual(classify(g['lead'],g['heading']),g['kind'])
            self.assertEqual(g['sha256'],digest(g['lead']))
            self.assertEqual(shown['lead'],g['lead'])
            self.assertEqual(len(bygroup[i]),int(g['live']))
            self.assertEqual((shown['module'],shown['offset']),(g['module'],int(g['offset'])))
            line=int(g['line'])
            for x,a in zip(bygroup[i],shown['items'],strict=True):
                self.assertEqual(x['sha256'],digest(g['lead']+'\n'+x['body']))
                self.assertEqual([x['path'],int(x['line']),int(x['guarded']),x['body'],int(x['index'])],a)
                self.assertTrue(a[0].startswith((g['parent'] or '0')+'/'))
                self.assertGreater(a[1],line)
                line=a[1]
        for x in old+items:self.assertIsNone(FOOT_UNIT.match(x['body']))
        self.assertEqual(len(tests),sum(map(len,doc['qualifications'].values())))
        for x in tests:
            first=x['origin']=='lists'
            seq=doc['ruleGroups'] if first else doc['relations']
            i=int(x['group']);group=seq[i]
            t=group['items'][int(x['child'])]
            q=qualifier(t[3])
            self.assertEqual(x['sha256'],digest(group['lead']+'\n'+t[3]))
            self.assertEqual((x['act'],x['article'],x['path']),(group['act'],group['article'],t[0]))
            for k,v in q.items():self.assertEqual(x[k],str(v))
            z=str(i if first else i+len(doc['ruleGroups']))
            self.assertEqual(doc['qualifications'][z][x['child']],[x['sign'],x['words']])
        self.assertEqual(doc['summary']['coverage']['unmodelled'],25060)
        self.assertEqual(sum(doc['summary']['coverage'].values()),148713)

    def test_decisions(self):
        from itertools import product
        d=js('report');out=d['decisions']
        self.assertEqual(out,json.loads(Path('results/decisions.json').read_text()))
        facts=['missing','yes','no']
        for sign,r,v in product(['onlyIf','unless'],facts,facts):
            y='yes' if sign=='onlyIf' else 'no'
            expected='no' if r=='no' or v not in [y,'missing'] else 'missing' if 'missing' in [r,v] else 'yes'
            self.assertEqual(out['test']['/'.join([sign,r,v])],expected)
        for k,r,o in product(d['summary']['conditions']['kinds'],facts,facts):
            answer=out['related']['/'.join([k,r,o])]
            if r!='yes':self.assertEqual(answer,'pending' if r=='missing' else 'outside')
            self.assertEqual(answer=='absent',k in ['field','attachment'] and r=='yes' and o=='no')
            self.assertEqual(answer=='attributed',k=='functionOf' and r=='yes')

    def test_passenger(self):
        from itertools import product
        d=js('report');out=d['decisions']
        self.assertEqual(d['passenger'],table('passenger_sources'))
        self.assertEqual([[r[k] if k not in ['first','last'] else int(r[k]) for k in r] for r in d['passenger']],
                         json.loads(Path('tools/passenger_hashes.json').read_text()))
        self.assertEqual([len(out[t]) for t in ['travel','rule']],[380,152])
        for age,seat,slot in product(range(19),[True,False],[True,False]):
            key=f'/{age}/{seat}/{slot}'.lower()
            for vehicle in ['train','ship','river','plane','bus']:
                young=2 if vehicle=='plane' else 7
                general=[age<young and not seat and slot,young<=age<15]
                sector=general.copy()
                if vehicle=='plane':sector=[None,None]
                if vehicle=='train':sector[1]=sector[1] and seat
                if vehicle=='bus':sector[1]=sector[1] or (seat and age<15)
                self.assertEqual(out['travel'][vehicle+key],general+sector)
            for limit in ['throughSeven','underSeven']:
                q=age<=7 if limit=='throughSeven' else age<7
                self.assertEqual(out['rule'][limit+key],[q and not seat and slot,q and (seat or not slot),7<=age<15,age>=15])
        self.assertEqual([k for k,v in out['rule'].items() if v[0] and v[2]],['throughSeven/7/false/true'])

    def test_sibling_words(self):
        d=js('report')
        self.assertEqual(d['siblings'],table('siblings'))
        self.assertEqual(d['siblingCounts'],dict(rows=76933,pairs=3))
        for i in range(3):
            data=[x for x in d['siblings'] if x['pair']==str(i)]
            ru,kk,lex=([r for r in data if r['source']==s] for s in ['ru','kk','lex'])
            self.assertEqual([len(ru),len(kk),len(lex)],[2,1 if i==2 else 2,2])
            self.assertNotEqual(ru[0]['index'],ru[1]['index'])
            self.assertEqual(ru[0]['label']==ru[1]['label'],i==2)
            self.assertEqual(len({r['body'] for r in ru+lex}),1)
            self.assertEqual(len({r['body'] for r in kk}),2 if i==1 else 1)
            for x in data:self.assertEqual(x['sha256'],hashlib.sha256(x['body'].encode()).hexdigest())

    @unittest.skipUnless(Path('build/indices.json').exists(),'needs input corpus')
    def test_new_positions(self):
        from siblings import scan
        from conditions import digest
        count,matches=scan()
        self.assertEqual((count,len(matches)),(76933,3))
        wanted={}
        groups=table('relations')
        for x in groups+table('relation_items'):
            body=x.get('body',x.get('lead')).split('\n')
            key=int(x['parsed'])
            self.assertNotIn(key,wanted)
            wanted[key]=[x['act'],x['article'],x.get('path',x.get('parent')),body[0],int(x['index'])]
            g=groups[int(x['group'])]
            for j,t in enumerate(body[1:],1):
                self.assertNotIn(key+j,wanted)
                wanted[key+j]=[x['act'],x['article'],g['parent'],t,int(g['index'])]
        with open('build/lines.jsonl') as fp:
            for line,(t,i) in enumerate(zip(fp,json.loads(Path('build/indices.json').read_text()),strict=True),1):
                if line in wanted:self.assertEqual(wanted.pop(line),json.loads(t)+[i])
        self.assertFalse(wanted)

    def test_atlas_vectors(self):
        from atlas import TAGS,sections,pack
        d=js('report');catalog=table('atlas');view=d['atlas'];heads=js('articles')
        codes,stats=sections()
        self.assertEqual(d['tags'],TAGS)
        self.assertEqual(len(catalog),313)
        self.assertEqual(set(view),set(heads))
        self.assertEqual(set(codes),set(view))
        self.assertEqual(sum(int(x['positions']) for x in catalog),148713)
        self.assertEqual(sum(int(x['positions'])==0 for x in catalog),9)
        files={}
        for r in catalog:
            a=r['act'];mod,arts=view[a]
            self.assertEqual(mod,r['module'])
            self.assertEqual(int(r['articles']),len(arts))
            self.assertEqual(stats[a],d['direct'].get(a,{}))
            self.assertEqual([stats[a][x] for x in TAGS],[int(r[x]) for x in TAGS])
            if mod not in files:
                files[mod]=Path('KzLaw/Coverage',mod+'.lean').read_text()
            src=files[mod]
            self.assertIn('theorem '+r['theorem']+' : check KzLaw.Acts.'+a+'.act.arts rows_'+a+' = true',src)
            nums=src.split('def rows_'+a+' : List Nat := [',1)[-1].split(']',1)[0]
            for row,data,words,hexCode in zip(codes[a],arts,heads[a],nums.split(','),strict=True):
                n,paths,digits=row
                self.assertEqual(data,[n,' '.join(paths),''.join(digits)])
                self.assertEqual(words[0],n)
                self.assertEqual(data[1].split(),paths)
                self.assertEqual(len(paths),len(digits))
                code=int(hexCode,16)
                self.assertEqual(code,pack(digits))
                self.assertEqual(hex(code)[2:],'f'+data[2][::-1])
        self.assertEqual(sum(1 for k in stats if stats[k]['manual-partial']),sum(1 for r in catalog if int(r['manual-partial'])))

    def test_secondary(self):
        from sources import MARK
        d=js('report')
        rs=table('source_index');catalog={r['id']:r for r in table('catalog')}
        self.assertEqual(len(rs),len(d['sources']))
        self.assertEqual(len(rs),3778)
        self.assertEqual(d['sourceCounts'],json.loads(Path('results/source_counts.json').read_text()))
        self.assertEqual(collections.Counter(x['state'] for x in rs),d['sourceCounts']['states'])
        self.assertEqual(sum(bool(x['file']) for x in rs),3771)
        self.assertEqual(sum(x['state']=='checkStatus' for x in rs),9)
        self.assertEqual(sum(bool(x['file']) and x['act'] in catalog for x in rs),2927)
        self.assertEqual({x['act'] for x in rs if x['state']!='secondaryOnly'},set(catalog))
        for x in rs:
            k=x['act'];s=x['state']
            self.assertEqual(d['sources'][k],[x[v] for v in ['state','otherTitle','marked','file','articles']])
            if x['file']:
                self.assertRegex(x['sha256'],'^[a-f0-9]{64}$')
                self.assertTrue(x['file'].endswith('README.md'))
                self.assertNotIn('..',Path(x['file']).parts)
            if x['marked']:self.assertRegex(x['marked'],MARK)
            self.assertEqual(s=='checkStatus',bool(x['marked']) and x['scope']=='in-force')
            self.assertEqual(k not in catalog,s=='secondaryOnly')
            if s=='secondaryOnly':self.assertEqual(int(x['articles']),len(d['extra'].get(k,[])))
        self.assertTrue(d['sources']['Z010000242_'][2].endswith('до 01.07.2028.'))
        self.assertIn('01.01.2027',d['sources']['Z950002444_'][2])

    def test_secondary_files(self):
        d=js('report');rows=table('extra_articles')
        names=set();offset=collections.Counter()
        self.assertEqual(len(rows),28019)
        self.assertEqual(sum(map(len,d['extra'].values())),len(rows))
        modules=Path('KzLaw/Additional')
        entries=[]
        for file in sorted(modules.glob('X*.lean'),key=lambda f:int(f.stem[1:])):
            text=file.read_text()
            entries.extend(re.findall(r'⟨"([\d-]+)", 0x([0-9a-f]{64})⟩',text))
        for r,entry in zip(rows,entries,strict=True):
            k,n=r['act'],r['article']
            self.assertEqual(d['sources'][k][0],'secondaryOnly')
            self.assertNotIn((k,n),names)
            names.add((k,n))
            self.assertEqual((n,r['sha256']),entry)
            num,rel=d['extra'][k][offset[k]];offset[k]+=1
            self.assertEqual(num,n)
            self.assertEqual(d['sources'][k][3].removesuffix('README.md')+rel,r['file'])
            self.assertNotIn('..',Path(rel).parts)
        self.assertEqual(offset['Z2600000296'],43)
        self.assertEqual(offset['Z2600000300'],22)
        self.assertEqual(len(offset),672)

    def test_turnover(self):
        d=js('report')
        self.assertEqual(table('succession'),d['changes'])
        self.assertEqual(len(d['changes']),5)
        self.assertEqual(len(set(r['new'] for r in d['changes'])),4)
        self.assertEqual(table('construction_sources'),d['construction'])
        pins=json.loads(Path('tools/transition_hashes.json').read_text())
        self.assertEqual([{**x,'first':int(x['first']),'last':int(x['last'])} for x in d['construction']],pins)
        src=Path('KzLaw/Additional.lean').read_text()
        for t in d['changes']:
            self.assertEqual(t['day'],'2026-07-01')
            self.assertIn('0x'+t['sha256'],src)
            self.assertIn('0x'+t['oldHash'],src)
            self.assertEqual(d['sources'][t['old']][3],t['oldFile'])
            self.assertTrue(d['sources'][t['old']][2])
            self.assertIn(t['old'],d['sources'])
            self.assertIn(t['new'],d['sources'])
            self.assertNotEqual(t['old'],t['new'])

    def test_mirror_snapshot(self):
        from compare_mirror import BASE
        rows=table('mirror_index')
        self.assertEqual(len(rows),402)
        local={r['act']:r['state'] for r in table('source_index')}
        self.assertEqual(sum(r['key'] not in local for r in rows),10)
        self.assertEqual(len(set(r['key'] for r in rows)),402)
        for r in rows:
            self.assertEqual(r['match'],local.get(r['key'],'unmatched'))
            self.assertTrue(r['url'].startswith(BASE))
            if r['key'] not in local:self.assertIn(r['key'][0],'UV')
        evidence=table('mirror_witnesses')
        self.assertEqual(len(evidence),8)
        expected={(r['act'],r['article'],r['label'],r['source'],r['sha256'])
                  for r in table('siblings') if r['pair']!='2' and r['source']!='lex'}
        self.assertEqual(expected,{(r['key'],r['article'],r['label'],r['language'],r['bodyHash']) for r in evidence})
        for r in evidence:self.assertTrue(r['url'].startswith(BASE))

    def test_clause_boundaries(self):
        from clauses import dissect,compare,keys
        examples=[
         ('1. Покупатель вправе получить чек.',('may','plain')),
         ('1. Покупатель не вправе получить чек.',('ban','plain')),
         ('1. Если поступил запрос, продавец обязан выдать документ.',('duty','given')),
         ('1. Удержание не допускается, кроме предусмотренных случаев.',('ban','unless')),
         ('1. Правило не применяется к спору, если срок истек.',('notApplies','given')),
         ('1. Правило не применяется, если срок истек.',None),
         ('1. Выдача не подлежит регистрации.',('notSubjectTo','plain')),
         ('1. При обращении лица (заявителя, представителя) орган обязан выдать ответ.',None),
         ('1. Покупатель не обязан оплачивать доставку.',None),
         ('1. Покупатель вправе не оплачивать доставку.',None),
         ('1. Покупатель должен получить чек и вправе отказаться.',None),
         ('1. Покупатель обязан уплатить сумму. Срок указан отдельно.',None),
         ('1. Если истек срок, документ не применяется, кроме двух случаев.',None),
         ('1. Потребитель вправе:',None)]
        pairs=[]
        for s,expected in examples:
            actual=dissect(s,'1')
            if not expected:self.assertIsInstance(actual,str);continue
            self.assertEqual(actual[:2],expected)
            k,sign,start,first,end,stop,u,v=actual
            pairs.append(dict(kind=k,start=start,first=first,end=end,stop=stop,body=s))
        self.assertEqual(keys(pairs[0]),('покупатель','получить чек'))
        self.assertEqual(list(compare(pairs)),[(0,1)])

    def test_clause_registry(self):
        from clauses import dissect,digest,compare
        d=js('report');rs=table('clauses');stats=d['clauseCounts']
        self.assertEqual(stats,json.loads(Path('results/clauses.json').read_text()))
        self.assertEqual((len(rs),len({r['act'] for r in rs})),(6675,284))
        self.assertEqual(sum(r['index']!='-1' for r in rs),6363)
        self.assertEqual(collections.Counter(r['kind'] for r in rs),stats['kinds'])
        self.assertEqual(collections.Counter(r['sign'] for r in rs),stats['guards'])
        self.assertEqual(collections.Counter(r['reason'] for r in table('clause_skips')),stats['rejected'])
        cov={(r['act'],r['article'],r['index']):r['reading'] for r in table('coverage')}
        seen=set();lean={};normalized=[]
        for i,(r,v) in enumerate(zip(rs,d['clauses'],strict=True)):
            a,n,p,k,ln,kind,sign,start,first,end,stop,u,z,t,mod,off=v
            key=a,n,str(k)
            self.assertNotIn(key,seen);seen.add(key)
            self.assertIn(cov[key],['clause','manual-partial'])
            self.assertEqual(d['clauseFiles'][a],r['file'])
            self.assertEqual([str(x) for x in v],[r[q] for q in 'act article path index line kind sign start first end stop u v body module offset'.split()])
            self.assertEqual(digest(t),r['sha256'])
            self.assertEqual(dissect(t,p),(kind,sign,start,first,end,stop,u,z))
            self.assertEqual((mod,off),('C'+str(i//120),i%120))
            self.assertEqual((u,z)==(0,0),sign=='plain')
            if mod not in lean:
                s=Path('KzLaw/Clauses',mod+'.lean').read_text()
                lean[mod]=[x.strip().rstrip(',]') for x in s.splitlines() if x.startswith('  ⟨⟨')]
            idx='none' if k<0 else 'some '+str(k)
            self.assertEqual(lean[mod][off],f'⟨⟨KzLaw.Acts.{a}.«a{n}», "{p}", {idx}⟩, {ln}, 0x{digest(t)}, .{kind}, .{sign}, {len(t)}, {start}, {first}, {end}, {stop}, {u}, {z}⟩')
            normalized.append(dict(kind=kind,start=start,first=first,end=end,stop=stop,body=t))
        self.assertEqual(len(seen),len(rs))
        self.assertEqual({k for k in seen if cov[k]=='clause'},{k for k in cov if cov[k]=='clause'})
        self.assertEqual(list(compare(normalized)),[])
        self.assertEqual(table('clause_pairs'),[])
        self.assertEqual(d['summary']['coverage']['clause'],6309)

    @unittest.skipUnless(Path('build/lines.jsonl').exists(),'needs input corpus')
    def test_clause_occurrences(self):
        rows={int(r['parsed']):r for r in table('clauses')}
        indices=json.loads(Path('build/indices.json').read_text())
        seen=collections.Counter()
        with open('build/lines.jsonl') as f:
            for line,s in enumerate(f,1):
                a,n,p,t=json.loads(s)
                k=indices[line-1];seen[a,n,k]+=1
                if line in rows:
                    r=rows[line]
                    self.assertEqual((a,n,p,k,t),(r['act'],r['article'],r['path'],int(r['index']),r['body']))
        self.assertTrue(all(seen[r['act'],r['article'],int(r['index'])]==1 for r in rows.values()))

    def test_clause_truth(self):
        from itertools import product
        d=js('report');tt=d['exchange']['clause']
        self.assertEqual(len(tt),1134)
        fs=('no','yes','missing')
        for k,t,r,c,x in product(d['clauseCounts']['kinds'],('plain','given','unless'),fs,fs,fs):
            blocked=r=='no' or (t,c) in [('given','no'),('unless','yes')]
            pending=r=='missing' or (t!='plain' and c=='missing')
            if blocked:out='outside'
            elif pending:out='pending'
            elif k in ['ban','duty'] and x!='missing':out='breach' if (k=='ban')==(x=='yes') else 'satisfied'
            else:out={'may':'allowed','claim':'entitled','admit':'admissible'}.get(k,k)
            self.assertEqual(tt['/'.join([k,t,r,c,x])],out)

    def test_exchange(self):
        from datetime import date,timedelta
        from itertools import product
        d=js('report');e=d['exchange'];facts=['yes','no','missing']
        self.assertEqual(e,json.loads(Path('results/exchange.json').read_text()))
        self.assertEqual(date(2026,6,20)+timedelta(days=61),date(2026,8,20))
        self.assertEqual(d['exchangeSources'],table('exchange_sources'))
        self.assertEqual([[str(x) for x in row] for row in json.loads(Path('tools/exchange_hashes.json').read_text())],
                         [list(r.values()) for r in table('exchange_sources')])
        self.assertEqual(len(table('exchange_sources')),18)
        self.assertEqual(sum(map(len,e.values())),2954)
        for i in range(128):self.assertEqual(e['state'][str(i)],'yes' if i==127 else 'no')
        for k,v in e['kind'].items():
            productType,era,verified=k.split('/')
            expect='yes' if productType=='ordinary' else 'no'
            if productType=='phone' and era=='true':expect={'yes':'no','no':'yes','missing':'missing'}[verified]
            self.assertEqual(v,expect)
        for k,v in e['proof'].items():
            doc,sale=k.split('/')
            self.assertEqual(v,{'present':'yes','other':'missing'}.get(doc,sale))
        for xs in product(facts,repeat=4):
            self.assertEqual(e['base']['/'.join(xs)],'no' if 'no' in xs else 'missing' if 'missing' in xs else 'yes')
        for b,s in product(facts,repeat=2):
            self.assertEqual(e['refund'][b+'/'+s],'no' if b=='no' or s=='yes' else b if s=='no' else 'missing')
        for b,x,y in product(facts,['true','false'],['true','false']):
            self.assertEqual(e['read']['/'.join([b,x,y])],[b if x=='true' else 'no',b if x==y=='true' else 'no',b if y=='true' else 'no'])
        for n,shift,d in product([14,21,30],range(4),range(64)):
            self.assertEqual(e['clock'][f'{n}/{shift}/{d}'],[str(0<d<=n+shift).lower(),str(n+shift)])
        for q,shift,d in product(facts,range(4),range(64)):
            self.assertEqual(e['exceptional'][f'{q}/{shift}/{d}'],q if 0<d<=30+shift else 'no')
        for lag in range(45):
            split=[day for day in range(lag+1,64) if e['clock'][f'14/0/{day-lag}'][0]=='true' and e['clock'][f'14/0/{day}'][0]=='false']
            self.assertEqual(len(split),min(lag,14))

    def test_interval_grammar(self):
        from deadlines import extract
        examples=[
          ('в течение трёх рабочих дней со дня регистрации','work',3,'upper','fromDay'),
          ('не позднее чем за двадцать один календарный день до даты торгов','calendar',21,'noticeMin','prior'),
          ('не ранее чем за один месяц до истечения срока','months',1,'noticeMax','prior'),
          ('не ранее трех суток с момента вручения','daily',3,'lower','fromMoment'),
          ('в течение года после передачи','years',1,'upper','after'),
          ('в срок не позднее 15 рабочих дней с даты регистрации','work',15,'upper','fromDate'),
          ('в течение пяти рабочих дней со дня, следующего за днем получения','work',5,'upper','next'),
          ('не позднее дня, следующего за днем принятия','days',1,'upper','next'),
          ('составляет пятнадцать рабочих дней со дня регистрации','work',15,'length','fromDay'),
          ('не менее ста восьмидесяти календарных дней с момента начала','calendar',180,'lower','fromMoment')]
        for t,*xs in examples:
            [r]=list(extract(t))
            self.assertEqual(list(r[3:]),xs)
            self.assertTrue(r[0]<r[1]<r[2]<len(t))
        for s in ['в течение 0 дней со дня уведомления','в течение 20 рабочих дней',
                  'в течение тридцати рабочих дней со дня:', 'не чаще трех дней с момента отправки',
                  'не позднее 25 числа месяца, следующего за отчетным',
                  'не позднее чем за три дня со дня регистрации',
                  'не менее двух раз в течение недели до наступления',
                  'не позднее 2026 года со дня подписания']:
            self.assertEqual(list(extract(s)),[],s)
        s='не позднее пятнадцати суток с момента поступления, но не ранее трех суток с момента вручения'
        self.assertEqual([r[4:6] for r in extract(s)],[(15,'upper'),(3,'lower')])

    def test_interval_links(self):
        from deadlines import extract,digest
        d=js('report');rows=table('deadlines');stats=d['windows'];matches=table('time_matches')
        self.assertEqual(stats,json.loads(Path('results/deadlines.json').read_text()))
        self.assertEqual(d['clockSources'],json.loads(Path('results/time_matches.json').read_text()))
        self.assertEqual(len(rows),4157)
        self.assertEqual(len(set(x['act'] for x in rows)),239)
        self.assertEqual(len({(x['act'],x['article']) for x in rows}),2258)
        self.assertEqual(len({x['parsed'] for x in rows}),4050)
        self.assertEqual(collections.Counter(x['reason'] for x in table('time_skips')),stats['skipped'])
        for key in ['scale','anchor','relation']:self.assertEqual(collections.Counter(x[key] for x in rows),stats[key])
        self.assertEqual(collections.Counter(x['status'] for x in matches),d['clockSources']['cases'])
        coverage={(x['act'],x['article'],x['index']):x['reading'] for x in table('coverage')}
        lean={};seen=set();positions=set()
        for i,(r,x,m) in enumerate(zip(rows,d['intervals'],matches,strict=True)):
            a,n,p,k,line,start,stop,event,scale,qty,rel,anchor,body,mod,off,status,file,at=x
            self.assertEqual(list(map(str,x[:15])),[r[y] for y in
                'act article path index line start stop event scale qty relation anchor body module offset'.split()])
            self.assertEqual(d['windowFiles'][a],r['file'])
            self.assertEqual(digest(body),r['sha256'])
            self.assertEqual((i,a,n,p,digest(body)),(int(m['row']),m['act'],m['article'],m['path'],m['sha256']))
            self.assertEqual((status,file,at),(m['status'],m['file'],int(m['line'] or 0)))
            if file:
                self.assertIn(status,('preamble','article'))
                self.assertEqual((m['sections'],m['hits']),('1','1'))
                self.assertTrue(file.startswith(d['sources'][a][3].removesuffix('README.md')))
                self.assertGreater(at,0)
            else:self.assertNotIn(status,('preamble','article'))
            key=(a,n,str(k))
            positions.add(key)
            self.assertIn(coverage[key],['manual-partial','list-rule','relation','clause','time-window'])
            self.assertNotIn((key,line,start),seen);seen.add((key,line,start))
            self.assertIn((start,stop,event,scale,qty,rel,anchor),list(extract(body)))
            self.assertEqual((mod,off),('T'+str(i//120),i%120))
            if mod not in lean:
                s=Path('KzLaw/Deadlines',mod+'.lean').read_text()
                lean[mod]=[v.strip().rstrip(',]') for v in s.splitlines() if v.startswith('  ⟨⟨')]
            idx='none' if k<0 else 'some '+str(k)
            self.assertEqual(lean[mod][off],f'⟨⟨KzLaw.Acts.{a}.«a{n}», "{p}", {idx}⟩, {line}, 0x{digest(body)}, {len(body)}, {start}, {stop}, {event}, ⟨.{scale}, {qty}, .{rel}, .{anchor}⟩⟩')
        self.assertEqual(len(positions),3617)
        self.assertEqual(sum(k[2]!='-1' for k in positions),3518)
        openings={(r['act'],r['article'],r['index']) for r in table('starts')}
        self.assertEqual([i for i in coverage if coverage[i]=='time-window' and i not in positions|openings],[])
        self.assertEqual(d['summary']['coverage']['time-window'],3127)
        self.assertEqual(d['summary']['coverage']['manual-partial'],1538)
        self.assertEqual([int(rows[i]['parsed']) for i in [177,178,179,1167,1168,1178,1179,1180,1315,1316]],
                         [11568,11577,11577,42007,42008,42098,42100,42100,47694,47694])

    @unittest.skipUnless(Path('build/lines.jsonl').exists(),'needs input corpus')
    def test_interval_positions(self):
        indices=json.loads(Path('build/indices.json').read_text())
        by=collections.defaultdict(list)
        for r in table('deadlines'):by[int(r['parsed'])].append(r)
        with open('build/lines.jsonl') as f:
            for i,line in enumerate(f,1):
                if i not in by:continue
                for r in by.pop(i):
                    self.assertEqual(json.loads(line),[r['act'],r['article'],r['path'],r['body']])
                    self.assertEqual(indices[i-1],int(r['index']))
        self.assertFalse(by)

    def test_preambles(self):
        d=js('report');index=d['embedded'];rows=table('preamble_headers');stats=d['clockSources']
        self.assertEqual((len(index),len(rows)),(109,8175))
        self.assertEqual(stats['scopes'],collections.Counter(r['scope'] for r in rows))
        self.assertEqual(sum(int(r['occurrences'])==1 for r in rows),5364)
        coordinates={}
        for a,items in index.items():
            times=collections.Counter(x[0] for x in items)
            prev=0
            for n,lo,hi,count in items:
                self.assertTrue(0<lo<=hi)
                if prev:self.assertEqual(lo,prev+1)
                prev=hi
                self.assertEqual(count,times[n])
                coordinates[a,lo]=[n,hi,count]
        self.assertEqual(len(coordinates),len(rows))
        for r in rows:
            self.assertEqual(coordinates[r['act'],int(r['first'])],[r['article'],int(r['last']),int(r['occurrences'])])
            self.assertEqual(r['file'],d['sources'][r['act']][3].replace('README.md','преамбула.md'))
        self.assertEqual(coordinates['K1400000231',3602][0],'411')

    def test_time_semantics(self):
        from datetime import date,timedelta
        import calendar
        d=js('report');m=d['timing']
        self.assertEqual(m,json.loads(Path('results/time_cases.json').read_text()))
        self.assertEqual(d['timeEvidence'],table('time_sources'))
        self.assertEqual(len(d['timeEvidence']),24)
        self.assertEqual([[str(v) for v in r] for r in json.loads(Path('tools/time_hashes.json').read_text())],
                         [list(r.values()) for r in d['timeEvidence']])
        self.assertEqual(sum(map(len,m.values())),2012)
        def work(day,start,count):
            return [i for i in range(start,100) if (day+i)%7<5][count-1]
        for key,ans in m['day'].items():
            wd,b,r,n=key.split('/')
            first=int(b!='constitutionalEvent' and (r=='three' or (r=='ruTwo' and b=='date')))
            self.assertEqual(int(m['first'][b+'/'+r]),first)
            self.assertEqual(int(ans),work(int(wd),first+int(n)-1,1))
        for key,ans in m['work'].items():
            wd,n,start=map(int,key.split('/'))
            self.assertEqual(int(ans),work(wd,start,n))
        for key,ans in m['admin'].items():
            wd,late,via=key.split('/');wd=int(wd)
            reg=work(wd,int(late=='true'),1)
            due=work(wd,1 if via=='true' else reg+1,15)
            self.assertEqual(list(map(int,ans)),[reg,due,work(wd,1,3)])
        for key,ans in m['court'].items():
            lag,full,lo,hi=key.split('/')
            a=int(lag)+3+int(full=='true')+int(lo);b=15+int(hi)
            self.assertEqual(ans,[str(a),str(b),str(a<=b).lower()])
        for key,ans in m['eco'].items():
            p,v=map(int,key.split('/'))
            self.assertEqual(ans=='true',p<=5 and v>=30)
        for key,ans in m['cmp'].items():
            rel,v=key.split('/');v=int(v)
            self.assertEqual(ans=='true',dict(length=v==1,upper=v<=1,lower=v>=1,noticeMin=v>=1,noticeMax=v<=1)[rel])
        for key,ans in m['move'].items():
            y,mo,d,n=map(int,key.split('/'))
            target=date(y,mo,1)
            for _ in range(n):target=(target+timedelta(days=32)).replace(day=1)
            target=target.replace(day=min(d,calendar.monthrange(target.year,target.month)[1]))
            self.assertEqual(date(*map(int,ans)),target)

    def test_revised_times(self):
        from deadlines import extract
        from rules import digest
        from datetime import date,datetime,timedelta
        edits=table('revised_times')
        self.assertEqual(js('report')['edits'],edits)
        pinned=json.loads(Path('tools/revised_time_hashes.json').read_text())
        self.assertEqual(edits,[{k:str(v) for k,v in item.items()} for item in pinned])
        self.assertEqual([int(e['row']) for e in edits],[3118,3286,3408])
        rows=table('deadlines')
        matches=table('time_matches')
        manual={(r['act'],r['article'],r['path']) for r in table('coverage')
                if r['reading']=='manual-partial'}
        for e in edits:
            i=int(e['row'])
            r=rows[i]
            key=tuple(e[k] for k in ('act','article','path'))
            self.assertIn(key,manual)
            self.assertEqual(key,tuple(r[k] for k in ('act','article','path')))
            self.assertEqual(matches[i]['status'],'noExactLine')
            self.assertEqual(digest(r['body']),e['old'])
            self.assertEqual(r['body'].count(e['before']),1)
            self.assertEqual(re.findall('"([^"]+)"',e['words']),[e['before'],e['after']])
            new=r['body'].replace(e['before'],e['after'],1)
            self.assertEqual(digest(new),e['new'])
            self.assertNotEqual(e['old'],e['new'])
            self.assertEqual([(u,n,rel,anchor) for a,b,t,u,n,rel,anchor in extract(new)
                              if a==int(r['start'])],
                             [(e['newScale'],int(e['newCount']),r['relation'],r['anchor'])])
            published=datetime.strptime(e['published'],'%d.%m.%Y').date()
            if i==3118:
                self.assertIn('составляет шесть месяцев со дня, когда',new)
                self.assertIn('но не позднее чем через три года',new)
                self.assertEqual(new.split('В случае предъявления')[1],
                                 r['body'].split('В случае предъявления')[1])
                end=published.replace(month=published.month+6)
            else:
                end=published+timedelta(days=60)
            self.assertEqual(end+timedelta(days=1),date.fromisoformat(e['start']))

    def test_term_text(self):
        d=js('report')
        rs=table('term_text')
        source=table('definitions')
        self.assertEqual(len(rs),6893)
        self.assertEqual(len(source),len(rs))
        self.assertEqual(len(d['termsView']),len(rs))
        seen=collections.defaultdict(list)
        for r,t,web in zip(rs,source,d['termsView']):
            self.assertEqual((r['parsed'],r['sha256']),(t['line'],t['sha256']))
            self.assertEqual({k:r[k] for k in t if k!='line'},{k:v for k,v in t.items() if k!='line'})
            self.assertEqual(hashlib.sha256(r['body'].encode()).hexdigest(),r['sha256'])
            self.assertTrue(r['file'].endswith('/'+r['act']+'.md'))
            self.assertGreater(int(r['line']),0)
            self.assertEqual(web,[r['act'],r['article'],r['path'],int(r['index']),r['scope'],r['term'],
                                  r['body'],r['file'],int(r['line'])])
            seen[r['act'],r['term']].append(r['path'])
        self.assertEqual({k:v for k,v in seen.items() if len(v)>1},
                         {('Z040000588_','операционные сутки'):['0/19','0/20-3']})
        self.assertEqual(seen['K2500000214','юридическое лицо – нерезидент'],['0/3'])
        self.assertEqual(seen['K2500000214','юридическое лицо'],['0/9'])
        self.assertNotIn(('K2500000214','место нахождения юридического лица'),seen)
        self.assertEqual(definitions.split('5) юридическое лицо – нерезидент – организация;'),
                         ('юридическое лицо – нерезидент','организация'))

    def test_operating_evidence(self):
        rows=table('operating_sources')
        self.assertEqual(rows,js('report')['operating'])
        self.assertEqual([r['sha256'] for r in rows],json.loads(Path('tools/operating_hashes.json').read_text()))
        self.assertEqual(len(rows),19)
        for i in range(0,15,3):
            a,b,c=rows[i:i+3]
            self.assertEqual([x['source'] for x in (a,b,c)],['ru','kk','lex'])
            self.assertEqual(a['text'],c['text'])
            self.assertEqual((a['article'],a['path']),(b['article'],b['path']))
            self.assertEqual(hashlib.sha256(c['text'].encode()).hexdigest(),c['sha256'])
        self.assertEqual(rows[3]['text']+'";',rows[-1]['text'])
        for j in [0,3]:
            self.assertIn('операционные сутки',rows[j]['text'])
            self.assertIn('операциялық тәуліктер',rows[j+1]['text'])
        self.assertNotIn('среднеевропейского',rows[0]['text'])
        self.assertIn('среднеевропейского',rows[3]['text'])
        self.assertIn('кроме энергоснабжающих организаций',rows[9]['text'])
        self.assertNotIn('кроме энергоснабжающих организаций',rows[12]['text'])

    def test_operating_day(self):
        clock=table('operating_clock')
        self.assertEqual(len(clock),3606)
        self.assertEqual({(r['start'],int(r['minute'])) for r in clock},
                         {(s,m) for s in ['?','-240','-60','0','60','240'] for m in range(-300,301)})
        bit=lambda v:str(int(v))
        for r in clock:
            t=int(r['minute']);s=r['start']
            self.assertEqual(r['scheduled'],bit(t<0))
            if s=='?':
                self.assertEqual(r['current'],'?')
                continue
            self.assertEqual(r['current'],bit(t<int(s)))
            self.assertEqual(r['scheduled']!=r['current'],min(0,int(s))<=t<max(0,int(s)))
        states=table('operating_scope')
        self.assertEqual(len(states),8)
        self.assertEqual(len(set((r['purchase'],r['supplier'],r['paid']) for r in states)),8)
        for r in states:
            p,s,t=(r[k]=='1' for k in ('purchase','supplier','paid'))
            self.assertEqual(r['advance'],bit(t) if p and not s else '?')
            self.assertEqual(r['literal'],bit(p and not t))
            self.assertEqual(r['inherited'],bit(p and not t and not s))
            self.assertEqual(r['literal']!=r['inherited'],p and s and not t)

    def test_exclusion_notices(self):
        from status_words import removal
        for n,t in [('15','Сноска. Статья 145 исключена Законом РК от 23.12.2023 № 51-VIII.'),
                    ('4','Статья 4. Условия исключения из списка'),
                    ('3','Сноска. Часть 3 статьи 10 исключена Законом РК от 01.02.2020 № 21.'),
                    ('5','Глава 4 дополнена статьей 5-1 Законом РК от 01.01.2018; исключена Законом РК от 01.01.2020')]:
            self.assertIsNone(removal(t,n))
        articles=js('articles')
        live={(a,n):v for a,xs in articles.items() for n,t,v,count in xs}
        rows=table('removed_articles')
        self.assertEqual(len(rows),146)
        self.assertEqual(len({r['act'] for r in rows}),65)
        self.assertEqual(len({(r['act'],r['article']) for r in rows}),len(rows))
        for r in rows:
            a,n=r['act'],r['article']
            self.assertEqual(live[a,n],0)
            self.assertEqual(removal(r['note'],n),r['reason'])
            self.assertTrue(r['file'].endswith('/'+a+'.md'))
            self.assertGreater(int(r['line']),0)
            self.assertRegex(r['sha256'],r'^[0-9a-f]{64}$')
        self.assertEqual(js('report')['summary']['articles_excluded'],682)
        for n in ['73-1','73-2','404','408-1','452','467']:
            self.assertEqual(live['K1400000235',n],0)
        self.assertEqual(live['Z950002710_','15'],1)
        self.assertEqual(live['Z970000094_','119-2'],1)

    def test_sanction_registry(self):
        import sanctions as sc
        ui=js('report')
        rows=table('sanctions');bs=table('penalties')
        data=ui['sanctions'];stats=ui['sanctionStats']
        self.assertEqual((len(rows),len(bs),len(data)),(3041,6839,3041))
        self.assertEqual(len({(r['act'],r['article']) for r in rows}),1043)
        self.assertEqual(stats['byCode'],collections.Counter(r['act'] for r in rows))
        self.assertEqual(stats['alternatives'],collections.Counter(b['kind'] for b in bs))
        self.assertEqual(stats['matching'],{'both':1053,'notIndexed':1988})
        self.assertEqual(stats['matching'],collections.Counter(r['match'] for r in rows))
        self.assertEqual(stats['numeric'],sum(bool(r['bands']) for r in data))
        self.assertEqual(ui['removed'],table('removed_articles'))
        by=collections.defaultdict(list)
        for b in bs:
            i=int(b['rule'])
            self.assertEqual(len(by[i]),int(b['slot']))
            by[i].append(b)
        cov={(x['act'],x['article'],x['index']):x['reading'] for x in table('coverage')}
        self.assertEqual(len({(r['act'],r['article'],r['index']) for r in rows}),3041)
        self.assertEqual(collections.Counter(cov[r['act'],r['article'],r['index']] for r in rows if r['index']!='-1'),
                         {'manual-partial':15,'sanction':2744,'time-window':19})
        self.assertEqual({(r['act'],r['article'],r['index']) for r in rows if cov[r['act'],r['article'],r['index']]=='sanction'},
                         {k for k,v in cov.items() if v=='sanction'})
        source={};blocks=[]
        for i,(r,web) in enumerate(zip(rows,data,strict=True)):
            self.assertEqual({k:v for k,v in web.items() if k!='bands'},r)
            self.assertTrue(r['condition'].strip())
            self.assertEqual(r['sha256'],sc.digest(r['condition']+'\n'+r['body']))
            self.assertEqual(bool(r['second']),r['act']==sc.C)
            self.assertEqual(bool(int(r['life'])),'пожизненным лишением свободы' in r['body'])
            self.assertLessEqual(int(r['fromLine']),int(r['line']))
            head,bands=sc.extract(r['act'],r['body'],r['act']==sc.C and r['line'] in ['3331','5787'])
            self.assertEqual(head,r['primary'])
            self.assertEqual([list(t)+[sc.CAP.get(t[1],0)] for t in bands],web['bands'])
            for b,t in zip(by[i],bands,strict=True):
                self.assertEqual(tuple(b[k] for k in 'kind actor label bound low high start stop origin'.split()),tuple(map(str,t)))
                self.assertEqual(b['words'],r['body'][t[6]:t[7]])
                self.assertEqual(b['cap'],str(sc.CAP.get(t[1],'')))
                if b['cap']:self.assertLessEqual(t[5],int(b['cap']))
                self.assertTrue(0<=t[6]<t[7]<=len(r['body']))
                self.assertTrue(0<=t[4]<=t[5] and t[5]>0)
            mod=r['module']
            self.assertEqual((mod,int(r['offset'])),('S'+str(i//80),i%80))
            if mod not in source:
                text=Path('KzLaw/Sanctions',mod+'.lean').read_text()
                source[mod]=[s.removesuffix(',').removesuffix(']') for s in text.splitlines() if s.startswith('  ⟨⟨')]
            blocks.append((r,bands))
            self.assertEqual(source[mod][i%80],sc.entry(r,bands))
        self.assertEqual(stats['metrics'],[3041,6839,3102,209,17])
        self.assertEqual(sc.metrics(blocks),stats['metrics'])
        self.assertEqual([i for i,r in enumerate(rows) if r['primary']=='unstated'],[2176])
        self.assertEqual(data[2176]['bands'],[])
        self.assertEqual([t[5] for t in data[2719]['bands']],[40,80,120,200,80,130,180,280,180,480,780,1000])
        self.assertEqual([data[i]['path'] for i in range(2596,2600)],['3/1','3/2','3/3','4'])
        self.assertEqual([data[i]['path'] for i in range(2894,2898)],['0/1','0/2','0/3','0/4'])
        self.assertEqual([data[i]['bands'][0][5] for i in range(2894,2898)],[7,5,5,7])
        self.assertEqual([(b['rule'],b['low'],b['high']) for b in bs if b['origin']=='bilingual'],
                         [('195','3000','7000'),('528','3000','7000')])

    @unittest.skipUnless(Path('build/lines.jsonl').exists(),'needs input corpus')
    def test_sanction_dispositions(self):
        import sanctions as sc
        indices=[None]+json.loads(Path('build/indices.json').read_text())
        with open('build/lines.jsonl') as stream:
            lines=[None]+[json.loads(l) for l in stream]
        dropped={(r['act'],r['article'],int(r['index']))for r in table('coverage') if r['reading']=='excluded'}
        rs=table('sanctions')
        for r in rs:
            a,n,p=r['act'],r['article'],r['path']
            i,j=int(r['parsed']),int(r['first'])
            self.assertEqual(lines[i][:2],[a,n])
            self.assertEqual(lines[j][:3],[a,n,p])
            self.assertEqual(indices[j],int(r['index']))
            col=int(r['column'])
            self.assertEqual(lines[i][3][col:],r['body'])
            guard=[lines[q][3] for q in range(j,i) if (a,n,indices[q]) not in dropped]
            self.assertEqual(len(r['omitted'].split()),i-j-len(guard))
            if r['intro']!='0':
                k=next(q for q in range(max(1,j-10),j) if lines[q][:3]==lines[i][:3])
                guard.insert(0,lines[k][3])
            guard.append(lines[i][3][:col])
            self.assertEqual('\n'.join(guard).rstrip().rstrip('–−- ').strip(),r['condition'])
        nums={r['act']:set() for r in rs}
        for a in json.loads(Path('build/acts.json').read_text()):
            if a['id'] not in nums:continue
            lo,hi=sc.SECTIONS[a['id']]
            nums[a['id']]={x['num']for x in a['arts'] if x['num'][0].isdigit() and x['status']=='in-force' and lo<=int(x['num'].split('-')[0])<=hi}
        for a,ns in nums.items():self.assertEqual(ns,{r['article']for r in rs if r['act']==a})

    def test_sanction_numbers(self):
        from sanctions import number,criminal,admin
        for s,v in [('двадцати трех',23),('тысячи восьмисот двадцати',1820),
                    ('одной тысячи пятисот',1500),('двух тысяч',2000),('двухсот',200),
                    ('одной десятой',None),('один два',None),('пять тысяч тысяч',None)]:
            self.assertEqual(number(s),v)
        self.assertFalse(list(criminal('штрафом в размере от трех до семи тысяч месячных расчетных показателей')))
        self.assertFalse(list(criminal('лишением свободы на тот же срок')))
        self.assertFalse(list(admin('влечет штраф в размере пяти процентов, но не более ста месячных расчетных показателей.')))
        self.assertFalse(list(admin('влечет штраф в размере пяти, на иных лиц – приостановление деятельности.')))
        self.assertEqual([b[5] for b in admin('влечет штраф на физических лиц в размере пяти, на должностных лиц – в размере семи месячных расчетных показателей.')],[5,7])

    def test_sanction_cases(self):
        data=table('sanction_sources')
        self.assertEqual(data,js('report')['fines'])
        self.assertEqual([[r['act'],r['article'],r['path'],r['lang'],int(r['first']),int(r['last'])]for r in data],
                         [[a,n,p,l,i,j]for a,n,p,l,file,i,j,h in json.loads(Path('tools/sanction_hashes.json').read_text())])
        for r,s in zip(data,json.loads(Path('tools/sanction_hashes.json').read_text()),strict=True):
            self.assertEqual([r['file'],r['hash']],[s[4],s[-1]])
            if r['article']=='402':
                self.assertTrue('штраф' not in r['body'] if r['lang']=='ru' else 'айыппұл' in r['body'])
        ex=table('sanction_examples')
        self.assertEqual(collections.Counter(x['case'] for x in ex),{'weight':104,'late':48,'account':240,'age':103})
        for x in ex:
            k=x['inputs'].split('/');u=x['first'];v=x['second']
            if x['case']=='weight':
                c,inc,t=int(k[0]),k[1]=='true',int(k[2])
                prices=[[40,80,120,200],[80,130,180,280],[180,480,780,1000]]
                wanted=[row[c] for row,i,j in zip(prices,[1000,5000,10000],[5000,10000,10**10])
                        if i<=t<j or inc and t==j]
                self.assertEqual([int(x) for x in u.split()],wanted)
                self.assertEqual(v=='true',t>1000)
            elif x['case']=='age':
                self.assertEqual(u,'?' if int(k[0])<16 else '10' if int(k[0])<18 else '200')
            elif x['case']=='account':
                m,d,b=map(int,k)
                self.assertEqual(u=='true',d>100*m and b>=2000*m)
                self.assertEqual(list(map(int,v.split('/'))),[max(m*2000,min(m*80000,b)),max(m*500,min(m*20000,b))])
            else:
                inc,ev,t=k[0]=='true',k[1]=='true',int(k[2])
                expected=('noDelay' if t==0 else 'warning' if t<=4320 else 'boundary' if not inc and t in [7200,14400]
                          else 'ten' if t<=7200 else 'fifteen' if t<=14400 else 'fourth' if ev else 'needEvasion')
                self.assertEqual(u,expected)

    def test_gate_registry(self):
        import exceptions as ex
        rows=table('gates');matches=table('gate_matches')
        report=js('report');stats=report['gateStats'];cases=report['gateCases']
        self.assertEqual(stats,json.loads(Path('results/gates.json').read_text()))
        self.assertEqual(cases,json.loads(Path('results/gate_cases.json').read_text()))
        self.assertEqual(len(rows),3735)
        self.assertEqual(stats['count'],len(rows))
        self.assertEqual(stats['lines'],len({x['parsed'] for x in rows}))
        self.assertEqual(stats['articles'],len({(x['act'],x['article']) for x in rows}))
        self.assertEqual(stats['acts'],len({x['act'] for x in rows}))
        self.assertEqual(stats['kinds'],collections.Counter(x['kind'] for x in rows))
        self.assertEqual(stats['other'],collections.Counter(x['reason'] for x in table('gate_skips')))
        self.assertEqual(cases['matches'],collections.Counter(x['status'] for x in matches))
        self.assertEqual(cases['matches'],{'matched':3598,'different':69,'notIndexed':68})
        addresses=collections.Counter((x['act'],x['article'],x['index']) for x in rows if x['index']!='-1')
        self.assertEqual((len(addresses),sum(n>1 for n in addresses.values())),(3303,141))
        self.assertEqual((stats['numbered'],stats['repeated']),(3303,141))
        gates={(x['act'],x['article'],x['index']) for x in table('coverage') if x['reading']=='gate' and x['index']!='-1'}
        self.assertEqual(len(gates),2688)
        self.assertIn(('Z2400000103','29','4'),addresses.keys()-gates)
        self.assertIn(('Z950002464_','43','3'),addresses.keys()-gates)
        self.assertIn(('Z060000163_','19','10'),addresses)
        self.assertNotIn(('Z060000163_','19','10'),gates)
        self.assertIn(('Z020000284_','95','2'),addresses)
        self.assertNotIn(('Z020000284_','95','2'),gates)
        self.assertFalse(gates-addresses.keys())
        texts={};batch=collections.defaultdict(list);treaties=[];acts=set()
        for j,(r,m,web) in enumerate(zip(rows,matches,report['gates'],strict=True)):
            body=r['body'];kind=r['kind']
            self.assertEqual((m['row'],m['sha256'],r['sha256']),(str(j),ex.digest(body),ex.digest(body)))
            self.assertEqual(m['status']=='matched',bool(m['file'] and m['line']))
            self.assertEqual(int(m['hits']),int(m['status']=='matched'))
            rec=dict(r,match=m['status'],second=m['file'],secondLine=m['line'])
            for col in 'cue after left right first last split index parsed line'.split():rec[col]=int(rec[col])
            self.assertEqual(web,rec)
            self.assertEqual((r['module'],int(r['offset'])),('E'+str(j//90),j%90))
            batch[r['module']].append(ex.entry(r))
            a,b,u,v,l,h,s=(rec[k] for k in 'first last cue after left right split'.split())
            self.assertTrue(0<=a<b<=len(body))
            if kind in ex.TERMS:
                acts.add(r['act']);treaties.append(m['status'])
                self.assertEqual(ex.treaty(body[a:b]),kind)
                texts[ex.digest(body[a:b])]=kind
                self.assertEqual((s,u,v,l,h),(0,a,a,a,a))
            else:
                start=min(a,u);stop=max(b,h)
                self.assertEqual(ex.split(body[start:stop]),(kind,u-start,v-start,l-start,h-start,a-start,b-start))
                self.assertTrue(0<=u<v<l<h<=len(body))
                self.assertTrue(b<=u or h<=a)
                if kind=='either':
                    self.assertTrue(l<s<h)
                    self.assertRegex(body[s:h],r'^(или|либо) ')
                else:self.assertEqual(s,0)
        self.assertEqual(texts,json.loads(Path('tools/treaty_hashes.json').read_text()))
        self.assertEqual((len(treaties),len(acts),len(texts)),(238,235,48))
        self.assertEqual(cases['treaties'],collections.Counter(treaties))
        for mod,expected in batch.items():
            source=Path('KzLaw/Exceptions',mod+'.lean').read_text().splitlines()
            self.assertEqual([x.removesuffix(',').removesuffix(']') for x in source if x.startswith('  ⟨⟨')],expected)

    def test_gate_rejection(self):
        import exceptions as ex
        for sample in ['Если подано заявление, то обращение рассматривается, если приложены документы',
                       'При наличии оснований, указанных заявителем, заявление принимается',
                       'Если есть основания, за исключением случаев отказа',
                       'Если подано заявление, то орган обязан и',
                       'Если есть заявление, то орган обязан принять его:']:
            self.assertIsInstance(ex.split(sample),str,sample)
        for kind,sample in [('absent','При отсутствии документов, орган вправе вернуть заявление'),
                            ('given','Если заявление не подано, то производство прекращается'),
                            ('either','Согласие не требуется, если иное не предусмотрено законом или договором')]:
            self.assertEqual(ex.split(sample)[0],kind)

    @unittest.skipUnless(Path('build/lines.jsonl').exists(),'needs input corpus')
    def test_gate_locations(self):
        rows=table('gates');skips=table('gate_skips')
        indices=json.loads(Path('build/indices.json').read_text())
        needed={int(r['parsed']) for r in rows+skips}
        with open('build/lines.jsonl') as fp:
            found={i:json.loads(line) for i,line in enumerate(fp,1) if i in needed}
        for r in rows+skips:
            i=int(r['parsed'])
            self.assertEqual(found[i][:3],[r['act'],r['article'],r['path']])
            self.assertEqual(indices[i-1],int(r['index']))
            if 'body' in r:self.assertEqual(found[i][3],r['body'])

    def test_gate_edits(self):
        from exceptions import TERMS
        from datetime import date
        from rules import digest
        report=js('report');sources=table('gate_sources');edits=table('gate_edits')
        self.assertEqual(sources,report['gateSources'])
        self.assertEqual(edits,report['gateChanges'])
        self.assertEqual([[r['act'],r['article'],r['path'],r['lang'],r['file'],int(r['line']),r['hash']]
                          for r in sources],json.loads(Path('tools/gate_hashes.json').read_text()))
        self.assertEqual(collections.Counter(r['lang'] for r in sources),{'kk':17,'ru':17,'edit':8})
        self.assertEqual([[r['before'],r['after'],r['proof']] for r in edits],
                         json.loads(Path('tools/gate_edit_hashes.json').read_text()))
        self.assertEqual(len(edits),8)
        self.assertEqual({i for i,x in enumerate(report['gates']) if x['match']=='different' and
                          x['kind'] in TERMS},
                         {int(r['row']) for r in edits if r['earlier'] in ['differ','selectDirect']})
        dates=[];lean=Path('KzLaw/GateEdits.lean').read_text()
        sites=Path('KzLaw/CaseSites.lean').read_text()
        for order,x in enumerate(edits,1):
            j=int(x['row']);r=report['gates'][j]
            self.assertIn(f'def edit{order}Row : Nat := {j}',sites)
            self.assertIn(f"def edit{order} := Exceptions.{r['module']}.entries[{r['offset']}]?",sites)
            self.assertEqual([x[f] for f in ['act','article','path','before','earlier']],
                             [r[f] for f in ['act','article','path','sha256','kind']])
            self.assertEqual(r['match'],'different')
            self.assertEqual(digest(x['updated']),x['after'])
            self.assertNotEqual(x['before'],x['after'])
            if x['old']:self.assertEqual(r['body'].replace(x['old'],x['new']),x['updated'])
            start=date.fromisoformat(x['start']);cap=date.fromisoformat(x['captured'])
            if cap>=start:dates.append((j,(cap-start).days))
            day=lambda d:f'day {d.month} {d.day}'
            code=int(x['law'][-4:])
            self.assertIn(f"""⟨CaseSites.edit{order}Row,{code},{day(start)},{day(cap)},.{x['earlier']},.{x['later']}⟩""",lean)
            self.assertIn(f"""link CaseSites.edit{order} "{r['act']}" "{r['article']}" "{r['path']}" {r['line']} .{r['kind']}""",lean)
        self.assertEqual(dates,[(int(edits[0]['row']),15)])
        self.assertEqual([x['act'] for x in edits if x['earlier']!=x['later']],['Z040000567_','Z060000175_','Z1500000418'])

    def test_gate_examples(self):
        rows=table('gate_examples')
        self.assertEqual(len({(r['operation'],r['inputs']) for r in rows}),len(rows))
        self.assertEqual(len(rows),25232)
        self.assertEqual(collections.Counter(r['operation'] for r in rows),
                         json.loads(Path('results/gate_cases.json').read_text())['scenarios'])
        # Evaluate independently by intersecting positive evidence and
        # combining negative evidence. Negation swaps the two bits.
        symbols='?yn!'
        def flip(x):return ((x&1)<<1)|(x>>1)
        def meet(*xs):return int(all(x&1 for x in xs))+2*any(x&2 for x in xs)
        def union(*xs):return flip(meet(*map(flip,xs)))
        for r in rows:
            k=r['operation'];xs=[symbols.index(ch) for ch in r['inputs']]
            if k=='assignment':
                s,p,b,i,l,c,d=xs
                values=[meet(s,flip(p),flip(b),union(d,meet(flip(i),flip(l),flip(c))))]
            elif k=='notice':
                s,n,p,d=xs
                values=[meet(s,flip(n)),meet(s,flip(n),p),meet(s,flip(d))]
            elif k=='debt':
                s,c=xs;values=[meet(s,c)]
            elif len(xs)==3:
                s,x,y=xs
                values=[meet(s,{'given':x,'present':x,'absent':flip(x),'excepted':flip(x),
                                'fallback':flip(x),'either':meet(flip(x),flip(y))}[k])]
            else:
                s,rat,active,d,n=xs
                priority=meet(s,rat,active);pick=meet(priority,d);direct=meet(priority,flip(n))
                values=[priority if k in ['priority','both','prioritySelect','combined'] else None,
                        pick if k in ['differ','selectDirect','prioritySelect','combined'] else
                        meet(direct,d) if k=='selectExcept' else None,
                        direct if k in ['direct','both','selectDirect','combined'] else None]
            self.assertEqual(r['result'],''.join('-' if v is None else symbols[v] for v in values),r)


    def test_definition_parents(self):
        import subjects
        ts=table('term_text');rs=table('subjects');skips=table('subject_skips')
        report=js('report');stats=report['subjectStats']
        self.assertEqual(stats,json.loads(Path('results/subjects.json').read_text()))
        self.assertEqual(sorted(int(x['termId']) for x in rs+skips),list(range(len(ts))))
        self.assertEqual(stats['rejected'],collections.Counter(r['reason'] for r in skips))
        self.assertEqual(len(rs),2598)
        self.assertEqual(len(rs),stats['total'])
        self.assertEqual(stats['acts'],len({r['act'] for r in rs}))
        self.assertEqual(stats['kinds'],collections.Counter(r['kind'] for r in rs))
        self.assertEqual(stats['matches'],collections.Counter(r['match'] for r in rs))
        self.assertEqual(stats['lengths'],collections.Counter(str(len(r['trail'].split())) for r in rs))
        self.assertEqual(stats['linked'],sum(r['parent']!='-1' for r in rs))
        self.assertEqual(stats['lengths'],{'1':2385,'2':206,'3':7})
        index=collections.defaultdict(list)
        for i,t in enumerate(ts):
            if t['scope']=='act':index[t['act'],t['term']].append(i)
        records={int(r['termId']):r for r in rs}
        for r,web in zip(rs,report['subjects'],strict=True):
            i=int(r['termId']);d=ts[i]
            self.assertEqual(d['scope'],'act')
            for key in 'act article path index parsed file line term sha256'.split():self.assertEqual(r[key],d[key])
            self.assertEqual((r['kind'],r['base'],r['test']),subjects.split(d['body']))
            self.assertEqual(d['body'],r['base']+', '+r['test'])
            self.assertEqual(hashlib.sha256(d['body'].encode()).hexdigest(),r['sha256'])
            self.assertEqual(web,[i,r['kind'],r['base'],r['test'],int(r['parent']),r['match'],r['second'],int(r['secondLine'] or 0)])
            self.assertEqual(r['match']=='matched',bool(r['second'] and r['secondLine']))
            self.assertEqual(index[r['act'],r['base'].casefold()],[] if r['parent']=='-1' else [int(r['parent'])])
            ids=list(map(int,r['trail'].split()))
            self.assertEqual(i,ids[0])
            self.assertEqual(len(set(ids)),len(ids))
            for child,parent in zip(ids,ids[1:]):
                self.assertEqual(records[child]['kind'],'named')
                self.assertEqual(int(records[child]['parent']),parent)
                self.assertEqual(ts[parent]['term'],records[child]['base'].casefold())
                self.assertEqual((ts[parent]['scope'],ts[parent]['act']),('act',r['act']))
            self.assertEqual(records.get(ids[-1],{'parent':'-1'})['parent'],'-1')
        self.assertEqual(records[5123]['trail'],'5123 5150 5198')
        self.assertEqual(records[2724]['trail'],'2724 2733 2713')
        self.assertEqual(records[3092]['trail'],'3092 3134')
        self.assertEqual([records[i]['kind'] for i in [3742,4171,1844,3461,4522]],
                         ['person','natural','corporate','corporate','person'])
        for k in [2735,6214,361,814,3955]:self.assertNotIn(k,records)
        for base in range(0,len(ts),100):
            source=Path('KzLaw/Subjects',f'R{base//100}.lean').read_text().splitlines()
            code=[x.removesuffix(',').removesuffix(']') for x in source if x.startswith(('  some ⟨','  none'))]
            def item(k):
                if k not in records:return subjects.item(None)
                return subjects.item(dict(records[k],parent=int(records[k]['parent'])))
            self.assertEqual(code,[item(j) for j in range(base,min(base+100,len(ts)))])

    def test_subject_locations(self):
        coverage={(r['act'],r['article'],r['index']):r for r in table('coverage')}
        terms=table('term_text')
        ids={(r['act'],r['article'],r['index']) for r in table('subjects')}
        marked={k for k,r in coverage.items() if r['reading']=='subject'}
        extra={(r['act'],r['article'],r['index']) for r in table('restrictions')}
        self.assertEqual(len(marked),3820)
        self.assertFalse(marked-(ids|extra))
        self.assertFalse(ids&extra)
        self.assertEqual(collections.Counter(coverage[k]['reading'] for k in extra),
                         {'subject':1245,'manual-partial':4})
        self.assertEqual(collections.Counter(coverage[k]['reading'] for k in ids),
                         {'subject':2575,'manual-partial':21,'time-window':1,'ambiguous-path':1})
        owner='Z030000476_'
        paths=[r['path'] for k,r in coverage.items() if k[0]==owner and k[1]=='1']
        self.assertFalse(any(p.startswith('n/') for p in paths))
        self.assertEqual(paths[-17:],['0/'+p for p in '23-4 23-5 23-6 24 25 25-1 25-2 25-3 25-4 26 27 28 28-1 29 30 31 32'.split()])
        self.assertEqual(terms[2733]['path'],'0/25')
        self.assertEqual(terms[2733]['term'],'такси')
        self.assertTrue(any('n/' in r['path'] for k,r in coverage.items() if k[0]=='K1400000226'))

    def test_subject_sources(self):
        sources=table('subject_sources')
        self.assertEqual(sources,js('report')['subjectSources'])
        self.assertEqual(len(sources),72)
        self.assertEqual([[r['termId'] if r['termId']=='threshold' else int(r['termId']),r['act'],
                           r['article'],r['path'],r['lang'],r['file'],int(r['line']),r['hash']] for r in sources],
                         json.loads(Path('tools/subject_hashes.json').read_text()))
        terms=table('term_text')
        for a,b,c in zip(sources[::3],sources[1::3],sources[2::3],strict=True):
            self.assertEqual((a['lang'],b['lang'],c['lang']),('ru','kk','lex'))
            self.assertTrue(all(a[k]==b[k]==c[k] for k in ['act','termId','article','path']))
            self.assertEqual(a['body'],c['body'])
            self.assertEqual(hashlib.sha256(c['body'].encode()).hexdigest(),c['hash'])
            if a['termId']=='threshold':
                self.assertIn('10 миллионов кубических метров и более в год',a['body'])
                self.assertIn('10 миллион текше метр және одан көп',b['body'])
            else:
                r=terms[int(a['termId'])]
                for key in ['file','line','act','article','path']:self.assertEqual(a[key],r[key])
                self.assertTrue(a['body'].endswith(r['body']+';') or a['body'].endswith(r['body']+'.'))

    def test_subject_cases(self):
        rs=table('subject_examples')
        cases={(r['operation'],r['inputs']):r['result'] for r in rs}
        self.assertEqual(len(rs),len(cases))
        self.assertEqual(len(cases),99866)
        self.assertEqual(cases['gas','yyynyn'],'yny')
        self.assertEqual(cases['consumer','nyynnn'],'yn')
        self.assertEqual(cases['consumer','ynnnyy'],'ny')
        self.assertEqual(cases['taxi','yynyy'],'nnn')
        self.assertEqual(cases['sport','yyyny'],'nn')
        self.assertEqual(cases['loan','ynyyy'],'nny')
        self.assertEqual(cases['utilities','nynnnyny'],'nny')
        self.assertEqual(cases['exchange','ynyyyy'],'n')
        self.assertEqual(cases['exchange','yy?yyy'],'?')
        self.assertEqual(cases['volume','9999999999'],'n')
        self.assertEqual(cases['volume','10000000000'],'y')
        self.assertEqual(cases['seats','8'],'y')
        self.assertEqual(cases['seats','9'],'n')
        def meet(*xs):
            return '?yn!'[int(all(x in 'y!' for x in xs))+2*any(x in 'n!' for x in xs)]
        def either(*xs):
            return '?yn!'[int(any(x in 'y!' for x in xs))+2*all(x in 'n!' for x in xs)]
        def flip(x):return '?ny!'['?yn!'.index(x)]
        for (k,inp),v in cases.items():
            if k in ['seats','volume']:continue
            self.assertTrue(set(inp)<=set('?yn!'))
            if k=='utilities':
                n,c,e,r,p,h,o,d=inp
                t=either(n,c);out=meet(t,e)+meet(t,either(r,p))+meet(t,h,either(o,d))
            elif k=='gas':
                c,vv,o,i,p,x=inp
                raw=meet(c,vv);joined=meet(raw,o,flip(i),flip(p))
                out=raw+joined+either(joined,i,p,x)
            elif k=='station':
                c,l,a,f=inp;out=meet(c,l,either(a,f))
            elif k=='investor':
                c,u,p,l,d=inp;out=meet(c,either(meet(u,p,l),d))
            elif k=='consumer':
                n,c,b,i,u,p=inp;out=meet(either(n,c),b)+meet(n,either(b,i,u),p)
            elif k=='loan':
                n,c,b,s,m=inp;out=meet(c,b)+meet(c,s)+meet(either(n,c),m)
            elif k=='taxi':out=meet(*inp[:3])+meet(*inp[:4])+meet(*inp)
            elif k=='sport':out=meet(inp[0],*inp[2:])+meet(*inp)
            elif k in ['chain','exchange']:out=meet(*inp)
            else:
                s,n,c,b,t=inp
                out=meet(s,t,{'natural':n,'corporate':c,'person':either(n,c),'named':b}[k])
            self.assertEqual(out,v,(k,inp))

    def test_swapped_blocks(self):
        import moves,itertools
        doc=js('report');rs=table('moves')
        self.assertEqual(rs,doc['moves'])
        self.assertEqual(doc['moveStats'],json.loads(Path('results/moves.json').read_text()))
        self.assertEqual(len(rs),30)
        self.assertEqual(len({(r['act'],r['article']) for r in rs}),19)
        self.assertEqual(sum(r['reason']=='306-VIII' and r['snapshot']>'2026-07-01' for r in rs),7)
        for r in rs:
            p,q=r['before'],r['after']
            self.assertEqual(moves.sha(p),r['firstSHA'])
            self.assertEqual(moves.sha(q),r['secondSHA'])
            a,b,c=[int(r[k]) for k in 'abc']
            self.assertEqual(moves.cuts(p,q),(a,b,c))
            self.assertEqual(p[:a]+p[b:c]+p[a:b]+p[c:],q)
            if r['reason']=='306-VIII':
                self.assertEqual(p[b:c],'столицы, ')
                self.assertTrue(r['amendment'].endswith('#L'+r['command']))
            else:
                self.assertEqual(r['act'],'Z970000094_')
                self.assertEqual(p[a:b],'пользоваться ж')
                self.assertEqual((a,b,c,len(p)),(91,105,282,323))
                self.assertIn('допользоваться жпускается',q)
        for n in range(1,6):
            chars=[''.join(z) for z in itertools.product('абв',repeat=n)]
            for s in chars:
                expected={s[:i]+s[j:k]+s[i:j]+s[k:] for i,j,k in itertools.combinations(range(n+1),3)}-{s}
                self.assertEqual({t for t in chars if moves.cuts(s,t)},expected)

    @unittest.skipUnless(Path('build/lines.jsonl').exists(),'needs input corpus')
    def test_subject_parser(self):
        indices=json.loads(Path('build/indices.json').read_text())
        targets={int(x['parsed']):x for x in table('subjects')}
        swaps={int(x['parsed']):x for x in table('moves')}
        notices=collections.Counter()
        with open('build/lines.jsonl') as f:
            for i,line in enumerate(f,1):
                if 'Примечание ИЗПИ!' in line:
                    a,n,p,text=json.loads(line)
                    if text=='Примечание ИЗПИ!':
                        self.assertEqual(p,'');notices[a,n]+=1
                if i in targets:
                    r=targets.pop(i);a,n,p,t=json.loads(line)
                    self.assertEqual((a,n,p,indices[i-1]),(r['act'],r['article'],r['path'],int(r['index'])))
                    self.assertEqual(definitions.split(t),(r['term'],r['base']+', '+r['test']))
                if i in swaps:self.assertEqual(swaps.pop(i)['before'],json.loads(line)[-1])
        self.assertFalse(targets or swaps)
        self.assertEqual(notices,{('Z030000476_','1'):3,('Z2300000014','26'):1})


    def test_subject_pairs(self):
        from itertools import combinations
        by=collections.defaultdict(list)
        for r in table('subjects'):
            if r['kind']!='named':by[r['term']].append(r)
        expected=[]
        for term,group in sorted(by.items()):
            for l,r in combinations(group,2):
                if l['act']==r['act']:continue
                for person in ['natural','corporate']:
                    left=l['kind']=='person' or l['kind']==person
                    right=r['kind']=='person' or r['kind']==person
                    if left==right:continue
                    expected.append(dict(term=term,left=l['termId'],right=r['termId'],act=l['act'],other=r['act'],
                                         witness=person,leftPass=str(int(left)),rightPass=str(int(right))))
        self.assertEqual(table('subject_pairs'),expected)
        self.assertEqual(js('report')['subjectPairs'],expected)
        self.assertEqual(collections.Counter(x['term'] for x in expected),
                         {'заемщик':2,'заявитель':9,'потребитель':3,'производитель':1})
        def inputs(i):
            a,b=divmod(int(i),100)
            return f'Definitions.D{a}.entries R{a}.rules {b}'
        lines=[t.rstrip(',]') for t in Path('KzLaw/PersonPairs.lean').read_text().splitlines() if t.startswith('  pair ')]
        self.assertEqual(lines,['  pair '+inputs(t['left'])+' '+inputs(t['right'])+' '+
                               ' '.join(str(k).lower() for k in [t['witness']=='corporate',
                               t['leftPass']=='1',t['rightPass']=='1']) for t in expected])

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
