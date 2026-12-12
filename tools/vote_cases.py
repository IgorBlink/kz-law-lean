"""Independent vote arithmetic and decision tables. Compare each exported Lean result."""
from collections import Counter
import csv,io,json,math,subprocess
from pathlib import Path
from fractions import Fraction
from catalog import write

RATIOS={'majority':(1,2,True),'half':(1,2,False),'twoThirds':(2,3,False),
        'aboveTwoThirds':(2,3,True),'threeQuarters':(3,4,False),'fourFifths':(4,5,False),
        'unanimous':(1,1,False),'oneThird':(1,3,False),'nineteenTwentieths':(19,20,False),
        'twoFifths':(2,5,False),'fifteenPercent':(3,20,False)}
def need(n,c):
    a,b,strict=RATIOS[c]
    value=Fraction(a*n,b)
    return math.floor(value)+1 if strict else math.ceil(value)
def bits(i,n):
    return [bool(i&(1<<k)) for k in range(n)]
def yn(test):return str(test).lower()
def land(n,p,a,b,y):
    if b>p or y>a or a-b>n-p or p>n or b>a or a>n:return 'impossible'
    if n<9 or not n%2 or p<math.ceil(n/2):return 'composition'
    if a<math.ceil(n*2/3) or b<math.ceil(a/2):return 'attendance'
    return 'both' if y>n//2 else 'split' if y>a//2 else 'neither'
def poll(d,o,a,b):
    if a>d or b>o or d+o==0:return 'invalid'
    if not d:return 'emptyClass'
    return [['neither','onlyThree'],['onlyTwo','both']][a>d//2][a+b>(d+o)//2]
def route(i):
    special,interest,major,sole,terms,directors,ordinary,short=bits(i,8)
    p2=directors or short
    p3=short or (directors and ordinary)
    start=next(label for flag,label in [(special,'outside'),(not interest,'noInterest'),(sole,'soleOwner'),
        (major,'majorMeeting'),(terms,'checkTerms'),(p3,'overlap'),(p2,'disinterested'),(True,'board')] if flag)
    return [start,yn(p2),yn(p3)]
def motion(a,v,y):
    if a<50:return ['checkAttendance']*12
    def vote(required):return 'countsMet' if y>=required else 'voteShort'
    ordinary=vote(v//2+1) if v else 'review'
    cls='voteShort' if ordinary=='voteShort' else 'review'
    return [ordinary]+[vote(75)]*5+[vote(51),vote(a//2+1),ordinary,cls,ordinary,'review']
def quorum(n,a):
    def mark(ok):return 'enough' if ok else 'insufficient'
    def lower(p):return 'checkCharter' if n<10000 or p not in range(15,40) else mark(a>=math.ceil(Fraction(n*p,100)))
    return [mark(a>=math.ceil(n/2)),mark(a>=500),'noRepeat',mark(a>=math.ceil(Fraction(n*2,5))),
            'noRepeat','procedure','procedure',lower(14),lower(15),lower(39),lower(40)]
def size(i,j):
    if i>=50:return ['meeting']*2
    if max(i,j)>=25:return ['board','meeting']
    return ['ordinary']*2
def channel(i):
    reg,proxy,authorised,arrived,mixed,postal=bits(i,6)
    if not arrived:return 'paper' if postal else 'absent'
    if reg and (authorised or not proxy) and (mixed or not postal):return 'inPerson'
    return 'check' if postal else 'absent'
def interest(i):return [yn(bool(i%2) and i>=2)]+['false']*5
def rights(i):
    x=bits(i,6)
    return yn(any(x[:3]) or x[3:]==[True,False,False])
CHECKS={'land':(5,land),'poll':(4,poll),'route':(1,route),'quorum':(2,quorum),'motion':(3,motion),
        'size':(2,size),'channel':(1,channel),'interest':(1,interest),'rights':(1,rights)}
TOTAL={'cut':2277,'land':153246,'poll':28900,'route':256,'quorum':33,'motion':17619,
       'size':10201,'channel':64,'interest':32,'rights':64}
def verify(raw):
    counts=Counter();seen=set();spans=Counter();landCounts=Counter();pollCounts=Counter()
    for row in csv.reader(io.StringIO(raw)):
        tag,*r=row
        counts[tag]+=1
        if tag=='cut':
            c=r[0];n=int(r[1]);k=need(n,c)
            arity=2
            expected=[str(k),'met' if n else 'invalid','shortBy 1' if n else 'invalid']
        else:
            arity,calc=CHECKS[tag]
            inputs=tuple(map(int,r[:arity]))
            expected=calc(*inputs)
            if tag=='land':landCounts[expected]+=1
            if tag=='poll':
                pollCounts[expected]+=1
                if expected in ('onlyTwo','onlyThree'):spans[inputs[:2]]+=1
            if isinstance(expected,str):expected=[expected]
        key=tuple(row[:arity+1])
        assert key not in seen,key
        seen.add(key)
        assert expected==r[arity:],(row,expected)
    assert counts==TOTAL
    assert set(spans)=={(i,j) for i in range(1,17) for j in range(1,17)}
    return dict(cases=counts,land=landCounts,poll=pollCounts,splitElectorates=len(spans),ratios=RATIOS)

def main():
    raw=subprocess.check_output(['lake','env','lean','--run','tools/ExportVotes.lean'],text=True)
    report=verify(raw)
    Path('results/ballot_checks.json').write_text(json.dumps(report,indent=1)+'\n')
    out=[]
    for n in range(9,102,2):
        for present in range(need(n,'twoThirds'),n+1):
            lower=need(present,'majority');upper=n//2
            if lower<=upper:
                out.append(dict(members=n,present=present,listedRequired=need(n,'half'),listedPresentRequired=need(present,'half'),
                    firstSplit=lower,lastSplit=upper,wholeCommissionMajority=upper+1))
    write('commission_ranges',out)
    print('Verified vote scenarios',sum(report['cases'].values()),'commission ranges',len(out))
if __name__=='__main__':main()
