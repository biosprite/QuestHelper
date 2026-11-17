local test = require("tests/harness")

local FALADOR = "Falador lodestone"
local TAVERLEY = "Taverley lodestone"

---Opens the panel on a step at Doric's.
---@param t TestContext
---@param tele string? "closest", or a Lodestones key; nil leaves addTele off
---@param noCoord boolean? the step has no tile of its own
---@return string[] drawn every text drawn so far, hover text included
local function panel(t, tele, noCoord)
  t:boot()
  t:login()
  t:setVar("THAS_ACTIVE_FALADOR", 1)
  local drawn = {}
  local TextLayout = t.env.require("src/ui/text_layout")
  local drawWrapped = TextLayout.drawWrapped
  TextLayout.drawWrapped = function(parent, cfg, x, y, width, text, ...)
    drawn[#drawn + 1] = text
    return drawWrapped(parent, cfg, x, y, width, text, ...)
  end
  local prettyui = t.env.prettyui
  local Tooltip = setmetatable({
    attach = function(_, _, value)
      drawn[#drawn + 1] = value
      return prettyui
    end,
  }, { __index = prettyui })
  t.env.prettyui = setmetatable({ Tooltip = Tooltip }, { __index = prettyui })
  local helper = { isComplete = function() return false end, getWarning = function() return nil end }
  local coord = not noCoord and t.env.require("src/coords").worldPoint(2951, 3450, 0) or nil
  local leaf = t.env.require("src/steps/detailed"):new(helper, "Go to the anvil.", coord)
  if tele == "closest" then
    leaf:addTele()
  elseif tele then
    leaf:addTele(t.env.require("src/data/lodestones")[tele])
  end
  helper.getCurrentLeaf = function() return leaf end
  helper.getActiveRequirements = function() return leaf:getRequirements(), leaf:getRecommended() end
  t:step("open the panel", function()
    t.env.require("src/ui/main"):setWindowVisible("detail", true)
    t.env.require("src/ui/detail"):activateHelper(helper)
  end)
  return drawn
end

---@param drawn string[]
---@param text string
---@param from integer? first index to look at
---@return boolean
local function hinted(drawn, text, from)
  for i = from or 1, #drawn do
    if drawn[i] == text then return true end
  end
  return false
end

---@param t TestContext
---@param x integer
---@param z integer
local function stand(t, x, z) t.player.coord = t.env.require("src/coords").worldPoint(x, z, 0) end

test("a step without addTele says nothing", function(t)
  stand(t, 3516, 3515)
  t:expect(not hinted(panel(t), FALADOR), "hinted a step that never asked")
end)

test("addTele names the closest unlocked lodestone", function(t)
  stand(t, 3516, 3515)
  t:expect(hinted(panel(t, "closest"), FALADOR), "no hint when opened far away")
end)

test("addTele with a lodestone names that one", function(t)
  stand(t, 3516, 3515)
  t:setVar("THAS_ACTIVE_TAVERLEY", 1)
  local drawn = panel(t, "Taverley")
  t:expect(hinted(drawn, TAVERLEY), "the chosen lodestone was not named")
  t:expect(not hinted(drawn, FALADOR), "named the closest over the chosen one")
end)

test("a locked lodestone is not offered", function(t)
  stand(t, 3516, 3515)
  t:expect(not hinted(panel(t, "Taverley"), TAVERLEY), "offered a locked lodestone")
end)

test("a chosen lodestone needs no step tile", function(t)
  stand(t, 3516, 3515)
  t:expect(hinted(panel(t, "Falador", true), FALADOR), "no hint from far away")
end)

test("a chosen lodestone is dropped once you are beside it", function(t)
  stand(t, 2966, 3410)
  t:expect(not hinted(panel(t, "Falador", true), FALADOR), "hinted while standing at the lodestone")
end)

test("the hint respects the setting", function(t)
  stand(t, 3516, 3515)
  local drawn = panel(t, "closest")
  t.env.require("src/core/settings").set("teleports", false)
  local before = #drawn
  t:tick()
  t:expect(#drawn > before and not hinted(drawn, FALADOR, before + 1), "still hinted with the setting off")
end)

test("the hint appears after walking away", function(t)
  stand(t, 2951, 3440)
  local drawn = panel(t, "closest")
  t:expect(not hinted(drawn, FALADOR), "hinted while standing at the step")
  stand(t, 3516, 3515)
  t:tick()
  t:expect(hinted(drawn, FALADOR), "no hint after moving away")
end)

test("the hint goes after arriving", function(t)
  stand(t, 3516, 3515)
  local drawn = panel(t, "closest")
  t:expect(hinted(drawn, FALADOR), "no hint when opened far away")
  stand(t, 2951, 3440)
  local before = #drawn
  t:tick()
  t:expect(#drawn > before and not hinted(drawn, FALADOR, before + 1), "the hint stayed after arriving")
end)

test:run()
