#!/usr/bin/env python3
"""Render README.md from results.tsv, stars.tsv and the Grok version."""
import datetime, os, subprocess, sys

here = os.path.dirname(os.path.abspath(__file__))
rows = [l.rstrip("\n").split("\t") for l in open(os.path.join(here, "results.tsv")) if l.strip()]
# Repos whose only SKILL.md files are copies for other agents or dev tooling are not skill packages.
rows = [r for r in rows if "no SKILL.md outside" not in r[4]]
markets = [r for r in rows if r[1] == "marketplace"]
rows = [r for r in rows if r[1] != "marketplace"]
stars = {}
p = os.path.join(here, "stars.tsv")
if os.path.exists(p):
    for l in open(p):
        if l.strip():
            n, s = l.split("\t"); stars[n] = int(s)
grok = os.environ.get("GROK_VERSION") or subprocess.run(["grok", "--version"], capture_output=True, text=True).stdout.split()[1]
today = datetime.date.today().isoformat()

LABEL = {
    "pass": "✅ installs",
    "partial": "⚠️ some skills missing",
    "not_found": "❌ installs, no skills found",
    "no_install": "❌ does not install",
    "subdir": "↪️ installs from subfolder only",
    "error": "⏳ check error",
}
order = {"no_install": 0, "not_found": 1, "partial": 2, "subdir": 3, "error": 4, "pass": 5}
rows.sort(key=lambda r: (order.get(r[1], 9), -stars.get(r[0], 0)))
count = {k: sum(1 for r in rows if r[1] == k) for k in LABEL}
broken = count["no_install"] + count["not_found"] + count["partial"]

def fmt(n):
    return f"{n/1000:.1f}k" if n >= 1000 else str(n)

table = ["| Repo | Stars | Grok Build | Skills found | Note |", "|---|---:|---|---:|---|"]
for repo, status, ok, total, note in rows:
    note = note.replace("|", "\\|").replace("FAIL", "").strip()
    log = f"logs/{repo.replace('/', '__')}.txt"
    found = f"{ok}/{total}" if status in ("pass", "partial", "not_found", "subdir") else "–"
    table.append(f"| [{repo}](https://github.com/{repo}) | {fmt(stars.get(repo, 0))} | [{LABEL.get(status, status)}]({log}) | {found} | {note} |")

mk = ", ".join(f"[{r[0]}](https://github.com/{r[0]}) ({r[4].split()[2]} plugins)" for r in sorted(markets, key=lambda r: -stars.get(r[0], 0)))
tpl = open(os.path.join(here, "README.tpl.md")).read()
out = (tpl.replace("{{DATE}}", today).replace("{{GROK}}", grok).replace("{{TOTAL}}", str(len(rows)))
          .replace("{{PASS}}", str(count["pass"])).replace("{{BROKEN}}", str(broken)).replace("{{SUBDIR}}", str(count["subdir"]))
          .replace("{{TABLE}}", "\n".join(table)).replace("{{MARKETS}}", mk or "none"))
open(os.path.join(here, "README.md"), "w").write(out)
print(f"{count['pass']}/{len(rows)} install cleanly, {broken} broken")
