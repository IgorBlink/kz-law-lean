"""Parse the LawCodex Markdown texts of Kazakh law into acts, articles and their numbered units.

    python3 tools/parse.py data/lawcodex-2026-10-12/ru build

Writes build/acts.json (every act: id, title, kind, dates, status, articles with their units) and build/lines.jsonl
(every line of an article's own words with the place it sits in, for the reference reader).

Which acts: the Constitution, codes, constitutional laws and laws, without laws that only amend, ratify, set a budget,
repeal or suspend other acts. An act whose own text says it lost force ("Утратил силу", "утрачивает силу") is kept
with status `repealed` and no articles, so a reference to it can be shown to point at law no longer in force.

Units: a line "N." opens point (or part) N of the article; a line "N)" opens subpoint N of the open point ("N/M"), or of
the article itself when no point is open ("0/M"), or of the article's note ("n/M") after a line "Примечание(я)"; a
note in mid-article ends at the next point numbered after the last one. A unit
whose words begin "Исключен", "Утратил силу" or "Действовал" is `excluded`; Adilet often prints such a unit only as
an editorial note ("> 2. Исключен Законом РК от ..."), which is read as the unit. Each unit carries its run: a paragraph without a
designation ends a list of subpoints, and a point may hold several lists, each numbered from 1) (as in art. 43 p. 2 of
the Land Code); a designation is duplicated only when it recurs within one run.
Lines inside a quotation (text a provision quotes, such as the words of an amendment to another act) are neither units
nor the article's own words: a quotation opens on a line that begins with '"', has an odd number of '"' marks and
follows words announcing quoted text ("в следующей редакции:"), and closes on the next line with an odd number of marks.
"""
import csv, hashlib, json, re, sys
from pathlib import Path

def unquote(value):
    # Remove just the outer pair, preserving a quoted name at the end of a title.
    if len(value)>=2 and value[0]==value[-1]=='"':
        return value[1:-1].replace(r'\"','"')
    return value

SRC, OUT = Path(sys.argv[1]), Path(sys.argv[2])
OUT.mkdir(parents=True, exist_ok=True)

NOT_SUBSTANTIVE = re.compile(
    r"о внесении|о введении в действие|ратификац|присоединени|денонсац|республиканском бюджете|"
    r"гарантированном трансферте|признании утратившим|прекращении действия|приостановлени|"
    r"об утверждении отчета|о выходе", re.I)
ART = re.compile(r"^#+\s*[СC]татья\s+(\d+(?:-\d+)*)\s*\.?\s*(.*)$")
# a heading the Markdown conversion missed: a plain line "Статья 312. ..." (in the KoAP its "С" is a Latin "C")
PLAIN_ART = re.compile(r"^[СC]татья\s+(\d+(?:-\d+)*)\.(\s+.*|)$")
# "> Сноска. Статья 16 исключена ...", "> Сноска. Статьи 14 и 15 исключены ...": an article Adilet prints only as a note
NOTE_ART = re.compile(r"^>\s*Сноска\.\s*Стать[яи]\s+(\d+(?:-\d+)*(?:\s*(?:,|и)\s*\d+(?:-\d+)*)*)\s+"
                      r"(?:и\w{0,4}ключен[аоы]?\b|утратил)", re.I)
# Printed appendix headers are often cells in a two-column layout. Do not
# mistake "Приложение к лицензии выдается..." in prose for a new document.
APPENDIX = re.compile(r"^(?:\|\s*\|\s*)?приложение(?:\s+(?:N ?)?(\d+(?:-\d+)*))?(?:<br>|\s*\|?$)", re.I)
SECTION = re.compile(r"^#+\s*Раздел\s+(\d+(?:-\d+)*)\.\s*(.*)$", re.I)
DOTTED = re.compile(r"^(\d+(?:\.\d+)+)\.\s+(.+)$")
CHAPTER = re.compile(r"^#+\s*Глава\s+(\d+(?:-\d+)*)")
POINT = re.compile(r"^(\d+(?:-\d+)*)\\?\.\s*(.*)$")
SUBPOINT = re.compile(r"^(\d+(?:-\d+)*)\\?\)\s*(.*)$")
from status_words import GONE,FOOT_UNIT,removal
import article_ends
FOOT_ART = re.compile(r"^>\s*Статья\s+(\d+(?:-\d+)*)\s*\.\s*((?:И\w{0,4}ключена\b|Утратила\s+силу).*)$")
REPEALED = re.compile(r"^(?:> )?.{0,40}(?:Утратил[аио]?\s+силу|утрачивает\s+силу|Утративший\s+силу).*$", re.M)
NOTE = re.compile(r"^Примечани[ея]")
ANNOUNCES = re.compile(r"(?:следующ\w+\s+(?:редакции|содержания)|словами|абзацами|подпунктами|пунктами|частями)[^:]{0,40}:\s*$", re.I)


def unescape(s):
    return s.replace("\\", "").replace("&quot;", "\"")


def front(text):
    fm, _, body = text[4:].partition("\n---\n")
    meta = {}
    for line in fm.split("\n"):
        if ":" in line:
            k, v = line.split(":", 1)
            meta[k.strip()] = unquote(v.split("  #")[0].strip())
    return meta, body


def after(d, last):
    """Designation `d` ("5-1") comes after `last` ("5"): a note in mid-article ends where the points resume."""
    if last is None:
        return True
    key = lambda x: [int(p) for p in x.split("-")]
    return key(d) > key(last)


def parse_articles(body):
    """Articles of one act: [{num, heading, status, chapter, units: [[path, status, run]], lines: [[path, words]]}]."""
    arts, chapter, noted = [], "", []
    cur = None
    for line in body.split("\n"):
        annex = APPENDIX.match(line)
        if annex:
            label = annex[1] or "0"
            cur = {"num": "annex"+label, "heading":"Приложение"+(" "+label if annex[1] else ""),
                   "chapter":"", "raw":[]}
            arts.append(cur)
            continue
        if cur and cur["num"].startswith("annex") and SECTION.match(line):
            cur["raw"].append(line)
            continue
        # A new section can go directly to an article. The preceding
        # chapter stops here even if no new chapter heading follows.
        if SECTION.match(line):
            chapter = ""
            continue
        m = CHAPTER.match(line)
        if m:
            chapter = m.group(1)
            # Some archive headings combine a chapter and its first article.
            # Require an explicit article label with a number and heading.
            joined = re.search(r'\s[СC]татья\s+\d+(?:-\d+)*\.\s+\S',line[m.end():])
            if not joined:continue
            line = "## " + line[m.end()+joined.start():].strip()
        m = ART.match(line) or FOOT_ART.match(line) or PLAIN_ART.match(line)
        if m:
            cur = {"num": m.group(1), "heading": unescape(m.group(2)).strip(), "chapter": chapter, "raw": []}
            arts.append(cur)
            continue
        if line.startswith("#") or cur is None or not line.strip():
            continue
        if line.startswith(">"):
            m = NOTE_ART.match(line)
            if m:
                for n in re.split(r"\s*(?:,|и)\s*", m.group(1)):
                    if cur is not None and n == cur["num"]:
                        cur["noted_gone"] = True      # a heading kept, its text replaced by "Статья 88 исключена"
                    noted.append((n, unescape(line.lstrip("> ").strip())[:200], chapter))
                continue
            # an editorial note: only a note that a unit was excluded or expired stands for that unit
            t = unescape(line.lstrip("> ").strip())
            if removal(t,cur["num"]):
                cur.setdefault("review",[]).append(t)
            if FOOT_UNIT.match(t):
                cur["raw"].append(t)
            continue
        cur["raw"].append(unescape(line.strip()))
    for a in arts:
        raw = a.pop("raw")
        units, lines, point, run, last_top = [], [], None, 0, None
        note=a.pop("noted_gone",False)
        review=a.pop("review",[])
        a["status"] = "excluded" if GONE.match(a["heading"]) or (note and not raw) else "in-force"
        if a["status"]=="in-force" and (not raw or (len(raw)==1 and raw[0].startswith("Сноска."))):
            for t in [a["heading"],*review,*raw]:
                reason=removal(t,a["num"])
                if reason:
                    a["status"]="excluded"
                    a["evidence"]=(reason,t)
                    break
        inq, prev, note_item = False, "", ""
        section = ""
        def local(path):
            return section + path if path else section.rstrip("/")
        latest = {"":-1}
        def record(path,words):
            # A paragraph may resume its parent after several numbered subpoints.
            if path and units and units[-1][0]==path:
                latest[path]=len(units)-1
            lines.append([path,words,latest[path]])
        for l in raw:
            # a quotation opens on a line that begins with '"', leaves an odd number of marks and follows words that
            # announce quoted text ("изложить в следующей редакции:", "дополнить ... следующего содержания:"), and
            # closes on the next line with an odd number of marks; its lines are another act's words, not this one's
            odd = l.count('"') % 2 == 1
            if inq:
                if odd:
                    inq = False
                continue
            if odd and l.startswith('"') and ANNOUNCES.search(prev):
                inq = True
                continue
            # A quotation of a numbered article can straddle a line break
            # after a subpoint naming the target. Keep both lines in the
            # enclosing paragraph without opening a point in the quoting act.
            if (odd and prev.startswith('"Статья ') and prev.count('"') % 2
                    and POINT.match(l) and l.endswith(('";','".')) and point not in (None,'n')):
                record(local(point),l)
                prev = l
                continue
            if (units and SUBPOINT.match(prev) and re.search(r'\d+\),$',prev)
                    and re.fullmatch(r'\d+\) пункта \d+ настоящей статьи[;.]',l)):
                # A wrapped reference continues the preceding item.
                record(units[-1][0],l)
                prev = l
                continue
            prev = l
            if a["num"].startswith("annex"):
                m = SECTION.match(l)
                if m:
                    section = "s"+m[1]+"/"
                    point, last_top, run = None, None, run+1
                    units.append([section[:-1],"in-force",run])
                    record(section[:-1],m[2])
                    continue
                m = DOTTED.match(l)
                if m:
                    point,run=m[1],run+1
                    units.append([local(point), "excluded" if GONE.match(m[2]) else "in-force",run])
                    record(local(point),l)
                    continue
            # Some unquoted editorial alerts occur between the definitions
            # in art. 1 of Z030000476_. Unlike a statutory note, this line
            # interrupts the run without changing the parent of later items.
            if l == "Примечание ИЗПИ!":
                run += 1
                record("",l)
                continue
            if NOTE.match(l):
                point, run, note_item = "n", run + 1, ""
                record("",l)
                continue
            m = POINT.match(l)
            if m and point == "n" and not after(m.group(1), last_top):
                # "1." inside a note numbers the note's own items, not the article's points
                note_item = m.group(1)
                units.append([local("n/" + note_item), "in-force", run])
                record(units[-1][0],l)
                continue
            if m:
                point, run, last_top = m.group(1), run + 1, m.group(1)
                st = "excluded" if GONE.match(m.group(2)) else "in-force"
                units.append([local(point), st, 0])
                record(local(point),l)
                continue
            m = SUBPOINT.match(l)
            if m:
                base = "n/" + note_item if point == "n" and note_item else (point or "0")
                path = f"{base}/{m.group(1)}"
                st = "excluded" if GONE.match(m.group(2)) else "in-force"
                if point not in (None, "n") and units[latest[local(point)]][1] == "excluded":
                    st = "excluded"
                units.append([local(path), st, run])
                record(local(path),l)
                continue
            # a paragraph without a designation belongs to the open point, or to the article, and ends a list
            run += 1
            record(local(point if point not in (None, "n") else ""),l)
        a["units"], a["lines"] = units, lines
    have = {a["num"] for a in arts}
    for n, note, ch in noted:
        if n not in have:
            have.add(n)
            arts.append({"num": n, "heading": note, "chapter": ch, "status": "excluded", "units": [], "lines": []})
    return arts


acts, n_lines, indices, changes = [], 0, [], []
ends=[]
counterparts={}
for path in sorted((SRC.parent/'kk').rglob('*.md')):
    if path.stem in counterparts:
        raise ValueError('Ambiguous Kazakh source for '+path.stem)
    counterparts[path.stem]=path
with open(OUT / "lines.jsonl", "w", encoding="utf-8") as fl:
    for f in sorted(SRC.glob("**/*.md")):
        text = f.read_text(encoding="utf-8")
        meta, body = front(text)
        title = meta.get("title", "")
        if NOT_SUBSTANTIVE.search(title):
            continue
        kind = {"konstitutsiya": "constitution", "kodeksy": "code", "konstitutsionnye-zakony": "constitutional-law",
                "zakony": "law"}[f.relative_to(SRC).parts[0]]
        act = {"id": meta["identifier"], "title": title, "kind": kind, "date": meta.get("date", ""),
               "captured": meta.get("last_amended", ""), "source": meta.get("source", ""),
               "archived": meta.get("archived_source", ""), "status": "in-force", "arts": []}
        gone = REPEALED.search(body[:6000])
        if gone:
            act["status"] = "repealed"
            act["repealed_by"] = gone.group(0).lstrip("> ").strip()[:300]
            acts.append(act)
            continue
        parsed = parse_articles(body)
        if not parsed:
            # Old plain-text headings can end before the dot. Keep the operative text in lines.
            normalized = re.sub(r"(?m)^[СC]татья (\d+(?:-\d+)*)(?: *\. *(.*)| *)$",
                                r"## Статья \1.\n\2", body)
            parsed = parse_articles(normalized)
        if not parsed and act["id"] == "Z940005000_":
            # Art. 13 explicitly calls the top-level numbered blocks "статьи 1-10, 12".
            numbered = re.sub(r"(?m)^(\d+)\\?\. +", r"## Статья \1.\n", body)
            parsed = parse_articles(numbered)
            assert [x["num"] for x in parsed] == list(map(str, range(1, 16)))
        if not parsed:
            # Numbered points without articles. 'body' is a synthetic location, never article 1.
            parsed = parse_articles("## Статья 0. Текст без разбивки на статьи\n" + body)
            parsed[0]["num"] = "body"
        ends.extend(article_ends.collect(act,parsed,f.relative_to(SRC.parent).as_posix(),text,
                                         counterparts.get(act['id'])))
        if len({a["num"] for a in parsed}) != len(parsed):
            raise ValueError("Duplicate article or appendix in "+act["id"])
        for a in parsed:
            if "evidence" in a:
                why,phrase=a.pop("evidence")
                physical=text.splitlines()
                hits=[j for j,v in enumerate(physical,1) if phrase in unescape(v)]
                if len(hits)!=1:
                    heads=[j for j,v in enumerate(physical,1) if (m:=ART.match(v) or PLAIN_ART.match(v)) and m[1]==a["num"]]
                    hits=[j for j in hits if len(heads)==1 and 0<=j-heads[0]<6]
                assert len(hits)==1,(act["id"],a["num"],why,hits,phrase[:44])
                changes.append([act["id"],a["num"],why,f.relative_to(SRC.parent).as_posix(),hits[0],
                                hashlib.sha256(physical[hits[0]-1].encode()).hexdigest(),phrase])
            for path, words, index in a.pop("lines"):
                indices.append(index)
                fl.write(json.dumps([act["id"], a["num"], path, words], ensure_ascii=False) + "\n")
                n_lines += 1
            act["arts"].append(a)
        acts.append(act)

(OUT / "article_ends.json").write_text(json.dumps(ends,indent=2)+'\n')
(OUT / "indices.json").write_text(json.dumps(indices))
(OUT / "acts.json").write_text(json.dumps(acts, ensure_ascii=False), encoding="utf-8")
live = [a for a in acts if a["status"] == "in-force"]
print("acts", len(acts), "in force", len(live), "repealed", len(acts) - len(live))
print("articles", sum(1 for a in live for x in a["arts"] if x["num"]!="body" and not x["num"].startswith("annex")), "excluded", sum(1 for a in live for x in a["arts"] if x["status"] != "in-force"))
print("units", sum(len(x["units"]) for a in live for x in a["arts"]), "lines", n_lines)
print("acts with no articles", [a["id"] for a in live if not a["arts"]])

with (OUT / "removed_articles.csv").open("w",newline="") as fh:
    w=csv.writer(fh,lineterminator="\n")
    w.writerow(["act","article","reason","file","line","sha256","note"])
    w.writerows(changes)
