#!/bin/sh
# Writes touched.txt (every lua line this branch added, as path:line) and changed.txt.
set -e
TARGET="${CI_COMMIT_TARGET_BRANCH:-main}"

# locally origin/<target> already exists, and fetching over an ssh remote would need ssh in the image
git rev-parse -q --verify "origin/$TARGET" > /dev/null || git fetch -q origin "$TARGET:refs/remotes/origin/$TARGET"
BASE=$(git merge-base "origin/$TARGET" HEAD)

git diff -U0 --diff-filter=d --src-prefix=a/ --dst-prefix=b/ "$BASE" HEAD -- '*.lua' | awk '
  substr($0, 1, 6) == "+++ b/" { path = substr($0, 7); next }
  /^@@ / {
    n = split(substr($3, 2), p, ",")
    count = (n > 1 ? p[2] : 1)
    for (i = 0; i < count; i++) print path ":" (p[1] + i)
  }' > touched.txt
sed 's/:[0-9]*$//' touched.txt | sort -u > changed.txt
echo "$(wc -l < touched.txt) lua line(s) changed in $(wc -l < changed.txt) file(s) since $TARGET"
