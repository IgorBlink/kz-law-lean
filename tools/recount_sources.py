"""Two dated versions of Articles 42–43 and the changes made by Act 305.
Reconstruct the recount clause from archived texts and the exact deleted words."""
from pathlib import Path
import html,json,re,sys
from catalog import verify,LAW,write
from rules import physical,digest
from percentage_sources import blocks
from age_sources import open_rows

ACT='Z950002464_'
EDIT='Z2600000305'
BEFORE='11.06.2026'
AFTER='01.07.2026'
PIN=Path('tools/recount_evidence.json')
# section, Russian file line, Russian Adilet paragraph, Kazakh file line,
# Kazakh Adilet paragraph. The earlier Kazakh archive differs in seven places.
AREAS=[('mark',1274,579,1280,568),('party',1276,580,1282,569),
       ('local',1278,581,1284,570),('pencil',1280,582,1286,571),
       ('opening',1292,587,1298,575),('duration',1294,588,1300,576),
       ('separate',1304,592,1310,580)]
AREAS.extend((s,1310+2*i,595+i,1316+2*i,583+i)
 for i,s in enumerate(['before','roll','receipts','issuers','after','participants',
 'choices','against','invalidTotal','supplied','cancelled','excess','grounds',
 'type','signature','multiple','damage','exclude']))
AREAS.extend([('decision',1348,614,1354,601),('recount',1350,615,1356,602)])
CHANGED={'mark':589,'opening':596,'roll':606,'receipts':607,'participants':610,'exclude':622,'recount':624}
INSTRUCTIONS=[('owner',23,8,27,9),('target',379,186,385,188),('delete',381,187,387,189),
              ('boxScope',383,188,389,190),('boxChange',385,189,391,191),('recordChange',387,190,393,192),
              ('rewrite',393,193,399,195),('effect',1763,878,1775,883),
              ('first',1765,879,1777,884),('second',1767,880,1779,885),('third',1769,881,1781,886)]

def normal(t):
    return ' '.join(t.replace('«','"').replace('»','"').replace('\u200b','').split())

def changes(old,words,ru):
    assert old.count(words)==1 and '7-1.' in old
    new=old.replace(' '+words,'')
    assert new!=old and '(' not in new
    citation='пунктами 1 и 2 настоящей статьи' if ru else 'осы баптың 1 және 2-тармақтарында'
    assert old.count(citation)==new.count(citation)==1
    return new

def main(law,pages=None,record=False):
    verify(law,LAW)
    if record and not pages:raise ValueError('Recording requires the two archived editions and current pages')
    pins=[] if record else json.loads(PIN.read_text())
    out=[];transitions=[]
    for lang,folder in [('rus','ru/konstitutsionnye-zakony'),('kaz','kk/konstitutsiyalyq-zandar')]:
        ru=lang=='rus'
        raw={a:dict(physical(law/folder/(a+'.md'))[1]) for a in (ACT,EDIT)}
        if pages:
            page={a:list(blocks(pages,a,lang)) for a in (ACT,EDIT,BEFORE,AFTER)}
            history=(pages/f'{lang}-history.html').read_text()
            editions=re.findall(r'/archive/docs/'+ACT+r'/(\d\d\.\d\d\.\d{4})',history)
            assert editions[editions.index(BEFORE)+1]==AFTER
        def add(a,name,edition,line,index,s,anchor,local):
            out.append(dict(act=a,section=name,language=lang,edition=edition,
                     file=folder+'/'+a+'.md' if line else '',line=line or '',page=index,
                     anchor=anchor,sha256=digest(s),snapshotHash=digest(local) if local else ''))
        def checked(a,name,edition,line,index,expected=None):
            local=normal(raw[a][line]) if line else ''
            if pages:
                tag,anchor,text=page[edition][index]
                assert tag=='p'
                t=normal(text)
            else:
                r=pins[len(out)];anchor=r['anchor']
                if expected is None:
                    assert r['section']==name and r['language']==lang and r['edition']==edition
                    assert r['snapshotHash']==(digest(local) if line else '')
                    assert r['page']==index and r['line']==(line or '') and r['act']==a
                    out.append(r);return
                t=expected
            if expected is not None:assert expected==t,(lang,name,index,expected[:64],t[:64])
            add(a,name,edition,line,index,t,anchor,local)
            return t
        edit={}
        for name,l,j,k,v in INSTRUCTIONS:
            line,index=(l,j) if ru else (k,v)
            edit[name]=checked(EDIT,name,EDIT,line,index,normal(raw[EDIT][line]))
        assert '1995' in edit['owner'] and '35)' in edit['target'] and '43' in edit['target']
        assert edit['delete'].startswith('пункт 2 исключить' if ru else '2-тармақ алып тасталсын')
        assert '7-1' in edit['rewrite']
        words,=re.findall(r'"(\([^"]+\))"',edit['rewrite'])
        assert 'Сенат' in words
        assert ('1 июля 2026 года' if ru else '2026 жылғы 1 шілдеден') in edit['effect']+edit['third']
        assert not any(re.search(r'\b35\)',edit[key]) for key in ('first','second','third'))
        if ru:
            current=normal(raw[ACT][1350])
            prefix='7-1. Участковая избирательная комиссия'
            assert current.startswith(prefix+' ')
            old=prefix+' '+words+current[len(prefix):]
        else:
            old=normal(raw[ACT][1356])
            current=changes(old,words,ru)
        assert changes(old,words,ru)==current
        # Apply the two replacements at their stated sentence numbers.
        edits=[re.findall(r'"([^"]+)"',edit[x]) for x in ('boxChange','recordChange')]
        assert all(len(v)==2 for v in edits)
        line=1308 if ru else 1314
        parts=normal(raw[ACT][line]).split('. ')
        def rewrite(parts,reverse):
            changed=list(parts)
            for i,(before,after) in enumerate(edits,2):
                if reverse:before,after=after,before
                assert changed[i].count(before)==1
                changed[i]=changed[i].replace(before,after)
            return changed
        oldBox=rewrite(parts,True) if ru else parts
        newBox=rewrite(oldBox,False)
        assert rewrite(newBox,True)==oldBox
        assert ('все избирательные бюллетени' if ru else 'барлық') in oldBox[2]
        assert ('по соответствующим выборам' if ru else 'тиісті сайлау бойынша') in newBox[2]
        checked(ACT,'box',BEFORE,line,616 if ru else 604,'. '.join(oldBox))
        checked(ACT,'box',AFTER,line,593 if ru else 581,'. '.join(newBox))
        checked(ACT,'box',ACT,line,594 if ru else 582,'. '.join(newBox))
        checked(ACT,'before2',BEFORE,0 if ru else 1308,613 if ru else 601,
                None if ru else normal(raw[ACT][1308]))
        checked(ACT,'before7',BEFORE,0 if ru else 1356,637 if ru else 624,old)
        for section,l,j,k,v in AREAS:
            line,index=(l,j) if ru else (k,v)
            local=normal(raw[ACT][line])
            if not ru and section in CHANGED and section!='recount':
                checked(ACT,section,BEFORE,line,CHANGED[section],local)
            required=current if section=='recount' else local if ru or section not in CHANGED else None
            t=checked(ACT,section,AFTER,line,index-1,required)
            current_text=checked(ACT,section,ACT,line,index,required)
            assert out[-1]['sha256']==out[-2]['sha256']
            if pages:assert t==current_text
            if section=='duration':
                assert ('двенадцать часов' if ru else 'он екi сағат') in local
        z='z1024' if ru else 'z690'
        for edition in [AFTER,ACT]:
            if pages:
                fragment,=[s for s in (pages/f'{edition}-{lang}.html').read_text().splitlines()
                           if 'name="'+z+'"' in s]
                text=normal(html.unescape(re.sub('<[^>]+>','',fragment)))
                assert text.startswith('2.') and '01.07.2026' in text and EDIT in fragment
                assert ('Исключен' if ru else 'Алып тасталды') in text
                assert not any(re.match(r'^2\. ',v) for _,_,v in page[edition][(587 if ru else 575)-int(edition==AFTER):(592 if ru else 580)-int(edition==AFTER)])
                add(ACT,'removed',edition,0,-1,text,z,'')
            else:
                r=pins[len(out)]
                assert (r['section'],r['edition'],r['language'],r['anchor'])==('removed',edition,lang,z)
                out.append(r)
        transitions.append(dict(language=lang,before=BEFORE,after=AFTER,act=ACT,article=43,source='7-1',
                    oldHash=digest(old),newHash=digest(current),removedHash=digest(words),
                    beforeTargets='1 2',live='1',excluded='2',edit=EDIT,group=1,item=35))
    if record:PIN.write_text(json.dumps(out,indent=1)+'\n')
    elif out!=pins:raise ValueError('Dated source evidence mismatch')
    assert len({(r['section'],r['edition'],r['language']) for r in out})==len(out)
    flag,=[r for r in open_rows('citation_review') if r['key']==ACT+'/43/7-1->'+ACT+'/43/2']
    assert flag['number']=='33' and flag['category']=='Inactive target'
    refs=[json.loads(l) for l in open('build/refs.jsonl') if ACT in l]
    assert sorted((r['path'],r['verdict']) for r in refs if r['src']==[ACT,'43','7-1'])==[('1','ok'),('2','excluded')]
    write('recount_sources',out);write('recount_edits',transitions)
    print('Recount flag 33 verified in both languages',len(out),'source locations')
if __name__=='__main__':main(Path(sys.argv[1]),Path(sys.argv[2]) if len(sys.argv)>2 else None,'--record' in sys.argv)
