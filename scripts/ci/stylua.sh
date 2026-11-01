#!/bin/sh
# Fails when stylua would reformat a line this branch added.
set -e
STYLUA="${STYLUA:-./stylua}"
[ -s touched.txt ] || { echo "no lua lines changed"; exit 0; }

: > fmt-lines.txt
while IFS= read -r f; do
  "$STYLUA" --config-path .stylua.toml --stdin-filepath "$f" - < "$f" > fmt.tmp || { echo "$f: stylua could not parse it"; exit 1; }
  diff -U0 "$f" fmt.tmp | awk -v f="$f" '/^@@ / {
    n = split(substr($2, 2), p, ",")
    count = (n > 1 ? p[2] : 1)
    for (i = 0; i < count; i++) print f ":" (p[1] + i)
  }' >> fmt-lines.txt || true
done < changed.txt

if grep -xF -f touched.txt fmt-lines.txt; then
  echo "stylua would reformat the lines above; fix with: stylua --config-path .stylua.toml <files>"
  exit 1
fi
echo "formatting matches on the lines you changed"
