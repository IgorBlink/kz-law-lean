"""Read the cross-references in the articles' own words and resolve each to a place in the structure.

    python3 tools/refs.py build

Reads build/acts.json and build/lines.jsonl; writes build/refs.jsonl, one reference a line:
  {"src": [act, art, path], "dst_act": [act ids], "art": "15", "path": "1/2", "words": "...", "verdict": ...}

A reference is read only where the words name the act it points into:
  * "настоящего Закона / Кодекса / Конституционного закона": the act itself (the two parts of the Civil Code are one
    code, so either part's "настоящего Кодекса" points into both);
  * "настоящей статьи", "настоящего пункта", "настоящей части": the article or point itself;
  * a code by its name ("Трудового кодекса Республики Казахстан", "Кодекса Республики Казахстан "О недрах и
    недропользовании""), the Constitution, or a law by its title in quotation marks, when exactly one act in the corpus
    has that title.
A bare "статьи 15" with no act named is not read: the words do not say which act it is in. Nor is a range
("статьями 10 – 15"), nor a reference inside a quotation (the words of another act an amendment quotes).

Verdicts: `ok` (the place exists and is in force), `article` (the place below the article could not be read exactly,
so the reference is checked at the article: it exists and is in force), `missing-article`, `missing-unit` (the article
exists, the point or subpoint does not), `level-slip` ("подпункт 1) статьи 176" where 1) exists only under the
article's one point), `excluded` (it exists and was excluded or expired), `transitional` (excluded, but the citing words
are a transitional rule about that very unit: "пункт 2-2 статьи 5 действует до ..."), `repealed-act` (the act named is no
longer in force), `range` ("статьи 458-477", a range written with a hyphen).
"""
import csv, json, re, sys
from collections import Counter, defaultdict
from pathlib import Path

B = Path(sys.argv[1])
acts = {a["id"]: a for a in json.load(open(B / "acts.json", encoding="utf-8"))}
CIVIL = ["K940001000_", "K990000409_"]

# ---------- acts named in the words ----------
CODES = [  # (words, act ids)
    (r"Гражданского\s+кодекса", CIVIL),
    (r"Гражданского\s+процессуального\s+кодекса", ["K1500000377"]),
    (r"Уголовного\s+кодекса", ["K1400000226"]),
    (r"Уголовно-процессуального\s+кодекса", ["K1400000231"]),
    (r"Уголовно-исполнительного\s+кодекса", ["K1400000234"]),
    (r"Кодекса\s+(?:Республики\s+Казахстан|РК)\s+об\s+административных\s+правонарушениях", ["K1400000235"]),
    (r"Предпринимательского\s+кодекса", ["K1500000375"]),
    (r"Трудового\s+кодекса", ["K1500000414"]),
    (r"Налогового\s+кодекса", ["K2500000214"]),
    (r"Административного\s+процедурно-процессуального\s+кодекса", ["K2000000350"]),
    (r"Экологического\s+кодекса", ["K2100000400"]),
    (r"Социального\s+кодекса", ["K2300000224"]),
    (r"Бюджетного\s+кодекса", ["K2500000171"]),
    (r"Водного\s+кодекса", ["K2500000178"]),
    (r"Земельного\s+кодекса", ["K030000442_"]),
    (r"Лесного\s+кодекса", ["K030000477_"]),
    (r"Строительного\s+кодекса", ["K2600000253"]),
    (r"Цифрового\s+кодекса", ["K2600000255"]),
    (r"Конституции", ["K2600000000"]),
]
RK = r"\s+(?:Республики\s+Казахстан|РК)"
# a code or law named by its title in quotation marks: Кодекса / Закона / Конституционного закона РК [от ... №...] "..."
TITLED = re.compile(r"(Кодекса|Конституционного\s+закона|Закона)" + RK + r'(?:\s+от\s+[^"]{4,40}?)?\s+"([^"]{3,200})"')
SELF = re.compile(r"настоящего\s+(?:Конституционного\s+закона|Закона|Кодекса)")


def norm_title(t):
    t = t.lower().replace("ё", "е").replace("(", "").replace(")", "")
    return re.sub(r"\s+", " ", re.sub(r'["«»]', "", t)).strip()


by_title = defaultdict(list)
for a in acts.values():
    by_title[norm_title(a["title"])].append(a["id"])

# ---------- the words of a reference ----------
NUM = r"\d+(?:-\d+)*"
NUMLIST = rf"{NUM}(?:\s*,\s*{NUM}|\s+(?:и|или)\s+{NUM})*"
PNUM = rf"{NUM}\)"
PLIST = rf"{PNUM}(?:\s*,\s*{PNUM}|\s+(?:и|или)\s+{PNUM})*"
ORDS = {"перв": 1, "втор": 2, "трет": 3, "четверт": 4, "пят": 5, "шест": 6, "седьм": 7, "восьм": 8, "девят": 9,
        "десят": 10, "одиннадцат": 11, "двенадцат": 12, "тринадцат": 13, "четырнадцат": 14, "пятнадцат": 15}
ORD = r"(?:" + "|".join(sorted(ORDS, key=len, reverse=True)) + r")(?:ой|ая|ую|ья|ьей|ью|ьи|ей)"
ORDLIST = rf"{ORD}(?:\s*,\s*{ORD}|\s+(?:и|или)\s+{ORD})*"
ARTW = r"стат(?:ья|ьи|ье|ью|ьей|ьёй|ьям|ьями|ьях|ей)"
UNITS = (rf"(?:абзац\w*\s+\w+(?:\s*(?:,|и|или)\s*\w+)*\s+)?"
         rf"(?:подпункт\w*\s+(?P<sp>{PLIST})\s+)?"
         rf"(?:(?P<lvl>пункт\w*|част(?:ь|и|ью|ям|ями|ях|ей))\s+(?P<pt>{NUMLIST}|{ORDLIST})\s+)?")
REF = re.compile(UNITS + rf"{ARTW}\s+(?P<art>{NUMLIST})(?P<rng>\s*[–—-]\s+\d)?\s+(?P<q>\S.{{0,260}})", re.S)
SELF_ART = re.compile(UNITS + r"настоящей\s+статьи")
SELF_PT = re.compile(rf"подпункт\w*\s+(?P<sp>{PLIST})\s+настоящ(?:его\s+пункта|ей\s+части)")


def items(s, paren=False):
    """'1, 2 и 5' -> ['1','2','5']; '1), 2)' -> ['1','2']; 'первой и второй' -> ['1','2']."""
    if s is None:
        return [None]
    out = []
    for tok in re.split(r"\s*,\s*|\s+(?:и|или)\s+", s.strip()):
        tok = tok.strip().rstrip(")")
        if re.fullmatch(NUM, tok):
            out.append(tok)
        else:
            for stem, n in sorted(ORDS.items(), key=lambda x: -len(x[0])):
                if tok.startswith(stem):
                    out.append(str(n))
                    break
    return out


def target_acts(q, src_act):
    """The act(s) the words after the article number name, or None."""
    if SELF.match(q):
        return CIVIL if src_act in CIVIL else [src_act]
    m = TITLED.match(q)
    if m:
        ids = by_title.get(norm_title(m.group(2)), [])
        if m.group(1) == "Кодекса" and not ids and "налоговый кодекс" in norm_title(m.group(2)):
            ids = ["K1700000120"]     # Кодекс РК "О налогах и других обязательных платежах в бюджет (Налоговый кодекс)"
        return ids if len(ids) == 1 else None
    for words, ids in CODES:
        m = re.match(words + RK + r"(?:\s+от\s+(\d{1,2})\s+([а-я]+)\s+(\d{4})\s+года)?", q)
        if m:
            if m.group(3) and not any(acts[i]["date"].startswith(m.group(3)) for i in ids):
                return ["OTHER-EDITION"]     # "Уголовного кодекса РК от 16 июля 1997 года": an earlier code of that name
            return ids
    return None


def quoted_spans(line):
    """Spans of the line inside '"..."' (by parity), where references are another act's words."""
    spans, start = [], None
    for i, ch in enumerate(line):
        if ch == '"':
            if start is None:
                start = i
            else:
                spans.append((start, i))
                start = None
    if start is not None:
        spans.append((start, len(line)))
    return spans


def inside(pos, spans):
    return any(a < pos < b for a, b in spans)


# ---------- the structure, for the verdicts ----------
repeated=set()
arts = {}      # (act, num) -> (status, {path: status})
for a in acts.values():
    for x in a["arts"]:
        units = {}
        for p, st, _ in x["units"]:
            if p in units: repeated.add((a["id"],x["num"],p))
            if p not in units or st == "in-force":
                units[p] = st
        arts[(a["id"], x["num"])] = (x["status"], units)


def find_art(ids, num):
    for i in ids:
        if (i, num) in arts:
            return i
    return None


TRANSITIONAL = re.compile(r"действует до|действовал[аио]? до|утрачивает силу|утратил[аио]? силу|вводится в действие|"
                          r"приостан|не применя|распространяется на|до 1 января|до 1 июля", re.I)


def span(ids):
    nums = [int(n) for (i, n) in arts if i in ids and n.isdigit()]
    return (min(nums), max(nums)) if nums else (0, 0)


# an article that puts the act into force or sets transitional rules speaks of units as they were: its references to
# excluded units are history, not faults
FINAL = re.compile(r"введени[еяю]\s+в\s+действие|переходн|заключительн", re.I)
heads = {(a["id"], x["num"]): x["heading"] for a in acts.values() for x in a["arts"]}


def verdict(ids, num, path, part_word):
    status,act,checked=read_target(ids,num,path,part_word)
    if status in ("ok","excluded","level-slip") and (act,num,checked) in repeated:
        # A number alone cannot distinguish repeated lists. Keep this pending.
        return "ambiguous-target",act,checked
    return status,act,checked

def read_target(ids, num, path, part_word):
    """(verdict, act holding the article, path checked). `part_word`: the unit was named "часть", which in an article
    without numbered parts means a paragraph, so a missing part is checked at the article, not reported."""
    if ids == ["OTHER-EDITION"]:
        return "other-edition", None, path
    if any(acts[i]["status"] == "repealed" for i in ids):
        return "repealed-act", None, path
    if not any(acts[i]["arts"] for i in ids):
        return "unparsed-act", None, path
    a = find_art(ids, num)
    if a is None:
        m = re.fullmatch(r"(\d+)-(\d+)", num)
        if m and int(m.group(2)) > int(m.group(1)) and find_art(ids, m.group(1)) and find_art(ids, m.group(2)):
            return "range", None, path        # "статьи 458-477": a range written with a hyphen, not article 458-477
        lo, hi = span(ids)
        if num.isdigit() and lo < int(num) < hi:
            # a whole number inside the act's numbering that has no heading lies in a gap: most are articles of a
            # chapter excluded as a whole ("Сноска. Глава 27 исключена"), whose numbers the note does not list
            return "in-gap", None, path
        return "missing-article", None, path
    st, units = arts[(a, num)]
    if st != "in-force":
        return "excluded", a, ""
    if path == "":
        return "ok", a, path
    if path not in units:
        top, _, sub = path.partition("/")
        m = re.fullmatch(r"(\d+)-(\d+)", top)
        if not sub and m and int(m.group(2)) > int(m.group(1)) and m.group(1) in units and m.group(2) in units:
            return "range", a, path               # "пунктами 1-8 настоящей статьи"
        tops = [u for u in units if "/" not in u]
        if part_word and top not in units:
            # "подпункт 8) части первой" of an article whose subpoints hang from its first paragraph
            if sub and "0/" + sub in units:
                return ("ok" if units["0/" + sub] == "in-force" else "excluded"), a, "0/" + sub
            return "article", a, ""
        if not tops and top != "0":
            return "article", a, ""           # "пункт 2" of an article with no numbered points: a paragraph
        if top == "1" and "1" not in units and (("0/" + sub) in units if sub else any(u.startswith("0/") for u in units)):
            # the first point is not numbered ("Нотариус обязан: 1) ... 2. ..."): "пункт 1" is the article's lead
            return "ok" if not sub or units["0/" + sub] == "in-force" else "excluded", a, ("0/" + sub if sub else "")
        if top == "0":
            fits = [u for u in units if u.endswith("/" + sub) and u.split("/")[0] not in ("0", "n")]
            if len(fits) == 1:
                return "level-slip", a, fits[0]   # "подпункт 1) статьи 176" for subpoint 1) of its only point
        if not sub:
            fits = [u for u in units if u.endswith("/" + top) and u.split("/")[0] not in ("n",)]
            if len(fits) == 1 and top not in units:
                return "level-slip", a, fits[0]   # "пунктах 5 и 7 статьи 170" for subpoints 5) and 7) of point 1
        sibs = [u for u in units if u.count("/") == path.count("/") and u.rsplit("/", 1)[0] == path.rsplit("/", 1)[0]] \
            if sub else [u for u in units if "/" not in u]
        last = path.rsplit("/", 1)[-1]
        if last.isdigit() and any(x.rsplit("/", 1)[-1].isdigit() and int(x.rsplit("/", 1)[-1]) > int(last) for x in sibs) \
                and any(x.rsplit("/", 1)[-1].isdigit() and int(x.rsplit("/", 1)[-1]) < int(last) for x in sibs):
            return "unit-in-gap", a, path         # point 5 of art. 705 НК: 4 and 6 printed, 5 not, and no note says why
        return "missing-unit", a, path
    return ("ok" if units[path] == "in-force" else "excluded"), a, path


out = open(B / "refs.jsonl", "w", encoding="utf-8")
def export_skipped(reason):
    skipped.append([reason,act,art,path,src_index,line_no,m.start(),m.end()])

skipped=[]
stats = Counter()
seen = set()
indices=json.load(open(B / "indices.json"))
for line_no,(src_index,ln) in enumerate(zip(indices,open(B / "lines.jsonl", encoding="utf-8"),strict=True),1):
    act, art, path, words = json.loads(ln)
    spans = quoted_spans(words)
    claimed = []
    for m in REF.finditer(words):
        if inside(m.start(), spans):
            export_skipped("inside quotation")
            stats["inside quotation"] += 1
            continue
        ids = target_acts(m.group("q"), act)
        if not ids:
            export_skipped("act not named")
            stats["act not named"] += 1
            continue
        if m.group("rng"):
            export_skipped("range")
            stats["range"] += 1
            continue
        claimed.append((m.start(), m.end()))
        art_list = items(m.group("art"))
        pts, sps = items(m.group("pt")), items(m.group("sp"))
        if len(art_list) > 1 and (m.group("pt") or m.group("sp")):
            stats["units with several articles"] += 1
            pts, sps = [None], [None]
        if len(pts) > 1 and m.group("sp"):
            stats["subpoints with several points"] += 1
            sps = [None]
        part_word = (m.group("lvl") or "").startswith("част")
        for n in art_list:
            for p in pts:
                for sp in sps:
                    dpath = "" if p is None and sp is None else (p or "0") + ("/" + sp if sp else "")
                    v, dact, cpath = verdict(ids, n, dpath, part_word)
                    if v == "excluded" and (TRANSITIONAL.search(words) or FINAL.search(heads.get((act, art), ""))):
                        v = "transitional"
                    if v not in ("ok", "article", "other-edition") and ids[0] in acts and \
                            acts[act]["captured"] < max(acts[i]["date"] for i in ids):
                        v = "stale-snapshot"      # the citing text predates the act it cites (the 2026 Constitution)
                    key = (act, art, path, src_index, tuple(ids), n, dpath)
                    if key in seen:
                        continue
                    seen.add(key)
                    stats[v] += 1
                    out.write(json.dumps({"src": [act, art, path], "src_index":src_index, "dst_acts": ids, "dst_act": dact, "art": n,
                                          "path": dpath, "checked": cpath, "verdict": v,
                                          "words": words[max(0, m.start() - 60): m.end("art") + 80]},
                                         ensure_ascii=False) + "\n")
    # references within the article and the point
    for rx, kind in ((SELF_ART, "art"), (SELF_PT, "pt")):
        for m in rx.finditer(words):
            if inside(m.start(), spans) or any(a <= m.start() < b for a, b in claimed):
                continue
            if kind == "art" and not (m.group("pt") or m.group("sp")):
                continue
            if kind == "pt":
                top = path.split("/")[0]
                if not top or top in ("0", "n"):
                    continue
                pts, sps = [top], items(m.group("sp"))
            else:
                pts, sps = items(m.group("pt")), items(m.group("sp"))
                if len(pts) > 1 and m.group("sp"):
                    sps = [None]
            for p in pts:
                for sp in sps:
                    dpath = (p or "0") + ("/" + sp if sp else "")
                    v, dact, cpath = verdict([act], art, dpath,
                                             kind == "art" and (m.group("lvl") or "").startswith("част"))
                    if v == "excluded" and (TRANSITIONAL.search(words) or FINAL.search(heads.get((act, art), ""))):
                        v = "transitional"
                    key = (act, art, path, src_index, (act,), art, dpath)
                    if key in seen:
                        continue
                    seen.add(key)
                    stats[v] += 1
                    out.write(json.dumps({"src": [act, art, path], "src_index":src_index, "dst_acts": [act], "dst_act": dact, "art": art,
                                          "path": dpath, "checked": cpath, "verdict": v, "self": kind,
                                          "words": words[max(0, m.start() - 60): m.end() + 40]},
                                         ensure_ascii=False) + "\n")
out.close()
for k, v in stats.most_common():
    print(f"{v:8d} {k}")

with (B/'skipped.csv').open('w',newline='') as stream:
    w=csv.writer(stream,lineterminator='\n')
    w.writerow(['reason','act','article','path','index','line','start','end'])
    w.writerows(skipped)
