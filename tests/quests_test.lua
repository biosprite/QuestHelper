---Rudimentary test for all quests to ensure they reference existing elements (e.g. id mismatches)
local test = require("tests/harness")

-- the order QuestHelper:start calls them in
local SETUP = { "setupZones", "setupRequirements", "setupConditions", "setupConfig", "setupSteps" }

-- QuestHelper fields that are nil for some quests on purpose
local MAY_BE_NIL = { questConfig = true, questConfigName = true, masterQuestVar = true, topStep = true, steps = true }

---The quest where reading a nil field is an error
local function strict(q)
  return setmetatable({}, {
    __index = function(_, k)
      local v = q[k]
      local mayBeNil = type(k) ~= "string" or k:sub(1, 1) == "_" or MAY_BE_NIL[k]
      if v == nil and not mayBeNil then error(("self.%s is nil: a typo, or not set yet"):format(k), 2) end
      return v
    end,
    __newindex = q,
  })
end

---Fails a requirement that overrides check, not _check
local function expectCachedChecks(t, path)
  local n = 0
  for line in io.lines(path .. ".lua") do
    n = n + 1
    local overrides = line:find("[%.:]check%s*=%s*function") or line:find("^%s*function%s.*[%.:]check%s*%(")
    t:expect(not overrides, ("%s.lua:%d: name it _check, check is asked many times a frame"):format(path, n))
  end
end

for _, quest in ipairs(test:quests()) do
  test(quest.name, function(t)
    expectCachedChecks(t, quest.path)
    local q = t:quest(quest.path)
    if type(q) ~= "table" then return end -- helper modules have to be skipped (e.g. a function)

    local view = strict(q)
    for _, method in ipairs(SETUP) do
      if q[method] then t:step(method, q[method], view) end
    end
    if q.loadSteps then t:step("loadSteps", q.loadSteps, view) end
  end)
end

test:run()
