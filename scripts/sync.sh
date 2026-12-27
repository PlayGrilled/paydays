#!/usr/bin/env bash
# Copies every payday's public data from grilledcheese.fun into paydays/<number>.json.
# Same file the site serves at /api/settlements/<number>; nothing here is secret.
set -euo pipefail
SITE="${SITE:-https://www.grilledcheese.fun}"
mkdir -p paydays
n=1; misses=0
while [ "$misses" -lt 2 ]; do
  code=$(curl -s -o /tmp/payday.json -w "%{http_code}" "$SITE/api/settlements/$n")
  if [ "$code" = "200" ]; then
    jq -S . /tmp/payday.json > "paydays/$n.json"; misses=0
  elif [ "$code" = "404" ]; then
    misses=$((misses+1))
  else
    echo "Payday $n: HTTP $code, stopping"; exit 1
  fi
  n=$((n+1))
done
