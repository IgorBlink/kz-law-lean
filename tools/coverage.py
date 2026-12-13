"""A denominator for all in-scope parsed locations. Occurrence index separates duplicate paths."""
from pathlib import Path
import json, csv, collections

def main(base=False):
    enumerated=set()
    if base:
        from io import StringIO
        pending=set()
    else:
        with open('results/enumerations.csv') as f:
            for r in csv.DictReader(f):
                enumerated.update((r['act'],r['article'],int(r[t])) for t in ('index','parentIndex'))

    manual=collections.Counter()
    for q in json.load(open('results/labour.json')):
        for n,p,*_ in q['provs']:manual['K1500000414',n,p]+=1
    with open('results/ages.csv') as f:
        ages={(r['act'],r['article'],int(r['index'])) for r in csv.DictReader(f)}
    # Article 12-1. Check point 1 and the eleven listed grounds.
    # Both printed points 2 remain flagged as ambiguous.
    checks={('Z980000220_','12-1','1')}
    checks.update(('Z980000220_','12-1','2/'+str(i)) for i in range(1,12))
    # Repeal dates are a separate layer. No substantive credit for merely
    # having a date. Keep repeated item numbers in the ambiguity column.
    with open('results/priority_sources.csv') as f:
        for r in csv.DictReader(f):
            if r['rule']=='start' and r['offset']!='0':continue
            checks.add((r['act'],r['article'],r['path']))
    # Article 42. Agenda items are only modelled for selection of the vote count.
    checks.update(('Z970000094_','42',p) for p in ['3','5','6','7','8','9','11','15'])
    checks.update(('Z970000094_','42','5/'+str(i)) for i in range(1,23))
    checks.update(('Z2500000245','59',p) for p in ['8','8/1','8/2','8/3','8/4','8/5'])
    checks.add(('Z2500000245','66','5'))
    # Keep specific filing, age, calculation and programme tests separate.
    for art,paths in [('199',['1','3']),('200',['1','1/1','1/2','1/3','1/4','1/5','2','2/1','2/2']),
                      ('205',['0/2']),('206',['1']),('207',['1','2','2/1','2/2','3','4'])]:
        checks.update(('K2300000224',art,p) for p in paths)
    checks.update(('Z2400000103',art,p) for art,p in [('30','2'),('31','1'),('31','3')])
    for a,n,paths in [('K2500000214','363',['0/1','0/2','0/3','0/4']),('K2500000214','403',['']),
                      ('Z1500000314','11',['2/1','2/3','2/4']),('Z1500000314','12',['2'])]:
        checks.update((a,n,p) for p in paths)
    for n,paths in [('576',['2','3']),('578',['1']),('600',['12','12/1','12/2']),('602',['1']),
                    ('603',['2']),('604',['1/1','1/2']),('615',['3']),('830',[''])]:
        checks.update(('K2500000214',n,p) for p in paths)
    checks.update([('Z030000444_','12','3'),('Z030000444_','12','4'),('Z030000444_','16','3')])
    for a,n,paths in [('K1100000518','1',['1/8','1/17-3']),('Z970000094_','2',['0/16']),
                      ('Z020000345_','1',['0/2','0/9','0/10']),('Z1500000285','1',['0/2','0/3']),
                      ('K2300000224','90',['1','2','3','4','8']),('K2300000224','91',['1'])]:
        checks.update((a,n,p) for p in paths)
    for n,paths in [('10',['1','2','2/1','2/2','2/3','2/4','2/5','2/6','2/7','2/8','2/9','2/10','3','4','5']),
                    ('12',['1','2','3']),('42',['2','3/1','3/1-1','3/2','3/3','4','5']),('43',['1','2','3','4'])]:
        checks.update(('Z1600000480',n,p) for p in paths)
    checks.update(('K1500000414','204',p) for p in ['2','2/1','2/2','2/3','2/4','2/5'])
    checks.add(('K1500000414','23','2/26-1'))
    checks.update(('K1500000414','87',p) for p in
                  ['1','1/1','1/2','2','3','3/1','3/2','4','5','5/1','5/2','5/3','5/4','5/5','5/6','5/7','6'])
    checks.update(('K2000000360','87',str(i)) for i in range(1,6))
    # Selected excise, extraction and excess-profit calculations. The cell audit
    # alone does not count as a model, nor does the reference to Article 761.
    for n,paths in [('537',['6/1']), ('778',['1/1','1/2']), ('800',['']),
                    ('807',['2/2','2/3','2/4','2/5']), ('808',[''])]:
        checks.update(('K2500000214',n,p) for p in paths)
    # The four listed groups and the article-level tests are separate sources.
    checks.update(('Z060000113_', '1', '0/'+str(i)) for i in range(1,5))
    checks.update(('Z060000113_', str(n), '') for n in (1,2,3,4,5,11,12,13,14,18,19))
    # Constitution: restrictions, changeover and the separate rule on holidays.
    for art,total in [('41',3),('94',2),('95',6),('96',3)]:
        checks.update(('K2600000000',art,str(i)) for i in range(1,total+1))
    checks.add(('Z010000267_','3',''))
    # Count source clauses, not every date-bound target or automatically extracted phrase.
    with open('results/boundaries.csv') as f:
        checks.update((r['act'],r['source_article'],r['source_unit']) for r in csv.DictReader(f))
    # Manual applications of the general list semantics and the selected rules of ch. 77.
    for a,n,paths in [('K1500000414','27',['0/1','0/2','0/3']),
                      ('K1500000375','35',['1','2','2/1','2/2','3','3/1','3/2','3/9','3-1']),
                      ('K1500000375','143',['3','3/1','3/2','3/3','3/4']),
                      ('K2500000214','718',['1','2','2/1','2/2','2/3']),
                      ('K2500000214','719',['1','2','3','4','5']),
                      ('K2500000214','720',['1','2','3','4']),
                      ('K2500000214','721',['1','2','2/1','2/2','2/3','2/4','3','4'])]:
        checks.update((a,n,p) for p in paths)
    # Domestic passenger provisions. External order 545 is outside this denominator.
    for a,n,paths in [('Z940007000_','13',['']),('Z010000266_','67',['1','1/3']),
                      ('Z030000476_','20',['1','1/4','1/6']),('Z020000284_','112',['3','3/1','3/2']),
                      ('Z040000574_','52',['1','1/2'])]:
        checks.update((a,n,p) for p in paths)
    # Only the five modeled shipping rules count. An amendment match alone earns no credit.
    checks.update(('Z020000284_', '95', str(i)) for i in range(1,6))
    # These specializations supply separate role, meeting and election tests.
    checks.update([('Z060000163_','19',k) for k in ('2','3','5')])
    checks.update([('Z060000163_','20','3'),('Z1800000133','12','2'),('Z1800000133','24','4'),
                   ('Z1500000383','9','5'),('Z2400000103','15','21')])
    with open('results/modal_predicates.csv') as f:
        modal_keys={(r['act'],r['article'],int(r['index'])) for r in csv.DictReader(f)}
    checks.update([('K2500000214','350','4'),('K2500000214','488','1'),('K2500000214','488','2')])
    # Election rules cover the stated grounds, counting fields and recount,
    # leaving dates outside the two pinned editions to independent review.
    checks.update(('Z950002464_','42',p) for p in ['2','3','3-1'])
    checks.update(('Z950002464_','43',p) for p in ('1 3 3-1 4 4/1 4/2 4/3 4-1 4-1/1 4-1/2 '
        '4-1/2-1 4-1/3 4-1/4 4-1/5 5 5/1 5/2 5/3 5/4 7 7-1').split())
    checks.update(('Z1200000056','14',p) for p in ('7','7/1','7/2','7/3'))
    checks.add(('K1500000414','45','2'))
    checks.update(('K940001000_',n,p) for n,p in [('286',''),('287','1'),('287','2'),('287','3'),('288',''),('289','2')])
    checks.add(('Z930005000_','1',''))
    with open('results/heading_readings.csv') as f:
        checks.update((r['act'],r['article'],'') for r in csv.DictReader(f))
    with open('results/clemency_rules.csv') as f:
        # Physical positions only. Three reconstructed pieces share Article 25(2).
        checks.update((r['act'],r['physical'],r['path']) for r in csv.DictReader(f))
    with open('results/obligations.csv') as f:
        obligations={(r['act'],r['article'],int(r['index'])) for r in csv.DictReader(f)}
    with open('results/triggers.csv') as f:
        triggers={(r['act'],r['article'],int(r['index'])) for r in csv.DictReader(f)}
    with open('results/grouped.csv') as f:
        citation_conditions={(r['act'],r['article'],int(r['index'])) for r in csv.DictReader(f)
                 if r['eligible']=='1' and r['index']!='-1'}
    with open('results/procedures.csv') as f:
        procedures={(r['act'],r['article'],int(r['index'])) for r in csv.DictReader(f)}
    with open('results/procedure_pairs.csv') as f:
        checks.update((r['act'],r['article'],r['path']) for r in csv.DictReader(f))
    with open('results/carveouts.csv') as f:
        exclusions={(r['act'],r['article'],int(r['index'])) for r in csv.DictReader(f)}
    # Temporal scope, not a claim about the substantive activity regulated.
    for a,n,paths in [('Z2600000297','60',['1','2','2/1','2/2']),('Z2600000298','23',['1','2']),
                      ('K2600000253','148',['1','1/1','1/2','2','2/1','2/2']),
                      ('K2600000253','61',['3']),('K2600000253','57',['']),('K2600000253','58',['']),
                      ('Z010000242_','20',['0/11-1','0/23-19','0/23-20','0/23-22','0/23-25','0/23-26']),
                      ('Z010000242_','24',['1/17-6']),('Z010000242_','25',['1/18-6']),
                      ('Z010000242_','32-1',['1'])]:
        checks.update((a,n,p) for p in paths)
    for a,n,paths in [('Z100000274_','14',['1','2','3']),
                      ('Z100000274_','30',['1','1/1','1/2','1/3','1/4','1/5','1/6','1-1']),
                      ('K990000409_','454',['1','2','3','4']),('K940001000_','173',['']),
                      ('K940001000_','175',[''])]:
        checks.update((a,n,p) for p in paths)
    for a,n,paths in [('Z1600000480','14',['1','2','3']),('K2000000350','64',['3']),
                      ('K2000000350','65',['1','2','3']),('K2000000350','76',['1','2','3','5']),
                      ('K1400000231','48',['2','3','4']),('K1400000231','409',['4']),
                      ('K1400000231','411',['2']),('K2100000400','95',['3']),
                      ('Z1100000413','112',['3']),('Z1400000176','7',['3']),
                      ('Z1400000176','118-1',['2/3']),('Z040000588_','1',['0/19','0/20-3']),
                      ('Z040000588_','19-1',['5','5/15','6'])]:
        checks.update((a,n,p) for p in paths)
    for a,n,paths in [('K1400000235','44',['1','2','3']),('K1400000235','65',['1']),('K1400000235','66',['1']),
                      ('K1400000235','239',['','3','4']),('K1400000235','402',['4']),
                      ('K1400000235','517',['3','3/1','3/2','3/3','4']),('K1400000235','571',['6','9']),
                      ('K1400000235','623',['','0/1','0/2','0/3','0/4']),('K1400000226','56',['2','3']),
                      ('K1400000226','179',['4']),('K1400000226','293',['2'])]:
        checks.update((a,n,p) for p in paths)
    for a,n,paths in [('K940001000_','339',['1','2','3','4']),('K940001000_','340',['']),
                      ('K940001000_','342',['1']),('K940001000_','345',['1','2']),('K940001000_','348',['1']),
                      ('K2600000000','5',['3']),('Z1600000480','6',['2']),('Z050000054_','20-1',['']),
                      ('K1500000414','2',['3'])]:
        checks.update((a,n,p) for p in paths)
    for a,n,paths in [
        ('Z1400000228','1',['0/1','0/18','0/47']),('Z030000476_','1',['0/11','0/17-2','0/25']),
        ('Z070000306_','1',['0/2','0/6','0/8']),('Z100000274_','1',['0/15']),
        ('Z040000588_','1',['0/25']),('Z1800000204','4',['0/29']),('Z2400000120','1',['0/30']),
        ('Z010000178_','1-1',['0/6']),('Z060000126_','1',['0/10-2']),('Z1200000056','1',['0/3']),
        ('Z1200000532','1',['0/30-1','0/39','0/42-1','0/44']),('Z1200000532','8',['4-1']),
        ('Z970000094_','22',['1','2','3'])]:
        checks.update((a,n,p) for p in paths)
    for n,paths in [('1',['0/11']),('3',['1']),('5',['1','1/1','1/2','1/3','1/4','2','3']),
                    ('6',['1','2','2/1','2/2','2/3','2/4','2/5']),('16',['3','4','5']),('17',['1']),
                    ('18',['1','1/1','1/1-1','1/2','1/3','1/4','4'])]:
        checks.update(('Z2200000178',n,p) for p in paths)
    # Independent tests for the identified portions only.
    for n,paths in [('7',['2/6','2/7','2/8','2/9']),('11',['1','2','3']),('34',['3']),
                    ('35-1',['1','2','2/1','2/2','3','3/1','3/2','3/3','3/4','3/4-1','3/4-2','3/5','5']),
                    ('37',['1','3','6']),('42',['1','2'])]:
        checks.update(('Z1600000480',n,p) for p in paths)
    checks.update(('Z1900000293','8',p) for p in ['2','3','3/1','3/2','3/3','3/4','3/5'])
    for art,paths in [('13',['1','2','3','4','5']),('84',['2','3','4','4-1','5']),
                      ('61',['1','2','3']),('113',['1','2','3','4'])]:
        checks.update(('K1500000414',art,p) for p in paths)
    checks.update(('Z010000267_',n,'') for n in ['2','5'])
    # Limit direct coverage to the tested parts of the definitions, age,
    # identity and agreement. Routing a cross-reference to another item
    # does not model that item's substantive disqualification.
    checks.update(('K1100000518','1',p) for p in ('1/5','1/17'))
    checks.update(('Z020000345_','1',p) for p in ('0/1-1','0/8','0/8-1','0/8-2'))
    checks.update(('Z020000345_','28-2',p) for p in ('1','2','3','3/1'))
    # Only the specified parts of the VAT registration analysis.
    for art,paths in [('64',['1']),
                      ('99',['1','1/1','1/2','1/3','3','3/1','3/2','3/3','3/4','3/5','4','4/1','4/2','8']),
                      ('100',['']),
                      ('101',['1','2','2/1','2/2','2/3','2/4','3','4','5','5/1','5/2']),
                      ('102',['2','3','4']),('447',['1','1/1','1/2']),
                      ('449',['1','1/1','1/2','1/3'])]:
        checks.update(('K2500000214',art,p) for p in paths)
    # Each threshold has a manually reviewed unit and base. Do not count skipped hits.
    # Keep the occurrence index. An article-level hit cannot cover a numbered child.
    # Seven transfer acts have a numbered domestic index. The eighth
    # (2023–25) stays in the secondary ledger, outside this denominator.
    from transfers import ACTS as transfer_acts, CODE as budget_code
    checks.update((a,n,p) for a in transfer_acts if a!='Z2200000161'
                  for n in ('1','2') for p in ('1','2','3'))
    checks.update((budget_code,'79',p) for p in ('1','2','3'))
    checks.add((budget_code,'80','1'))
    checks.update((transfer_acts[-1],n,'') for n in ['3','4']+['annex'+str(i) for i in range(1,6)])
    # Act 73-V. Only Art. 6(1)'s twelve document types, the Art. 7
    # field and language tests and the ten surviving Art. 19 alternatives.
    for n,paths in [('6',['1']+['1/'+str(i) for i in range(1,13)]),
                    ('7',['1','2','2-1','3']+['1/'+str(i) for i in range(1,10)]),
                    ('19',['0/'+str(i) for i in range(1,12) if i!=5])]:
        checks.update(('Z1300000073',n,p) for p in paths)
    with open('results/filing_items.csv') as f:
        filings={(r['act'],r['article'],int(r['index'])) for r in csv.DictReader(f)}
    # Residence-year compensation, pay and leave. Vehicle issue rates
    # sit in unnumbered continuations of 667(3), under item 7.
    checks.update(('Z920003600_','12','0/'+str(i)) for i in range(1,6))
    checks.update(('Z920003600_','13',p) for p in ('0/1','0/3'))
    checks.update(('K2500000214','667',p) for p in ('3','3/7'))
    with open('results/mci.csv') as f:
        mci={(r['act'],r['article'],int(r['index'])) for r in csv.DictReader(f)}
    # The parent-level direction and the newly recovered items are separate
    # from earlier individual tests. Preserve every earlier automatic label.
    checks.update(('K2500000214','55',p) for p in ('2','2/1','2/24'))
    # Article 9-5 references before and after Act 352. Keep the automatic
    # grouped-citation supplement outside the semantic coverage count.
    checks.update(('Z030000474_','9-5',p) for p in ('8/7','9/2','10/4','13'))
    checks.add(('Z030000423_','4-1','1'))
    # Attribute the computation to the commencement clause itself. No
    # legal rule gains coverage simply because another clause dates it.
    with open('results/starts.csv') as f:
        openings={(r['act'],r['article'],int(r['index'])) for r in csv.DictReader(f)}
    # Review queues, text matches and one-word connector hits earn no credit.
    # Only paired named operands with a rule and a unique address count.
    with open('results/paired_terms.csv') as f:
        pair_keys={(r['act'],r['article'],int(r['index'])) for r in csv.DictReader(f)}
    parent_groups=set()
    for name in ('parents','parent_items'):
        with open('results/'+name+'.csv') as f:
            parent_groups.update((r['act'],r['article'],int(r['index'])) for r in csv.DictReader(f)
                                 if name=='parents' or r['added']=='1')
    ballots=set()
    for name in ['ballot_rules','meeting_sites']:
        with open('results/'+name+'.csv') as f:
            ballots.update((r['act'],r['article'],int(r['index'])) for r in csv.DictReader(f))
    with open('results/dependencies.csv') as f:
        dependencies={(r['act'],r['article'],int(r['index'])) for r in csv.DictReader(f)}
    with open('results/subjects.csv') as f:
        subjects={(r['act'],r['article'],int(r['index'])) for r in csv.DictReader(f)}
    with open('results/restrictions.csv') as f:
        subjects.update((r['act'],r['article'],int(r['index'])) for r in csv.DictReader(f))
    with open('results/gates.csv') as f:
        gates={(r['act'],r['article'],int(r['index'])) for r in csv.DictReader(f)}
    with open('results/sanctions.csv') as f:
        sanctions={(r['act'],r['article'],int(r['index'])) for r in csv.DictReader(f)}
    with open('results/deadlines.csv') as f:
        deadlines={(r['act'],r['article'],int(r['index'])) for r in csv.DictReader(f)}
    with open('results/clauses.csv') as f:
        clauses={(r['act'],r['article'],int(r['index'])) for r in csv.DictReader(f)}
    with open('results/relation_items.csv') as f:
        related={(r['act'],r['article'],int(r['index'])) for r in csv.DictReader(f)}
    with open('results/scope_items.csv') as f:
        related.update((r['act'],r['article'],int(r['index'])) for r in csv.DictReader(f))
    with open('results/list_items.csv') as f:
        grouped={(r['act'],r['article'],int(r['index'])) for r in csv.DictReader(f)}
    with open('results/percentages.csv') as f:
        percentages={(r['act'],r['article'],int(r['index'])) for r in csv.DictReader(f)}
    modal,bounds=collections.Counter(),collections.Counter()
    for r in csv.DictReader(open('results/fragments.csv')):
        target=bounds if r['unit'] else modal
        target[r['act'],r['article'],int(r['index'])]+=1
    totals=collections.Counter()
    with (StringIO() if base else open('results/coverage.csv','w',newline='')) as f:
        add=csv.writer(f,lineterminator='\n').writerow
        add(['act','article','path','index','status','reading','labour_rules','numeric_phrases','modal_phrases'])
        for act in json.load(open('build/acts.json')):
            for art in act['arts']:
                a,n=act['id'],art['num']
                counts=collections.Counter(p for p,s,_ in art['units'] if s=='in-force')
                for idx,(p,s,_) in enumerate([('',art['status'],0)]+art['units'],-1):
                    key=a,n,p
                    position=a,n,idx
                    live=art['status']==s=='in-force'
                    if not live:scope='excluded'
                    elif counts[p]>1:scope='ambiguous-path'
                    elif manual[key] or key in checks or position in ballots:scope='manual-partial'
                    elif position in grouped:scope='list-rule'
                    elif position in related:scope='relation'
                    elif position in clauses:scope='clause'
                    elif position in deadlines:scope='time-window'
                    elif position in sanctions:scope='sanction'
                    elif position in gates:scope='gate'
                    elif position in subjects:scope='subject'
                    elif position in dependencies:scope='dependency'
                    elif bounds[position] or modal[position]:scope='fragment'
                    elif position in percentages:scope='percentage'
                    elif position in ages:scope='age'
                    elif position in filings:scope='list-rule'
                    elif position in mci:scope='fragment'
                    elif position in parent_groups:scope='list-rule'
                    elif position in openings:scope='time-window'
                    elif position in pair_keys or position in modal_keys or position in exclusions or position in procedures or position in citation_conditions or position in triggers or position in obligations:scope='fragment'
                    elif position in enumerated:scope='list-rule'
                    else:scope='unmodelled'
                    if base and scope=='unmodelled' and '/' in p:pending.add(position)
                    exact=live and counts[p]<=1
                    add([a,n,p,idx,'live' if live else 'excluded',scope,
                         manual[key] if exact else '',bounds[position] if live else '',modal[position] if live else ''])
                    if idx>=0:totals[scope]+=1
    if base:return pending
    Path('results/removed_articles.csv').write_bytes(Path('build/removed_articles.csv').read_bytes())
    Path('results/coverage.json').write_text(json.dumps(dict(sorted(totals.items())),indent=1)+'\n')
    print(totals)
    with open('build/skipped.csv') as f:
        Path('results/skipped.csv').write_text(f.read())
    with open('build/refs.jsonl') as f,open('results/deferred.csv','w',newline='') as g:
        w=csv.writer(g,lineterminator='\n')
        w.writerow(['reason','act','article','path','index','target_acts','target_article','target_path'])
        for s in f:
            r=json.loads(s)
            if r['verdict'] in ['ambiguous-target','other-edition','transitional','stale-snapshot','range']:
                w.writerow([r['verdict'],*r['src'],r['src_index'],' '.join(r['dst_acts']),r['art'],r['path']])
if __name__=='__main__':main()
