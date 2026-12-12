"""Compare cells in the two pinned Tax Codes. Optionally replay selected Adilet tables."""
import csv
import hashlib
import html
import json
import re
import sys
from collections import defaultdict
from pathlib import Path
from catalog import LAW, LEX, verify, write

CODE = "K2500000214"

def sections(path):
    n = None
    result = defaultdict(list)
    for i, line in enumerate(path.read_text().splitlines(), 1):
        m = re.match(r'^#+\s*(?:Статья (\d+)|(\d+)-бап)\.', line, re.I)
        if m:
            n = int(m[1] or m[2])
        if n and line and not line.startswith(('>', '#')):
            result[n].append((i, line.replace('\\','')))
    return result

def clean(s):
    return ' '.join(html.unescape(re.sub('<[^>]+>', ' ', s)).split())

def html_rows(s):
    for row in re.findall(r'<tr\b[^>]*>(.*?)</tr>', s, re.I | re.S):
        yield [clean(c) for c in re.findall(r'<td\b[^>]*>(.*?)</td>', row, re.I | re.S)]

def tables(articles):
    result = defaultdict(list)
    for n, lines in articles.items():
        for i, s in lines:
            if s.startswith('|'):
                result[n, 'pipe'].append((i, [clean(c) for c in s.strip('|').split('|')]))
            if '<tr' in s:
                row, = html_rows(s)
                result[n, 'html'].append((i, row))
    return result

def tokens(cell):
    return re.findall(r'\d+(?:[.,]\d+)?', re.sub(r'(?<=\d) (?=\d{3}\b)', '', cell))

def signature(row, sort=True):
    # Empty cells and repeated numbers survive. Order inside a cell can vary with language.
    return '|'.join(';'.join(sorted(tokens(c)) if sort else tokens(c)) for c in row)

def join_oil(rows):
    # Two price panels in Kazakh. Join on printed row order, never on the volume label.
    assert [len(v) for _, v in rows] == [3,8]+[10]*10+[1]+[11]*11
    for j, (i, left) in enumerate(rows[:12]):
        k, right = rows[12+j]
        if j == 0:
            assert not tokens(right[0]) and not tokens(left[-1])
            yield i, k, left
        else:
            yield i, k, left + right

def align(ru, kk):
    assert ru.keys() == kk.keys()
    for (n, fmt), left in sorted(ru.items()):
        right = kk[n, fmt]
        pairs = join_oil(right) if (n, fmt) == (778,'html') else ((k, '', v) for k,v in right)
        for j, ((i, a), (k, extra, b)) in enumerate(zip(left, pairs, strict=True), 1):
            trim = (n, fmt) == (781,'html') and len(b) == len(a)+1
            if trim:
                assert b[-1] == ''
                b = b[:-1]
            assert len(a) == len(b), (n, i, k)
            x, y = signature(a), signature(b)
            status = 'different' if x != y else 'reordered' if signature(a,False) != signature(b,False) else 'same' if any(tokens(s) for s in a) else 'no digits'
            yield dict(article=n, format=fmt, ordinal=j, ruLine=i, kkLine=k, kkContinuation=extra,
                       emptyTail=int(trim), cells=len(a), status=status, ruTokens=x, kkTokens=y)

def review(ru, kk, lex):
    def archived(n):
        return (lex/f'кодексы/2025/налоговый-кодекс/статья-{n}.md').read_text().splitlines()
    def confirm(n, line, cells):
        assert archived(n)[line-1:line-1+len(cells)] == cells, (n,line)
    excise = []
    for j,ref in [(8,45),(10,54)]:
        a = ru[537,'html'][j+1][1]
        b = kk[537,'html'][j+1][1]
        assert a[0] == b[0] == str(j)+'.'
        confirm(537, ref, a)
        assert tokens(a[3])[1:] == tokens(b[3])[1:] == (['100'] if j == 8 else [])
        excise.append([int(tokens(c[3])[0]) for c in (a,b)])
    panels = list(join_oil(kk[778,'html']))
    head = ru[778,'html'][1][1]
    prices = list(map(int,head))
    assert panels[1][2] == head and prices == list(range(20,201,10))
    confirm(778,45,head)
    bounds, old, rates, upper = [], [], [], []
    for j, (_, row) in enumerate(ru[778,'html'][2:]):
        kr = panels[j+2][2]
        pre, kpre = [t[778,'pipe'][j+3][1] for t in (ru, kk)]
        assert row[0] == kr[0] == pre[0] == kpre[0] == f'{j+1}.'
        assert tokens(row[1]) == tokens(kr[1]) == tokens(pre[1]) == tokens(kpre[1])
        assert (pre[1].startswith('до '),row[1].startswith('до '),'дейін' in kpre[1]) == (j<9,)*3
        assert j < 9 or (row[1].startswith('свыше ') and pre[1].startswith('свыше ') and 'жоғары' in kpre[1])
        assert kr[1].endswith('тоннаға дейін')
        assert row[2:] == kr[2:] and all(re.fullmatch(r'\d+%',c) for c in row[2:])
        assert pre[2] == kpre[2] and pre[2].endswith(',0')
        confirm(778, 10+3*j, pre)
        confirm(778, 64+21*j, row)
        bounds.append(int(tokens(row[1])[0]))
        old.append(int(pre[2][:-2]))
        upper.append(int(tokens(kr[1])[0]))
        rates.append([int(s[:-1]) for s in row[2:]])
    assert bounds[-1] == bounds[-2] and len(set(bounds)) == 9
    widths, percents = [], []
    for j, (_, row) in enumerate(ru[808,'pipe'][3:]):
        kr = kk[808,'pipe'][j+3][1]
        assert row[0] == kr[0] == f'{j+1}.'
        if j < 6:
            assert row[2] == kr[2]
            widths.append(int(row[2]))
        else:
            assert tokens(row[2]) == ['2','2','761'] and tokens(kr[2]) == ['761','2','2']
            confirm(808,35,row)
        if j == 0:
            assert row[3] == 'Не устанавливается' and not tokens(kr[3])
        else:
            assert kr[3] == row[3]
        percents.append(int(row[3]) if j else 0)
    return dict(excise=excise, bounds=bounds[:-1], kkUpper=upper, old=old,
                prices=prices, matrix=rates, widths=widths, percents=percents)

def replay(folder, language, tables):
    path = folder/f'tax-214-{language}.html'
    body = path.read_text().splitlines()
    print(language, hashlib.sha256(path.read_bytes()).hexdigest())
    for n, start, end in [(537,17690,18100),(778,31950,32580),(808,33500,33760)]:
        actual = list(html_rows('\n'.join(body[start-1:end])))
        expected = [v for _,v in tables.get((n,'pipe'),[]) if v[0] != '---'][:12]
        expected.extend(v for _,v in tables.get((n,'html'),[]))
        assert actual[:len(expected)] == expected, (language,n)
        print(n, len(expected), 'rows identical to Adilet HTML')

def generate(rows, data):
    out = ['import KzLaw.Kernel.Basic', '', '-- Generated by tools/tax_tables.py. Each line points into the pinned Russian file.',
           'namespace KzLaw.Tax.Input', '',
           'def delta (rows : List (Nat × String × String)) : List Nat :=',
           '  rows.filterMap fun (line, ru, kk) => if ru == kk then none else some line', '']
    chunks = []
    for j in range(0,len(rows),50):
        chunk = rows[j:j+50]
        name = 'part'+str(j//50)
        chunks.append(name)
        out.append(f'def {name} : List (Nat × String × String) := [')
        out.append(',\n'.join('  ('+str(r['ruLine'])+', "'+r['ruTokens']+'", "'+r['kkTokens']+'")' for r in chunk)+']')
    out += ['','def parts := ['+', '.join(chunks)+']',
            'set_option maxRecDepth 8000 in','set_option maxHeartbeats 3000000 in',
            'theorem table_scan : (parts.map List.length).sum = 1423 ∧',
            '    parts.flatMap delta = [18579, 18581] := by decide', '']
    for name, value in data.items():
        tp = 'List (List Nat)' if isinstance(value[0],list) else 'List Nat'
        out.append(f'def {name} : {tp} := {value}')
    out += ['', 'end KzLaw.Tax.Input']
    Path('KzLaw/TaxRows.lean').write_text('\n'.join(out)+'\n')

def main(law, lex, official=None):
    verify(law,LAW)
    verify(lex,LEX)
    ru, kk = [tables(sections(law/f'{folder}/{CODE}.md')) for folder in ('ru/kodeksy','kk/kodekster')]
    if official:
        replay(official,'rus',ru)
        replay(official,'kaz',kk)
    rows = list(align(ru,kk))
    data = review(ru,kk,lex)
    assert len({r['ruLine'] for r in rows}) == len(rows) == 1423
    assert [r['ruLine'] for r in rows if r['status']=='different'] == [18579,18581]
    generate(rows,data)
    write('tax_table_rows',rows)
    Path('results/tax_tables.json').write_text(json.dumps(data,indent=2)+'\n')
    print('Tax table rows',len(rows),'cells',sum(r['cells'] for r in rows))
if __name__ == '__main__':
    main(*map(Path,sys.argv[1:]))
