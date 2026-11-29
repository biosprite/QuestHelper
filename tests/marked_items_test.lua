local test = require("tests/harness")

---A bare quest, a step per requirement
---@param t TestContext
---@param ... Requirement
---@return QuestHelper
local function quest(t, ...)
  local Step = t.env.require("src/steps/step")
  local helper = setmetatable({ steps = {} }, { __index = t.env.require("src/core/helpers/quest") })
  for i, req in ipairs({ ... }) do
    helper.steps[i * 10] = Step:new(helper, "Step " .. i, req)
  end
  return helper
end

---@param t TestContext
---@param name string
local function spell(t, name) return t.env.require("src/requirements/spell"):new(t.env.require("src/data/spells")[name]) end

---Rune counts by rune, from a list
---@param list Requirement[]
---@return table<string, integer>
local function runes(list)
  local out = {}
  for _, req in ipairs(list) do
    local rune = req --[[@as RuneRequirement]]
    if rune.rune then out[rune.rune] = (out[rune.rune] or 0) + rune.qty end
  end
  return out
end

test("a marked composite shows in Items Required", function(t)
  t:boot()
  t:login()
  local helper = quest(t)
  local Logic = t.env.require("src/requirements/logic")
  local ItemRequirement = t.env.require("src/requirements/item")
  local coins = ItemRequirement:new("Coins", t.env.id.Obj.COINS, 50)
  local coinsOrTelegrab = Logic.OR(coins, Logic.AND(spell(t, "TELEKINETIC_GRAB"):getRunes())):setName("Coins or Telegrab"):requireRunes()
  helper.steps[10] = t.env.require("src/steps/step"):new(helper, "Grab it", coinsOrTelegrab)

  local required = helper:getItemList("required")
  t:expect(#required == 1 and required[1] == coinsOrTelegrab, "the marked composite is not in Items Required")
  t:expect(#helper:getItemList("recommended") == 0, "it showed in Items Recommended too")
end)

test("marked spells add their runes up, one row a rune", function(t)
  t:boot()
  t:login()
  local telegrab, ape = spell(t, "TELEKINETIC_GRAB"):requireRunes(2), spell(t, "APE_ATOLL_TELEPORT"):requireRunes(3)
  -- one cast on two steps counts once
  local helper = quest(t, telegrab, ape, ape, spell(t, "APE_ATOLL_TELEPORT"))
  local required = helper:getItemList("required")
  local counts = runes(required)
  t:expect(#required == 4, ("%d rows, expected air, fire, law and water once each"):format(#required))
  t:expect(
    counts.AIR == 2 and counts.LAW == 8 and counts.FIRE == 6 and counts.WATER == 6,
    "the casts were not added up as 2 grabs and 3 teleports"
  )
end)

test("recommendRunes uses the spell's own casts", function(t)
  t:boot()
  t:login()
  local helper =
    quest(t, t.env.require("src/requirements/spell"):new(t.env.require("src/data/spells").APE_ATOLL_TELEPORT, 2):recommendRunes())
  local counts = runes(helper:getItemList("recommended"))
  t:expect(counts.FIRE == 4 and counts.LAW == 4 and counts.WATER == 4, "the spell's own 2 casts were not used")
  t:expect(#helper:getItemList("required") == 0, "it showed in Items Required too")
end)

test("a marked spell with a tablet lists as itself, casts added up", function(t)
  t:boot()
  t:login()
  local Spells = t.env.require("src/data/spells")
  local twice = t.env.require("src/requirements/spell"):new(Spells.VARROCK_TELEPORT, 2):requireRunes()
  local helper = quest(t, spell(t, "VARROCK_TELEPORT"):requireRunes(3), twice)
  local required = helper:getItemList("required")
  local listed = required[1] --[[@as SpellRequirement]]
  t:expect(#required == 1, ("%d rows, expected one for the teleport and no runes"):format(#required))
  t:expect(listed.spell == Spells.VARROCK_TELEPORT and listed.times == 5 and listed.tablet, "not one Varrock Teleport x5 with its tablet")
end)

test("a requirement both listed and marked shows once", function(t)
  t:boot()
  t:login()
  local rope = t.env.require("src/requirements/requirement"):new("Rope"):requireRunes()
  local helper = quest(t, rope)
  helper.getRequiredItems = function() return { rope } end
  t:expect(#helper:getItemList("required") == 1, "the rope showed twice")
end)

test("a marked requirement on a section shows too", function(t)
  t:boot()
  t:login()
  local helper = quest(t)
  local rope = t.env.require("src/requirements/requirement"):new("Rope"):recommendRunes()
  local Section = t.env.require("src/section")
  helper.getSections = function() return { Section:new("Start", {}, nil, { rope }) } end
  local recommended = helper:getItemList("recommended")
  t:expect(#recommended == 1 and recommended[1] == rope, "the section's marked rope is missing")
end)
