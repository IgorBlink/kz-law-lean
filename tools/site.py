"""Build static, dependency-free review data. No network or external assets."""
from pathlib import Path
import collections,csv,json,re
def rows(name):return list(csv.DictReader(open('results/'+name+'.csv')))
def load(name):return json.load(open('results/'+name+'.json'))
def emit(name,data):
    text=json.dumps(data,ensure_ascii=False,separators=(',',':')).replace('<','\\u003c').replace('\u2028','\\u2028').replace('\u2029','\\u2029')
    Path('docs/'+name+'.js').write_text('window.'+name+'='+text+';\n')

acts=json.load(open('build/acts.json'))
info={a['id']:a for a in acts}
titles={a['id']:{x['num']:x['heading'][:220] for x in a['arts']} for a in acts}
catalog={a['id']:[a['title'],a['scope'],a['ru_date'],a['kk_date'],a['category']] for a in rows('catalog')}
for r in rows('instruments'):
    catalog[r['id']].append(r['evidence'])
hits=[]
with open('results/review.csv',encoding='utf-8-sig') as f:
    notes=list(csv.DictReader(f))
for r,c,note in zip(rows('faults'),rows('crosscheck'),notes,strict=True):
    assert c['index']==note['№'] and r['words']==note['Цитата']
    r.update(review=note['Группа'],comment=note['Что проверить'])
    assert int(c['index'])==len(hits)+1
    r.update(c)
    for stem in ('citing','cited'):
        r[stem+'_heading']=titles.get(r[stem+'_act'],{}).get(r[stem+'_article'],'')
    hits.append(r)
labour=load('labour')
notes={r['chapter']+'.'+r['question']:r['note'] for r in rows('labour_findings')}
for q in labour:q['note']=notes.get(q['id'],'')
summary=load('summary')
summary['coverage']=load('coverage')
summary['bilingual']=load('bilingual')
frags=rows('fragments')
summary['modal']=sum(not r['unit'] for r in frags)
summary['bounds']=len(frags)-summary['modal']
summary['both']=sum(h['source']==h['target']=='same' for h in hits)
summary['places']=len({(h['citing_act'],h['citing_article']) for h in hits})
summary['labour']=load('labour_summary')
summary['catalog']=len(catalog)
summary['kk']=sum(bool(r[3]) for r in catalog.values())
index=collections.defaultdict(list)
for a in acts:
    if a['status']=='in-force':
        for x in a['arts']:
            index[a['id']].append([x['num'],x['heading'][:180],int(x['status']=='in-force'),
                                   sum(s=='in-force' for _,s,_ in x['units'])])
edges=[[r[k] for k in ('act','article','path','index','target','target_article','target_path','level','theorem','offset')]
       for r in rows('edges') if r['act']!=r['target']]
summary['pairs']=len({(e[0],e[4]) for e in edges})
direct=collections.defaultdict(collections.Counter)
with open('results/coverage.csv') as f:
    for r in csv.DictReader(f):
        if r['index']!='-1':direct[r['act']][r['reading']]+=1
emit('report',dict(summary=summary,edges=edges,direct=direct,hits=hits,questions=labour,catalog=catalog,schedules=load('schedules')))
emit('articles',index)
emit('phrases',[[r[k] for k in ['act','article','path','phrase','op','unit','number','line','module','row']] for r in frags])
