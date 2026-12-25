local test = require("tests/harness")

local STORE = "ARCH_MATERIAL_STORAGE"

---@class MaterialRig
---@field req ItemRequirement 50 orthenglass
---@field restore Step
---@field gather Step
---@field top ConditionalStep

---@param t TestContext
---@return MaterialRig
local function rig(t)
  local env = t.env
  local Obj, Category = env.id.Obj, env.id.Category
  -- the fake has no item categories
  local glass = env.config.Obj.FromID(Obj.ARCH_MATERIAL_ORTHENGLASS)
  rawset(glass, "name", "Orthenglass")
  rawset(glass, "category", Category.ARCH_MATERIAL)
  rawset(env.config.Obj.FromID(Obj.ARCH_RESTORATION_QUEST_DM_DRAGONKIN_DEVICE_DAMAGED), "category", Category.ARCH_RESTORATION_DAMAGED)

  t:boot()
  t:login()
  local Step, ConditionalStep = env.require("src/steps/step"), env.require("src/steps/conditional")
  local helper = setmetatable({ steps = {} }, { __index = env.require("src/core/helpers/quest") })
  local r = {
    req = env.require("src/requirements/item"):new("Orthenglass", Obj.ARCH_MATERIAL_ORTHENGLASS, 50),
    restore = Step:new(helper, "Restore the device."),
    gather = Step:new(helper, "Excavate orthenglass."),
  }
  r.top = ConditionalStep:new(helper, r.gather):addStep(r.req, r.restore)
  r.top:startUp()
  return r
end

---A tick, then the step it leaves active
---@param t TestContext
---@param r MaterialRig
---@return Step
local function active(t, r)
  t:tick()
  local reqs = {}
  r.top:collectActiveReqs(reqs)
  for _, req in ipairs(reqs) do
    req:isDirty()
  end
  return r.top:refresh()
end

---Opens a storage page, then closes it
---@param t TestContext
---@param r MaterialRig
---@param stored integer
---@return Step
local function look(t, r, stored)
  t.game.inventory:open(STORE, 45)
  if stored > 0 then t.game.inventory:give(STORE, t.env.id.Obj.ARCH_MATERIAL_ORTHENGLASS, stored) end
  active(t, r)
  t.game.inventory:close(STORE)
  return active(t, r)
end

---@param t TestContext
---@param line string
---@param sender string?
local function say(t, line, sender)
  t.game.fire("ChatMessage", {
    chatMessage = line,
    chatType = 109,
    senderNameFiltered = sender or "",
    senderNameSimple = sender or "",
    senderNameUnfiltered = sender or "",
    timestamp = 0,
  })
end

---@param t TestContext
---@param r MaterialRig
---@param want string
---@param when string
local function expectCount(t, r, want, when)
  local got = tostring(r.req:getQuantityText())
  t:expect(got:find(want, 1, true) ~= nil, ("%s the row reads %s, not %s"):format(when, got, want))
end

---@param t TestContext
---@param step Step
---@param want string
---@param when string
local function expectText(t, step, want, when)
  local got = tostring(step:getActiveText())
  t:expect(got:find(want, 1, true) ~= nil, ("%s the step says %q"):format(when, got))
end

test("materials in storage count, once a page has shown them", function(t)
  local r = rig(t)
  t.game.inventory:give("INV", t.env.id.Obj.ARCH_MATERIAL_ORTHENGLASS, 10)
  t:expect(active(t, r) == r.gather, "an unknown storage held the player up with nothing to look with")
  expectCount(t, r, "?/50", "before a page opened")

  t:expect(look(t, r, 40) == r.restore, "10 carried and 40 stored are not 50")
  expectCount(t, r, "50/50", "after the page")
end)

test("the journal in the backpack is the first way to look", function(t)
  local r = rig(t)
  local Obj = t.env.id.Obj
  t.game.inventory:give("INV", Obj.ARCH_JOURNAL)
  t.game.inventory:give("INV", Obj.ARCH_RESTORATION_QUEST_DM_DRAGONKIN_DEVICE_DAMAGED)
  local step = active(t, r)
  expectText(t, step, "choose Information", "with a journal carried")
  t:expect(step.dialogSteps[1] == "Material storage", "its option is not lit")

  local reqs = {}
  r.top:collectActiveReqs(reqs)
  step:collectActiveReqs(reqs)
  local lit = t.env.require("src/render/invhighlight").wantedFor(step, reqs)
  t:expect(lit[Obj.ARCH_JOURNAL] == true, "the journal has no right-click icon")

  t:expect(look(t, r, 60) == r.restore, "the check stayed after the page was seen")
end)

test("a worn journal, then a damaged artefact, will do as well", function(t)
  local r = rig(t)
  local Obj = t.env.id.Obj
  t.game.inventory:give("INV", Obj.ARCH_RESTORATION_QUEST_DM_DRAGONKIN_DEVICE_DAMAGED)
  local step = active(t, r)
  expectText(t, step, "Inspect the damaged artefact", "with only an artefact")
  t:expect(step.iconItemId == Obj.ARCH_RESTORATION_QUEST_DM_DRAGONKIN_DEVICE_DAMAGED, "the artefact is not lit")

  t.game.inventory:give("WORN", Obj.ARCH_JOURNAL)
  expectText(t, active(t, r), "you're wearing", "with the journal worn")
end)

test("an empty storage is 0", function(t)
  local r = rig(t)
  t.game.inventory:give("INV", t.env.id.Obj.ARCH_JOURNAL)
  t:expect(look(t, r, 0) == r.gather, "an empty storage kept asking for the check")
  expectCount(t, r, "0/50", "with an empty storage")
end)

test("deliveries count while the journal page stays open", function(t)
  local r = rig(t)
  -- the storage goes unreadable before the page does
  t.ui:open(t.env.id.Interface.ARCH_MATERIAL_STORAGE_INFO, {})
  look(t, r, 10)
  say(t, "You transport to your material storage: 1 x Orthenglass.")
  active(t, r)
  expectCount(t, r, "11/50", "with the page left open")
end)

test("deliveries to storage are read from the chat", function(t)
  local r = rig(t)
  look(t, r, 10)
  local want = 10
  for _, line in ipairs({
    "You transport to your material storage: 1 x Orthenglass.",
    "You transport the following item to your material storage: 1 x Orthenglass.",
    "<col=ff0000>You transport the following item to your material storage: </col>Orthenglass.",
    "<col=3CB71E>Your Boon of Crondis has doubled the following item and sent it to your material storage: 1 x Orthenglass.</col>",
  }) do
    say(t, line)
    want = want + 1
    active(t, r)
    expectCount(t, r, want .. "/50", line)
  end

  -- gathered and doubled at once
  say(t, "You transport the following item to your material storage: 1 x Orthenglass.")
  say(t, "Your Boon of Crondis has doubled the following item and sent it to your material storage: 1 x Orthenglass.")
  active(t, r)
  expectCount(t, r, "16/50", "after a doubled delivery")
end)

test("other chat lines leave the storage alone", function(t)
  local r = rig(t)
  look(t, r, 10)
  say(t, "You transport the following item to your material storage: 40 x Orthenglass.", "Someone")
  say(t, "You transport the following item to your bank: 1 x Orthenglass")
  say(t, "You transport the following item to your material storage: 1 x White oak")
  say(t, "You deposit some materials to your storage container.")
  active(t, r)
  expectCount(t, r, "10/50", "after lines that add nothing")
end)

test("what leaves the backpack unseen makes the storage unknown", function(t)
  local r = rig(t)
  local Obj = t.env.id.Obj
  t.game.inventory:give("INV", Obj.ARCH_JOURNAL)
  t.game.inventory:give("INV", Obj.ARCH_MATERIAL_ORTHENGLASS, 5, 2)
  look(t, r, 20)
  expectCount(t, r, "25/50", "with 5 carried and 20 stored")
  t.game.inventory:clear("INV", 2)
  active(t, r)
  expectCount(t, r, "?/50", "after 5 left the backpack")

  t.game.inventory:give("INV", Obj.ARCH_RESTORATION_QUEST_DM_DRAGONKIN_DEVICE_DAMAGED, 1, 3)
  t:expect(look(t, r, 94) == r.restore, "94 stored are not enough")
  t.game.inventory:clear("INV", 3)
  expectText(t, active(t, r), "choose Information", "after a restoration")
end)

test("noted materials count, and go in the storage first", function(t)
  local r = rig(t)
  local NOTE = t.env.id.Obj.CERT_ARCH_MATERIAL_ORTHENGLASS
  look(t, r, 20)
  t.game.inventory:give("INV", NOTE, 10)
  t:expect(active(t, r) == r.gather, "20 stored and 10 noted were enough")
  expectCount(t, r, "30/50", "with 20 stored and 10 noted")

  look(t, r, 24)
  t.game.inventory:give("INV", NOTE, 16)
  local step = active(t, r)
  expectText(t, step, "Store your noted materials", "with 24 stored and 26 noted")
  expectCount(t, r, "50/50", "with 24 stored and 26 noted")
  local reqs = {}
  step:collectActiveReqs(reqs)
  local lit = t.env.require("src/render/invhighlight").wantedFor(step, reqs)
  t:expect(lit[NOTE] ~= nil, "the notes are not lit")

  t.game.inventory:clear("INV")
  t:expect(look(t, r, 50) == r.restore, "stored notes did not count")
  expectCount(t, r, "50/50", "once the notes are stored")
end)

test("notes are not stored before the storage is looked at", function(t)
  local r = rig(t)
  local Obj = t.env.id.Obj
  t.game.inventory:give("INV", Obj.CERT_ARCH_MATERIAL_ORTHENGLASS, 50, 1)
  expectText(t, active(t, r), "Store your noted materials", "with nothing to look with")
  t.game.inventory:give("INV", Obj.ARCH_JOURNAL, 1, 2)
  expectText(t, active(t, r), "choose Information", "with a journal carried")
  t:expect(look(t, r, 60) == r.restore, "60 stored still asked for the notes")
  t.game.inventory:clear("INV", 1)
  active(t, r)
  expectCount(t, r, "?/50", "after the notes left unseen")
end)

test("a note the quest lists itself counts once", function(t)
  local r = rig(t)
  local Obj = t.env.id.Obj
  look(t, r, 0)
  t.game.inventory:give("INV", Obj.CERT_ARCH_MATERIAL_ORTHENGLASS, 10)
  local both = { Obj.ARCH_MATERIAL_ORTHENGLASS, Obj.CERT_ARCH_MATERIAL_ORTHENGLASS }
  local req = t.env.require("src/requirements/item"):new("Orthenglass", both, 50)
  t:tick()
  t:expect(req:totalCount() == 10, ("10 notes counted as %s"):format(tostring(req:totalCount())))
end)

test("another character starts with the storage unknown", function(t)
  local r = rig(t)
  look(t, r, 60)
  t.game.setGameState("LOADING")
  t.game.setGameState("GAME")
  active(t, r)
  expectCount(t, r, "60/50", "after a loading screen")
  t.game.setGameState("LOBBY")
  t.game.setGameState("GAME")
  active(t, r)
  expectCount(t, r, "?/50", "after the lobby")
end)

test("a backpack-only check leaves the storage out", function(t)
  local r = rig(t)
  look(t, r, 60)
  t.game.inventory:give("INV", t.env.id.Obj.CERT_ARCH_MATERIAL_ORTHENGLASS, 5)
  t:tick()
  t:expect(r.req:totalCount() == 65, "60 stored and 5 noted did not count")
  t:expect(r.req:includeMaterialStorage(false):totalCount() == 0, "the storage counted for a backpack-only check")
end)

test:run()
