--[[To reset:
!setvar HUNDRED_DAVE_MAIN 0
!setvar HUNDRED_DAVE_RED 0
!setvar HUNDRED_DAVE_YELLOW 0
!setvar HUNDRED_DAVE_BROWN 0
!setvar HUNDRED_DAVE_ORANGE 0
!setvar HUNDRED_DAVE_RED_TARGET 0
!setvar HUNDRED_DAVE_YELLOW_TARGET 0
!setvar HUNDRED_DAVE_BROWN_TARGET 0
!setvar HUNDRED_DAVE_ORANGE_TARGET 0
!setvar HUNDRED_DAVE_HELLRATS_CAUGHT 0
!setvar HUNDRED_DAVE_TRAPDOOR 0
!setvar HUNDRED_DAVE_ORIGINAL_CAT_COLOUR 0
!setvar 100DAVEVISIBLE 1
!setvar HUNDRED_SUBQUEST_TALLY 2
!setvar DAVE_MAIN 0
!setvar DAVE_VARBIT 0
!setvar DAVE_VARBIT_2 0
!setvar DAVE_VARBIT_3 0
!setvar DAVE_VARBIT_4 0

HUNDRED_DAVE also holds the Mountain Dwarf's vars, so it's reset per varbit.
Evil Dave's Big Day Out (DAVE_*) needs this subquest, so it's reset too.
]]
local ConditionalStep = require("src/steps/conditional")
local DetailedStep = require("src/steps/detailed")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")
local PuzzleWrapperStep = require("src/steps/puzzle_wrapper")

local Coords = require("src/coords")
local CostRequirement = require("src/requirements/cost")
local DistanceRequirement = require("src/requirements/distance")
local FollowerRequirement = require("src/requirements/follower")
local FreeInventorySlotRequirement = require("src/requirements/freeinvslot")
local FreeSlotsRequirement = require("src/requirements/freeslots")
local GroundItemRequirement = require("src/requirements/grounditem")
local ItemRequirement = require("src/requirements/item")
local Logic = require("src/requirements/logic")
local Requirement = require("src/requirements/requirement")
local ZoneRequirement = require("src/requirements/zone")

local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")
local UI = require("src/ui/main")

local RfdShared = require("quests/recipe-for-disaster/rfd-shared")

local wp = Coords.worldPoint
local Zone = Coords.Zone

local bartender = id.NPC.FORESTERS_BARTENDER
local bartenderLoc = wp(2690, 3491, 0)
local evilDave = id.NPC.HUNDRED_EVIL_DAVE
local evilDaveLoc = wp(3076, 9889, 0)
local doris = id.NPC.HUNDRED_DAVE_MUM
local dorisLoc = wp(3078, 3495, 0)

local frozenDave = id.Loc.HUNDRED_DAVE_BASE
local frozenDaveLoc = wp(1865, 5323, 0)
local trapdoor = { id.Loc._100_DAVE_CELLER_TRAPDOOR_CLOSED, id.Loc._100_DAVE_CELLER_TRAPDOOR_OPEN }
local trapdoorLoc = wp(3077, 3493, 0)
local cellarStairs = id.Loc._100_DAVE_CELLER_STAIRS
local cellarStairsLoc = wp(3076, 9893, 0)

--overgrown cats don't hunt
local cats = {
  id.Obj.KITTENOBJECT,
  id.Obj.KITTENOBJECT_LIGHT,
  id.Obj.KITTENOBJECT_BROWN,
  id.Obj.KITTENOBJECT_BLACK,
  id.Obj.KITTENOBJECT_BROWNGREY,
  id.Obj.KITTENOBJECT_BLUEGREY,
  id.Obj.GROWNCATOBJECT,
  id.Obj.GROWNCATOBJECT_LIGHT,
  id.Obj.GROWNCATOBJECT_BROWN,
  id.Obj.GROWNCATOBJECT_BLACK,
  id.Obj.GROWNCATOBJECT_BROWNGREY,
  id.Obj.GROWNCATOBJECT_BLUEGREY,
  id.Obj.LAZYCATOBJECT,
  id.Obj.LAZYCATOBJECT_LIGHT,
  id.Obj.LAZYCATOBJECT_BROWN,
  id.Obj.LAZYCATOBJECT_BLACK,
  id.Obj.LAZYCATOBJECT_BROWNGREY,
  id.Obj.LAZYCATOBJECT_BLUEGREY,
  id.Obj.WILEYCATOBJECT,
  id.Obj.WILEYCATOBJECT_LIGHT,
  id.Obj.WILEYCATOBJECT_BROWN,
  id.Obj.WILEYCATOBJECT_BLACK,
  id.Obj.WILEYCATOBJECT_BROWNGREY,
  id.Obj.WILEYCATOBJECT_BLUEGREY,
  id.Obj.KITTENOBJECT_HELL,
  id.Obj.GROWNCATOBJECT_HELL,
  id.Obj.LAZYCATOBJECT_HELL,
  id.Obj.WILEYCATOBJECT_HELL,
  id.Obj.KITTENOBJECT_SWEPT_PURPLE,
  id.Obj.GROWNCATOBJECT_SWEPT_PURPLE,
  id.Obj.LAZYCATOBJECT_SWEPT_PURPLE,
  id.Obj.WILEYCATOBJECT_SWEPT_PURPLE,
}

local spices = {
  red = {
    name = "Red spice",
    doses = "HUNDRED_DAVE_RED",
    target = "HUNDRED_DAVE_RED_TARGET",
    ids = {
      id.Obj.HUNDRED_DAVE_SPICE_RED_1,
      id.Obj.HUNDRED_DAVE_SPICE_RED_2,
      id.Obj.HUNDRED_DAVE_SPICE_RED_3,
      id.Obj.HUNDRED_DAVE_SPICE_RED_4,
    },
  },
  yellow = {
    name = "Yellow spice",
    doses = "HUNDRED_DAVE_YELLOW",
    target = "HUNDRED_DAVE_YELLOW_TARGET",
    ids = {
      id.Obj.HUNDRED_DAVE_SPICE_YELLOW_1,
      id.Obj.HUNDRED_DAVE_SPICE_YELLOW_2,
      id.Obj.HUNDRED_DAVE_SPICE_YELLOW_3,
      id.Obj.HUNDRED_DAVE_SPICE_YELLOW_4,
    },
  },
  brown = {
    name = "Brown spice",
    doses = "HUNDRED_DAVE_BROWN",
    target = "HUNDRED_DAVE_BROWN_TARGET",
    ids = {
      id.Obj.HUNDRED_DAVE_SPICE_BROWN_1,
      id.Obj.HUNDRED_DAVE_SPICE_BROWN_2,
      id.Obj.HUNDRED_DAVE_SPICE_BROWN_3,
      id.Obj.HUNDRED_DAVE_SPICE_BROWN_4,
    },
  },
  orange = {
    name = "Orange spice",
    doses = "HUNDRED_DAVE_ORANGE",
    target = "HUNDRED_DAVE_ORANGE_TARGET",
    ids = {
      id.Obj.HUNDRED_DAVE_SPICE_ORANGE_1,
      id.Obj.HUNDRED_DAVE_SPICE_ORANGE_2,
      id.Obj.HUNDRED_DAVE_SPICE_ORANGE_3,
      id.Obj.HUNDRED_DAVE_SPICE_ORANGE_4,
    },
  },
}

--Doses of a spice in the stew compared to Evil Dave's answer, which is rolled at the inspect and never changes after
---@class SpiceDoses: Requirement
---@field spice table
---@field op "<" | "==" | ">"
---@field target integer?
local SpiceDoses = setmetatable({}, { __index = Requirement })
SpiceDoses.__index = SpiceDoses

---@param spice table an entry of `spices`
---@param op "<" | "==" | ">"
---@return SpiceDoses
function SpiceDoses:new(spice, op)
  local r = Requirement.new(self, "")
  r.spice = spice
  r.op = op
  return r
end

function SpiceDoses:indeterminate() return false end

function SpiceDoses:_check()
  if not self.target or self.target == 0 then
    self.target = var.VarPlayer[self.spice.target].value
    self.text = formatStr("{} {} of {} in the stew", self.target, self.target == 1 and "dose" or "doses", self.spice.name:lower())
  end
  local doses = var.VarPlayer[self.spice.doses].value
  if self.op == "<" then return doses < self.target end
  if self.op == ">" then return doses > self.target end
  return doses == self.target
end

---@class FreeingEvilDave: QuestHelper
local FreeingEvilDave = QuestHelper:new("Recipe for Disaster: Freeing Evil Dave", "RECIPE_FOR_DISASTER_DAVE")

function FreeingEvilDave:setupZones() self.basement = Zone:new(wp(3073, 9879, 0), wp(3087, 9898, 0)) end

function FreeingEvilDave:setupRequirements()
  self.anyStew = ItemRequirement:new("Stew", { id.Obj.STEW, id.Obj.HUNDRED_DAVE_STEW }):costs(20)
  self.tenStews = ItemRequirement:new("Stew", { id.Obj.STEW, id.Obj.HUNDRED_DAVE_STEW }, 10):costs(20)
  self.stewToSpice = ItemRequirement:new("Stew", id.Obj.STEW):setHighlightInInventory()
  self.spicyStew = ItemRequirement:new("Spicy stew", id.Obj.HUNDRED_DAVE_STEW)
  self.spicyStewHighlighted = ItemRequirement:new("Spicy stew", id.Obj.HUNDRED_DAVE_STEW):setHighlightInInventory()

  self.catCarried = ItemRequirement:new("Cat", cats)
  self.catToDrop = ItemRequirement:new("Cat", cats):setHighlightInInventory():setRightClick()
  local following = {}
  self.catNpcs = {}
  for _, catId in ipairs(cats) do
    following[#following + 1] = FollowerRequirement:new("Cat following you", catId)
    self.catNpcs[#self.catNpcs + 1] = config.Obj.FromID(catId):GetParamValue(config.Param.FOLLOWER_NPC).id
  end
  self.catFollowing = Logic.OR("Cat following you", table.unpack(following))
  self.cat = Logic.OR("A cat (not overgrown)", self.catFollowing, self.catCarried)
  self.gatherSlots = FreeSlotsRequirement:new(self)
  self.coins = CostRequirement:new(self)
  self.freeSlot = FreeInventorySlotRequirement:new(1)

  self.inBasement = ZoneRequirement:new(self.basement)
  self.atPub = DistanceRequirement:new("At the Seers' Village pub", bartenderLoc, 10)

  self.spices = {}
  for colour, spice in pairs(spices) do
    self.spices[colour] = {
      shaker = ItemRequirement:new(spice.name, spice.ids):setHighlightInInventory(),
      onGround = GroundItemRequirement:new(spice.ids, self.basement),
      needed = SpiceDoses:new(spice, "<"),
      right = SpiceDoses:new(spice, "=="),
      over = SpiceDoses:new(spice, ">"),
    }
  end
  self.stewReady =
    Logic.AND(self.spicyStew, self.spices.red.right, self.spices.yellow.right, self.spices.brown.right, self.spices.orange.right)
  self.stewRuined =
    Logic.AND(self.spicyStew, Logic.OR(self.spices.red.over, self.spices.yellow.over, self.spices.brown.over, self.spices.orange.over))

  self.itemReqs = {
    self.cat,
    ItemRequirement:new("Stew", id.Obj.STEW):setObtainableDuringQuest():setNote("10 with puzzle solvers off"),
    CostRequirement:new({ self.anyStew }):setNote("200 with puzzle solvers off"),
  }
end

function FreeingEvilDave:setupSteps()
  local needStews = Logic.OR(Logic.NOT(self.anyStew), Logic.AND(self.atPub, Logic.NOT(self.tenStews)))

  self.inspect = LocStep:new(self, "Inspect Evil Dave.", frozenDave, frozenDaveLoc)
  self.enterBasement = LocStep:new(self, "Go down the trapdoor in the house west of Edgeville bank.", trapdoor, trapdoorLoc):addTele()
  self.climbStairs = LocStep:new(self, "Climb up the cellar stairs.", cellarStairs, cellarStairsLoc)
  self.useStew = LocStep:new(self, "Use the spicy stew on Evil Dave.", frozenDave, frozenDaveLoc, self.spicyStew)
    :addIcon(id.Obj.HUNDRED_DAVE_STEW)

  self.buyStew = NpcStep:new(
    self,
    "Buy a stew from the bartender in the pub just north of the Seers' Village lodestone.",
    bartender,
    bartenderLoc,
    self.anyStew,
    self.freeSlot,
    self.coins
  )
    :addDialogStep("What do you have?", "Could I have some stew please?")
    :addTele()
  self.buyStews = NpcStep:new(
    self,
    "Buy 10 stews from the bartender in the pub just north of the Seers' Village lodestone, one per chat.",
    bartender,
    bartenderLoc,
    self.tenStews,
    self.gatherSlots,
    self.coins
  )
    :addDialogStep("What do you have?", "Could I have some stew please?")
    :addTele()
  self.talkToDave = NpcStep:new(self, "Talk to Evil Dave.", evilDave, evilDaveLoc):addDialogStep(
    "General chat",
    "What did you eat at the secret council meeting?",
    "You've got to tell me because the magic requires it!"
  )
  self.talkToDoris = NpcStep:new(self, "Talk to Doris.", doris, dorisLoc)
  self.chaseRats = NpcStep
    :new(
      self,
      "Right-click Interact on your cat to make it chase vermin.<br><br>If Interact is missing, turn off Hide familiar options in the Summoning settings or right-click the summoning symbol next to your prayer points.",
      self.catNpcs,
      nil,
      self.cat
    )
    :setAllowMultipleHighlights(false)
    :setRightClick()
    :addDialogStep("Chase vermin")
  self.tasteStew = NpcStep:new(self, "Use the spicy stew on Evil Dave to let him taste it.", evilDave, evilDaveLoc, self.spicyStew)
    :addIcon(id.Obj.HUNDRED_DAVE_STEW)
  self.discardStew =
    NpcStep:new(self, "Your stew has too much of a spice. Use it on Evil Dave to get rid of it.", evilDave, evilDaveLoc, self.spicyStew)
      :addIcon(id.Obj.HUNDRED_DAVE_STEW)

  self.dropCat = DetailedStep:new(self, "Drop your cat so it follows you.", nil, self.catToDrop)
  self.startStew = DetailedStep:new(self, "Use any spice on a stew.", nil, self.stewToSpice):makes(id.Obj.HUNDRED_DAVE_STEW)
  for colour, spice in pairs(spices) do
    self.spices[colour].pickUp = ObjStep:new(self, formatStr("Pick up the {}.", spice.name:lower()), spice.ids, nil, self.freeSlot)
    self.spices[colour].add = DetailedStep:new(
      self,
      formatStr("Use {} on your stew.", spice.name:lower()),
      nil,
      self.spices[colour].needed,
      self.spices[colour].shaker,
      self.spicyStewHighlighted
    )
  end

  self.getCat = DetailedStep:new(self, "Get a cat, kitten, wily cat or lazy cat. Overgrown cats don't hunt.")
  self.figureOutStew = DetailedStep:new(self, "Have your cat catch rats for spices and work out the most evil stew with Evil Dave.")

  self.inspectDave = RfdShared.goToFrozenRoom(self, "Inspect Evil Dave in the Lumbridge Castle dining room.", self.inspect)

  self.goToDaveWithStew =
    ConditionalStep:new(self, self.enterBasement, "Buy a stew in Seers' Village, then talk to Evil Dave in his basement in Edgeville.")
      :addStep(self.inBasement, self.talkToDave)
      :addStep(Logic.NOT(self.anyStew), self.buyStew)
  self.goToDaveWithStews =
    ConditionalStep:new(self, self.enterBasement, "Buy 10 stews in Seers' Village, then talk to Evil Dave in his basement in Edgeville.")
      :addStep(self.inBasement, self.talkToDave)
      :addStep(needStews, self.buyStews)
  self.goToDave = PuzzleWrapperStep:new(self, self.goToDaveWithStew, self.goToDaveWithStews) --if puzzles are enabled, we solve the puzzle for the player, so they only need 1

  self.findDoris = ConditionalStep:new(self, self.talkToDoris, "Talk to Doris, upstairs from the basement.")
    :addStep(self.inBasement, self.climbStairs)

  self.solveStew = ConditionalStep
    :new(self, self.chaseRats, "Catch rats with your cat, make Evil Dave's stew and have him taste it.")
    :addStep(Logic.NOT(self.anyStew), self.buyStew)
    :addStep(Logic.NOT(self.inBasement), self.enterBasement)
    :addStep(self.stewReady, self.tasteStew)
    :addStep(self.stewRuined, self.discardStew)
    :addStep(
      Logic.AND(
        Logic.NOT(self.spicyStew),
        Logic.OR(self.spices.red.shaker, self.spices.yellow.shaker, self.spices.brown.shaker, self.spices.orange.shaker)
      ),
      self.startStew
    )
    :addStep(Logic.AND(self.spices.red.needed, self.spices.red.shaker), self.spices.red.add)
    :addStep(Logic.AND(self.spices.yellow.needed, self.spices.yellow.shaker), self.spices.yellow.add)
    :addStep(Logic.AND(self.spices.brown.needed, self.spices.brown.shaker), self.spices.brown.add)
    :addStep(Logic.AND(self.spices.orange.needed, self.spices.orange.shaker), self.spices.orange.add)
    :addStep(Logic.AND(self.spices.red.needed, self.spices.red.onGround), self.spices.red.pickUp) --since the use steps are before, we know that anything still needed must be picked up
    :addStep(Logic.AND(self.spices.yellow.needed, self.spices.yellow.onGround), self.spices.yellow.pickUp)
    :addStep(Logic.AND(self.spices.brown.needed, self.spices.brown.onGround), self.spices.brown.pickUp)
    :addStep(Logic.AND(self.spices.orange.needed, self.spices.orange.onGround), self.spices.orange.pickUp)
    :addStep(Logic.NOT(self.cat), self.getCat)
    :addStep(Logic.NOT(self.catFollowing), self.dropCat)

  self.findStew = ConditionalStep:new(self, self.figureOutStew, "Work out the most evil stew with Evil Dave.")
    :addStep(needStews, self.buyStews)
    :addStep(Logic.NOT(self.cat), self.getCat)
    :addStep(Logic.NOT(self.catFollowing), self.dropCat)
    :addStep(Logic.NOT(self.inBasement), self.enterBasement)

  self.stewStage = PuzzleWrapperStep:new(self, self.solveStew, self.findStew)

  self.feedDave = RfdShared.goToFrozenRoom(self, "Use the spicy stew on Evil Dave in the Lumbridge Castle dining room.", self.useStew)

  self.freeDave = ConditionalStep:new(self, self.stewStage):addStep(self.stewReady, self.feedDave) --lost stew: make it again
end

function FreeingEvilDave:loadSteps()
  return {
    [0] = self.inspectDave,
    [1] = self.goToDave,
    [2] = self.findDoris,
    [3] = self.stewStage,
    [4] = self.freeDave,
  }
end

function FreeingEvilDave:getRequiredItems() return self.itemReqs end

function FreeingEvilDave:getSections()
  return {
    Section:new("Freeing Evil Dave", {
      self.inspectDave,
      self.goToDave,
      self.findDoris,
      self.stewStage,
    }),
    Section:new("Finishing up", {
      self.feedDave,
    }),
  }
end

function FreeingEvilDave:getRewards()
  return {
    Reward:questPoints(1),
    Reward:experience(SkillType.COOKING, 7000),
    Reward:new("The ability to catch Hell-Rats and make spicy stews"),
    Reward:new("Further access to the Culinaromancer's chest"),
  }
end

function FreeingEvilDave:getReplayAction() return "Next subquest: Freeing Pirate Pete" end

function FreeingEvilDave:startReplay() UI.onSelectHelper("quest", "Recipe for Disaster: Freeing Pirate Pete") end

return FreeingEvilDave
