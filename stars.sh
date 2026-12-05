#!/usr/bin/env bash
# Refresh star counts for repos.txt into stars.tsv (needs gh or GH_TOKEN).
set -euo pipefail
cd "$(dirname "$0")"
: > stars.tsv
while read -r r; do
  [ -z "$r" ] && continue
  printf '%s\t%s\n' "$r" "$(gh api "repos/$r" --jq .stargazers_count 2>/dev/null || echo 0)" >> stars.tsv
done < repos.txt
