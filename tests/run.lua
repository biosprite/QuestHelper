-- Runs every tests/*_test.lua as one suite. From the repo root:
--   lua tests/run.lua            everything
--   lua tests/run.lua fenk       tests whose name (including the file) contains "fenk"
--   lua tests/run.lua --changed files.txt   tests for the changed files listed in it
package.path = "./?.lua;" .. package.path
require("tests/harness"):runAll()
