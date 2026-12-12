import json,unittest
from collections import Counter,defaultdict
from pathlib import Path
from test_calendar_en import read,js
from citation_review import candidates
from citation_sources import corrections,FIX

class CitationCases(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.flags=read('citation_review')
        cls.evidence=json.loads(FIX.read_text())

    def test_independent_nested_search(self):
        active=defaultdict(list)
        for x in read('coverage'):
            p,sep,k=x['path'].partition('/')
            if sep and '/' not in k and x['status']=='live':
                active[x['act'],x['article'],k].append(x['path'])
        self.assertEqual(len(self.flags),75)
        for i,(r,x) in enumerate(zip(self.flags,read('review_en'),strict=True),1):
            self.assertEqual(str(i),r['number'])
            self.assertEqual(r['original'],x['targetUnit'])
            if r['category']=='Inactive target':
                self.assertEqual(r['occurrences'],'0')
                continue
            k=x['targetUnit'].split('/')[-1]
            alt=active[x['target'],x['targetArticle'],k]
            self.assertEqual(alt,r['alternatives'].split())
            self.assertEqual(len(alt),int(r['occurrences']))
            if r['category']=='One alternative level':
                self.assertEqual(alt,[x['checked']])
        self.assertEqual(self.flags[27]['alternatives'],'1/1 1/1 3/1')
        self.assertEqual(Counter(r['category'] for r in self.flags),
            {'One alternative level':31,'Inactive target':31,'Missing unit':4,
             'Article absent':2,'Numbering gap':1,'Two possible parents':2,'Changed by amendment':4})

    def test_no_silent_repair(self):
        a={'status':'in-force','units':[(x,'in-force',0) for x in ['9','5/9','5/9','1/2/9','14/9']]}
        a['units'].append(('6/9','excluded',0))
        self.assertEqual(candidates(a,'9'),['5','5','14'])
        a['status']='excluded'
        self.assertEqual(candidates(a,'9'),[])
        for k,n in [(34,9),(35,11)]:
            r=self.flags[k-1]
            self.assertEqual(r['alternatives'],f'5/{n} 14/{n}')
            self.assertEqual(r['original'],f'6/{n}')
            self.assertEqual((r['amended'],r['effective']),('',''))

    def test_directed_amendment(self):
        edits=['"пунктом 9" "пунктом 8"','"пункта 9" "пункта 8"']
        lines=['пунктом 9 статьи 59','пункта 9 статьи 59','пункта 9 статьи 59']
        self.assertEqual(corrections(lines,edits),[s.replace(' 9 ',' 8 ') for s in lines])
        for bad in ['пунктом 9 статьи 60','пунктом 8 статьи 59','пунктом 9 статьи 59 пунктом 9']:
            with self.assertRaises(AssertionError):corrections([bad]+lines[1:],edits)
        fixed=[r for r in self.flags if r['effective']]
        self.assertEqual([r['number'] for r in fixed],['71','72','73','74'])
        self.assertEqual([r['amended'] for r in fixed],['8/2','8/3','8/5','8/1'])
        for r in fixed:
            self.assertEqual(r['effective'],'2026-05-20')
            self.assertIn(r['amended'],r['alternatives'].split())
            self.assertGreater(int(r['occurrences']),1)
        self.assertEqual(len(read('citation_edits')),6)
        for r in read('citation_edits'):
            self.assertEqual([r['anchor'],r['newHash']],
                self.evidence['Z2500000245/'+r['language']+'/'+r['block']])
            if r['language']=='rus':
                self.assertNotEqual(r['oldHash'],r['newHash'])

    def test_bilingual_comparison(self):
        self.assertEqual(len(self.evidence),321)
        src=read('housing_sources')
        for l in ['kaz','rus']:
            rows=[x for x in src if x['language']==l]
            self.assertEqual([int(x['offset']) for x in rows],list(range(71)))
            self.assertEqual([int(x['offset']) for x in rows if x['termChanged']=='1'],[5,6,36,41])
            for x in rows:
                self.assertEqual(x['termChanged']=='1',x['sha256']!=x['amendmentHash'])
                self.assertEqual(x['archiveHash'],x['sha256' if l=='rus' else 'amendmentHash'])
                self.assertEqual(self.evidence['Z970000094_/'+l+'/'+x['block']],[x['anchor'],x['sha256']])
                self.assertEqual(self.evidence['Z2500000207/'+l+'/'+x['amendmentBlock']],
                    [x['amendmentAnchor'],x['amendmentHash']])
            self.assertEqual(rows[47]['anchor'],'z1931' if l=='rus' else 'z1924')

    def test_included_in_release(self):
        self.assertEqual(js('english-data')['citationReview'],self.flags)
        for f in ['tools/gen_lean.py','KzLaw.lean']:
            self.assertIn('import KzLaw.CitationCases',Path(f).read_text())
        for f in ['citation_sources','citation_review','check_citations']:
            self.assertIn('tools/'+f+'.py',Path('tools/rebuild.sh').read_text())
        coverage={(r['act'],r['article'],r['path']) for r in read('coverage') if r['reading']=='manual-partial'}
        for i in range(1,23):self.assertIn(('Z970000094_','42','5/'+str(i)),coverage)
        for i in range(1,6):self.assertIn(('Z2500000245','59','8/'+str(i)),coverage)
