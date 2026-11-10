local test = require("tests/harness")

-- Doric's anvil, north of Falador
---@param t TestContext
local function dorics(t) return t.env.require("src/coords").worldPoint(2951, 3450, 0) end

test("every lodestone's unlock var exists", function(t)
  for _, l in ipairs(t.env.require("src/data/lodestones").list) do
    t:expect(t.env.var.VarPlayer[l.var] ~= nil, l.name .. " has no var " .. l.var)
  end
end)

test("every lodestone has its icon", function(t)
  for _, l in ipairs(t.env.require("src/data/lodestones").list) do
    t:expect(type(l.sprite) == "number", l.name .. " has no icon")
  end
end)

test("the nearest lodestone ignores locked ones only when asked", function(t)
  local Lodestones = t.env.require("src/data/lodestones")
  t:setVar("THAS_ACTIVE_TAVERLEY", 1)
  t:expect(Lodestones.nearestTo(dorics(t)).name == "Falador", "Falador is not the closest to Doric's")
  t:expect(Lodestones.nearestTo(dorics(t), true).name == "Taverley", "a locked Falador was offered")

  t:setVar("THAS_ACTIVE_FALADOR", 1)
  t:expect(Lodestones.nearestTo(dorics(t), true).name == "Falador", "an unlocked Falador was passed over")
end)

test("a quest lodestone unlocks at its quest's value", function(t)
  local Lodestones = t.env.require("src/data/lodestones")
  local lunar
  for _, l in ipairs(Lodestones.list) do
    if l.name == "Lunar Isle" then lunar = l end
  end
  t:setVar("LUNAR_QUEST_MAIN", 189)
  t:expect(not Lodestones.unlocked(lunar), "Lunar Isle unlocked before 190")
  t:setVar("LUNAR_QUEST_MAIN", 190)
  t:expect(Lodestones.unlocked(lunar), "Lunar Isle stayed locked at 190")
end)

test:run()
