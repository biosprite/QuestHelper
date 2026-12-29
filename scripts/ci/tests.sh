#!/bin/sh
# Tests the quests a pull request changed, or everything when it changed more than quests.
set -e
[ "$CI_PIPELINE_EVENT" = pull_request ] || exec lua5.4 tests/run.lua

sh scripts/ci/changes.sh
lua5.4 tests/run.lua --changed files.txt
