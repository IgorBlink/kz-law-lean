"""Conservative, context-open readings. Line numbers refer to parse.py's pinned lines.jsonl."""
import collections, csv, json, re
from pathlib import Path

NUMS = dict(zip('одного двух трех четырех пяти шести семи восьми девяти десяти одиннадцати двенадцати тринадцати четырнадцати пятнадцати шестнадцати семнадцати восемнадцати девятнадцати'.split(),range(1,20)))
NUMS.update(одной=1, одного=1, один=1, одна=1, две=2, два=2, три=3, четыре=4, пять=5, шесть=6, семь=7, восемь=8, девять=9, десять=10, пятнадцать=15, двадцать=20, тридцать=30, сорок=40, пятьдесят=50, шестьдесят=60, девяносто=90, сто=100, ста=100, двухсот=200)
NUMS.update(zip('двадцати тридцати сорока пятидесяти шестидесяти семидесяти восьмидесяти девяноста'.split(),range(20,100,10)))
UNITS = {
 'calendarDay':r'календарн(?:ых|ого|ый|ые) (?:дней|дня|день)',
 'workingDay':r'рабоч(?:их|его|ий|ие) (?:дней|дня|день)',
 'day':'дней|дня|день', 'day24':'суток|сутки', 'hour':'час(?:а|ов)?', 'week':'недел(?:и|ь|ю)',
 'month':'месяц(?:а|ев)?', 'year':'лет|год(?:а)?', 'person':'человек|работник(?:а|ов)',
 'percent':'процент(?:а|ов)?', 'tenge':'тенге', 'time':'раз(?:а)?',
 'mci':'месячных расчетных показателей|месячного расчетного показателя|мрп'}
N = r'(?:[0-9]{1,6}|'+'|'.join(NUMS)+')'
B = re.compile(r'\b(не менее|не более)(?: чем)? (?:на )?('+N+r'(?: '+N+r')?) ('+'|'.join('(?P<'+k+'>'+u+')' for k,u in UNITS.items())+r')\b')
M = re.compile(r'\b(не (?:вправе|допуска(?:ет|ют)ся|долж(?:ны|ен|на|но)|может быть|обязан[аыо]?|име[ею]т права)|запрещ(?:ено|а[ею]тся)|обязан[аыо]?|долж(?:ны|ен|на|но)|вправе|име[ею]т право)\b')
def read(text):
    s=text.lower().replace('ё','е').replace('\xa0',' ')
    for m in M.finditer(s):
        w=m[0]
        if w=='не может быть' or re.search(r'\b(?:не|если бы|который не) $',s[:m.start()]): continue
        op='mayNot' if w.startswith('не обязан') else 'mustNot' if w.startswith(('не ','запрещ')) else 'may' if w.startswith(('вправе','име')) else 'must'
        yield m,op,'',0
    for m in B.finditer(s):
        # Reject decimals, compound or ambiguous numbers and abbreviated comparative idioms.
        if ' на ' in m[0]: continue
        words=m[2].split()
        vs=[int(w) if w.isdigit() else NUMS[w] for w in words]
        if len(vs)>1 and not (20<=vs[0]<=90 and vs[0]%10==0 and 1<=vs[1]<10 and not any(w.isdigit() for w in words)):continue
        yield m,('floor' if m[1]=='не менее' else 'ceiling'),next(k for k in UNITS if m[k]),sum(vs)

def main():
    out=Path('KzLaw/Fragments')
    out.mkdir(exist_ok=True)
    sites={}
    for a in json.load(open('build/acts.json')):
        for j,x in enumerate(a['arts']):
            sites[a['id'],x['num']]=(j//300,x)
    indices=json.load(open('build/indices.json'))
    rows=[];mods=[];counts=collections.Counter()
    with open('results/fragments.csv','w',newline='') as fp:
        write=csv.writer(fp,lineterminator="\n").writerow
        write(['act','article','path','line','offset','op','unit','number','phrase','module','row','index'])
        for i,line in enumerate(open('build/lines.jsonl'),1):
            a,n,p,t=json.loads(line)
            j,art=sites[a,n]
            ix=indices[i-1]
            assert (ix==-1 and not p) or (ix>=0 and art['units'][ix][0]==p)
            if art['status']!='in-force' or ix>=0 and art['units'][ix][1]!='in-force':continue
            idx='none' if ix==-1 else 'some '+str(ix)
            for m,op,u,v in sorted(read(t),key=lambda r:r[0].start()):
                k,b=divmod(len(rows),180)
                write([a,n,p,i,m.start(),op,u,v if u else '',t[m.start():m.end()],f'F{k}',b,ix])
                term=f'.{op} .{u} {v}' if u else f'.modal .{op}'
                rows.append((f'KzLaw.Acts.{a}.S{j}',f'  ⟨⟨KzLaw.Acts.{a}.«a{n}», "{p}", {idx}⟩, {i}, {m.start()}, {term}⟩'))
                counts[op]+=1
    for k,start in enumerate(range(0,len(rows),180)):
        chunk=rows[start:start+180]
        mod=f'KzLaw.Fragments.F{k}'
        body=['import KzLaw.Kernel.Fragment']+['import '+h for h in sorted({h for h,_ in chunk})]
        body+=['',f'namespace {mod}','open KzLaw.Fragment','set_option maxHeartbeats 2000000',
               'noncomputable def rows : List Row := [',',\n'.join(r for _,r in chunk)+']',
               'theorem sourced : rows.all Row.valid = true := by decide +kernel',f'end {mod}','']
        (out/f'F{k}.lean').write_text('\n'.join(body))
        mods.append('import '+mod+'\n')
    Path('KzLaw/Fragments.lean').write_text(''.join(mods))
    print(len(rows),counts)

if __name__=='__main__':main()
