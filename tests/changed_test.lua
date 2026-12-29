local Changed = require("tests/harness/changed")
local test = require("tests/harness")

local ROSTER = "src/data/questroster.lua"

test("a quest change tests that quest alone", function(t)
  local picked = Changed.pick({ "quests/druidic-ritual/druidic-ritual.lua", ROSTER, "README.md" })
  t:expect(picked and picked.quests["druidic-ritual"], "the changed quest was left out")
  t:expect(picked and not picked.quests["cooks-assistant"], "another quest was picked")
  t:expect(picked and not picked.tests["engine_test.lua"], "the engine tests were picked")
end)

test("a shared quest file tests the quests that load it", function(t)
  local picked = Changed.pick({ "quests/shared/anything.lua" })
  t:expect(picked and picked.quests["broken-home"], "a quest loading the shared file was left out")
end)

test("a quest change runs the test files that load it", function(t)
  local picked = Changed.pick({ "quests/cooks-assistant/cooks-assistant.lua" })
  t:expect(picked and next(picked.tests, next(picked.tests, next(picked.tests))), "no test file besides the two for every quest")
end)

test("anything else tests everything", function(t)
  for _, path in ipairs({
    "src/steps/loc.lua",
    "main.lua",
    "tests/fake/game.lua",
    "tests/quests_test.lua",
    "tests/fake/vocab/Loc.csv",
    "scripts/ci/tests.sh",
  }) do
    t:expect(Changed.pick({ "quests/druidic-ritual/druidic-ritual.lua", path }) == nil, path .. " did not test everything")
  end
end)

test:run()
