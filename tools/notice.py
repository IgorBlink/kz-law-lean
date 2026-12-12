"""Pair commencement annotations with the cited instrument by exact date AND
number, including the convocation marker. No fallback by serial alone. Only
the opening formula is compared; an amendment may have its own exception.
"""
import re,csv,sys,json,collections
from datetime import date
from pathlib import Path
from effects import norm,read,render_trigger

STAMP=re.compile(r'\b(\d{2})\.(\d{2})\.(\d{4})\b')
ID=r'(\d+(?:-(?:[IVXІ]+|\d+))?)'
CITE=re.compile(r'(\d{2}\.\d{2}\.\d{4})\s+(?:№|N)\s*'+ID+r'(?:\s+ЗРК)?\s*$',re.I)
NOTICE=re.compile(r'\(ввод(?:ится|ятся) в действие ([^)]{1,220})\)',re.I)
def number(code):
    return code.upper().replace('І','I')

def stamp(s):
    m=STAMP.fullmatch(s)
    if not m:return ''
    try:return date(int(m[3]),int(m[2]),int(m[1])).isoformat()
    except ValueError:return ''

def description(t):
    s=norm(t)
    if s.startswith('с '):
        day=stamp(s[2:])
        if day:return 'fixed',day
    r=read(s)
    if r and not r[2]:return r[0],r[1]
    return 'unknown',''

def identity(text):
    h=text.partition('\n---\n')[0]
    code=re.search(r'^number:\s*"?'+ID+r'(?: ЗРК)?"?\s*$',h,re.M)
    day=re.search(r'^date: (\d{4}-\d\d-\d\d)$',h,re.M)
    if code and day:return day[1],number(code[1])

def classify(observed,clause):
    if observed[0]=='unknown':return 'unparsed'
    if not clause or clause['status']!='candidate':return 'no-clause'
    if (clause['kind'],clause['argument'])==observed:return 'agrees'
    if clause['qualified']=='1':return 'qualification'
    if observed[0]!=clause['kind']:return 'needs-anchor'
    return 'different'

def main(root):
    with open('results/commencement.csv') as fp:acts={r['act']:r for r in csv.DictReader(fp)}
    by=collections.defaultdict(list)
    files={p.stem:p for p in sorted((root/'ru').rglob('*.md'))}
    for a,p in files.items():
        key=identity(p.read_text())
        if key:by[key].append(a)
    revisions=[]
    labour='K1500000414'
    locations={'1':('2/1','1/64'),'26':('2/2','1/4'),'30':('2/3','1/6'),'57':('2/4','1/1'),'60':('2/5','0/3')}
    groups=collections.defaultdict(list)
    states=collections.Counter(); ids=collections.Counter()
    with open('results/notices.csv','w',newline='') as f:
        w=csv.writer(f,lineterminator='\n')
        w.writerow(['act','physical_line','offset','date','number','lookup','cited','kind','argument','comparison','group_id'])
        for a,p in files.items():
            if acts[a]['scope']!='in-force':continue
            for i,t in enumerate(p.read_text().splitlines(),1):
                if not t.startswith('>'):continue
                for m in NOTICE.finditer(t):
                    cite=CITE.search(t[:m.start()])
                    day,code=(stamp(cite[1]),number(cite[2])) if cite else ('','')
                    matches=by.get((day,code),[])
                    state=('no-key' if not code else 'absent' if not matches else
                           'ambiguous' if len(matches)>1 else 'unique')
                    owner=matches[0] if state=='unique' else ''
                    signal=description(m[1])
                    label=classify(signal,acts.get(owner))
                    if label=='different' and a==owner==labour and signal==('fixed','2017-01-01'):
                        n=re.search(r'Сноска\. Статья (\d+) ',t)[1]
                        clause,target=locations[n]
                        revisions.append([a,i,n,target,'204',clause,signal[1]])
                    states[label]+=1
                    ids[state]+=1
                    group=(owner,*signal,label)
                    if group not in groups:groups[group]=[len(groups),0]
                    groups[group][1]+=1
                    w.writerow([a,i,m.start(),day,code,state,owner,*signal,label,groups[group][0]])
    assert sorted(r[2] for r in revisions)==sorted(locations)
    with open('results/labour_revisions.csv','w',newline='') as f:
        w=csv.writer(f,lineterminator='\n')
        w.writerow(['act','physical_line','article','unit','source_article','source_unit','effective'])
        w.writerows(revisions)
    stats=dict(count=sum(states.values()),clusters=len(groups),lookup=dict(ids),labels=dict(states))
    print(stats)
    Path('results/notices.json').write_text(json.dumps(stats,indent=1)+'\n')
    terms=[]
    with open('results/notice_groups.csv','w',newline='') as f:
        w=csv.writer(f,lineterminator='\n')
        w.writerow(['group_id','cited','kind','argument','comparison','count','base_kind','base_argument','base_proof','base_offset'])
        for (owner,k,arg,label),(idx,count) in groups.items():
            r=acts.get(owner,{})
            w.writerow([idx,owner,k,arg,label,count,*[r.get(h,'') for h in ('kind','argument','proof','offset')]])
            target='none'
            if r.get('status')=='candidate':
                batch=int(r['proof'].split('checked')[-1])
                target=f'(KzLaw.Commencement.batch{batch}[{r["offset"]}]?)'
            trigger=render_trigger(k,arg)[0]
            verdict={'no-clause':'noClause','needs-anchor':'needsAnchor'}.get(label,label)
            terms.append(f'  ⟨"{owner}", {trigger}, {target}, {count}, .{verdict}⟩')
    body=['-- Generated by tools/notice.py. Physical lines in results/notices.csv.',
          'import KzLaw.Kernel.Notice','import KzLaw.Commencement','',
          'namespace KzLaw.Notices','open KzLaw.Notice','set_option maxHeartbeats 3000000']
    batches=[]
    for start in range(0,len(terms),60):
        b=start//60
        name='batch'+str(b)
        batches.append(name)
        body+=['',f'def {name} : List Group := [',',\n'.join(terms[start:start+60])+']',
               f'theorem checked{b} : {name}.all Group.valid = true := by decide +kernel']
    body+=['','def clusters := ['+', '.join(batches)+']',
           'theorem count : (clusters.map fun bs => (bs.map Group.count).sum).sum = '+str(stats['count'])+' := by decide +kernel',
           '','end KzLaw.Notices','']
    Path('KzLaw/Notices.lean').write_text('\n'.join(body))
if __name__=='__main__':main(Path(sys.argv[1]))
