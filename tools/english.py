"""Create English navigation labels and review exports. Preserve quotations and source IDs."""
from pathlib import Path
import json,csv,collections

def table(name):
    with Path('results',name+'.csv').open() as f:return list(csv.DictReader(f))
def load(name):return json.loads(Path('results',name+'.json').read_text())
def write(name,rows):
    keys=list(rows[0])
    with Path('results',name+'.csv').open('w',newline='',encoding='utf-8-sig') as f:
        w=csv.DictWriter(f,keys,lineterminator='\n');w.writeheader()
        for row in rows:
            assert list(row)==keys
            w.writerow({k:"'"+v if isinstance(v,str) and v.lstrip().startswith(('=','+','-','@')) else v for k,v in row.items()})
def main():
    data=json.loads(Path('docs/report.js').read_text().split('=',1)[1].strip()[:-1])
    names=json.loads(Path('tools/english_titles.json').read_text())
    assert names.keys()==data['atlas'].keys()
    atlas={r['act']:r for r in table('atlas')}
    faults=collections.Counter(h['citing_act'] for h in data['hits'])
    works=collections.Counter(r['act'] for r in table('work_windows'))
    labels={'missing-unit':'No matching numbered unit','missing-article':'No matching article','unit-in-gap':'Numbering gap','excluded':'Target marked as excluded','level-slip':'Possible hierarchy mismatch'}
    tips={'missing-unit':'Check whether the reference means an unnumbered paragraph or a different edition.',
          'missing-article':'Check the edition, target act and commencement provisions.',
          'unit-in-gap':'Check the numbering before and after the missing item and any exclusions.',
          'excluded':'Check the dates of the reference and exclusion and any transitional provisions.',
          'level-slip':'Check whether an intermediate level may be omitted in this citation.'}
    checks=[]
    for r in data['hits']:
        a,b=r['citing_act'],r['cited_act']
        checks.append(dict(number=r['index'],finding=labels[r['verdict']],source=a,sourceTitle=names.get(a,''),
          article=r['citing_article'],unit=r['citing_unit'],target=b,targetTitle=names.get(b,''),
          targetArticle=r['cited_article'],targetUnit=r['cited_unit'],checked=r['checked_unit'],
          originalExcerpt=r['words'],review=tips[r['verdict']],sourceSnapshot=r['citing_captured'],
          targetSnapshot=r['cited_captured'],sourceComparison=r['source'],targetComparison=r['target'],
          url=r['citing_source'],targetURL='https://adilet.zan.kz/rus/docs/'+b))
    write('review_en',checks)
    coverage=[]
    for a,src in data['sources'].items():
        c=data['catalog'].get(a,['','','',''])
        r=atlas.get(a,{})
        coverage.append(dict(identifier=a,shortEnglishLabel=names.get(a,''),sourceTitle=c[0] or src[1],
            primaryScope=c[1],archiveMatch=src[0],snapshotRU=c[2],snapshotKK=c[3],
            articles=r.get('articles',''),numbered=r.get('positions',''),
            withoutExclusion=int(r['positions'])-int(r['excluded']) if r else '',
            **{k:r.get(k,'') for k in data['tags']},flaggedReferences=faults[a] if r else '',
            workdayUpperBounds=works[a] if r else '',officialPage='https://adilet.zan.kz/rus/docs/'+a))
    write('coverage_en',coverage)
    titles=json.loads(Path('tools/english_questions.json').read_text())
    inputs=json.loads(Path('tools/english_measures.json').read_text())
    assert set(titles)=={r['id'] for r in data['questions']}
    assert set(inputs)=={k for r in data['questions'] for k in r['measures']}
    questions=[[titles[r['id']],[inputs[k] for k in r['measures']]] for r in data['questions']]
    write('labour_en',[dict(question=r['id'],label=name,status=r['status'],rules=len(r['provs']),
          inputs=' | '.join(fields),citations=' | '.join((p[0]+' '+p[1]).strip() for p in r['provs']))
          for r,(name,fields) in zip(data['questions'],questions,strict=True)])
    ballots=table('ballot_sources')
    for i,row in enumerate(ballots):
        assert int(row['id'])==i
        row['tests']=[]
    for r in table('ballot_rules'):
        src=ballots[int(r['id'])]
        assert all(r[k]==src[k] for k in ['act','article','path','index'])
        src['tests'].append([r[k] for k in ('purpose','base','cut','branch')])
    assert all(len(row['tests'])==int(row['components']) for row in ballots)
    scope=[{k:r[k] for k in ('act','article','parent','line','lead','kind','negative','file','module','offset','verb')}
           for r in table('scope_lists')]
    for g in scope:g['items']=[]
    for r in table('scope_items'):
        g=scope[int(r['group'])]
        assert g['act']==r['act'] and g['article']==r['article']
        g['items'].append([r['path'],int(r['index']),int(r['line']),r['body']])
    proofs=json.loads(Path('tools/vat_evidence.json').read_text())
    loadEvidence=json.loads(Path('tools/percentage_evidence.json').read_text())
    groups=table('occurrence_groups')
    for g in groups:g.update(places=[],links=[])
    for r in table('occurrences'):
        groups[int(r['group'])]['places'].append({k:r[k] for k in
            ('index','line','text','leadLine','lead','tableRow','comparison')})
    mentions=table('affiliate_mentions')
    for r in table('occurrence_refs'):
        r['lines']=[m['line'] for m in mentions if m['reference']==r['reference']] or [r['line']]
        groups[int(r['group'])]['links'].append(r)
    review=table('citation_review')
    assert len(review)==len(checks)
    for c,r in zip(checks,review,strict=True):
        assert c['number']==r['number']
        assert r['key']==c['source']+'/'+c['article']+'/'+c['unit']+'->'+c['target']+'/'+c['targetArticle']+'/'+c['targetUnit']
    priority=load('priority')
    priority['bank']=[[v['article'],v['path'],v['index'],v['tag']] for v in table('bank_repeal')]
    priority['evidence']=[{k:r[k] for k in ('rule','act','article','path','line','anchor','kazAnchor')}
                          for r in table('priority_sources') if r['offset']=='0']
    from check_filings import profile
    from itertools import product
    profiles={f'{n}/{e}/{r}/{g}':profile(n,bool(e),bool(r),[None,False,True][g])
              for n,e,r,g in product(range(1,13),range(2),range(2),range(3))}
    filings=[{k:r[k] for k in ('act','article','parent','title','lead','kind','mode','line','file','module','offset','excluded')}
             for r in table('filings')]
    for g in filings:g['items']=[]
    for r in table('filing_items'):
        filings[int(r['group'])]['items'].append([r[k] for k in ('path','index','line','body')])
    transfer=load('transfers')
    transfer['years']={}
    for r in table('transfer_amounts'):
        if r['language']!='ru':continue
        period=transfer['years'].setdefault(r['year'],{})
        schedule=period.setdefault(r['kind'],dict(act=r['act'],articles={},lines={}))
        d=r['direction']
        schedule['articles'][d]=r['article']
        schedule['lines'].setdefault(d,[]).append([int(r['region']),int(r['thousands'])])
    transfer['tables']={}
    for r in table('transfer_annexes'):
        if r['section']=='0' or r['annex']=='2' and r['section'] in ('1','8'):
            transfer['tables'].setdefault(r['annex']+'/'+r['section'],{})[r['region']]=[
                int(r[k]) if r[k] else None for k in ('2026','2027','2028')]+[int(r['line'])]
    mci=[{k:v for k,v in r.items() if k not in ('sha256','mirror','mirrorLine','shard')} for r in table('mci')]
    parents=[{k:r[k] for k in ('id','act','article','parent','index','source','group','kind','mode','live','excluded',
                               'prior','file','line','endLine','context','module','offset')} for r in table('parents')]
    extra={(r['id'],r['index']):r['body'] for r in table('parent_context')}
    for p in parents:p['slots']=[]
    for r in table('parent_items'):
        g=parents[int(r['id'])]
        g['slots'].append([r['path'],int(r['index']),int(r['line']),int(r['live']),extra.get((r['id'],r['index']),'')])
    starts=[{k:r[k] for k in ('id','act','article','path','index','file','line','kind','argument',
                                'qualified','form','target','targetPath')} for r in table('starts')]
    courtEnds={r['id']:r['endExclusive'] for r in table('court_targets') if r['endExclusive']}
    parallel=dict(shared=table('shared_passages'),insurance=table('insurance_comparison'),
                  evidence=table('parallel_sources'),terms=[{k:v for k,v in r.items() if k not in ('key','shard')}
                                                        for r in table('paired_terms')],
                  states=dict(collections.Counter(r['comparison'] for r in table('connectives'))))
    edits=dict(sources=table('insertion_sources'),labels=table('insertion_labels'),
               warnings=table('number_checks'),acts=table('amendment_inventory'),
               ops=[[r[k] for k in ('source','group','command','first','last','operation','act','article',
                                     'path','result','nextMatch','laterText')] for r in table('insertions')])
    modality=dict(signs=table('signed_vat_sources'),opposites=table('modal_opposites'),
                  evidence=table('modal_sources'),paths={r['act']:[r['ru'],r['kk']] for r in table('modal_files')},
                  held=dict(collections.Counter(r['reason'] for r in table('modal_review'))),
                  rules=[{k:r[k] for k in 'act article path index line force kkLine kkForm word start end'.split()}
                         for r in table('modal_predicates')])
    carveouts=dict(evidence=table('recount_sources'),versions=table('recount_edits'),
                  paths={r['act']:[r['ru'],r['kk']] for r in table('carveout_files')},
                  held=dict(collections.Counter(r['reason'] for r in table('carveout_review'))),
                  rules=[{k:r[k] for k in 'act article path index line kind kkLine start stop inner until'.split()}
                         for r in table('carveouts')])
    procedures=dict(evidence=table('procedure_sources'),pairs=table('procedure_pairs'),targets=table('trainee_targets'),
        paths={r['act']:[r['ru'],r['kk']] for r in table('procedure_files')},
        held=dict(collections.Counter(r['reason'] for r in table('procedure_review'))),
        rules=[{k:r[k] for k in 'act article path index line kind sign guard first last cue after start stop kkLine kkSign'.split()}
               for r in table('procedures')])
    members=collections.defaultdict(list)
    for r in table('grouped_targets'):
        members[r['group']].append([r[x] for x in 'article path index status baseline firstSeen'.split()])
    grouped=dict(paths={r['act']:[r['ru'],r['kk']] for r in table('grouped_files')},
        held=dict(collections.Counter(r['reason'] for r in table('grouped_review'))),
        rules=[dict({k:r[k] for k in 'act article path index line role join transition eligible kkLine extra unresolved'.split()},
               targets=members[r['id']]) for r in table('grouped')])
    triggers=dict(paths={r['act']:[r['ru'],r['kk']] for r in table('trigger_files')},
        held=dict(collections.Counter(r['reason'] for r in table('trigger_review'))),
        references=table('grouped_followup'),evidence=table('trigger_sources'),
        rules=[{k:r[k] for k in 'act article path index line kind sign form cue after first last start stop kkLine'.split()}
            for r in table('triggers')])
    obligations=dict(paths={r['act']:[r['ru'],r['kk']] for r in table('obligation_files')},
        held=dict(collections.Counter(r['reason'] for r in table('obligation_review'))),
        evidence=table('debt_sources'),
        rules=[{k:r[k] for k in 'act article path index line action kind sign form cue after first last start stop kkLine note'.split()}
            for r in table('obligations')])
    clemency=dict(rules=table('clemency_rules'),timing=table('clemency_timing'),sources=table('clemency_sources'))
    treaties=dict(rules=table('treaty_directions'),sources=table('treaty_sources'))
    enumerations=dict(paths={r['act']:r['ru'] for r in table('enumeration_files')},
        rules=[[r[k] for k in ('act','article','path','index','parentIndex','headLine','line','role')] for r in table('enumerations')])
    raw=dict(enumerations=enumerations,treaties=treaties,headingReadings=table('heading_readings'),clemency=clemency,obligations=obligations,triggers=triggers,grouped=grouped,procedures=procedures,carveouts=carveouts,modality=modality,edits=edits,parallel=parallel,starts=starts,courtEnds=courtEnds,startInventory=table('start_inventory'),editions=table('edition_groups'),series=table('series'),parents=parents,parentStats=load('parents'),mci=mci,mciStats=load('mci'),mciRates=[r for r in table('mci_rates') if r['language']=='ru'],
             carFees=[r for r in table('plate_fees') if r['language']=='ru'],
             zoneRates={r['row']:r for r in table('zone_rates') if r['language']=='ru'},
             mciSources=table('mci_sources'),transfer=transfer,filings=filings,profiles=profiles,filingStats=load('filings'),priority=priority,citationReview=review,ages=table('ages'),ageStats=load('ages'),ageEdits=table('scientist_edits'),
             pensionSources=table('pension_sources'),duplicates=groups,duplicateStats=load('occurrences'),scopeLists=scope,scopeStats=load('scope_lists'),vatNotes={k:proofs[k][0] for k in ('ulytau','kostanay')},titles=names,labels=labels,tips=tips,calendar=load('work_calendar'),questions=questions,
             restrictions=[{k:r[k] for k in ('termId','head','join','alternative','cue','start','parent','alternativeParent')}
                           for r in table('restrictions')],restrictionStats=load('restrictions'),
             carePublication=json.loads(Path('tools/care_evidence.json').read_text())['publication'],
             percentages=[{k:v for k,v in r.items() if k not in ('sha256','kkHash','shard')} for r in table('percentages')],
             percentPairs=table('percentage_pairs'),percentEvidence=loadEvidence,percentStats=load('percentages'),
             ombudsman=[{k:v for k,v in r.items() if not k.endswith('Sha256')} for r in table('ombudsman')],
             ends=table('article_ends'),headings=table('heading_sources'),tax=load('tax_tables'),ballots=ballots,ratios=load('ballot_checks')['ratios'])
    out=json.dumps(raw,ensure_ascii=False,separators=(',',':')).replace('<','\\u003c')
    Path('docs/english-data.js').write_text('window.english='+out+';\n')
    print('English act labels',len(names),'archive IDs',len(coverage),'citation review rows',len(checks))
if __name__=='__main__':main()
