#!/bin/sh
# Fails when lua-language-server warns about a line this branch added.
LUALS="${LUALS:-./luals/bin/lua-language-server}"

"$LUALS" --check . --checklevel=Warning --configpath=./luarc-ci.json --logpath=luals-log > luals.txt 2>&1
tr -d '\033' < luals.txt | tr '\r' '\n' | sed 's/\[[0-9;]*m//g' > luals-clean.txt

# a crash would otherwise read as no warnings at all
grep -q 'Diagnosis complet' luals-clean.txt || { echo "lua-language-server did not finish:"; tail -20 luals-clean.txt; exit 1; }
[ -s touched.txt ] || { echo "no lua lines changed"; exit 0; }

sed "s#^${CI_WORKSPACE:-$PWD}/##; s#^\./##" luals-clean.txt \
  | grep -E '\.lua:[0-9]+:[0-9]+ \[(Warning|Error)\]' \
  | awk 'NR == FNR { touched[$0] = 1; next } { split($0, a, ":"); if ((a[1] ":" a[2]) in touched) print }' touched.txt - \
  > luals-new.txt

if [ -s luals-new.txt ]; then
  echo "lua-language-server warnings on lines you changed:"
  cat luals-new.txt
  exit 1
fi
echo "no new lua-language-server warnings"
