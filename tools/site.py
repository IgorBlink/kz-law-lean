"""Build static, dependency-free review data. No network or external assets."""
from pathlib import Path
import collections,csv,json,re
from atlas import TAGS,sections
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
summary['definitions']=load('definition_summary')
terms=collections.defaultdict(list)
for r in rows('definitions'):
    terms[r['term']].append([r[k] for k in ['act','article','path','scope','sha256','module','row']])
shared=[[r['term'],int(r['distinct_texts']),terms[r['term']]] for r in rows('shared_terms')]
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
summary['time']=load('date_summary')
summary['notices']=load('notices')
summary['overrides']=load('overrides')
amendments={file:[list(r.values()) for r in rows(file)] for file in ['overrides','exceptions','instructions','paragraphs','repeated_numbers']}
amendments['paths']={r['id']:r['path'] for r in rows('amendment_paths')}
summary['lists']=load('lists')
summary['conditions']=load('conditions')
def assemble(groups,items):
    data=[]
    for r in rows(groups):
        assert int(r['group'])==len(data)
        data.append(dict(act=r['act'],article=r['article'],parent=r['parent'],line=int(r['line']),kind=r['kind'],
                         file=r['file'],lead=r['lead'],excluded=int(r['excluded']),module=r['module'],
                         offset=int(r['offset']),items=[]))
    for r in rows(items):
        data[int(r['group'])]['items'].append([r['path'],int(r['line']),int(r['guarded']),r['body'],int(r['index'])])
    return data
ruleGroups=assemble('lists','list_items')
relations=assemble('relations','relation_items')
qualifications={}
for r in rows('conditions'):
    i=int(r['group'])+(len(ruleGroups) if r['origin']=='relations' else 0)
    qualifications.setdefault(i,{})[int(r['child'])]=[r['sign'],r['words']]
summary['openings']=load('commencement')
triggers={r['act']:[r[k] for k in ['status','line','kind','argument','qualified','clause','proof','offset']]
          for r in rows('commencement') if r['status']!='not-found'}
timeline=dict(bounds=rows('boundaries'),edges=rows('edge_dates'),clashes=rows('date_conflicts'),
              traces=rows('date_sources'),triggers=triggers)
codes,_=sections()
atlas={r['act']:[r['module'],[[n,' '.join(paths),''.join(ds)] for n,paths,ds in codes[r['act']]]] for r in rows('atlas')}
sourceMap={r['act']:[r['state'],r['otherTitle'],r['marked'],r['file'],r['articles']] for r in rows('source_index')}
extra=collections.defaultdict(list)
for r in rows('extra_articles'):
    extra[r['act']].append([r['article'],r['file'].removeprefix(sourceMap[r['act']][3].removesuffix('README.md'))])
statusIndex=['found','manyHeadings','articleMarked','manyMarkers','emptyLine','marked','parentUnclear']
newPages=collections.defaultdict(dict)
for r in rows('secondary_pages'):
    a,key=r['act'],r['fileKey']
    newPages[a][key]=[r['article'],int(r['copies']),int(r['lines']),int(r['removed']),r['lang'],[]]
for r in rows('secondary_numbers'):
    m=newPages[r['act']][r['fileKey']][5]
    m.append([int(r['line']),r['point'],r['sub'],statusIndex.index(r['lookup']),['text','removed','blank'].index(r['body'])])
def clauseRow(r):
    return [r['act'],r['article'],r['path'],int(r['index']),int(r['line']),r['kind'],r['sign'],
            *[int(r[k]) for k in ['start','first','end','stop','u','v']],r['body'],r['module'],int(r['offset'])]
clauseRows=rows('clauses')
timeRows=rows('deadlines')
intervals=[]
for i,(r,m) in enumerate(zip(timeRows,rows('time_matches'),strict=True)):
    assert i==int(m['row']) and r['sha256']==m['sha256']
    intervals.append([r['act'],r['article'],r['path'],*[int(r[k]) for k in ['index','line','start','stop','event']],
        r['scale'],int(r['qty']),r['relation'],r['anchor'],r['body'],r['module'],int(r['offset']),
        m['status'],m['file'],int(m['line'] or 0)])
embedded=collections.defaultdict(list)
for r in rows('preamble_headers'):
    embedded[r['act']].append([r['article'],int(r['first']),int(r['last']),int(r['occurrences'])])
termsView=[[r['act'],r['article'],r['path'],int(r['index']),r['scope'],r['term'],r['body'],r['file'],int(r['line'])] for r in rows('term_text')]
sanctions=rows('sanctions')
for row in sanctions:row['bands']=[]
for b in rows('penalties'):
    sanctions[int(b['rule'])]['bands'].append([b['kind'],b['actor'],b['label'],b['bound'],int(b['low']),int(b['high']),
                                                int(b['start']),int(b['stop']),b['origin'],int(b['cap'] or 0)])
gates=rows('gates')
for r,m in zip(gates,rows('gate_matches'),strict=True):
    assert r['sha256']==m['sha256']
    r.update(match=m['status'],second=m['file'],secondLine=m['line'])
    for name in ('cue','after','left','right','first','last','split','index','parsed','line'):
        r[name]=int(r[name])
subjects=[[int(r['termId']),r['kind'],r['base'],r['test'],int(r['parent']),r['match'],r['second'],int(r['secondLine'] or 0)]
          for r in rows('subjects')]
depAll=rows('dependencies')
depPaths={r['act']:r['file'] for r in depAll}
depKeys='act article path index line mode target words module offset first end'.split()
pubKeys='act line header ru kk bank state before kind qualified shift ifRussian ifKazakh ifElectronic'.split()
emit('report',dict(summary=summary,powerCases=load('power_cases'),powerStats=load('dependencies'),
     depPaths=depPaths,dependencies=[[r[k] for k in depKeys] for r in depAll],
     publicationStats=load('publication'),printConflicts=rows('print_conflicts'),
     publication=[[r[k] for k in pubKeys] for r in rows('publication')],insolvency=load('insolvency'),subjects=subjects,subjectStats=load('subjects'),
     subjectPairs=rows('subject_pairs'),subjectSources=rows('subject_sources'),moves=rows('moves'),moveStats=load('moves'),gates=gates,gateStats=load('gates'),gateSources=rows('gate_sources'),
     gateCases=load('gate_cases'),gateChanges=rows('gate_edits'),sanctions=sanctions,sanctionStats=load('sanctions'),
     fines=rows('sanction_sources'),removed=rows('removed_articles'),termsView=termsView,operating=rows('operating_sources'),intervals=intervals,edits=rows('revised_times'),windows=load('deadlines'),clockSources=load('time_matches'),
     timing=load('time_cases'),timeEvidence=rows('time_sources'),embedded=embedded,
     windowFiles={r['act']:r['file'] for r in timeRows},clauseCounts=load('clauses'),clauses=list(map(clauseRow,clauseRows)),
     clauseFiles={r['act']:r['file'] for r in clauseRows},exchange=load('exchange'),exchangeSources=rows('exchange_sources'),sources=sourceMap,extra=extra,secondary=newPages,secondaryCounts=load("secondary_counts"),constitution=load("constitution"),constitutionSources=rows("constitution_sources"),sourceCounts=load('source_counts'),
     changes=rows('succession'),construction=rows('construction_sources'),atlas=atlas,tags=TAGS,ruleGroups=ruleGroups,relations=relations,qualifications=qualifications,
     passenger=rows('passenger_sources'),siblings=rows('siblings'),siblingCounts=load('sibling_counts'),decisions=load('decisions'),transitions=load('transitions'),business=rows('business_sources'),timeline=timeline,amendments=amendments,shared=shared,edges=edges,direct=direct,hits=hits,questions=labour,catalog=catalog,schedules=load('schedules')))
emit('articles',index)
emit('phrases',[[r[k] for k in ['act','article','path','phrase','op','unit','number','line','module','row']] for r in frags])
