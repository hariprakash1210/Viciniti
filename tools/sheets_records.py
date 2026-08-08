#!/usr/bin/env python3
"""
Turn a venture's record files into real tables in Google Sheets, and make every
record ID mentioned anywhere a live link to the row that owns it.

    python tools/sheets_records.py --folder <driveFolderId> --stamp 2026-08-19
    python tools/sheets_records.py --folder <id> --stamp <d> --only BELIEFS

WHY THIS EXISTS (the rule, from SHEETS.md):

    Convert the structure. Do not transcribe the text.

A record file holds records: an ID, a title, and a set of named fields, written
as a heading plus a bullet list. That has no markdown table in it, so the plain
mirror dumped it as raw text - a text file wearing a spreadsheet's clothes.

But five beliefs each carrying the same thirteen fields IS a table: five rows,
thirteen columns. The structure was always there. This reads it out.

Each record spreadsheet ends up with three tabs:
    <Records>          the table, wrapped, frozen, banded, filter on
    How to read this   plain English: what it is, what the columns mean,
                       what you would DO with it - with real headings, not raw text
    Founder notes      never overwritten

Then every ID mentioned in any cell (CI-1, EXP-2, P4...) becomes a blue
underlined link straight to the row where that record lives.
"""

import argparse
import os
import re
import sys
import urllib.parse

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import sheets_sync as S

# ---------------------------------------------------------------- records

ID = (r"(?:SEG-|CI-|PH-|FEAT-|EXP-|CAM-|MET-|DEC-|BUG-|ASM-|OB-|OD-|RR-|LP-|SC-|AX-|W-|G-|P)\d+")
HEAD = re.compile(r"^#{2,4}\s+(" + ID + r")\s*[-–—:]?\s*(.*)$")
FIELD = re.compile(r"^\s*[-*]\s+\*\*(.+?):?\*\*[:\s]*(.*)$")
MENTION = re.compile(r"\b" + ID + r"\b")


def clean(s):
    s = re.sub(r"\[([^\]]*)\]\([^)]*\)", r"\1", s)
    s = re.sub(r"\*\*|__|`", "", s)
    s = re.sub(r"^#+\s*", "", s)
    s = re.sub(r"^>\s*", "", s)
    s = re.sub(r"^_+|_+$", "", s.strip())
    return s.strip()


def parse_records(text):
    recs, cur, last = [], None, None
    for line in text.splitlines():
        h = HEAD.match(line)
        if h:
            cur = {"ID": h.group(1), "Title": clean(h.group(2))}
            recs.append(cur)
            last = None
            continue
        if cur is None:
            continue
        f = FIELD.match(line)
        if f:
            name = re.sub(r"\s*\([^)]*\d{4}[^)]*\)\s*$", "", clean(f.group(1))).strip()
            cur[name] = clean(f.group(2))
            last = name
            continue
        if last and line.strip() and line.startswith("  "):
            cur[last] = (cur[last] + " " + clean(line)).strip()
        elif not line.strip():
            last = None
    if not recs:
        return None
    cols = []
    for r in recs:
        for k in r:
            if k not in cols:
                cols.append(k)
    for lead in ("Title", "ID"):
        if lead in cols:
            cols.remove(lead)
            cols.insert(0, lead)
    return cols, [[r.get(c, "") for c in cols] for r in recs]


# ---------------------------------------------------------------- the files

# filename -> (what it is, what you would do with it, first-column label)
KIND = {
    "BELIEFS": ("Every guess this business rests on. One row per belief, each written so it can be proven wrong.",
                "Scan Status. A belief still 'unverified' that would kill the business if wrong is the most valuable thing to test next."),
    "INSIGHTS": ("What real people actually said and did. These are the witnesses your beliefs are judged against.",
                 "Check 'Said vs did'. What someone does outranks what they say, every time."),
    "SEGMENTS": ("The groups of customers this business could serve, and which one it is serving now.",
                 "Look at Status. Parked segments carry a wake-up condition - the thing that would make them worth revisiting."),
    "PROBLEMS": ("The pains this business is betting it can solve, stated without naming the product.",
                 "Read each problem and delete the product from it in your head. If the sentence collapses, it was a feature pitch, not a problem."),
    "EXPERIMENTS": ("Every test run to find out whether a belief holds, with the prediction written down beforehand.",
                    "Compare Prediction against Result. A prediction written after the fact teaches nothing."),
    "METRICS": ("The numbers being watched, what each one means exactly, and who watches it.",
                "Check every metric has a named watcher. A number nobody watches is decoration."),
    "PRODUCT": ("What has been built, why, and how honestly its status is described.",
                "Watch the Status ladder: claimed, then partial, then proven. 'Claimed' is not a failure - calling something proven when it is merely built is."),
    "GROWTH": ("How this business describes itself to customers, and where it says it.",
               "Check every promise traces to something proven. A claim the product cannot keep is the failure that reaches a real customer."),
    "DECISION-LOG": ("The forks this business took, why, and what would make it turn back.",
                     "Read the reversal conditions. A decision whose reversal condition has quietly fired is the most expensive thing in this system."),
}

LADDER = "   founder intuition → desk research → user said → user did → measured at scale"

LABELS = [
    ("P##", "a belief", "00 Control tower / BELIEFS"),
    ("CI-##", "an insight - what a customer said or did", "01 Insights / INSIGHTS"),
    ("SEG-##", "a group of customers", "01 Insights / SEGMENTS"),
    ("PH-##", "a problem being solved", "01 Insights / PROBLEMS"),
    ("FEAT-##", "something built", "02 Product / PRODUCT"),
    ("CAM-##", "a campaign", "03 Growth / GROWTH"),
    ("MET-##", "a number being watched", "04 Learning / METRICS"),
    ("EXP-##", "an experiment", "04 Learning / EXPERIMENTS"),
    ("DEC-##", "a decision", "05 Backbone / DECISION-LOG"),
]


def how_to_read(name, cols, stamp, src):
    what, doit = KIND.get(name, ("Records from %s." % src, "Read across a row to see the whole record."))
    rows = [("title", "%s — how to read this sheet" % name),
            ("blank", ""),
            ("h", "WHAT THIS SHEET IS"),
            ("p", what),
            ("blank", ""),
            ("h", "WHAT YOU WOULD DO WITH IT"),
            ("p", doit),
            ("p", "If you disagree with anything here, say so. A correction from you changes what gets worked on."),
            ("blank", ""),
            ("h", "THE COLUMNS")]
    for c in cols:
        note = ""
        if c == "ID":
            note = " — this record's label. Other sheets point at it using this."
        elif c == "Title":
            note = " — the record itself, in one sentence."
        elif c.lower().startswith("evidence strength"):
            note = " — how good the proof is. The ladder runs:"
        rows.append(("p", c + note))
        if c.lower().startswith("evidence strength"):
            rows.append(("code", LADDER))
            rows.append(("p", "Nothing gets built on anything weaker than 'user did'."))
    rows += [("blank", ""),
             ("h", "WHAT THE LABELS MEAN"),
             ("p", "Any label below is clickable wherever it appears — it jumps to the row that owns it.")]
    for lab, meaning, where in LABELS:
        rows.append(("code", "   %-9s %-42s %s" % (lab, meaning, where)))
    rows += [("blank", ""),
             ("h", "WHERE THIS COMES FROM"),
             ("note", "Generated from %s, which is the source of truth. If a cell here disagrees with that file, the file wins." % src),
             ("note", "Synced on %s." % stamp)]
    return rows


# ---------------------------------------------------------------- formatting

STYLE = {
    "title": {"bold": True, "size": 14},
    "h": {"bold": True, "size": 11, "band": (.90, .92, .96), "underline": True},
    "p": {"size": 10},
    "note": {"size": 9, "italic": True, "grey": True},
    "code": {"size": 10, "mono": True, "band": (.96, .96, .94)},
    "blank": {"size": 10},
}
HEADER_BG = {"red": .16, "green": .21, "blue": .36}
BAND_ALT = {"red": .955, "green": .965, "blue": .98}


def prose_requests(gid, rows):
    reqs = [
        {"updateDimensionProperties": {
            "range": {"sheetId": gid, "dimension": "COLUMNS", "startIndex": 0, "endIndex": 1},
            "properties": {"pixelSize": 920}, "fields": "pixelSize"}},
        {"repeatCell": {
            "range": {"sheetId": gid, "startColumnIndex": 0, "endColumnIndex": 1},
            "cell": {"userEnteredFormat": {"wrapStrategy": "WRAP", "verticalAlignment": "TOP"}},
            "fields": "userEnteredFormat(wrapStrategy,verticalAlignment)"}},
    ]
    for i, (style, _) in enumerate(rows):
        s = STYLE.get(style, STYLE["p"])
        tf = {"bold": bool(s.get("bold")), "italic": bool(s.get("italic")),
              "underline": bool(s.get("underline")), "fontSize": s.get("size", 10)}
        if s.get("mono"):
            tf["fontFamily"] = "Roboto Mono"
        if s.get("grey"):
            tf["foregroundColor"] = {"red": .38, "green": .40, "blue": .45}
        cell = {"userEnteredFormat": {"textFormat": tf}}
        fields = "userEnteredFormat.textFormat"
        if s.get("band"):
            r, g, b = s["band"]
            cell["userEnteredFormat"]["backgroundColor"] = {"red": r, "green": g, "blue": b}
            fields += ",userEnteredFormat.backgroundColor"
        reqs.append({"repeatCell": {
            "range": {"sheetId": gid, "startRowIndex": i, "endRowIndex": i + 1,
                      "startColumnIndex": 0, "endColumnIndex": 1},
            "cell": cell, "fields": fields}})
    return reqs


def table_requests(gid, ncols, nrows):
    def width(i):
        return 62 if i == 0 else 300 if i == 1 else 260
    reqs = [
        {"repeatCell": {
            "range": {"sheetId": gid, "startRowIndex": 0, "endRowIndex": nrows + 1,
                      "startColumnIndex": 0, "endColumnIndex": ncols},
            "cell": {"userEnteredFormat": {"wrapStrategy": "WRAP", "verticalAlignment": "TOP",
                                           "textFormat": {"fontSize": 10}}},
            "fields": "userEnteredFormat(wrapStrategy,verticalAlignment,textFormat.fontSize)"}},
        {"updateSheetProperties": {
            "properties": {"sheetId": gid,
                           "gridProperties": {"frozenRowCount": 1, "frozenColumnCount": 1}},
            "fields": "gridProperties(frozenRowCount,frozenColumnCount)"}},
        {"repeatCell": {
            "range": {"sheetId": gid, "startRowIndex": 0, "endRowIndex": 1,
                      "startColumnIndex": 0, "endColumnIndex": ncols},
            "cell": {"userEnteredFormat": {
                "backgroundColor": HEADER_BG, "verticalAlignment": "MIDDLE", "wrapStrategy": "WRAP",
                "textFormat": {"bold": True, "fontSize": 10,
                               "foregroundColor": {"red": 1, "green": 1, "blue": 1}}}},
            "fields": "userEnteredFormat(backgroundColor,verticalAlignment,wrapStrategy,textFormat)"}},
        {"addBanding": {"bandedRange": {
            "range": {"sheetId": gid, "startRowIndex": 1, "endRowIndex": nrows + 1,
                      "startColumnIndex": 0, "endColumnIndex": ncols},
            "rowProperties": {"firstBandColor": {"red": 1, "green": 1, "blue": 1},
                              "secondBandColor": BAND_ALT}}}},
        {"setBasicFilter": {"filter": {
            "range": {"sheetId": gid, "startRowIndex": 0, "endRowIndex": nrows + 1,
                      "startColumnIndex": 0, "endColumnIndex": ncols}}}},
        {"updateDimensionProperties": {
            "range": {"sheetId": gid, "dimension": "ROWS", "startIndex": 0, "endIndex": 1},
            "properties": {"pixelSize": 42}, "fields": "pixelSize"}},
        {"updateDimensionProperties": {
            "range": {"sheetId": gid, "dimension": "ROWS", "startIndex": 1, "endIndex": nrows + 1},
            "properties": {"pixelSize": 132}, "fields": "pixelSize"}},
    ]
    for i in range(ncols):
        reqs.insert(1, {"updateDimensionProperties": {
            "range": {"sheetId": gid, "dimension": "COLUMNS", "startIndex": i, "endIndex": i + 1},
            "properties": {"pixelSize": width(i)}, "fields": "pixelSize"}})
    return reqs


def reset_extras(sid, gid):
    meta = S.api("GET", S.SHEETS + "/" + sid,
                 params={"fields": "sheets(properties(sheetId),bandedRanges(bandedRangeId),basicFilter)"})
    reqs = []
    for sh in meta.get("sheets", []):
        if sh["properties"]["sheetId"] != gid:
            continue
        for b in sh.get("bandedRanges", []) or []:
            reqs.append({"deleteBanding": {"bandedRangeId": b["bandedRangeId"]}})
        if sh.get("basicFilter"):
            reqs.append({"clearBasicFilter": {"sheetId": gid}})
    if reqs:
        S.batch(sid, reqs)


# ---------------------------------------------------------------- drive walk

REPO_OF = {
    "BELIEFS": ("0-control-tower", "00 Control tower"),
    "INSIGHTS": ("1-insights", "01 Insights"),
    "SEGMENTS": ("1-insights", "01 Insights"),
    "PROBLEMS": ("1-insights", "01 Insights"),
    "PRODUCT": ("2-product", "02 Product"),
    "GROWTH": ("3-growth", "03 Growth"),
    "METRICS": ("4-learning", "04 Learning"),
    "EXPERIMENTS": ("4-learning", "04 Learning"),
    "DECISION-LOG": ("5-backbone", "05 Backbone"),
}


def sheet_in(folder_id, name):
    kids = S.children(folder_id)
    return kids[name]["id"] if name in kids else None


def convert(root_folder, repo_root, name, stamp):
    repo_dir, drive_dir = REPO_OF[name]
    src = os.path.join(repo_root, repo_dir, name + ".md")
    if not os.path.exists(src):
        return None
    parsed = parse_records(open(src, encoding="utf-8").read())
    if not parsed:
        return None
    cols, rows = parsed
    folder = sheet_in(root_folder, drive_dir)
    sid = sheet_in(folder, name)
    if not sid:
        return None

    tab = name.title() if name.isupper() else name
    S.write_tabs(sid, [(tab, [cols] + rows, True),
                       ("How to read this", [[t] for _, t in how_to_read(name, cols, stamp,
                                                                         "%s/%s.md" % (repo_dir, name))], False),
                       ("Founder notes", [["Write anything here. The sync never overwrites this tab."],
                                          [""], ["date", "what you noticed", "handled?"]], True)])
    meta = S.sheet_meta(sid)
    gid = {s["properties"]["title"]: s["properties"]["sheetId"] for s in meta["sheets"]}
    reset_extras(sid, gid[tab])
    S.batch(sid, table_requests(gid[tab], len(cols), len(rows)))
    S.batch(sid, prose_requests(gid["How to read this"], how_to_read(name, cols, stamp,
                                                                    "%s/%s.md" % (repo_dir, name))))
    order = [tab, "How to read this", "Founder notes"]
    S.batch(sid, [{"updateSheetProperties": {"properties": {"sheetId": gid[t], "index": i},
                                             "fields": "index"}}
                  for i, t in enumerate(order) if t in gid])
    return sid, tab, len(rows), len(cols)


# ---------------------------------------------------------------- links

LINK_FMT = {"foregroundColor": {"red": .07, "green": .33, "blue": .80},
            "underline": True, "fontSize": 10}
PLAIN_FMT = {"foregroundColor": {"red": 0, "green": 0, "blue": 0},
             "underline": False, "fontSize": 10}


def _url(v):
    return v["url"] if isinstance(v, dict) else v


def link_runs(text, idmap, self_id=None):
    """textFormatRuns making every known ID in `text` a link to its own row.

    A mention starting at character 0 used to be swallowed: a leading plain run
    was emitted at index 0, and the link run at index 0 was then deduped away.
    Only emit the leading plain run when the first mention is not at the start.
    """
    spans = [(m.start(), m.end(), _url(idmap[m.group(0)]))
             for m in MENTION.finditer(text)
             if m.group(0) in idmap and m.group(0) != self_id]
    if not spans:
        return None
    out, pos = [], 0
    for s, e, url in spans:
        if s > pos:
            out.append({"startIndex": pos, "format": dict(PLAIN_FMT)})
        out.append({"startIndex": s, "format": dict(LINK_FMT, link={"uri": url})})
        pos = e
    if pos < len(text):
        out.append({"startIndex": pos, "format": dict(PLAIN_FMT)})
    # ascending, unique, and a link never loses to a plain run at the same index
    best = {}
    for r in out:
        i = r["startIndex"]
        if i not in best or r["format"].get("link"):
            best[i] = r
    return [best[i] for i in sorted(best)]


def linkify(sid, tab, idmap):
    vals = S.api("GET", "%s/%s/values/%s"
                 % (S.SHEETS, sid, urllib.parse.quote("'%s'" % tab))).get("values", [])
    if not vals:
        return 0
    meta = S.sheet_meta(sid)
    gid = {s["properties"]["title"]: s["properties"]["sheetId"] for s in meta["sheets"]}[tab]
    ncols = len(vals[0])
    rows, n = [], 0
    for r, row in enumerate(vals):
        self_id = (row[0] or "").strip() if r > 0 and row else None
        cells = []
        for c in range(ncols):
            t = row[c] if c < len(row) else ""
            if r > 0 and t and c > 1:
                t = gloss_text(t, idmap)
            cell = {"userEnteredValue": {"stringValue": t}}
            if r > 0 and t:
                runs = link_runs(t, idmap, self_id)
                if runs:
                    cell["textFormatRuns"] = runs
                    n += 1
            cells.append(cell)
        rows.append({"values": cells})
    S.batch(sid, [{"updateCells": {
        "range": {"sheetId": gid, "startRowIndex": 0, "endRowIndex": len(rows),
                  "startColumnIndex": 0, "endColumnIndex": ncols},
        "rows": rows, "fields": "userEnteredValue,textFormatRuns"}}])
    return n


def index_records(root_folder, repo_root):
    """-> (idmap, [(sid, tab)]) for every record file that exists in Drive.

    idmap maps a record ID to a deep link at the row that owns it, and to the
    record's own title, so a bare label can be given its meaning.
    """
    idmap, tabs = {}, []
    for name, (repo_dir, drive_dir) in REPO_OF.items():
        folder = sheet_in(root_folder, drive_dir)
        sid = sheet_in(folder, name) if folder else None
        if not sid:
            continue
        tab = name.title() if name.isupper() else name
        titles = [s["properties"]["title"] for s in S.sheet_meta(sid)["sheets"]]
        if tab not in titles:
            continue
        tabs.append((sid, tab))
        gid = {s["properties"]["title"]: s["properties"]["sheetId"]
               for s in S.sheet_meta(sid)["sheets"]}[tab]
        vals = S.api("GET", "%s/%s/values/%s"
                     % (S.SHEETS, sid, urllib.parse.quote("'%s'" % tab))).get("values", [])
        for r, row in enumerate(vals, start=1):
            if r == 1 or not row:
                continue
            rid = (row[0] or "").strip()
            if re.match("^" + ID + "$", rid):
                title = (row[1] if len(row) > 1 else "") or ""
                idmap[rid] = {
                    "url": "https://docs.google.com/spreadsheets/d/%s/edit#gid=%s&range=A%d" % (sid, gid, r),
                    "title": title.strip(),
                }
    return idmap, tabs


# A bare label tells the founder nothing. His standing rule: every meaningful
# label carries a short plain-words gloss. If a mention is not already followed
# by one, add it from the record's own title.
GLOSS_MAX = 46


def gloss_text(text, idmap):
    out, pos = [], 0
    for m in MENTION.finditer(text):
        tok = m.group(0)
        rec = idmap.get(tok)
        out.append(text[pos:m.end()])
        pos = m.end()
        if not rec or not rec.get("title"):
            continue
        tail = text[m.end():m.end() + 2]
        if tail.startswith(" (") or tail.startswith("("):
            continue                      # already glossed by the author
        t = rec["title"]
        if len(t) > GLOSS_MAX:
            t = t[:GLOSS_MAX].rsplit(" ", 1)[0] + "…"
        out.append(" (%s)" % t)
    out.append(text[pos:])
    return "".join(out)
