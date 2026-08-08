#!/usr/bin/env python3
"""
Integrity check for a Business OS venture repository.

Run from the venture's root:

    python tools/integrity_check.py
    python tools/integrity_check.py --template ../business-os-template

What it checks, and why each one exists:

  1. LINKS      every relative markdown link resolves.
  2. REACHABLE  every .md file can be reached from INDEX.md by following links.
                A file nobody can route to is worse than no file: content lands
                in it once and is never found again.
  3. PURPOSE    every .md file opens with a Purpose Box, so an agent can decide
                "is my answer in here?" without reading the file.
  4. ENCODING   clean UTF-8, no byte-order mark, no mojibake. Found by accident
                in the sandbox: 11 files where every emoji, em-dash and rupee
                sign had silently become garbage. Nothing else would notice.
  5. DRAWERS    every department carries CLAUDE.md, LOG.md, working/, registers/
                and playbooks/. The publish rule needs working/ and guardrail 4
                needs LOG.md, so a department missing either cannot be operated.
  6. CURRENCY   (needs --template) the venture has absorbed every template
                change marked "Propagate: yes" since its born-from version.
                This is the check that would have caught the drift found in
                SANDBOX_dawnbrew-os on 2026-08-07, where two migrations both
                reported success while leaving stale files behind.

Exit code is 0 when nothing failed, 1 otherwise, so it can gate a commit.
Stdlib only, no install required.
"""

import argparse
import os
import re
import sys

LINK_RE = re.compile(r"\[[^\]]*\]\(([^)]+)\)")
PURPOSE_RE = re.compile(r"\*\*📄 Purpose\*\*")
SKIP_DIRS = {".git", "node_modules", "__pycache__", ".venv"}
DEPARTMENTS = [
    "0-control-tower", "1-insights", "2-product", "3-growth", "4-learning",
    "5-backbone", "6-money", "7-people", "8-obligations",
]
REQUIRED_DRAWERS = ["CLAUDE.md", "LOG.md", "working", "registers", "playbooks"]


def md_files(root):
    out = []
    for base, dirs, files in os.walk(root):
        dirs[:] = [d for d in dirs if d not in SKIP_DIRS]
        for fn in files:
            if fn.endswith(".md"):
                out.append(os.path.relpath(os.path.join(base, fn), root).replace(os.sep, "/"))
    return sorted(out)


def read(path):
    try:
        return open(path, encoding="utf-8").read()
    except (OSError, UnicodeDecodeError):
        return ""


def links_in(root, rel):
    """Relative link targets in a file, as repo-relative paths."""
    base = os.path.dirname(os.path.join(root, rel))
    out = []
    for i, line in enumerate(read(os.path.join(root, rel)).splitlines(), 1):
        for m in LINK_RE.finditer(line):
            raw = m.group(1).split("#")[0].strip()
            if not raw or raw.startswith(("http://", "https://", "mailto:")):
                continue
            abs_t = os.path.normpath(os.path.join(base, raw))
            rel_t = os.path.relpath(abs_t, root).replace(os.sep, "/")
            out.append((i, raw, abs_t, rel_t))
    return out


def check_links(root, files):
    bad = []
    total = 0
    for f in files:
        for line, raw, abs_t, _ in links_in(root, f):
            total += 1
            if not os.path.exists(abs_t):
                bad.append("%s:%d -> %s" % (f, line, raw))
    return total, bad


def check_reachable(root, files):
    """Reachable from INDEX.md, by markdown link OR by backtick-quoted path.

    INDEX.md routes mostly by writing the path in backticks, not as a link, so
    a link-only check reports dozens of false positives. Both count.
    """
    index = os.path.join(root, "INDEX.md")
    if not os.path.exists(index):
        return ["INDEX.md is missing - nothing can be routed"]

    seen, queue = {"INDEX.md"}, ["INDEX.md"]
    while queue:
        cur = queue.pop()
        for _, _, abs_t, rel_t in links_in(root, cur):
            if rel_t.endswith(".md") and rel_t not in seen and os.path.exists(abs_t):
                seen.add(rel_t)
                queue.append(rel_t)

    # Paths named in backticks anywhere in INDEX.md count as routed.
    index_text = read(index)
    for m in re.finditer(r"`([^`\n]+\.md)`", index_text):
        seen.add(m.group(1).strip().lstrip("./"))

    # Reached by convention rather than by name: INDEX describes these as a
    # shape every department has, so it names the pattern, not nine paths.
    for d in DEPARTMENTS:
        seen.add("%s/CLAUDE.md" % d)
        seen.add("%s/LOG.md" % d)

    return [f for f in files if f not in seen]


# Not record-bearing, so no Purpose Box is required:
#   templates/  blank copy-paste forms
#   working/    a department's private scratch, which no other department reads.
#               Requiring publication-grade headers on a half-formed draft is the
#               wrong standard, and a check that cries wolf on every draft is a
#               check people learn to ignore.
PURPOSE_EXEMPT_DIRS = ("templates/", "working/")


def _exempt(rel):
    return rel.startswith(PURPOSE_EXEMPT_DIRS) or "/working/" in rel


def check_purpose(root, files):
    return [f for f in files
            if not _exempt(f)
            and not PURPOSE_RE.search(read(os.path.join(root, f)))]


# Signatures of UTF-8 text that was decoded as cp1252 and re-saved. Found by
# accident in SANDBOX_dawnbrew-os on 2026-08-07: 11 files where every emoji,
# em-dash and rupee sign had silently turned into three-character garbage.
# Nothing else in the system would ever have noticed.
MOJIBAKE_MARKERS = ("Ã", "â", "ðŸ", "Â·")

# A file that is genuinely corrupted contains dozens of these, because every
# emoji, dash and arrow becomes one. A file that merely *writes about* the
# corruption contains one or two. Threshold, not presence -- otherwise this
# check flags the very documentation that explains it.
MOJIBAKE_THRESHOLD = 3


def check_encoding(root, files):
    bad = []
    for f in files:
        raw = open(os.path.join(root, f), "rb").read()
        if raw.startswith(b"\xef\xbb\xbf"):
            bad.append("%s (UTF-8 BOM - strip it)" % f)
            continue
        try:
            text = raw.decode("utf-8")
        except UnicodeDecodeError:
            bad.append("%s (not valid UTF-8)" % f)
            continue
        hits = sum(text.count(m) for m in MOJIBAKE_MARKERS)
        if hits >= MOJIBAKE_THRESHOLD:
            bad.append("%s (%d mojibake markers - decoded as cp1252 and re-saved)" % (f, hits))
    return bad


def check_drawers(root):
    missing = []
    for d in DEPARTMENTS:
        if not os.path.isdir(os.path.join(root, d)):
            missing.append("%s/ (department folder absent)" % d)
            continue
        for drawer in REQUIRED_DRAWERS:
            if not os.path.exists(os.path.join(root, d, drawer)):
                missing.append("%s/%s" % (d, drawer))
    return missing


def parse_versions(changelog_text):
    """Return [(version, propagate_yes)] newest-first from a template CHANGELOG."""
    out = []
    blocks = re.split(r"\n## ", "\n" + changelog_text)
    for b in blocks:
        m = re.match(r"(v\d+\.\d+)", b.strip())
        if not m:
            continue
        out.append((m.group(1), bool(re.search(r"\*\*Propagate:\*\*\s*yes", b))))
    return out


def version_key(v):
    return tuple(int(x) for x in v.lstrip("v").split("."))


def check_currency(root, template_root):
    notes = []
    tpl_log = os.path.join(template_root, "CHANGELOG.md")
    own = os.path.join(root, "TEMPLATE.md")
    if not os.path.exists(tpl_log):
        return ["template CHANGELOG.md not found at %s" % tpl_log]
    if not os.path.exists(own):
        return ["this venture has no TEMPLATE.md — it cannot say which version it runs"]

    versions = parse_versions(read(tpl_log))
    if not versions:
        return ["no versioned entries found in the template CHANGELOG"]

    text = read(own)
    m = re.search(r"Template version\s*\|\s*\**`?(v\d+\.\d+)`?", text)
    if not m:
        return ["TEMPLATE.md has no born-from version recorded"]
    born = m.group(1)

    absorbed = set(re.findall(r"\*\*(v\d+\.\d+)\*\*", text))
    latest = max((v for v, _ in versions), key=version_key)

    owed = [v for v, prop in versions
            if prop and version_key(v) > version_key(born) and v not in absorbed]
    if owed:
        notes.append("born from %s; template is at %s; NOT absorbed: %s"
                     % (born, latest, ", ".join(sorted(owed, key=version_key))))
    return notes


def section(title, problems, ok_msg, warn_only=False):
    label = "WARN" if warn_only else "FAIL"
    if not problems:
        print("  PASS  %-10s %s" % (title, ok_msg))
        return 0
    print("  %s  %-10s %d issue(s)" % (label, title, len(problems)))
    for p in problems[:40]:
        print("          - %s" % p)
    if len(problems) > 40:
        print("          ... and %d more" % (len(problems) - 40))
    return 0 if warn_only else 1


def main():
    ap = argparse.ArgumentParser(description="Business OS integrity check")
    ap.add_argument("--root", default=".", help="venture repo root (default: .)")
    ap.add_argument("--template", default=None, help="path to business-os-template, enables the currency check")
    args = ap.parse_args()

    root = os.path.abspath(args.root)
    files = md_files(root)
    print("Business OS integrity check - %s" % root)
    print("%d markdown files\n" % len(files))

    failed = 0
    total, bad = check_links(root, files)
    failed |= section("LINKS", bad, "%d relative links, all resolve" % total)
    failed |= section("REACHABLE", check_reachable(root, files), "every file reachable from INDEX.md")
    failed |= section("PURPOSE", check_purpose(root, files), "every file opens with a Purpose Box")
    failed |= section("ENCODING", check_encoding(root, files), "clean UTF-8, no BOM, no mojibake")
    failed |= section("DRAWERS", check_drawers(root), "all 9 departments carry all 5 drawers")

    if args.template:
        failed |= section("CURRENCY", check_currency(root, os.path.abspath(args.template)),
                          "up to date with the template")
    else:
        print("  SKIP  CURRENCY   pass --template <path> to check for template drift")

    print("\n%s" % ("FAILED - fix the above before finishing the session." if failed
                    else "All checks passed."))
    return failed


if __name__ == "__main__":
    sys.exit(main())
