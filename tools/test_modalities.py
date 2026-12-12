"""Local predicate semantics and source reconciliation."""
from collections import Counter
import json,unittest
from pathlib import Path
from test_calendar_en import read,js
from modalities import CUE,role,predicate,companion
from check_modalities import answer,board,expected

class Modalities(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.rows=read('modal_predicates')
        cls.hold=read('modal_review')
        cls.web=js('english-data')['modality']

    def test_order(self):
        for word,form in [('может','mayAct'),('не может','barAct'),('может не','mayOmit'),
                          ('не может не','barOmit'),('могут не','mayOmit'),('не могут','barAct')]:
            t='2. Заявитель '+word+' направить запрос.'
            m=CUE.search(t)
            self.assertEqual(role(m),form)
            a,b,i,j,f=predicate(t,m)
            self.assertEqual((t[a:b],t[i:j],f),(t[3:-1],'направить',form))
        self.assertIsNone(CUE.search('поможет'))
        self.assertIsNone(CUE.search('смогут'))

    def test_context_and_review(self):
        for s,reason in [
            ('Общество может быть создано только по решению.','qualified'),
            ('Общество может получить не более двух мест.','qualified'),
            ('Председатель может быть избран, но может отказаться.','several'),
            ('Действие может привести к отказу.','factual'),
            ('Если лицо может обратиться, решение приостанавливается.','dependent'),
            ('Орган может:','incomplete'),('Группа может выступить;','boundary'),
            ('Орган может быть не согласен.','scope'),
            ('Орган может быть.','incomplete'),
            ('Состав (который может меняться) определен.','parentheses')]:
            self.assertEqual(predicate(s,CUE.search(s)),reason,s)
        t='4. Орган избирается. Орган может собрать комиссию.'
        a,b,i,j,roleName=predicate(t,CUE.search(t))
        self.assertEqual((t[a:b],roleName),('Орган может собрать комиссию','mayAct'))

    def test_policy_sets(self):
        for kinds,value in [([], '??'),(['mayOmit'],'?Y'),(['mayAct'],'Y?'),
                            (['barAct'],'NY'),(['barOmit'],'YN'),
                            (['mayOmit','mayAct'],'YY'),(['barAct','mayAct'],'!!'),
                            (['barAct','barOmit'],'!!'),(['mayOmit','barOmit'],'!!'),
                            (['mayAct','barOmit'],'YN')]:
            self.assertEqual(answer(kinds),value)
        self.assertEqual(Counter(x.partition(',')[0] for x in expected(self.rows)),
                         dict(rule=4413,logic=1280,board=39930,office=4,election=64,vat=9922))

    def test_majorities(self):
        for n in range(1,151):
            p=n//2
            self.assertEqual(board(n,p,p,0,None),'quorum')
            self.assertEqual(board(n,p+1,p+1,0,True),'yes')
            self.assertEqual(board(n,p+1,p+1,0,False),'invalid')
        self.assertEqual([board(7,4,2,2,c) for c in (True,False,None)],['yes','no','open'])
        self.assertEqual(board(7,4,2,1,None),'open')
        self.assertEqual(board(6,7,4,3,False),'invalid')

    def test_partition(self):
        self.assertEqual((len(self.rows),len(self.hold)),(4413,4538))
        self.assertEqual(len({(r['parsed'],r['cue']) for r in self.rows+self.hold}),8951)
        self.assertEqual(len({r['key'] for r in self.rows}),4413)
        self.assertEqual(len({r['act'] for r in self.rows}),252)
        self.assertEqual(Counter(r['force'] for r in self.rows),dict(mayAct=3773,barAct=627,mayOmit=13))
        self.assertEqual(Counter(r['reason'] for r in self.hold),self.web['held'])
        self.assertEqual(len([r for r in self.rows if r['kkLine']!='0']),3185)
        self.assertEqual(len({r['act'] for r in self.rows if r['kkLine']!='0'}),232)
        self.assertEqual(companion('мүмкiн'),'positive')
        self.assertEqual(companion('мүмкін емес'),'mixed')
        self.assertEqual(companion('сайлана алмайды'),'negative')
        self.assertEqual(companion(''),'noPair')

    def test_positions(self):
        sites={(r['act'],r['article'],r['index']):r['path'] for r in self.rows}
        self.assertEqual(len(sites),4156)
        cover={(r['act'],r['article'],r['index']):r for r in read('coverage') if r['index']!='-1'}
        for k,v in sites.items():
            self.assertEqual(cover[k]['path'],v)
            self.assertNotIn(cover[k]['reading'],['excluded','unmodelled','ambiguous-path'])
        for a,n,p in [('Z060000163_','19','7'),('Z060000163_','19','8'),('Z060000163_','19','10'),
                      ('Z060000163_','20','2'),('Z1800000133','24','3'),('Z1800000133','12','1'),
                      ('Z1500000383','9','6'),('Z2400000103','15','51')]:
            self.assertEqual(cover[a,n,p]['reading'],'manual-partial')
        self.assertEqual(Counter(r['reading'] for r in cover.values()),
                         json.loads(Path('results/coverage.json').read_text()))
        self.assertEqual(sum(r['reading']=='unmodelled' for r in cover.values()),55957)

    def test_signed_vat(self):
        rows=read('signed_vat_sources')
        self.assertEqual(rows,self.web['signs'])
        self.assertEqual(len(rows),52)
        self.assertEqual(rows,[{k:str(v) for k,v in r.items()} for r in
                         json.loads(Path('tools/signed_vat_evidence.json').read_text())])
        for a,b in zip(rows[:26],rows[26:],strict=True):
            self.assertEqual((a['language'],b['language']),('rus','kaz'))
            for k in ['id','force','article','path','label','predicate']:self.assertEqual(a[k],b[k])
            if a['predicate']:
                x=self.rows[int(a['predicate'])]
                self.assertEqual((x['line'],x['force']),(a['line'],a['force']))
        self.assertEqual(Counter(r['force'] for r in rows[:26]),dict(context=9,mayAct=16,barAct=1))
        self.assertEqual(sum(bool(r['predicate']) for r in rows[:26]),9)

    def test_opposite_pairs(self):
        from signed_vat import compare
        opposites=compare(self.rows)
        self.assertEqual(self.web['opposites'],read('modal_opposites'))
        self.assertEqual([{k:str(v) for k,v in r.items()} for r in opposites],self.web['opposites'])
        self.assertEqual(len(opposites),8)
        self.assertTrue(all(r['sameAct'] and not r['sameLead'] and r['negative']=='1586' for r in opposites))
        self.assertEqual({r['positive'] for r in opposites},
                         {'1583','1585','1590','1591','1592','1593','1594','1596'})
        self.assertEqual(compare([self.rows[1586],self.rows[1586]]),[])

    def test_viewer_sources(self):
        self.assertEqual(self.web['paths'],{r['act']:[r['ru'],r['kk']] for r in read('modal_files')})
        self.assertEqual(self.web['evidence'],read('modal_sources'))
        self.assertEqual(self.web['evidence'],[{k:str(v) for k,v in r.items()}
                           for r in json.loads(Path('tools/modal_evidence.json').read_text())])
        self.assertEqual(len(self.web['evidence']),22)
        for i,(r,s) in enumerate(zip(self.rows,self.web['rules'],strict=True)):
            self.assertEqual(int(r['id']),i)
            self.assertEqual({k:r[k] for k in s},s)
            self.assertTrue(self.web['paths'][r['act']][0].endswith(r['act']+'.md'))
            if int(r['kkLine']):self.assertTrue(self.web['paths'][r['act']][1].endswith(r['act']+'.md'))
        for tag,i,force in [('audit',3268,'barAct'),('outsider',3266,'mayOmit'),
                            ('commission',4117,'barAct'),('expert',4112,'barAct')]:
            self.assertEqual(self.rows[i]['force'],force)
            self.assertEqual([r['predicate'] for r in self.web['evidence'] if r['section']==tag],[str(i)]*2)
