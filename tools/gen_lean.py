"""Generate the Lean package from build/acts.json and build/refs.jsonl, and the results tables.

    python3 tools/gen_lean.py build .

Structure: KzLaw/Acts/<act>/S<k>.lean, 300 articles a file, each an `Art` with every unit; KzLaw/Acts/<act>.lean, the
`Act` with its articles in order and the theorem that each says it belongs to the act.
References: KzLaw/Refs/<act>/R<k>.lean, the references from that act whose cited unit exists and is in force, 120 to a
definition, each with a `decide +kernel` theorem; C<k>.lean, those checked at the article (the unit below it could not
be read exactly).
Faults: KzLaw/Faults/F<k>.lean, every failing reference with its evidence and the theorem that it holds.
Results: results/faults.csv, results/references.csv (counts per verdict), results/summary.json.
"""
import csv, json, sys
from collections import Counter, defaultdict
from pathlib import Path

B, L = Path(sys.argv[1]), Path(sys.argv[2])
PER_FILE, PER_DEF, PER_FAULTS = 300, 120, 40
ST = {"in-force": ".inForce", "excluded": ".excluded", "repealed": ".repealed"}

acts = json.load(open(B / "acts.json", encoding="utf-8"))
by_id = {a["id"]: a for a in acts}
refs = [json.loads(l) for l in open(B / "refs.jsonl", encoding="utf-8")]


def lit(s):
    return '"' + s.replace("\\", "\\\\").replace('"', '\\"').replace("\n", " ") + '"'


def aname(num):
    return "«a" + num + "»"


modules = defaultdict(list)          # root -> modules
where = {}                           # (act, num) -> (full Lean name, module)
pos_first, pos_live = {}, {}         # (act, num) -> {path: position}
for d in ("Acts", "Refs", "Faults"):
    (L / "KzLaw" / d).mkdir(parents=True, exist_ok=True)

# ---------- structure ----------
for a in acts:
    ns = f"KzLaw.Acts.{a['id']}"
    d = L / "KzLaw" / "Acts" / a["id"]
    d.mkdir(parents=True, exist_ok=True)
    chunks = [a["arts"][k:k + PER_FILE] for k in range(0, len(a["arts"]), PER_FILE)]
    names = []
    for c, chunk in enumerate(chunks):
        mod = f"{ns}.S{c}"
        lines = ["import KzLaw.Kernel.Basic", "", f"namespace {ns}", "open KzLaw", ""]
        for x in chunk:
            subs = ", ".join(f"({lit(p)}, {ST[s]})" for p, s, _ in x["units"])
            label = "Раздел без номера" if x["num"] == "body" else "Приложение" if x["num"].startswith("annex") else "Статья " + x["num"]
            lines.append(f"/-- {label}. {x['heading'][:120].replace('-/', '- /').replace('/-', '/ -')} -/")
            lines.append(f"noncomputable def {aname(x['num'])} : Art := ⟨{lit(a['id'])}, {lit(x['num'])}, {ST[x['status']]}, [{subs}]⟩")
            where[(a["id"], x["num"])] = (f"{ns}.{aname(x['num'])}", mod)
            pf, pl = {}, {}
            for i, (p, s, _) in enumerate(x["units"]):
                pf.setdefault(p, i)
                if s == "in-force":
                    pl.setdefault(p, i)
            pos_first[(a["id"], x["num"])], pos_live[(a["id"], x["num"])] = pf, pl
            names.append(f"{ns}.{aname(x['num'])}")
        lines += ["", f"end {ns}", ""]
        (d / f"S{c}.lean").write_text("\n".join(lines), encoding="utf-8")
    imports = [f"import {ns}.S{c}" for c in range(len(chunks))] or ["import KzLaw.Kernel.Basic"]
    title = a["title"].replace("-/", "- /").replace("/-", "/ -")
    body = imports + ["", f"/-! {title} ({a['kind']}, {a['date']}); consolidated text as captured {a['captured']}:",
                      f"{a['archived'] or a['source']} -/", "", f"namespace {ns}", "open KzLaw", "",
                      f"noncomputable def act : Act := ⟨{lit(a['id'])}, {ST[a['status']]}, [{', '.join(names)}]⟩", "",
                      "/-- Every article of the act belongs to it. -/",
                      "theorem own : act.own = true := by decide +kernel", "", f"end {ns}", ""]
    (L / "KzLaw" / "Acts" / f"{a['id']}.lean").write_text("\n".join(body), encoding="utf-8")
    modules["Acts"].append(ns)


def loc(act, num, path, live, index=None):
    name, mod = where[(act, num)]
    if path == "":
        return f"⟨{name}, \"\", none⟩", mod
    pos = index if index is not None else (pos_live if live else pos_first)[(act, num)].get(path)
    if pos is None:
        return None, mod
    return f"⟨{name}, {lit(path)}, some {pos}⟩", mod


# ---------- references ----------
evidence = {}
good, coarse = defaultdict(list), defaultdict(list)
seen = set()
unplaced = Counter()
for r in refs:
    if r["verdict"] not in ("ok", "article"):
        continue
    sa, sn, sp = r["src"]
    src, smod = loc(sa, sn, sp, False, r["src_index"])
    dst, dmod = loc(r["dst_act"], r["art"], r["checked"] if r["verdict"] == "ok" else "", True)
    if src is None or dst is None:
        unplaced[r["verdict"]] += 1
        continue
    key = (src, dst)
    if key in seen:
        continue
    seen.add(key)
    evidence[key] = r
    (good if r["verdict"] == "ok" else coarse)[sa].append((src, dst, smod, dmod))

edges=[]
n_good = n_coarse = 0
for kind, groups, letter in (("exact", good, "R"), ("article", coarse, "C")):
    for act, rs in sorted(groups.items()):
        ns = f"KzLaw.Refs.{act}"
        d = L / "KzLaw" / "Refs" / act
        d.mkdir(parents=True, exist_ok=True)
        for k in range(0, len(rs), PER_DEF * 10):
            chunk = rs[k:k + PER_DEF * 10]
            imports = sorted({x[2] for x in chunk} | {x[3] for x in chunk})
            mod = f"{ns}.{letter}{k // (PER_DEF * 10)}"
            lines = [f"import {m}" for m in imports] + [""]
            if letter == "C":
                lines += ["/-! References checked at the article: the unit the words name below it could not be read",
                          "exactly (a part of an article without numbered parts is a paragraph), so each is checked to",
                          "name an article that exists and is in force, and these theorems claim less than the R modules'. -/", ""]
            lines += [f"namespace {ns}.{letter}{k // (PER_DEF * 10)}", "open KzLaw", ""]
            for j in range(0, len(chunk), PER_DEF):
                part = chunk[j:j + PER_DEF]
                for i,(src,dst,_,_) in enumerate(part):
                    ref=evidence[src,dst]
                    path=ref['checked'] if kind=='exact' else ''
                    edges.append([*ref['src'],ref['src_index'],ref['dst_act'],ref['art'],path,
                                  kind,f'{mod}.r{j // PER_DEF}_ok',i])
                body = ",\n  ".join(f"⟨{s}, {t}⟩" for s, t, _, _ in part)
                lines.append(f"noncomputable def r{j // PER_DEF} : List Ref := [\n  {body}]")
                lines.append(f"theorem r{j // PER_DEF}_ok : r{j // PER_DEF}.all Ref.ok = true := by decide +kernel")
                lines.append("")
            lines += [f"end {ns}.{letter}{k // (PER_DEF * 10)}", ""]
            (d / f"{letter}{k // (PER_DEF * 10)}.lean").write_text("\n".join(lines), encoding="utf-8")
            modules["Refs"].append(mod)
        if kind == "exact":
            n_good += len(rs)
        else:
            n_coarse += len(rs)

(L/'results').mkdir(exist_ok=True)
with (L/'results'/'edges.csv').open('w',newline='') as stream:
    table=csv.writer(stream,lineterminator='\n')
    table.writerow(['act','article','path','index','target','target_article','target_path','level','theorem','offset'])
    table.writerows(edges)

# ---------- faults ----------
FAULTY = {"missing-article": "danglingRef", "missing-unit": "danglingRef", "unit-in-gap": "danglingRef",
          "excluded": "refToInactive", "repealed-act": "refToInactive", "level-slip": "wrongReference"}


def neighbours(act, num, path):
    """The designations printed just before and after `path` in its list."""
    parent = path.rsplit("/", 1)[0] if "/" in path else None
    last = int(path.rsplit("/", 1)[-1])
    sib = [p for p in pos_first[(act, num)] if (p.rsplit("/", 1)[0] if "/" in p else None) == parent
           and p.rsplit("/", 1)[-1].isdigit()]
    lo = max((p for p in sib if int(p.rsplit("/", 1)[-1]) < last), key=lambda p: int(p.rsplit("/", 1)[-1]))
    hi = min((p for p in sib if int(p.rsplit("/", 1)[-1]) > last), key=lambda p: int(p.rsplit("/", 1)[-1]))
    return lo, hi


faults, fseen, rows = [], set(), []
for r in refs:
    v = r["verdict"]
    if v not in FAULTY:
        continue
    sa, sn, sp = r["src"]
    src, smod = loc(sa, sn, sp, False, r["src_index"])
    if src is None:
        continue
    imports = {smod}
    if v == "missing-article":
        ev = f".missingArt [{', '.join(f'KzLaw.Acts.{i}.act' for i in r['dst_acts'])}] {lit(r['art'])}"
        imports |= {f"KzLaw.Acts.{i}" for i in r["dst_acts"]}
        target = (r["dst_acts"][-1], r["art"], r["path"])
    elif v == "repealed-act":
        ev = f".repealedAct KzLaw.Acts.{r['dst_acts'][0]}.act"
        imports.add(f"KzLaw.Acts.{r['dst_acts'][0]}")
        target = (r["dst_acts"][0], r["art"], r["path"])
    else:
        name, dmod = where[(r["dst_act"], r["art"])]
        imports.add(dmod)
        target = (r["dst_act"], r["art"], r["path"])
        if v == "missing-unit":
            ev = f".missing {name} {lit(r['path'])}"
        elif v == "unit-in-gap":
            lo, hi = neighbours(r["dst_act"], r["art"], r["path"])
            ev = f".gap {name} {lit(lo)} {lit(r['path'])} {lit(hi)}"
        elif v == "excluded":
            ev = f".inactive {name} {lit(r['checked'])}"
        else:
            ev = f".levelSlip {name} {lit(r['path'])} {lit(r['checked'])}"
    fid = f"{sa}/{sn}/{sp}->{target[0]}/{target[1]}/{target[2]}"
    if fid in fseen:
        continue
    fseen.add(fid)
    dcap = by_id[target[0]]["captured"]
    cap = f"{by_id[sa]['captured']} / {dcap}"
    faults.append((f"{{ id := {lit(fid)}, kind := .{FAULTY[v]}, site := {src},\n    words := {lit(r['words'])},\n"
                   f"    evidence := {ev}, captured := {lit(cap)} }}", imports))
    rows.append({"kind": FAULTY[v], "verdict": v, "citing_act": sa, "citing_title": by_id[sa]["title"],
                 "citing_article": sn, "citing_unit": sp, "cited_act": target[0],
                 "cited_title": by_id[target[0]]["title"], "cited_article": target[1], "cited_unit": target[2],
                 "checked_unit": r.get("checked", ""), "citing_captured": by_id[sa]["captured"],
                 "cited_captured": dcap, "words": r["words"], "citing_source": by_id[sa]["source"]})

for k in range(0, len(faults), PER_FAULTS):
    chunk = faults[k:k + PER_FAULTS]
    imports = sorted({"KzLaw.Kernel.Fault"} | set().union(*(i for _, i in chunk)))
    n = k // PER_FAULTS
    lines = [f"import {m}" for m in imports] + ["", f"namespace KzLaw.Faults.F{n}", "open KzLaw", "",
             "noncomputable def faults : List Fault := [\n  " + ",\n  ".join(f for f, _ in chunk) + "]", "",
             "/-- Every fault in this list holds: its site exists and the structure shows its evidence. -/",
             "theorem all_ok : faults.all Fault.ok = true := by decide +kernel", "", f"end KzLaw.Faults.F{n}", ""]
    (L / "KzLaw" / "Faults" / f"F{n}.lean").write_text("\n".join(lines), encoding="utf-8")
    modules["Faults"].append(f"KzLaw.Faults.F{n}")

for root, ms in modules.items():
    (L / "KzLaw" / f"{root}.lean").write_text("\n".join(f"import {m}" for m in ms) + "\n", encoding="utf-8")
(L / "KzLaw.lean").write_text("import KzLaw.Kernel.Basic\nimport KzLaw.Kernel.Fault\n" +
                              "".join(f"import KzLaw.{r}\n" for r in modules) + "import KzLaw.Labour\nimport KzLaw.Fragments\nimport KzLaw.Checks\nimport KzLaw.Instruments\nimport KzLaw.Tables\nimport KzLaw.Insurance\nimport KzLaw.Definitions\nimport KzLaw.Family\nimport KzLaw.Timeline\nimport KzLaw.Revisions\nimport KzLaw.Screening\nimport KzLaw.VersionCases\nimport KzLaw.Lists\nimport KzLaw.Business\nimport KzLaw.Conditions\nimport KzLaw.Passenger\nimport KzLaw.Repeats\nimport KzLaw.Coverage\nimport KzLaw.Replacement\nimport KzLaw.Clauses\nimport KzLaw.Exchange\nimport KzLaw.Deadlines\nimport KzLaw.TimeCases\nimport KzLaw.RevisedTimes\nimport KzLaw.OperatingDay\nimport KzLaw.Sanctions\nimport KzLaw.SanctionCases\nimport KzLaw.Exceptions\nimport KzLaw.GateCases\nimport KzLaw.GateEdits\nimport KzLaw.PersonPairs\nimport KzLaw.SubjectCases\nimport KzLaw.Housing22\nimport KzLaw.BudgetCases\nimport KzLaw.PersonalInsolvency\nimport KzLaw.Constitution\nimport KzLaw.ArchiveCases\nimport KzLaw.Powers\nimport KzLaw.Kernel.Publication\nimport KzLaw.Teachers\nimport KzLaw.Wages\nimport KzLaw.DealVotes\nimport KzLaw.Tax\nimport KzLaw.ArticleEnds\nimport KzLaw.Amnesty\nimport KzLaw.Ombudsman\nimport KzLaw.Percentages\nimport KzLaw.Care\nimport KzLaw.VAT\nimport KzLaw.Affiliates\nimport KzLaw.AgeCases\nimport KzLaw.CitationCases\nimport KzLaw.PriorityCases\nimport KzLaw.FilingCases\nimport KzLaw.TransferCases\nimport KzLaw.MciCases\nimport KzLaw.ParentCases\nimport KzLaw.EditionCases\nimport KzLaw.StartCases\nimport KzLaw.ParallelCases\nimport KzLaw.InsertionCases\nimport KzLaw.ModalCases\nimport KzLaw.ElectionCases\nimport KzLaw.ProcedureCases\nimport KzLaw.GroupedCases\nimport KzLaw.TriggerCases\nimport KzLaw.ObligationCases\nimport KzLaw.ClemencyCases\nimport KzLaw.TreatyCases\nimport KzLaw.HeadingReadings\nimport KzLaw.EnumerationCases\n", encoding="utf-8")

# ---------- results ----------
R = L / "results"
R.mkdir(exist_ok=True)
with open(R / "faults.csv", "w", newline="", encoding="utf-8") as f:
    w = csv.DictWriter(f, lineterminator="\n", fieldnames=list(rows[0].keys()) if rows else ["kind"])
    w.writeheader()
    w.writerows(rows)
verdicts = Counter(r["verdict"] for r in refs)
with open(R / "references.csv", "w", newline="", encoding="utf-8") as f:
    w = csv.writer(f, lineterminator="\n")
    w.writerow(["verdict", "references"])
    for k, n in verdicts.most_common():
        w.writerow([k, n])
live = [a for a in acts if a["status"] == "in-force"]
summary = {
    "acts_in_force": len(live), "acts_repealed": len(acts) - len(live),
    "appendices": sum(x["num"].startswith("annex") for a in live for x in a["arts"]),
    "articles": sum(x["num"] != "body" and not x["num"].startswith("annex") for a in live for x in a["arts"]),
    "bodies": sum(x["num"] == "body" for a in live for x in a["arts"]),
    "articles_excluded": sum(1 for a in live for x in a["arts"] if x["status"] != "in-force"),
    "units": sum(len(x["units"]) for a in live for x in a["arts"]),
    "units_excluded": sum(1 for a in live for x in a["arts"] for u in x["units"] if u[1] != "in-force"),
    "references_read": len(refs), "references_proved_exact": n_good, "references_proved_at_article": n_coarse,
    "references_not_placed": dict(unplaced), "faults": dict(Counter(r["verdict"] for r in rows)),
    "verdicts": dict(verdicts),
}
(R / "summary.json").write_text(json.dumps(summary, ensure_ascii=False, indent=1), encoding="utf-8")
print(json.dumps(summary, ensure_ascii=False))
print("modules", sum(len(v) for v in modules.values()))
