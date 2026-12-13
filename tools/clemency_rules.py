"""Hand-reviewed partial readings. Spaces mean AND, a vertical bar separates alternatives.
Conditions named in a statute remain evidence inputs where a full submodel is absent.
"""
from clemency_sources import ACTS
from age_sources import open_rows

RULES=[]
def add(y,n,out,terms,unless='',effect='',cut='',item=0):
    prior=[]
    for v in unless.split():
        lo,_,hi=v.partition('-')
        prior.extend(range(int(lo),int(hi or lo)+1))
    assert all(0<k<n for k in prior) and len(set(prior))==len(prior)
    RULES.append(dict(year=y,act=ACTS[y],article=n,item=item,action=out,terms=terms,
        unless=' '.join(map(str,prior)),effect=effect,cut=cut))

def release(y,n,terms,prior='',effect='Release under this article'):
    add(y,n,'release',terms,prior,effect)

def reduce(y,n,fraction,terms,prior='',item=0):
    add(y,n,'reduce',terms,prior,'Reduce the unserved portion by '+fraction,fraction,item)

def procedure(y,n,terms,effect):
    add(y,n,'procedure',terms,'',effect)

def groups(y,fields):
    for i,condition in enumerate(fields,1):
        add(y,1,'member',condition,effect='Listed category in Article 1',item=i)
    release(y,1,'listed lesser' if y==2000 else 'listed',effect='Article 1 release branch')

veterans='warParticipant|warDisability|equivalentVeteran'
spouses='serviceWidow|warDisabledSpouse|equivalentSpouse'
mothers='woman childUnder16|woman disabledChild12|pregnant'
groups(1996,[veterans,spouses,mothers,'man above60|woman above55','disability12',
             'minor noPriorYouthColony','serviceMember disciplinaryBattalion'])
groups(1999,['minor noPriorYouthColony|minorAtOffence noPriorYouthColony',mothers,
             'man childUnder16 noMotherOrGuardian|man disabledChild12 noMotherOrGuardian',
             'woman above50|man above55','parentAbove63 noOtherAbleChild',veterans,spouses,
             'disability12|listedClinicalGroup','listedActiveTB','serviceMember disciplinaryUnit|serviceMember arrest'])
groups(2000,['minor|minorAtOffence','woman dependentMinor|woman dependentDisabledChild12|pregnant',
             'woman above55|man above60',veterans,'disability12'])

for y in (1996,1999):
    early=y==1996
    release(y,2,'minor custody cap60 third','1')
    release(y,3,'firstCustody custody cap36' if early else 'firstCustody custody cap60 lesser','1')
    release(y,4,'firstCustody custody cap60 third' if early else 'firstCustody custody cap72 third','1 3')
    release(y,5,'custody near' if early else 'convicted near','1-4')
    release(y,6,'custody cap36 third','1-5')
    release(y,7,'settlement96 half' if early else 'settlement99 half','1-6')
    release(y,8,'nonCustodial principal notReplaced')
    release(y,10 if early else 9,'negligent half' if early else 'negligent third')
    reduce(y,12 if early else 11,'1/2','minor custody cap60','1 2')
    reduce(y,14 if early else 13,'1/3','atMostOnePrior third','1-11' if early else '1-10')
    reduce(y,15 if early else 14,'1/2' if early else '2/3','negligent','1 10' if early else '1 9')
    reduce(y,17 if early else 15,'1/3' if early else '1/2','minor halfReading|woman halfReading','1-15' if early else '1-14')
    procedure(y,22 if early else 23,'courtApplies','Prosecutor participation required')
    procedure(y,33 if early else 29,'correctiveWork internalOrder prosecutorApproved','Corrective work ends on the date of that order')
    procedure(y,35 if early else 31,'earlierPardonCut|earlierAmnestyCut','Use the revised term')
    procedure(y,41 if early else 34,'afterSixMonthWindow','Use the procedure in Articles '+('20 and 44' if early else '21 and 36'))

release(1996,9,'exile principal|exile additional|expulsion principal|expulsion additional')
release(1996,11,'ssr232|ssr233|ssr236')
reduce(1996,13,'1/2','firstCustody custody cap60','1 3-5')
add(1996,19,'exclude','persistentBreach|priorPardonRelease newIntentional|priorAmnestyRelease newIntentional|woman commuted especiallyDangerous',effect='Article 17 excluded')
procedure(1996,23,'coveredTerminationOrder','Prosecutor approval required')
procedure(1996,27,'group25|group26','Supporting documents are the basis for this category')
procedure(1996,38,'specifiedTreatment medicalCompletion','Treatment completion condition for implementation satisfied')

for y in (1999,2000):
    release(y,10 if y==1999 else 7,
        ('serviceMember militaryOffence lesser' if y==1999 else 'serviceMember militaryOffence')+'|liableForService draftEvasion')
    n=12 if y==1999 else 8
    prior='1 3-6' if y==1999 else '1-7'
    small='custody intentional lesser' if y==1999 else 'custody lesser'
    reduce(y,n,'1/2',small+'|custody serious half',prior)
    reduce(y,n,'1/2',small,prior,1)
    reduce(y,n,'1/2','custody serious half',prior,2)

procedure(1999,24,'investigationTermination accusedObjects','Prosecutor may revoke the termination order')
procedure(1999,25,'group17_4|group17_5','Supporting documents are the basis for this category')
release(2000,2,'firstCustody custody lesser cap36','1')
release(2000,3,'custody lesser third','1-2')
release(2000,4,'listed custody half','1-3')
release(2000,5,'firstCustody custody cap72 half','1-4')
release(2000,6,'nonCustodial principal')
procedure(2000,13,'group10_2|group10_4|group10_5','Supporting documents are the basis for this category')
add(2000,22,'exclude','accusedObjects|defendantObjects',effect='Objection bars application')
procedure(2000,25,'nationalGovernment|designatedGovernor','Take the measures listed in Article 25')
for i,(terms,out) in enumerate([
    ('released disability noCloseTies|released elderly noCloseTies','Arrange placement in a specialist home'),
    ('released minor','Arrange supervision or placement if necessary'),
    ('released custody TB','Arrange monitoring of continued treatment')],1):
    add(2000,25,'procedure',terms,effect=out,item=i)
add(2000,26,'start','published',effect='Commencement on the date of publication')

for y,case,time,mixed,both,clock,prior,scope,foreign in [
    (1996,16,30,31,32,34,40,43,44),(1999,16,26,27,28,30,33,35,36),(2000,9,14,15,16,17,18,19,24)]:
    categories=['listed','group'+str({1996:11,1999:10,2000:7}[y]),'charge3' if y==1996 else 'charge5','nonCustodialCharge']
    if y==1996:categories+=['group28_8']
    add(y,case,'terminate','|'.join('pending beforeStart '+t for t in categories),effect='Terminate covered proceedings')
    procedure(y,time,'servedArticle','Measure time served at commencement for the cited articles')
    add(y,mixed,'exclude','multiple uncoveredOffence',effect='Mixed offences bar application')
    procedure(y,both,'covered additionalUnexecuted','Both principal and additional penalties covered')
    procedure(y,clock,'cutArticle','Use the unserved portion at commencement for the cited articles')
    procedure(y,prior,'expunged|spent|'+('removedSSR' if y==1996 else 'decriminalized'),'Disregard this prior conviction')
    procedure(y,scope,'beforeStart domesticCourt|beforeStart formerTribunal ssrTerritory','Historical territorial and time branch')
    procedure(y,foreign,'domesticCourt servingAbroad '+('treaty internalReferral' if y==1996 else 'ratifiedTreaty authorityReferral'),
              'Decision by a court of Kazakhstan')

RULES.sort(key=lambda r:(r['year'],r['article'],r['item']))
