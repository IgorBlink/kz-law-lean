"""Checks for ambiguous addresses and explicit amendment order, without source checkouts."""
import csv,json,re,unittest
from pathlib import Path
from collections import Counter,defaultdict
from addresses import parse,results,read
from sources import MARK

class Addresses(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        text=Path('docs/report.js').read_text()
        cls.report=json.loads(text.split('=',1)[1].strip().removesuffix(';'))

    def test_extra_coverage(self):
        d=self.report
        pages=read('secondary_pages');stats=d['secondaryCounts']
        self.assertEqual(stats,json.loads(Path('results/secondary_counts.json').read_text()))
        self.assertEqual(len(d['secondary']),672)
        self.assertEqual(len(pages),28019)
        self.assertEqual(len(pages),sum(len(s) for s in d['secondary'].values()))
        counts=Counter((x['act'],x['article']) for x in pages)
        self.assertEqual(len(counts),25233)
        self.assertEqual(sum(n>1 for n in counts.values()),747)
        self.assertEqual(sum(x['article']!=x['fileKey'] for x in pages),2788)
        self.assertEqual(sum(int(x['removed']) for x in pages),64)
        self.assertEqual(Counter(x['lang'] for x in pages),{'ru':27903,'kk':116})
        grouped=defaultdict(list)
        for x,y in zip(pages,read('extra_articles'),strict=True):
            a,n,k=x['act'],x['article'],x['fileKey']
            self.assertEqual((a,k),(y['act'],y['article']))
            if k!=n:self.assertRegex(k,'^'+re.escape(n)+r'-\d+$')
            self.assertEqual(counts[a,n],int(x['copies']))
            r=d['secondary'][a][k]
            self.assertEqual([n,counts[a,n],int(x['lines']),int(x['removed']),x['lang']],r[:5])
            self.assertEqual(len(r[5]),int(x['markers']))
            grouped[x['module']].append(x)
        self.assertEqual(len(grouped),stats['modules'])
        for module,part in grouped.items():
            source=Path(module.replace('.','/')+'.lean').read_text()
            entries=re.findall(r'^  ⟨"([\d-]+)","(\d*)",(\d+),(true|false),',source,re.M)
            for row,(n,s,l,b) in zip(part,entries,strict=True):
                self.assertEqual((row['article'],row['fileKey'],row['lines'],row['removed']),
                                 (n,n+'-'+s if s else n,l,'1' if b=='true' else '0'))

    def test_numbered_addresses(self):
        d=self.report
        counts=Counter();idx=Counter();prev={};parent={}
        for r in read('secondary_numbers'):
            a,k=r['act'],r['fileKey'];ln=int(r['line']);key=(a,k)
            n,_,length,_,_,rows=d['secondary'][a][k]
            self.assertEqual(n,r['article']);self.assertLess(prev.get(key,1),ln)
            self.assertLessEqual(ln,length);prev[key]=ln
            if r['sub']:self.assertEqual(parent.get(key,''),r['point'])
            else:
                self.assertTrue(r['point']);parent[key]=r['point']
            state=['found','manyHeadings','articleMarked','manyMarkers','emptyLine','marked','parentUnclear'].index(r['lookup'])
            self.assertEqual(rows[idx[key]],[ln,r['point'],r['sub'],state,['text','removed','blank'].index(r['body'])])
            counts[r['lookup']]+=1;idx[key]+=1
        self.assertEqual(counts,d['secondaryCounts']['byStatus'])
        self.assertEqual(counts['found'],85738)
        self.assertEqual(sum(counts.values()),101099)
        self.assertEqual(sum(len(p[5]) for x in d['secondary'].values() for p in x.values()),101099)

    def test_parent_ambiguity(self):
        p,marks=parse('sample','1-2','Статья 1\n1. Текст\n1) Подпункт\n1. Другой\n2) Второй'.encode())
        p['copies']=1
        self.assertEqual([r['lookup'] for r in results(p,marks)],['manyMarkers','parentUnclear']*2)
        p['copies']=2
        self.assertEqual({r['lookup'] for r in results(p,marks)},{'manyHeadings'})
        with self.assertRaises(ValueError):parse('sample','11','Статья 1'.encode())

    def test_ru_kk_exclusions(self):
        for text in ['Прекратила действие с 01.07.2026','Признан утратившим силу','Күші жойылды']:
            self.assertRegex(text,MARK)
        self.assertNotRegex('Закон вступил в силу',MARK)
        p,x=parse('T','18','18-бап. Мысал\n1. Күші жойылды\n1) Бір\n2.\n2) Екі'.encode())
        p['copies']=1
        self.assertEqual([r['lookup'] for r in results(p,x)],['marked','parentUnclear','emptyLine','parentUnclear'])
        self.assertEqual(p['lang'],'kk')
        p,x=parse('A','1','Статья 1. Исключения\n1. Исключительное право'.encode())
        self.assertEqual((p['removed'],x[0][-1]),(0,'text'))

    def test_status(self):
        extra={k:v for k,v in self.report['sources'].items() if v[0]=='secondaryOnly'}
        self.assertEqual(sum(bool(v[2]) for v in extra.values()),351)
        for k in ['K950001000_','U950002655_','U950002694_','U950002730_','V2100022391']:
            self.assertTrue(extra[k][2])
        self.assertEqual(self.report['secondary']['K930001000_']['1-2'][:2],['1',2])

    def test_constitution(self):
        d=self.report['constitution']
        self.assertEqual(d,json.loads(Path('results/constitution.json').read_text()))
        p=read('constitution_sources')
        self.assertEqual(len(p),49)
        self.assertEqual([{k:str(v) for k,v in r.items()} for r in json.loads(Path('tools/constitution_hashes.json').read_text())],p)
        self.assertEqual(self.report['constitutionSources'],p)
        self.assertEqual(len(d['topic']),9)
        self.assertEqual([r[:4] for r in d['topic'] if r[-1]==0],[[16,1,18,1],[26,2,29,2]])
        for i,x in enumerate(d['test']):
            deny=bool(i&64) or bool(i&1) and (bool(i&128) or i&6==6 or i&56!=56)
            self.assertEqual(x,int(deny))
        self.assertEqual(len(d['test']),256)

    def test_holidays(self):
        d=self.report['constitution']
        base,fixed,shifted,actual=d['list']
        old=base.copy();old.pop(8);old.insert(3,315)
        moved=base.copy();moved.insert(3,315);moved.pop(8)
        self.assertEqual(old,actual);self.assertEqual(old,fixed);self.assertEqual(moved,shifted)
        self.assertEqual(set(shifted)-set(actual),{830})
        self.assertEqual(set(actual)-set(shifted),{706})
        self.assertEqual([x for x in d['date'] if x[3]],[[2025,8,30,1],[2027,3,15,1]])
