#!/bin/sh
# Writes touched.txt (every lua line this branch added, as path:line), changed.txt (those files),
# and files.txt (every file it changed, and the quests whose roster entry it changed).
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
{
  git diff --name-only --no-renames "$BASE" HEAD
  git diff -U2 "$BASE" HEAD -- src/data/questroster.lua | sed -n 's/.*path = "\([^"]*\)".*/\1/p'
} | sort -u > files.txt
echo "$(wc -l < touched.txt) lua line(s) changed in $(wc -l < changed.txt) file(s) since $TARGET"
