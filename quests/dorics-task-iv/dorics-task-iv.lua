local ChatMessageRequirement = require("src/requirements/chat")
local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcStep = require("src/steps/npc")
local QuestHelper = require("src/core/helpers/quest")
local QuestRequirement = require("src/requirements/quest")
local Rewards = require("src/rewards")
local Section = require("src/section")
local SkillRequirement = require("src/requirements/skill")
local VarRequirement = require("src/requirements/var")
local wp = Coords.worldPoint

local DORIC = wp(2958, 3438, 0)
local FORGE = wp(3046, 3346, 0)
local ANVIL = wp(3047, 3345, 0)
local BURIAL_FORGE = wp(3055, 3340, 0)
local BURIAL_ANVIL = wp(3054, 3341, 0)
local SUAK = wp(3059, 3344, 0)

local PIECES = {
  {
    name = "full helm",
    plain = id.Obj.ADAMANT_FULL_HELM,
    one = id.Obj.ADAMANT_FULL_HELM_UPGRADE_1,
    two = id.Obj.ADAMANT_FULL_HELM_UPGRADE_2,
    bars = { 2, 2, 4 },
  },
  {
    name = "platelegs",
    plain = id.Obj.ADAMANT_PLATELEGS,
    one = id.Obj.ADAMANT_PLATELEGS_UPGRADE_1,
    two = id.Obj.ADAMANT_PLATELEGS_UPGRADE_2,
    bars = { 3, 3, 6 },
  },
  {
    name = "platebody",
    plain = id.Obj.ADAMANT_PLATEBODY,
    one = id.Obj.ADAMANT_PLATEBODY_UPGRADE_1,
    two = id.Obj.ADAMANT_PLATEBODY_UPGRADE_2,
    bars = { 5, 5, 10 },
  },
  {
    name = "armoured boots",
    plain = id.Obj.ADAMANT_ARMOURED_BOOTS,
    one = id.Obj.ADAMANT_ARMOURED_BOOTS_UPGRADE_1,
    two = id.Obj.ADAMANT_ARMOURED_BOOTS_UPGRADE_2,
    bars = { 1, 1, 2 },
  },
  {
    name = "gauntlets",
    plain = id.Obj.ADAMANT_HANDGUARDS,
    one = id.Obj.ADAMANT_HANDGUARDS_UPGRADE_1,
    two = id.Obj.ADAMANT_HANDGUARDS_UPGRADE_2,
    bars = { 1, 1, 2 },
  },
}

---@class DoricsTaskIV: QuestHelper
local DoricsTaskIV = QuestHelper:new("Doric's Task IV (miniquest)", "WHATS_MINE_IS_YOURS_DORIC_TASK4")

local function inBackpack(name, oid) return ItemRequirement:new(name, oid):includeWorn(false) end

local function adamantBars(n) return ItemRequirement:new("Adamant bar (metal bank works)", id.Obj.ADAMANTITE_BAR, n):alsoCheckMetalBank() end

function DoricsTaskIV:setupRequirements()
  self.pieces = {}
  for i, piece in ipairs(PIECES) do
    self.pieces[i] = inBackpack("Adamant " .. piece.name .. " + 2", piece.two)
  end
  self.wholeSet = Logic.AND(table.unpack(self.pieces))
  -- the burial set uses the pieces up
  self.setWasReady = self:remember("setWasReady", self.wholeSet)
  self.allBars = ItemRequirement:new("Adamant bar (metal bank or bank)", id.Obj.ADAMANTITE_BAR, 48)
    :alsoCheckBank()
    :alsoCheckMetalBank()
    :setNote("To smith the five pieces up to + 2")
    :ironman()
  self.hammer = ItemRequirement:new("Hammer", id.Obj.HAMMER):includeToolBelt("TOOLBELT_HAMMER")

  self.unfinishedPiece = ItemRequirement:new("Unfinished piece", id.Obj.SMITHING_IN_PROGRESS_OBJECT)
  self.heated = ChatMessageRequirement:new("is at full heat"):clearedBy("cooled down significantly", "You finish smithing")
  -- the finished set never reaches the backpack
  self.setMade = VarRequirement:new("PNR_ITEMS_MADE", 1, ">=")

  self.itemReqs = { self.hammer, self.allBars, table.unpack(self.pieces) }
  self.skillReqs = {
    SkillRequirement:new(SkillType.SMITHING, 40),
    SkillRequirement:new(SkillType.MINING, 40):setNote("To mine the ore"):ironman(),
  }
  self.generalReqs = { QuestRequirement:new("WHATS_MINE_IS_YOURS_DORIC_TASK3", "Doric's Task III (miniquest)") }
end

function DoricsTaskIV:setupSteps()
  local forge = { id.Loc.ARTISAN_FORGE_MULTI, id.Loc.SMITHING_DWARVEN_FORGE }
  local burialForge = { id.Loc.ARTISAN_BURIAL_FORGE_MULTI, id.Loc.SMITHING_BURIAL_FORGE }

  self.talkToDoric = NpcStep
    :new(
      self,
      "Talk to Doric in his hut north of Falador. The burial set has to be made after taking the task, but the armour that goes into it can be bought.",
      id.NPC.DORIC,
      DORIC
    )
    :addDialogStep("Do you have any more Smithing tasks for me?")
    :addDialogStep("Accept Quest")
    :addRecommended(table.unpack(self.pieces))
    :addTele()

  local function work(row, heat, finish)
    row:addSubSteps(heat, finish)
    return ConditionalStep:new(self, heat):addStep(self.heated, finish)
  end

  self.smithBurialSet = LocStep
    :new(
      self,
      "Start the adamant burial set at a burial forge in the east of the workshop. Pick the adamant bar, then the whole set, single burial pieces don't count. If you've never made burial armour, ask Suak how first.",
      burialForge,
      BURIAL_FORGE,
      self.hammer,
      table.unpack(self.pieces)
    )
    :makes(id.Obj.ADAMANT_BURIAL_SET)
    :listedUnder(id.Obj.ADAMANTITE_BAR)
    :addDialogStep("How can I make burial armour?", "Yes")
    :addTele()
  self.talkToSuak =
    NpcStep
      :new(self, "Tell Suak in the Artisans' Workshop in south-east Falador that you've made the burial set.", id.NPC.ARTISAN_SUAK, SUAK)
      :addTele()

  self.armourSteps = {}
  self.workSet = work(
    self.smithBurialSet,
    LocStep:new(self, "Heat the unfinished burial set at a burial forge.", burialForge, BURIAL_FORGE):addTele(),
    LocStep:new(
      self,
      "Smith the hot burial set on a burial anvil until it's finished or has cooled down a lot.",
      id.Loc.SMITHING_BURIAL_ANVIL,
      BURIAL_ANVIL
    ):addTele()
  )
  self.makeTheSet = ConditionalStep:new(self, self.smithBurialSet)
    :addStep(self.setMade, self.talkToSuak)
    :addStep(Logic.AND(self.setWasReady, self.unfinishedPiece), self.workSet)
  for i, piece in ipairs(PIECES) do
    local name, missing = "adamant " .. piece.name, Logic.NOT(self.pieces[i])
    local plain, one = inBackpack("Adamant " .. piece.name, piece.plain), inBackpack("Adamant " .. piece.name .. " + 1", piece.one)

    self.armourSteps[i] = LocStep:new(
      self,
      "Start the "
        .. name
        .. " at a forge in the Artisans' Workshop in south-east Falador, then upgrade it to + 2. Buying one that's + 2 is fine too.",
      forge,
      FORGE,
      adamantBars(piece.bars[1]),
      self.hammer
    )
      :makes(piece.plain)
      :addTele()
    local toOne = LocStep
      :new(self, "Upgrade the " .. name .. " to + 1 at a forge.", forge, FORGE, plain, adamantBars(piece.bars[2]), self.hammer)
      :makes(piece.one)
      :addTele()
    local toTwo = LocStep
      :new(self, "Upgrade the " .. name .. " to + 2 at a forge.", forge, FORGE, one, adamantBars(piece.bars[3]), self.hammer)
      :makes(piece.two)
      :addTele()
    self.armourSteps[i]:addSubSteps(toOne, toTwo)
    local workPiece = work(
      self.armourSteps[i],
      LocStep:new(self, "Heat the unfinished armour at the forge you started it on.", forge, FORGE)
        :allowMultipleHighlights(true)
        :setMaxDistance(3)
        :addTele(),
      LocStep:new(
        self,
        "Smith the hot armour on the anvil beside that forge until it's finished or has cooled down a lot.",
        id.Loc.SMITHING_DWARVEN_ANVIL,
        ANVIL
      )
        :allowMultipleHighlights(true)
        :setMaxDistance(3)
        :addTele()
    )
    self.makeTheSet:addStep(Logic.AND(missing, self.unfinishedPiece), workPiece)
    self.makeTheSet:addStep(Logic.AND(missing, one), toTwo):addStep(Logic.AND(missing, plain), toOne)
  end
  for i, step in ipairs(self.armourSteps) do
    self.makeTheSet:addStep(Logic.NOT(self.pieces[i]), step)
  end
end

function DoricsTaskIV:loadSteps()
  local steps = {}
  steps[0] = self.talkToDoric
  steps[1] = self.makeTheSet
  steps[2] = self.talkToSuak

  return steps
end

function DoricsTaskIV:getRequiredItems() return self.itemReqs end
function DoricsTaskIV:getSkillRequirements() return self.skillReqs end
function DoricsTaskIV:getGeneralRequirements() return self.generalReqs end
function DoricsTaskIV:getWatchedRequirements() return { self.heated } end

function DoricsTaskIV:getSections()
  return {
    Section:new("Starting off", { self.talkToDoric }),
    Section:new("Armour to + 2", self.armourSteps, { self.hammer }),
    Section:new("Burial armour", { self.smithBurialSet, self.talkToSuak }, { self.wholeSet, self.hammer }),
  }
end

function DoricsTaskIV:getRewards()
  return {
    Rewards:experience(SkillType.SMITHING, 1500),
    Rewards:new("4,500 charges on the Gofannon amulet"),
  }
end

return DoricsTaskIV
