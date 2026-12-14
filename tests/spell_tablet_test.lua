local test = require("tests/harness")

---A new spell requirement, nothing cached
---@param t TestContext
---@param name string
---@param times integer?
---@return SpellRequirement
local function spell(t, name, times) return t.env.require("src/requirements/spell"):new(t.env.require("src/data/spells")[name], times) end

test("every spell's tablet is an item", function(t)
  t:boot()
  for key, s in pairs(t.env.require("src/data/spells")) do
    if type(s) == "table" and s.tablet then t:expect(t.env.id.Obj[s.tablet], key .. "'s tablet " .. s.tablet .. " is no item") end
  end
end)

test("a tablet for each cast meets the spell", function(t)
  t:boot()
  t:login()
  t:expect(not spell(t, "VARROCK_TELEPORT", 2):check(), "met with no tablets and no runes")
  t.game.inventory:give("INV", t.env.id.Obj.POH_TABLET_VARROCKTELEPORT, 1)
  t:expect(not spell(t, "VARROCK_TELEPORT", 2):check(), "one tablet met two casts")
  t.game.inventory:give("INV", t.env.id.Obj.POH_TABLET_VARROCKTELEPORT, 1)
  t:expect(spell(t, "VARROCK_TELEPORT", 2):check(), "two tablets did not meet two casts")
end)

test("casting still meets a spell with a tablet", function(t)
  t:boot()
  t:login()
  t:setVar("ZAROS_SPELLBOOK", 0)
  t.player.levels[t.env.SkillType.MAGIC] = 25
  for _, rune in ipairs({ { "AIRRUNE", 3 }, { "FIRERUNE", 1 }, { "LAWRUNE", 1 } }) do
    t.game.inventory:give("INV", t.env.id.Obj[rune[1]], rune[2])
  end
  t:expect(spell(t, "VARROCK_TELEPORT"):check(), "the runes, book and level did not meet it")
end)

test("a tablet still needs the item it is cast on", function(t)
  t:boot()
  t:login()
  t.game.inventory:give("INV", t.env.id.Obj.POH_TABLET_ENCHANTSAPPHIRE, 1)
  t:expect(not spell(t, "LVL_1_ENCHANT"):check(), "the tablet met it with no jewellery")
  t.game.inventory:give("INV", 1637, 1)
  t:expect(spell(t, "LVL_1_ENCHANT"):check(), "the tablet and a sapphire ring did not meet it")
end)

test("a spell counts the casts its runes and tablets cover", function(t)
  t:boot()
  t:login()
  for _, rune in ipairs({ { "AIRRUNE", 7 }, { "FIRERUNE", 3 }, { "LAWRUNE", 2 } }) do
    t.game.inventory:give("INV", t.env.id.Obj[rune[1]], rune[2])
  end
  local varrock = spell(t, "VARROCK_TELEPORT", 4)
  varrock:check()
  t:expect(varrock:getQuantityText() == "[2/4]", "two casts of air and law, got " .. tostring(varrock:getQuantityText()))
  t.game.inventory:give("INV", t.env.id.Obj.POH_TABLET_VARROCKTELEPORT, 1)
  varrock = spell(t, "VARROCK_TELEPORT", 4)
  varrock:check()
  t:expect(varrock:getQuantityText() == "[3/4]", "a tablet is one more cast, got " .. tostring(varrock:getQuantityText()))
  t:expect(varrock:getDisplayText() == "Varrock Teleport", "the name still carries the casts")
end)

test("the tablet is a part, last", function(t)
  t:boot()
  local varrock = spell(t, "VARROCK_TELEPORT", 3)
  local tablet = varrock.tablet
  t:expect(tablet and varrock.parts[#varrock.parts] == tablet and tablet.qty == 3, "the tablet is not the last part, three of them")
  t:expect(not spell(t, "TELEKINETIC_GRAB").tablet, "Telekinetic Grab got a tablet")
end)

test:run()
