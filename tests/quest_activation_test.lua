local test = require("tests/harness")

local WARNINGS = { "invalid top step", "failed to start entry", "no named entry" }

local function sortedKeys(steps)
  local keys = {}
  for key in pairs(steps) do
    keys[#keys + 1] = key
  end
  table.sort(keys, function(a, b)
    if type(a) == "number" and type(b) == "number" then return a < b end
    return tostring(a) < tostring(b)
  end)
  return keys
end

for _, entry in ipairs(test.roster()) do
  test(entry.name, function(t)
    t:restore(entry.name)
    t:boot()
    t:login()

    local q = t:quest(entry.path)
    t:expect(q.steps, "the quest did not start on login")

    if q.masterQuestVar then
      for _, key in ipairs(sortedKeys(q.steps)) do
        t:setProgress(q, key)
        t:tick()
        t:expect(q.topStep, ("progress %s shows no step"):format(tostring(key)))
      end
    end

    t:shutdown()
    t:expectNothingSubscribed()
    t:expectNoShapesLeft()
    t:expectNoLog(WARNINGS)
  end)
end

test.run()
