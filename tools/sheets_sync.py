#!/usr/bin/env python3
"""
Mirror a Business OS venture into Google Drive and Sheets.

    python tools/sheets_sync.py --venture "DawnBrew" --folder <driveFolderId> --stamp 2026-08-19
    python tools/sheets_sync.py --venture "DawnBrew" --folder <id> --stamp <d> --dry-run
    python tools/sheets_sync.py --venture "DawnBrew" --folder <id> --stamp <d> --only 1-insights

THE RULE, and it is the whole design:

    ONE FILE HERE = ONE FILE THERE.

Every `.md` file in the repository becomes its own Google Spreadsheet, in a
Drive folder that mirrors its folder here. `1-insights/registers/instruments.md`
becomes a spreadsheet named `instruments` inside `01 Insights/registers/`.
Whether its content is a table or prose makes no difference to *whether* it gets
a file - only to how its tabs are shaped.

An earlier version collapsed every file in a department into tabs of one
spreadsheet, chasing an invented "two hops to anything" constraint. That made
the sub-folders empty and the individual files invisible, which is exactly what
the founder did not want. The constraint was never his; it is gone.

Inside each spreadsheet:
  * About        the file's Purpose Box, so you know what you are looking at
  * one tab per markdown table, named after the heading above it
  * Read         the prose, one wide wrapped column, when there are no tables
  * Founder notes  never overwritten by the sync

Auth: the laptop's own gcloud user credential (DEC-20 / AUTO-01).
    gcloud auth login --enable-gdrive-access
Tokens last about an hour. Stdlib only.
"""

import argparse
import hashlib
import json
import os
import re
import subprocess
import sys
import time
import urllib.error
import urllib.parse
import urllib.request

STATE_FILE = ".sheets_sync_state.json"
LOG_FILE = ".sheets_sync.log"

DRIVE = "https://www.googleapis.com/drive/v3"
SHEETS = "https://sheets.googleapis.com/v4/spreadsheets"
FOLDER_MIME = "application/vnd.google-apps.folder"
SHEET_MIME = "application/vnd.google-apps.spreadsheet"

# repo folder -> Drive folder name. Anything not listed keeps its own name.
DEPARTMENTS = [
    ("0-control-tower", "00 Control tower"),
    ("1-insights", "01 Insights"),
    ("2-product", "02 Product"),
    ("3-growth", "03 Growth"),
    ("4-learning", "04 Learning"),
    ("5-backbone", "05 Backbone"),
    ("6-money", "06 Money"),
    ("7-people", "07 People"),
    ("8-obligations", "08 Obligations"),
]
DEPT_LABEL = dict(DEPARTMENTS)

SKIP_DIRS = {".git", "__pycache__", ".venv", "node_modules"}

# Files whose records become a real table. These are handed to sheets_records.py
# rather than rendered by the generic mirror -- see the note in main().
RECORD_FILES = {"BELIEFS", "INSIGHTS", "SEGMENTS", "PROBLEMS", "PRODUCT",
                "GROWTH", "METRICS", "EXPERIMENTS", "DECISION-LOG"}

_token = None


def token():
    """An access token, from GOOGLE_ACCESS_TOKEN or whichever gcloud we find.

    On Windows gcloud is a .cmd wrapper, so a bare "gcloud" is not executable
    from subprocess without shutil.which resolving it first.
    """
    global _token
    if _token:
        return _token
    env = os.environ.get("GOOGLE_ACCESS_TOKEN", "").strip()
    if len(env) > 50:
        _token = env
        return _token
    import shutil
    for name in ("gcloud", "gcloud.cmd", "gcloud.CMD"):
        exe = shutil.which(name)
        if exe:
            try:
                out = subprocess.run([exe, "auth", "print-access-token"],
                                     capture_output=True, text=True, check=True).stdout.strip()
            except subprocess.CalledProcessError:
                continue
            if len(out) > 50:
                _token = out
                return _token
    raise SystemExit(
        "No access token. Either run 'gcloud auth login --enable-gdrive-access', "
        "or set GOOGLE_ACCESS_TOKEN to the output of 'gcloud auth print-access-token'.")


def api(method, url, body=None, params=None, tries=4):
    if params:
        url += "?" + urllib.parse.urlencode(params)
    data = json.dumps(body).encode() if body is not None else None
    for attempt in range(tries):
        req = urllib.request.Request(url, data=data, method=method)
        req.add_header("Authorization", "Bearer " + token())
        if data:
            req.add_header("Content-Type", "application/json")
        try:
            with urllib.request.urlopen(req) as r:
                raw = r.read().decode()
                return json.loads(raw) if raw else {}
        except urllib.error.HTTPError as e:
            detail = e.read().decode()[:300]
            if e.code in (429, 500, 502, 503) and attempt < tries - 1:
                time.sleep(2 ** attempt)
                continue
            raise SystemExit("API %s %s failed: %s\n%s" % (method, url.split("?")[0], e.code, detail))
        except urllib.error.URLError:
            if attempt < tries - 1:
                time.sleep(2 ** attempt)
                continue
            raise


# ---------------------------------------------------------------- drive

def children(parent, mime=None):
    q = "'%s' in parents and trashed=false" % parent
    if mime:
        q += " and mimeType='%s'" % mime
    out, page = {}, None
    while True:
        p = {"q": q, "fields": "nextPageToken,files(id,name,mimeType)", "pageSize": 200}
        if page:
            p["pageToken"] = page
        r = api("GET", DRIVE + "/files", params=p)
        for f in r.get("files", []):
            out[f["name"]] = f
        page = r.get("nextPageToken")
        if not page:
            return out


_folder_cache = {}


def folder_children(parent):
    if parent not in _folder_cache:
        _folder_cache[parent] = children(parent, FOLDER_MIME)
    return _folder_cache[parent]


def ensure_folder(name, parent, dry):
    have = folder_children(parent)
    if name in have:
        return have[name]["id"], False
    if dry:
        return "DRY:" + name, True
    f = api("POST", DRIVE + "/files",
            body={"name": name, "mimeType": FOLDER_MIME, "parents": [parent]},
            params={"fields": "id,name"})
    have[name] = {"id": f["id"], "name": name}
    return f["id"], True


_sheet_cache = {}


def sheet_children(parent):
    if parent not in _sheet_cache:
        _sheet_cache[parent] = children(parent, SHEET_MIME)
    return _sheet_cache[parent]


def ensure_sheet(name, parent, dry):
    have = sheet_children(parent)
    if name in have:
        return have[name]["id"], False
    if dry:
        return "DRY:" + name, True
    f = api("POST", DRIVE + "/files",
            body={"name": name, "mimeType": SHEET_MIME, "parents": [parent]},
            params={"fields": "id,name"})
    have[name] = {"id": f["id"], "name": name}
    return f["id"], True


# ---------------------------------------------------------------- markdown

def read_text(path):
    try:
        return open(path, encoding="utf-8").read()
    except OSError:
        return ""


def strip_md(s):
    s = re.sub(r"\[([^\]]*)\]\([^)]*\)", r"\1", s)
    s = re.sub(r"\*\*|__|`", "", s)
    return s.strip()


def purpose_rows(text):
    out = []
    for line in text.splitlines():
        if line.startswith(">"):
            t = strip_md(line.lstrip("> ").strip())
            if t:
                out.append([t])
        elif out:
            break
    return out


def all_tables(text):
    """Every markdown table, each with the heading above it.

    Taking only the first loses data silently: a filings calendar whose first
    table is an empty placeholder would mirror as empty while the real dated
    duties sat in the table below it.
    """
    lines = text.splitlines()
    out, heading, i = [], "", 0
    while i < len(lines):
        ln = lines[i]
        if ln.startswith("#"):
            heading = strip_md(ln.lstrip("#").strip())
        if ln.strip().startswith("|") and i + 1 < len(lines) and \
                re.match(r"^\s*\|[\s:|-]+\|\s*$", lines[i + 1]):
            headers = [strip_md(c) for c in ln.strip().strip("|").split("|")]
            rows = []
            j = i + 2
            while j < len(lines) and lines[j].strip().startswith("|"):
                rows.append([strip_md(c) for c in lines[j].strip().strip("|").split("|")])
                j += 1
            out.append((heading, headers, rows))
            i = j
            continue
        i += 1
    return out


def read_rows(text, limit=600):
    rows, n = [], 0
    for ln in text.splitlines():
        t = strip_md(ln)
        if not t:
            if rows and rows[-1] != [""]:
                rows.append([""])
            continue
        rows.append([t])
        n += 1
        if n >= limit:
            rows.append(["... truncated - the markdown file is the source of truth ..."])
            break
    return rows


def uniq(name, used, fallback):
    name = (name or fallback).strip() or fallback
    name = re.sub(r"[\[\]\*/\\?:]", "", name)[:90] or fallback
    base, n = name, 2
    while name in used:
        name = "%s (%d)" % (base[:84], n)
        n += 1
    used.add(name)
    return name


def tabs_for(path, stamp, rel):
    text = read_text(path)
    used = set()
    tabs = []
    pur = purpose_rows(text)
    about = [["\U0001F4C4 " + os.path.basename(path)], [""]]
    about += pur if pur else [["(this file has no Purpose Box)"]]
    about += [[""], ["Mirrored from", rel], ["Synced on", stamp], [""],
              ["The markdown file is the source of truth. If a cell here disagrees with it, the file wins."]]
    tabs.append((uniq("About", used, "About"), about, False))

    tables = all_tables(text)
    if tables:
        for n, (heading, headers, rows) in enumerate(tables):
            title = uniq(heading, used, "Table %d" % (n + 1))
            body = [headers] + rows
            tabs.append((title, body, True))
        # keep the prose too - a register's rules matter as much as its rows
        tabs.append((uniq("Full text", used, "Full text"), read_rows(text), False))
    else:
        tabs.append((uniq("Read", used, "Read"), read_rows(text), False))

    tabs.append((uniq("Founder notes", used, "Founder notes"),
                 [["Write anything here. The sync never overwrites this tab."], [""],
                  ["date", "what you noticed", "handled?"]], True))
    return tabs


# ---------------------------------------------------------------- sheets

def sheet_meta(sid):
    return api("GET", SHEETS + "/" + sid,
               params={"fields": "sheets(properties(sheetId,title))"})


def batch(sid, requests):
    if requests:
        api("POST", SHEETS + "/" + sid + ":batchUpdate", body={"requests": requests})


def write_tabs(sid, tabs):
    meta = sheet_meta(sid)
    have = {s["properties"]["title"]: s["properties"]["sheetId"] for s in meta.get("sheets", [])}

    keep_notes = "Founder notes" in have
    add = [{"addSheet": {"properties": {"title": t}}}
           for t, _, _ in tabs if t not in have]
    batch(sid, add)

    meta = sheet_meta(sid)
    have = {s["properties"]["title"]: s["properties"]["sheetId"] for s in meta.get("sheets", [])}

    ours = {t[0] for t in tabs}
    drop = [t for t in have if t not in ours]
    if len(have) - len(drop) < 1:
        drop = drop[:-1]
    batch(sid, [{"deleteSheet": {"sheetId": have[t]}} for t in drop])

    meta = sheet_meta(sid)
    have = {s["properties"]["title"]: s["properties"]["sheetId"] for s in meta.get("sheets", [])}

    # never clobber the founder's own tab once it exists
    writable = [t for t in tabs if not (t[0] == "Founder notes" and keep_notes)]

    api("POST", SHEETS + "/" + sid + "/values:batchClear",
        body={"ranges": ["'%s'" % t[0].replace("'", "''") for t in writable]})
    data = []
    for title, rows, _ in writable:
        width = max((len(r) for r in rows), default=1)
        data.append({"range": "'%s'!A1" % title.replace("'", "''"),
                     "values": [r + [""] * (width - len(r)) for r in rows]})
    api("POST", SHEETS + "/" + sid + "/values:batchUpdate",
        body={"valueInputOption": "USER_ENTERED", "data": data})

    fmt = []
    for title, rows, is_table in tabs:
        gid = have.get(title)
        if gid is None:
            continue
        if is_table:
            fmt += [
                {"updateSheetProperties": {
                    "properties": {"sheetId": gid, "gridProperties": {"frozenRowCount": 1}},
                    "fields": "gridProperties.frozenRowCount"}},
                {"repeatCell": {
                    "range": {"sheetId": gid, "startRowIndex": 0, "endRowIndex": 1},
                    "cell": {"userEnteredFormat": {
                        "textFormat": {"bold": True},
                        "backgroundColor": {"red": .93, "green": .94, "blue": .96}}},
                    "fields": "userEnteredFormat(textFormat,backgroundColor)"}},
                {"autoResizeDimensions": {"dimensions": {
                    "sheetId": gid, "dimension": "COLUMNS", "startIndex": 0, "endIndex": 14}}},
            ]
        else:
            fmt += [
                {"updateDimensionProperties": {
                    "range": {"sheetId": gid, "dimension": "COLUMNS",
                              "startIndex": 0, "endIndex": 1},
                    "properties": {"pixelSize": 820}, "fields": "pixelSize"}},
                {"repeatCell": {
                    "range": {"sheetId": gid, "startColumnIndex": 0, "endColumnIndex": 1},
                    "cell": {"userEnteredFormat": {"wrapStrategy": "WRAP",
                                                   "verticalAlignment": "TOP"}},
                    "fields": "userEnteredFormat(wrapStrategy,verticalAlignment)"}},
            ]
    batch(sid, fmt)


# ---------------------------------------------------------------- main

def drive_path(root_id, parts, dry):
    """Ensure a nested Drive folder path exists; return the deepest id."""
    cur = root_id
    for p in parts:
        cur, _ = ensure_folder(p, cur, dry)
    return cur


# ---------------------------------------------------------------- state

def sha(path):
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for chunk in iter(lambda: f.read(65536), b""):
            h.update(chunk)
    return h.hexdigest()[:16]


def load_state(root, folder):
    p = os.path.join(root, STATE_FILE)
    if os.path.exists(p):
        try:
            st = json.load(open(p, encoding="utf-8"))
            if st.get("folder") == folder:
                return st
        except (ValueError, OSError):
            pass
    return {"folder": folder, "files": {}}


def save_state(root, state):
    with open(os.path.join(root, STATE_FILE), "w", encoding="utf-8") as f:
        json.dump(state, f, indent=1, sort_keys=True)


def log(root, msg):
    line = "%s  %s" % (time.strftime("%Y-%m-%d %H:%M:%S"), msg)
    try:
        with open(os.path.join(root, LOG_FILE), "a", encoding="utf-8") as f:
            f.write(line + "\n")
    except OSError:
        pass
    return line


HOOK = """#!/bin/sh
# Business OS - mirror changed files into Google Sheets after each commit.
# Installed by: python tools/sheets_sync.py --install-hook --venture <name> --folder <id>
# Runs in the background so it never delays a commit.
# Anything it says lands in the venture's .sheets_sync.log
TOP="$(git rev-parse --show-toplevel)" || exit 0
VENTURE="$TOP/%(relpath)s"
[ -f "$VENTURE/tools/sheets_sync.py" ] || exit 0
(
  cd "$VENTURE" || exit 0
  python tools/sheets_sync.py --venture %(venture)s --folder %(folder)s \
      >> .sheets_sync.log 2>&1
) &
exit 0
"""


def install_hook(root, venture, folder):
    try:
        top = subprocess.run(["git", "rev-parse", "--git-dir"], cwd=root,
                             capture_output=True, text=True, check=True).stdout.strip()
    except (subprocess.CalledProcessError, FileNotFoundError):
        raise SystemExit("Not a git repository - the hook needs one. Use a scheduled task instead.")
    gitdir = top if os.path.isabs(top) else os.path.join(root, top)
    hooks = os.path.join(gitdir, "hooks")
    os.makedirs(hooks, exist_ok=True)
    path = os.path.join(hooks, "post-commit")
    worktree = os.path.dirname(gitdir) if gitdir.endswith(".git") else root
    rel = os.path.relpath(root, worktree).replace(os.sep, "/")
    body = HOOK % {"venture": '"%s"' % venture, "folder": folder,
                   "relpath": "" if rel == "." else rel}
    with open(path, "w", encoding="utf-8", newline="\n") as f:
        f.write(body)
    try:
        os.chmod(path, 0o755)
    except OSError:
        pass
    # keep the state and log out of git
    gi = os.path.join(root, ".gitignore")
    have = open(gi, encoding="utf-8").read() if os.path.exists(gi) else ""
    add = [e for e in (STATE_FILE, LOG_FILE) if e not in have]
    if add:
        with open(gi, "a", encoding="utf-8") as f:
            f.write("\n# Sheets mirror bookkeeping - machine-local, never committed\n")
            f.write("\n".join(add) + "\n")
    return path, add


def main():
    ap = argparse.ArgumentParser(description="Mirror a Business OS venture into Drive + Sheets")
    ap.add_argument("--venture", required=True)
    ap.add_argument("--folder", required=True)
    ap.add_argument("--root", default=".")
    ap.add_argument("--stamp", default=None, help="synced-on date (default: today)")
    ap.add_argument("--dry-run", action="store_true")
    ap.add_argument("--only", default=None, help="limit to one top-level repo folder")
    ap.add_argument("--full", action="store_true",
                    help="rewrite every file, not only the changed ones")
    ap.add_argument("--check", action="store_true",
                    help="report what is out of date and exit without writing")
    ap.add_argument("--install-hook", action="store_true",
                    help="install a git post-commit hook that runs this after every commit")
    ap.add_argument("--adopt", action="store_true",
                    help="record an already-correct mirror as current, without re-uploading it")
    args = ap.parse_args()

    root = os.path.abspath(args.root)
    stamp = args.stamp or time.strftime("%Y-%m-%d")

    if args.install_hook:
        path, added = install_hook(root, args.venture, args.folder)
        print("post-commit hook installed: %s" % path)
        print("Every commit now mirrors the files that commit changed, in the background.")
        if added:
            print("added to .gitignore: %s" % ", ".join(added))
        print("Output goes to %s - check it if the mirror ever looks stale." % LOG_FILE)
        return 0

    dry = args.dry_run
    state = load_state(root, args.folder)
    known = state["files"]

    files = []
    for base, dirs, names in os.walk(root):
        dirs[:] = sorted(d for d in dirs if d not in SKIP_DIRS)
        for fn in sorted(names):
            if fn.endswith(".md"):
                files.append(os.path.relpath(os.path.join(base, fn), root).replace(os.sep, "/"))
    if args.only:
        files = [f for f in files if f.split("/")[0] == args.only]

    digests = {rel: sha(os.path.join(root, rel)) for rel in files}
    changed = [rel for rel in files
               if args.full or known.get(rel, {}).get("sha") != digests[rel]]
    gone = [rel for rel in known if rel not in digests]

    if args.adopt:
        # The mirror is already correct (a full sync just ran, or someone built
        # it by hand). Match each file to its existing spreadsheet by path and
        # record it, so the next run only touches what actually changes.
        found = missing = 0
        for rel in files:
            parts = rel.split("/")
            parent = args.folder
            ok = True
            for d in [DEPT_LABEL.get(x, x) for x in parts[:-1]]:
                kids = folder_children(parent)
                if d not in kids:
                    ok = False
                    break
                parent = kids[d]["id"]
            name = parts[-1][:-3]
            if ok and name in sheet_children(parent):
                known[rel] = {"sha": digests[rel], "sheet": sheet_children(parent)[name]["id"]}
                found += 1
            else:
                missing += 1
                print("   not in Drive yet: %s" % rel)
        state["files"] = known
        state["synced"] = stamp
        save_state(root, state)
        print("adopted %d existing spreadsheet(s); %d still to create" % (found, missing))
        print(log(root, "adopted existing mirror: %d matched, %d missing" % (found, missing)))
        return 0

    if args.check:
        print("out of date: %d of %d file(s)" % (len(changed), len(files)))
        for rel in changed[:40]:
            print("   %s" % rel)
        if len(changed) > 40:
            print("   ... and %d more" % (len(changed) - 40))
        if gone:
            print("removed from the repo but still in Drive: %d" % len(gone))
            for rel in gone:
                print("   %s" % rel)
        return 1 if (changed or gone) else 0

    print("Sheets sync - one file here = one file there")
    print("repo : %s" % root)
    print("drive: %s" % args.folder)
    print("%d markdown files, %d changed since the last sync\n" % (len(files), len(changed)))

    if not changed and not gone:
        print(log(root, "nothing to do - the mirror is current"))
        return 0

    made = 0
    record_files_seen = []
    for i, rel in enumerate(changed, 1):
        parts = rel.split("/")
        drive_dirs = [DEPT_LABEL.get(d, d) for d in parts[:-1]]
        parent = drive_path(args.folder, drive_dirs, dry)
        name = parts[-1][:-3]
        sid, created = ensure_sheet(name, parent, dry)
        made += created
        print("  %3d/%d  %-46s -> %s%s"
              % (i, len(changed), rel, "/".join(drive_dirs) or "(top)", "  [new]" if created else ""))
        if not dry:
            # A record file (BELIEFS, INSIGHTS, ...) is NOT rendered by the generic
            # mirror. It has a dedicated converter that turns its records into a real
            # table. Without this hand-off the two tools fight over the same sheet and
            # the automated one wins -- which silently replaced every record table with
            # a wall of text after each commit. One file, one shape, one owner.
            if name in RECORD_FILES:
                record_files_seen.append((name, sid))
            else:
                write_tabs(sid, tabs_for(os.path.join(root, rel), stamp, rel))
            known[rel] = {"sha": digests[rel], "sheet": sid}

    if gone:
        print("\n%d file(s) no longer in the repo. Their spreadsheets are LEFT IN PLACE" % len(gone))
        print("(guardrail 4 - nothing is deleted). Move them to _archive/ yourself:")
        for rel in gone:
            print("   %s  ->  %s" % (rel, known[rel].get("sheet", "?")))

    if record_files_seen and not dry:
        # hand the record files to their own converter, then re-link every ID
        import sheets_records as R
        print("  %d record file(s) -> the record converter" % len(record_files_seen))
        for name, _ in record_files_seen:
            res = R.convert(args.folder, root, name, stamp)
            if res:
                print("     %-14s %2d records x %2d columns" % (name, res[2], res[3]))
        idmap, tabs = R.index_records(args.folder, root)
        total = sum(R.linkify(sid, tab, idmap) for sid, tab in tabs)
        print("     %d IDs indexed, %d cells linked" % (len(idmap), total))

    if not dry:
        state["files"] = known
        state["synced"] = stamp
        save_state(root, state)
        print("\n" + log(root, "synced %d file(s), %d new spreadsheet(s)" % (len(changed), made)))
    print("done")
    return 0


if __name__ == "__main__":
    sys.exit(main())
