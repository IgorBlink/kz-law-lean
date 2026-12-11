#!/usr/bin/env python3
"""Tables of layer 2 (the Labour Code's rules) read from the Lean sources in KzLaw/Labour.

Writes results/labour_questions.csv (one row per question), results/labour_findings.csv (contradictions, gaps,
special rules, dead rules) and results/labour_summary.json. The Lean build is what proves the statements; this script
only lists them. Run from the repository root: python3 -I tools/labour_results.py
"""
import csv, glob, json, re

order = ['Ch01', 'Ch02', 'Ch03', 'Ch04a', 'Ch04b', 'Ch05', 'Ch06', 'Ch07', 'Ch08', 'Ch09', 'Ch10', 'Ch11', 'Ch12',
         'Ch12_1', 'Ch13', 'Ch14', 'Ch15', 'Ch16', 'Ch17', 'Ch18', 'Ch19', 'Ch20', 'Ch21', 'Ch22', 'Ch23', 'Cross']
rows, findings, skipped, cited = [], [], {}, set()
rules = 0
for ch in order:
    s = open(f'KzLaw/Labour/{ch}.lean', encoding='utf-8').read()
    cited |= set(re.findall(r'rd «a([0-9-]+)»', s))
    m = re.search(r'def skipped[^=]*:= \[(.*?)\]\n\nend', s, re.S)
    if m:
        for a, r in re.findall(r'\("([0-9-]+)", "([^"]*)"\)', m.group(1)):
            skipped[a] = r
    for ns in re.finditer(r'^namespace (\w+)\n(.*?)^end \1$', s, re.S | re.M):
        name, body = ns.group(1), ns.group(2)
        if 'Question' not in body:
            continue
        about = re.search(r'about := "([^"]*)"', body)
        n_rules = len(re.findall(r'\brd «a', body))
        rules += n_rules
        cites = sorted(set(re.findall(r'rd «a([0-9-]+)» "([^"]*)"', body)), key=lambda x: (x[0], x[1]))
        thms = set(re.findall(r'^theorem (\w+)', body, re.M))
        if 'gap' in thms:
            status = 'gap'
        elif 'resolved' in thms:
            status = 'special'
        elif ch == 'Cross' and name in ('SeasonNotice', 'SeasonSeverance', 'ExecDeadline'):
            status = 'dead'
        elif 'inconsistent' in thms:
            status = 'contradiction'
        elif 'literal_inconsistent' in thms:
            status = 'ordered-by-text'
        else:
            status = 'consistent'
        rows.append({'chapter': ch, 'question': name, 'about': about.group(1) if about else '', 'rules': n_rules,
                     'status': status, 'cites': '; '.join(a + ('.' + p if p else '') for a, p in cites)})
        if status != 'consistent':
            doc = ''
            pre = s[:ns.start()]
            d = re.findall(r'/-!(.*?)-/', pre, re.S)
            if d and pre.rstrip().endswith('-/'):
                doc = ' '.join(d[-1].split())
            findings.append({'chapter': ch, 'question': name, 'status': status, 'cites': rows[-1]['cites'], 'note': doc})

with open('results/labour_questions.csv', 'w', newline='', encoding='utf-8') as f:
    w = csv.DictWriter(f, fieldnames=['chapter', 'question', 'about', 'rules', 'status', 'cites'])
    w.writeheader(); w.writerows(rows)
with open('results/labour_findings.csv', 'w', newline='', encoding='utf-8') as f:
    w = csv.DictWriter(f, fieldnames=['chapter', 'question', 'status', 'cites', 'note'])
    w.writeheader(); w.writerows(findings)
by = {}
for r in rows:
    by[r['status']] = by.get(r['status'], 0) + 1
summary = {'act': 'K1500000414', 'questions': len(rows), 'rules': rules, 'articles_cited': len(cited),
           'articles_skipped': len([a for a in skipped if a not in cited]), 'by_status': by}
json.dump(summary, open('results/labour_summary.json', 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
print(json.dumps(summary, ensure_ascii=False))
