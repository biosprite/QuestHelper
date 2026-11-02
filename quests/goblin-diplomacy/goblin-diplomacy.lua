local ConditionalStep = require("src/steps/conditional")
local DetailedStep = require("src/steps/detailed")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")

local Coords = require("src/coords")
local ItemRequirement = require("src/requirements/item")
local Logic = require("src/requirements/logic")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")

local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")
local Step = require("src/steps/step")

local C = CoordGrid.new

---@class GoblinDiplomacy: QuestHelper
local GoblinDiplomacy = QuestHelper:new("Goblin Diplomacy", "GOBLIN_DIPLOMACY")

function GoblinDiplomacy:setupRequirements()
  self.blueDye = ItemRequirement:new("Blue dye", id.Obj.BLUEDYE):setHighlightInInventory()
  self.redDye = ItemRequirement:new("Red dye", id.Obj.REDDYE):setHighlightInInventory()
  self.yellowDye = ItemRequirement:new("Yellow dye", id.Obj.YELLOWDYE):setHighlightInInventory()
  self.orangeDye = ItemRequirement:new("Orange dye", id.Obj.ORANGEDYE):setHighlightInInventory()

  self.redAndYellowDyes = Logic.AND(self.redDye, self.yellowDye)
  self.orangeDyeMultiple = Logic.OR(self.redAndYellowDyes, self.orangeDye):setText("Orange dye, or red and yellow dye")

  self.goblinMail = ItemRequirement:new("Goblin Mail", id.Obj.GOBLIN_ARMOUR):setHighlightInInventory()
  self.multipleGoblinMail =
    ItemRequirement:new("Goblin Mail", { id.Obj.GOBLIN_ARMOUR, id.Obj.GOBLIN_ARMOUR_DARKBLUE, id.Obj.GOBLIN_ARMOUR_ORANGE }, 3)
  self.blueMail = ItemRequirement:new("Blue goblin mail", id.Obj.GOBLIN_ARMOUR_DARKBLUE):setHighlightInInventory()
  self.orangeMail = ItemRequirement:new("Orange goblin mail", id.Obj.GOBLIN_ARMOUR_ORANGE):setHighlightInInventory()

  self.itemReqs = { self.blueDye, self.orangeDyeMultiple }
end

function GoblinDiplomacy:setupZones() self.onGate = Coords.Zone:new(C(2, 46, 54, 7, 41), C(2, 46, 54, 16, 38)) end

function GoblinDiplomacy:setupSteps()
  local generals = { id.NPC.GENERAL_WARTFACE_GREEN, id.NPC.GENERAL_BENTNOZE_RED }
  local generalPos = C(0, 46, 54, 13, 58)
  local onGate = ZoneRequirement:new(self.onGate)
  self.climbDown = LocStep:new(
    self,
    "Climb down the ladder at the south entrance to Goblin Village.",
    id.Loc.GOB_VILLAGE_2012_GATEHOUSE_LADDER_TOP,
    C(2, 46, 54, 10, 40)
  )

  self.step0 = NpcStep:new(self, "Talk to Generals Wartface and Bentnoze in Goblin Village, north of Falador.", generals, generalPos)
    :addDialogStep("So how is life for the goblins?", "Do you want me to pick an armour colour for you?", "What about a different colour?")

  do
    local searchedReqs = {}
    ---@type Step[]
    local boxSteps = {}
    local allArmours = Logic.AND(self.orangeMail, self.blueMail, self.goblinMail)
    local coords = { C(0, 46, 54, 15, 61), C(0, 46, 54, 5, 51), C(2, 46, 54, 11, 41) }
    local crateTexts = {
      "Search the crate north of the generals' hut in Goblin Village for goblin mail.",
      "Search the crate in the west hut of Goblin Village for goblin mail.",
      "Search the crate up the ladder at the south entrance to Goblin Village for goblin mail.",
    }

    for i = 1, 3 do
      searchedReqs[#searchedReqs + 1] = VarRequirement:new(formatStr("GOBDIP_CRATE{}_SEARCHED", i), 0)
      boxSteps[#boxSteps + 1] = LocStep:new(self, crateTexts[i], id.Loc["GOBLIN_OUTPOST_LARGE_CRATE_ARMOUR" .. i], coords[i])
    end

    local default =
      Step:new(self, "Get more goblin mail. You have searched all three crates, so obtain more by killing goblins or buying it.")
    local cond = ConditionalStep:new(self, default)
    local needGateArmour = Logic.AND(searchedReqs[3], Logic.OR(Logic.NOT(self.multipleGoblinMail), Logic.NOT(self.goblinMail)))
    cond:addStep(Logic.AND(onGate, needGateArmour), boxSteps[3])
    cond:addStep(onGate, self.climbDown)

    local mix = DetailedStep:new(self, "Mix the red and yellow dye to make orange dye.")
      :addRequirements({ self.yellowDye, self.redDye })
      :addDialogStep("Mix red and yellow dyes")
    self.mix = mix
    self.getOrangeDye = Step:new(self, "Get orange dye, or get red and yellow dye to mix together.", self.orangeDyeMultiple)
    self.prepareOrangeDye = ConditionalStep:new(self, self.getOrangeDye, "Get orange dye, or make it from red and yellow dye.")
      :addStep(self.redAndYellowDyes, mix)
    cond:addStep(Logic.AND(self.goblinMail, Logic.NOT(self.orangeDye), Logic.NOT(self.orangeMail)), self.prepareOrangeDye)

    local blueArmour = DetailedStep:new(self, "Use blue dye on one goblin mail."):addRequirements({ self.goblinMail, self.blueDye })
    self.dyeBlue = blueArmour
    self.getBlueDye = Step:new(self, "Get blue dye to colour one goblin mail.", self.blueDye)
    self.prepareBlueMail = ConditionalStep:new(self, self.getBlueDye, "Use blue dye on one goblin mail."):addStep(self.blueDye, blueArmour)
    cond:addStep(Logic.AND(self.goblinMail, Logic.NOT(self.blueMail)), self.prepareBlueMail)

    local orangeArmour = DetailedStep:new(self, "Use orange dye on one goblin mail."):addRequirements({ self.goblinMail, self.orangeDye })
    self.dyeOrange = orangeArmour
    cond:addStep(Logic.AND(self.goblinMail, Logic.NOT(self.orangeMail)), orangeArmour)

    local useOrange = NpcStep:new(self, "Use the orange goblin mail on one of the generals.", generals, generalPos)
      :addRequirements(self.orangeMail)
      :addIcon(id.Obj.GOBLIN_ARMOUR_ORANGE)
    self.useOrange = useOrange
    cond:addStep(allArmours, useOrange)

    local climbStairs = LocStep:new(
      self,
      "Climb the ladder at the south entrance to Goblin Village to reach the armour crate.",
      id.Loc.GOB_VILLAGE_2012_GATEHOUSE_LADDER_BOTTOM,
      C(0, 46, 54, 10, 40)
    )
    self.getCrateArmour = boxSteps[1]
    boxSteps[1]:addSubSteps(boxSteps[2], boxSteps[3], climbStairs, self.climbDown)
    cond:addStep(searchedReqs[1], boxSteps[1])
    cond:addStep(searchedReqs[2], boxSteps[2])
    cond:addStep(Logic.AND(searchedReqs[3], ZoneRequirement:new(self.onGate, true)), climbStairs)
    cond:addStep(searchedReqs[3], boxSteps[3])

    self.step3 = cond
  end

  do
    local default = NpcStep:new(self, "Use the blue armour on one of the generals.", generals, generalPos, self.blueMail)
      :addIcon(id.Obj.GOBLIN_ARMOUR_DARKBLUE)
    local cond = ConditionalStep:new(self, default, "Use the blue armour on one of the generals.")
    cond:addStep(onGate, self.climbDown)
    cond:addStep(Logic.AND(Logic.NOT(self.blueMail), self.goblinMail), self.prepareBlueMail)
    cond:addStep(Logic.NOT(self.blueMail), Step:new(self, "Get goblin mail, then use blue dye on it."))

    self.step4 = cond
  end
  local useNormal = NpcStep:new(self, "Use normal goblin mail on one of the generals.", generals, generalPos, self.goblinMail)
  self.step5 = ConditionalStep:new(self, useNormal, "Use normal goblin mail on one of the generals."):addStep(onGate, self.climbDown)
end

function GoblinDiplomacy:loadSteps()
  local steps = {}
  steps[0] = self.step0
  steps[3] = self.step3
  steps[4] = self.step4
  steps[5] = self.step5

  return steps
end

function GoblinDiplomacy:getRequiredItems() return self.itemReqs end

function GoblinDiplomacy:getSections()
  return {
    Section:new("Getting started", { self.step0 }),
    Section:new(
      "Finishing up",
      { self.getCrateArmour, self.prepareOrangeDye, self.prepareBlueMail, self.dyeOrange, self.useOrange, self.step4, self.step5 },
      { self.orangeDyeMultiple, self.blueDye }
    ),
  }
end

function GoblinDiplomacy:getRewards()
  return {
    Reward:questPoints(5),
    Reward:item("200 Crafting XP lamp", 1, id.Obj.GOBLIN_DIPLOMACY_REWARD_CRAFTING_LAMP),
    Reward:item("Gold bar", 1, id.Obj.GOLD_BAR),
  }
end

return GoblinDiplomacy
