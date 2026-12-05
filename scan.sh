#!/usr/bin/env bash
# Install every repo in repos.txt into a clean Grok Build with grok-skills-check
# and write one result line per repo to results.tsv.
set -uo pipefail
here=$(cd "$(dirname "$0")" && pwd)
check=${CHECK:-"$here/.check/check.sh"}
work=${WORK:-$(mktemp -d)}
out="$here/results.tsv"
: > "$out.tmp"
mkdir -p "$here/logs"
while read -r repo; do
  [ -z "$repo" ] && continue
  dir="$work/${repo//\//__}"
  log="$here/logs/${repo//\//__}.txt"
  if [ ! -d "$dir" ] && ! timeout 180 git clone -q --depth 1 "https://github.com/$repo" "$dir" 2>/dev/null; then
    printf '%s\terror\t0\t0\tclone failed\n' "$repo" >> "$out.tmp"; continue
  fi
  # Marketplaces with many plugins are installed plugin by plugin, not from the root.
  mk=$(python3 -I - "$dir/.claude-plugin/marketplace.json" <<'PY' 2>/dev/null
import json, sys
d = json.load(open(sys.argv[1])); ps = d.get("plugins", [])
local = [p["source"] for p in ps if isinstance(p.get("source"), str)]
if len(ps) > 2: print("many", len(ps))
elif len(ps) == 1 and local and local[0].strip("./"): print("one", local[0].lstrip("./").rstrip("/"))
PY
)
  if [[ $mk == many* ]]; then
    printf '%s\tmarketplace\t0\t0\tmarketplace with %s plugins\n' "$repo" "${mk#many }" >> "$out.tmp"; continue
  fi
  timeout 300 "$check" "$dir" > "$log" 2>&1
  if [[ $mk == one* ]] && ! grep -qE '^([0-9]+)/\1 skills' "$log"; then
    sub=${mk#one }
    if timeout 300 "$check" "$dir/$sub" > "$log.sub" 2>&1 && grep -qE '^([0-9]+)/\1 skills' "$log.sub"; then
      { echo "# grok plugin install $repo (root):"; cat "$log"; echo; echo "# grok plugin install $repo#$sub:"; cat "$log.sub"; } > "$log.both"
      mv "$log.both" "$log"; mv "$log.sub" "$work/"
      sed -i.bak "s#$work/##g" "$log" && mv "$log.bak" "$work/" 2>/dev/null
      n=$(grep -oE '^[0-9]+/[0-9]+' "$log" | tail -1)
      printf '%s\tsubdir\t%s\t%s\tinstalls with %s#%s; the root install ignores marketplace.json\n' "$repo" "${n%/*}" "${n#*/}" "$repo" "$sub" >> "$out.tmp"; continue
    fi
    mv "$log.sub" "$work/" 2>/dev/null
  fi
  sed -i.bak "s#$work/##g" "$log" && mv "$log.bak" "$work/" 2>/dev/null
  last=$(grep -v '^[[:space:]]*$' "$log" | tail -1)
  if grep -q 'install failed' "$log"; then
    printf '%s\tno_install\t0\t0\t%s\n' "$repo" "$(grep -m1 'install failed' "$log" | sed 's/^Error: //' | cut -c1-120)" >> "$out.tmp"
  elif [[ $last =~ ^([0-9]+)/([0-9]+)\ skills ]]; then
    ok=${BASH_REMATCH[1]}; total=${BASH_REMATCH[2]}
    status=pass; [ "$ok" != "$total" ] && status=partial; [ "$ok" = 0 ] && status=not_found
    printf '%s\t%s\t%s\t%s\t%s\n' "$repo" "$status" "$ok" "$total" "$(grep -m1 '^FAIL' "$log" | cut -c1-120)" >> "$out.tmp"
  else
    printf '%s\terror\t0\t0\t%s\n' "$repo" "$(echo "$last" | cut -c1-120)" >> "$out.tmp"
  fi
done < "$here/repos.txt"
mv "$out.tmp" "$out"
