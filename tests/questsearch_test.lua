local test = require("tests/harness")

local LABEL = 4
local MARKER = "<col=00FF00>*</col> "

---A quest list as the journal builds it
---@param t TestContext
---@param names string[]
---@param helpers string[]
---@return table filter
---@return table[] rows
local function questList(t, names, helpers)
  rawset(t.env.ui, "ComponentType", { LABEL = LABEL })
  local rows = {}
  for i, name in ipairs(names) do
    local row = { interfaceID = 1, staticID = 9, categoryID = 0, dynamicID = i - 1, type = LABEL, content = name, height = 15 }
    row.x, row.y, row.hidden, row.visible = 4, (i - 1) * 15, false, true
    function row:SetPos(x, y)
      self.x, self.y = x, y
    end
    rows[i] = row
  end
  local quests = {
    height = 300,
    scrollWidth = 300,
    scrollHeight = #rows * 15,
    SetScrollSize = function() end,
    SetScrollPos = function() end,
    IterateStaticComponents = function() end,
    IterateDynamicComponents = function(_, fn)
      for _, row in ipairs(rows) do
        if fn(row, not row.hidden) then return end
      end
    end,
  }
  local components = { Get = function(_, name) return name == "QUESTS" and quests or nil end }
  return t.env.require("src/game/questsearch/quest_filter").new(components, helpers), rows
end

test("quests with a helper are starred, again after the game rewrites a row", function(t)
  local filter, rows = questList(t, { "Dragon Slayer", "<col=FF0000>Cook's Assistant</col>", "Hero's Welcome" }, { "Cook's Assistant" })
  filter:Apply()
  filter:Apply()
  t:expect(rows[1].content == "Dragon Slayer", "a quest with no helper was starred")
  t:expect(rows[2].content == MARKER .. "<col=FF0000>Cook's Assistant</col>", "the star is wrong: " .. rows[2].content)

  rows[2].content = "<col=00FF00>Cook's Assistant</col>"
  filter:Apply()
  t:expect(rows[2].content == MARKER .. "<col=00FF00>Cook's Assistant</col>", "the rewritten row reads " .. rows[2].content)
end)

test("a search hides the other quests and gives them back", function(t)
  local filter, rows = questList(t, { "Dragon Slayer", "Cook's Assistant", "Dragon Slayer II" }, { "Cook's Assistant" })
  filter:Apply()
  filter:SetQuery("dragon")
  t:expect(rows[2].hidden and not rows[1].hidden and not rows[3].hidden, "the wrong rows are hidden")
  t:expect(rows[3].y == 15, "the second match sits at " .. rows[3].y)

  filter:SetQuery("")
  t:expect(not rows[2].hidden and rows[2].y == 15 and rows[3].y == 30, "the list did not come back as it was")
end)

test("the quest list is read again at once when its stars go, else once a second", function(t)
  local filter, rows = questList(t, { "Dragon Slayer", "Cook's Assistant", "Sheep Shearer" }, { "Cook's Assistant", "Sheep Shearer" })
  rawset(t.env.ui.Interfaces, "GetComponent", function(_, _, _, _, dynamic) return rows[dynamic + 1] end)
  t:expect(filter:NeedsUpdate(10), "a list never read needs a pass")
  filter:Apply()
  t:expect(not filter:NeedsUpdate(10), "an unchanged list was read again")
  t:expect(filter:NeedsUpdate(50), "a second went by without a pass")

  rows[2].content, rows[3].content = "Cook's Assistant", "Sheep Shearer"
  t:expect(filter:NeedsUpdate(10), "the game's rewrite went unnoticed")
  filter:Apply()
  t:expect(rows[3].content == MARKER .. "Sheep Shearer", "the star did not come back")

  rows[2] = nil
  t:expect(filter:NeedsUpdate(20), "a row going went unnoticed")
end)

test("an unchanged quest list is read without making tables", function(t)
  local names = {}
  for i = 1, 280 do
    names[i] = "Quest number " .. i
  end
  local filter = questList(t, names, { "Quest number 7" })
  for _ = 1, 5 do
    filter:Apply()
  end
  collectgarbage("collect")
  collectgarbage("stop")
  local before = collectgarbage("count")
  for _ = 1, 10 do
    filter:Apply()
  end
  local made = (collectgarbage("count") - before) / 10
  collectgarbage("restart")
  t:expect(made < 5, ("%.1f KB made reading 280 unchanged rows"):format(made))
end)

test:run()
