import json,unittest
from pathlib import Path
from collections import Counter,defaultdict
from test_calendar_en import read,js
from rules import digest
from parents import SOURCES,RECOVER
from parent_sources import PIN
from check_parents import outcome

class ParentTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.plans=read('parents')
        cls.slots=defaultdict(list)
        for r in read('parent_items'):cls.slots[r['id']].append(r)
        cls.context={(r['id'],r['index']):r['body'] for r in read('parent_context')}
        cls.stats=json.loads(Path('results/parents.json').read_text())

    def test_assignment(self):
        pending=read('parent_review')
        self.assertEqual(len(self.plans),4650)
        self.assertEqual(len(pending),317)
        self.assertEqual(len(self.plans)+len(pending),4967)
        self.assertEqual({r['reason'] for r in pending},{'internalLead'})
        self.assertEqual(len({r['sha256'] for r in self.plans}),4650)
        self.assertEqual(Counter(p['mode'] for p in self.plans),self.stats['modes'])
        self.assertEqual(Counter(p['source'] for p in self.plans),self.stats['sources'])
        self.assertEqual(len({p['act'] for p in self.plans}),274)
        for src,(sub,*_) in SOURCES.items():
            assigned={r['group'] for r in self.plans+pending if r['source']==src}
            self.assertEqual(assigned,{r['group'] for r in read(src) if r['index']!='-1'})
            active=defaultdict(list)
            for x in read(sub):active[x['group']].append(x['index'])
            for p in self.plans:
                if p['source']!=src:continue
                known=active[p['group']]
                live=[x['index'] for x in self.slots[p['id']] if x['live']=='1']
                self.assertEqual(live[:len(known)],known)
                self.assertEqual(live!=known,int(p['parsed']) in RECOVER)

    def test_no_holes(self):
        ledger=defaultdict(list)
        for r in read('coverage'):
            if '/' in r['path']:ledger[r['act'],r['article'],r['path'].split('/')[0]].append(r)
        seen=Counter()
        for p in self.plans:
            rows=self.slots[p['id']]
            children=ledger[p['act'],p['article'],p['parent']]
            self.assertEqual(len(rows),len(children))
            before=int(p['index'])
            for k,(child,s) in enumerate(zip(children,rows,strict=True),1):
                self.assertEqual(int(child['index']),before+k)
                self.assertEqual((child['path'],child['index']),(s['path'],s['index']))
                self.assertEqual(child['reading']=='excluded',s['live']=='0')
                self.assertNotIn(child['reading'],['ambiguous-path','unmodelled'])
                seen[s['live'],s['added']]+=1
            self.assertEqual(len(rows),int(p['excluded'])+int(p['live']))
        self.assertEqual(seen,{('1','0'):27237,('1','1'):148,('0','0'):1044})

    def test_mode_distinctions(self):
        for mode,xs,code in [('every','pue','?'),('every','ae','N'),('every','eee','O'),
            ('someOf','pu','Y'),('one','pu','?'),('one','pp','N'),('witness','pp','F'),
            ('witness','aa','M'),('noneOf','pa','B'),('noneOf','au','?'),('exceptionAt','pa','X'),
            ('someOf','pd','D'),('noneOf','pd','D')]:
            self.assertEqual(outcome(mode,xs),code)

    def test_layout_binding(self):
        modules={}
        for p in self.plans:
            name=p['module'];o=int(p['offset'])
            if name not in modules:
                s=Path('KzLaw/ParentData',name+'.lean').read_text().splitlines()
                modules[name]=[x for x in s if x.startswith('  ⟨')],[x for x in s if x.startswith('  check')]
            pp,ck=modules[name]
            slots=self.slots[p['id']]
            ids=[int(x['index']) for x in slots if x['live']=='1']
            self.assertIn(f"⟨0x{p['sha256']}, .{p['mode']}, {ids}⟩",pp[o])
            layout=', '.join('("'+x['path'].split('/')[1]+'", '+str(x['live']=='1').lower()+')' for x in slots)
            _,ns,attr,fn=SOURCES[p['source']]
            self.assertIn(f"check ((KzLaw.{ns}.{p['origin']}.{attr}[{p['originOffset']}]?).map {fn}) [{layout}] plans[{o}]!",ck[o])
        self.assertEqual(len(modules),149)

    @unittest.skipUnless(Path('build/lines.jsonl').exists(),'needs parsed archive')
    def test_phrases(self):
        with open('build/lines.jsonl') as source:texts=[json.loads(s)[3] for s in source]
        for p in self.plans:
            pieces=[p[k] for k in ('act','article','parent','index','source','kind','mode','first')]
            pieces+=texts[int(p['first'])-1:int(p['last'])]
            self.assertEqual(p['sha256'],digest('\n'.join(pieces)))
            for x in self.slots[p['id']]:
                text='\n'.join(texts[int(x['parsed'])-1:int(x['stop'])-1])
                self.assertEqual(digest(text),x['sha256'])
                if (x['id'],x['index']) in self.context:
                    self.assertEqual(text,self.context[x['id'],x['index']])

    def test_evidence(self):
        pins=json.loads(PIN.read_text())
        self.assertEqual({int(k) for k in pins['groups']},RECOVER)
        self.assertEqual({p['parsed']:p['sha256'] for p in self.plans if p['prior']!=p['live']},pins['groups'])
        src=read('parent_sources')
        self.assertEqual(len(src),172)
        for r in src:
            key=r['language']+'/'+r['role']
            self.assertEqual(pins['lines'][key][-1],r['sha256'])
        for lang in ('rus','kaz'):
            lines=pins['lines']
            self.assertEqual(lines[lang+'/change'][-1],lines[lang+'/amended'][-1])
            self.assertEqual(lines[lang+'/start'][3],'z22' if lang=='rus' else 'z23')
        p=self.plans[1360]
        self.assertEqual((p['act'],p['article'],p['parent'],p['prior'],p['live']),
                         ('K2500000214','55','2','1','25'))
        bank=self.slots['1360']
        self.assertEqual([x['path'] for x in bank],['2/'+str(i) for i in range(1,26)])
        self.assertEqual((bank[0]['parsed'],bank[0]['stop']),('60497','60505'))
        self.assertEqual((bank[23]['parsed'],bank[23]['stop']),('60567','60570'))
        self.assertIn('Уведомление не требуется:',self.context['1360','2'])
        self.assertNotIn('Уведомление не требуется:',self.context['1360','25'])

    def test_viewer(self):
        en=js('english-data')
        report=js('report')
        original={'lists':report['ruleGroups'],'relations':report['relations'],
                  'scope_lists':en['scopeLists'],'filings':en['filings']}
        self.assertEqual(en['parentStats'],self.stats)
        for p,ui in zip(self.plans,en['parents'],strict=True):
            self.assertEqual({k:v for k,v in ui.items() if k!='slots'},{k:p[k] for k in ui if k!='slots'})
            src=original[p['source']][int(p['group'])]
            self.assertEqual((src['act'],src['article'],src['parent']),(p['act'],p['article'],p['parent']))
            pos=4 if p['source'] in ('lists','relations') else 1
            words={int(x[pos]):x[3] for x in src['items']}
            for x,v in zip(self.slots[p['id']],ui['slots'],strict=True):
                self.assertEqual(v[:4],[x['path'],int(x['index']),int(x['line']),int(x['live'])])
                self.assertTrue(v[4] or words.get(v[1]),v[:4])
