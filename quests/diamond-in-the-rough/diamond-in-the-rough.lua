local ConditionalStep = require("src/steps/conditional")
local DetailedStep = require("src/steps/detailed")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")
local Step = require("src/steps/step")
local WidgetStep = require("src/steps/widget")

local Combat = require("src/requirements/combat")
local FollowerRequirement = require("src/requirements/follower")
local ItemRequirement = require("src/requirements/item")
local Logic = require("src/requirements/logic")
local RegionRequirement = require("src/requirements/region")
local Requirement = require("src/requirements/requirement")
local Reward = require("src/rewards")
local WidgetRequirement = require("src/requirements/widget")
local ZoneRequirement = require("src/requirements/zone")

local Coords = require("src/coords")
local QuestHelper = require("src/core/helpers/quest")
local Section = require("src/section")

local Zone = Coords.Zone
local C = CoordGrid.new

---@class DiamondInTheRough : QuestHelper
local DiamondInTheRough = QuestHelper:new("Diamond in the Rough", "OZAN2")

function DiamondInTheRough:setupRequirements()
  self.gnomonReq = ItemRequirement:new("Sundial Gnomon", id.Obj.OZAN2_GNOMON)
  self.kharidIb = ItemRequirement:new("Kharid-ib", id.Obj.OZAN2_DIAMOND)

  self.combatGear = Requirement:new("Your best combat gear"):setGearPreference("combat")
  self.itemReqs = { self.combatGear }
end

function DiamondInTheRough:setupZones()
  self.quicksand = Zone:new(C(0, 50, 48, 42, 39), C(0, 50, 48, 50, 47)):showArrow()
  self.kalphite = Zone:new(C(0, 54, 147, 14, 2), C(0, 55, 147, 35, 62))
  self.fightArena = Zone:new(C(0, 21, 74, 16, 20), C(0, 21, 74, 46, 44))
  self.shantayPass = Zone:new(CoordGrid.new(0, 51, 48, 49, 43), CoordGrid.new(0, 51, 48, 33, 60))
end

function DiamondInTheRough:setupSteps()
  local ozan = { id.NPC.OZAN2_OZAN_P2P, id.NPC.OZAN2_OZAN_AL_KHARID_MULTI }
  local osman = { id.NPC.OZAN2_OSMAN, id.NPC.OZAN1_OSMAN_MULTI }
  local leela = { id.NPC.OZAN2_LEELA, id.NPC.OZAN2_LEELA_SCABARAS_SUNDIAL_MULTI }
  local osmanCoord = C(0, 51, 49, 26, 21)

  local noFollower = FollowerRequirement:none()
  local ozanFollowing = FollowerRequirement:new("Ozan following", id.Obj.OZAN1_OZAN_FOLLOWER_OBJ)
  local ozanNotFollowing = Logic.NOT(ozanFollowing)

  local ozanRefollowPalace =
    NpcStep:new(self, "Talk to Ozan outside the palace to get him to follow you again.", ozan, C(0, 51, 49, 26, 44)):addDialogStep("Yes")
  local ozanRefollowHet = NpcStep:new(self, "Talk to Ozan by the Het sundial to get him to follow you again.", ozan, C(0, 51, 48, 31, 38))
  local ozanRefollowApmeken =
    NpcStep:new(self, "Talk to Ozan by the Apmeken sundial to get him to follow you again.", ozan, C(0, 51, 48, 9, 15))

  ---Sundial puzzle: inspect the loc, then click the named icon in its interface.
  ---@param locId integer
  ---@param coord CoordGrid
  ---@param buttonId integer
  ---@param icon string
  ---@return ConditionalStep
  local function sundial(locId, coord, buttonId, icon)
    local inspect = LocStep:new(self, "Inspect the sundial.", locId, coord)
    local click = WidgetStep:new(self, "Click " .. icon .. ".", { buttonId }, "static")
    return ConditionalStep:new(self, inspect, "Inspect the sundial, then click " .. icon .. ".")
      :addStep(WidgetRequirement:new("static", id.Component.OZAN2_SUNDIAL__COM_0, true, false), click)
  end

  self.step0 = NpcStep:new(self, "Talk to Osman in the Al Kharid palace.", osman, osmanCoord)
  self.step5 = NpcStep:new(self, "Talk to Ozan just outside the palace.", ozan, C(0, 51, 49, 26, 44), noFollower)

  self.step10 = ConditionalStep:gated(self, Logic.NOT(RegionRequirement:new()), ozanRefollowPalace)(
    Step:new(self, "Watch the cutscene."),
    "Watch the cutscene."
  )
  local inspectHet = LocStep:new(self, "Inspect the Het scales to receive the heavy weight.", id.Loc.OZAN1_HET_STATUE, C(1, 51, 49, 28, 16))

  self.step12 = ConditionalStep:gated(self, Logic.NOT(RegionRequirement:new()), ozanRefollowPalace)(
    inspectHet,
    "Inspect the Het scales to receive the heavy weight."
  )

  do
    local climb = LocStep:new(self, "Climb the rope.", id.Loc.OZAN1_ROPE, C(1, 51, 49, 27, 14))
    local tele = Step:new(self, "Home Teleport to the Al Kharid lodestone. You can also parkour down the rooftops, but this takes longer.")
    local con = ConditionalStep:new(self, tele, "Climb the rope, then teleport to the Al Kharid lodestone or parkour down.")
    con:addStep(RegionRequirement:new(), climb)

    self.step15 = con
  end

  do
    local goShantay = DetailedStep:new(self, "Head to the Shantay Pass south of the palace.", C(0, 51, 48, 38, 44))
    local headThrough = LocStep:new(
      self,
      "Head through the Shantay Pass. Do not interrupt the cutscene.",
      id.Loc.DESERT2012_PERIMETER_WALL_SHANTAY_GATE,
      C(0, 51, 48, 38, 44)
    )

    local cond = ConditionalStep:new(self, goShantay, "Head to the Shantay Pass south of the palace and go through.")

    cond:addStep(ozanNotFollowing, ozanRefollowPalace)
    cond:addStep(ZoneRequirement:new(self.shantayPass), headThrough)

    self.step20 = cond
  end

  self.step25 = LocStep:new(
    self,
    "Click again on the Shantay pass and watch the cutscene.",
    id.Loc.DESERT2012_PERIMETER_WALL_SHANTAY_GATE,
    C(0, 51, 48, 38, 44)
  )

  self.step30 = NpcStep:new(self, "Talk to Ozan just south of the Shantay Pass.", ozan, C(0, 51, 48, 41, 44))
    :addDialogStep("Let's keep going.")

  self.step35 =
    sundial(id.Loc.OZAN2_SUNDIAL_HET, C(0, 51, 48, 31, 36), id.Component.OZAN2_SUNDIAL__BUTTON_04, "the 'x' icon on the outer ring")

  do
    local default = DetailedStep:new(self, "Head south-west to the Apmeken sundial.", C(0, 51, 48, 10, 15))
    self.step40 = ConditionalStep:new(self, default, "Head south-west to the Apmeken sundial."):addStep(ozanNotFollowing, ozanRefollowHet)
  end

  do
    local inspect = LocStep:parent(self, "Inspect the sundial.", id.Loc.OZAN2_SUNDIAL_APMEKEN_MULTI, C(0, 51, 48, 10, 15))
      :addDialogStep("Yes")
    self.step45 = ConditionalStep:new(self, inspect, "Inspect the Apmeken sundial."):addStep(ozanNotFollowing, ozanRefollowHet)
  end

  self.step50 = NpcStep:new(self, "Kill the bandits.", { id.NPC.OZAN2_BANDIT1_COMBAT, id.NPC.OZAN2_BANDIT2_COMBAT }, C(0, 51, 48, 11, 14))
    :addRequirements(self.combatGear)

  do
    local gnomonCoord = C(0, 51, 48, 11, 14)
    local default = DetailedStep:new(
      self,
      "Pick up the sundial gnomon dropped by the bandits. If you lost it, talk to Ozan and he'll repair the sundial instead.",
      gnomonCoord
    ):addRequirements(self.gnomonReq)
    local cond = ConditionalStep:new(self, default, "Pick up the sundial gnomon and repair the sundial.")
    cond:addStep(self.gnomonReq, LocStep:parent(self, "Fix the sundial.", id.Loc.OZAN2_SUNDIAL_APMEKEN_MULTI, C(0, 51, 48, 10, 15)))
    self.step55 = cond
  end

  self.step57 = sundial(
    id.Loc.OZAN2_SUNDIAL_APMEKEN,
    C(0, 51, 48, 10, 15),
    id.Component.OZAN2_SUNDIAL__BUTTON_07,
    "the eye-like icon at the bottom-left of the outer ring"
  )

  do
    local default = DetailedStep:new(self, "Head north-west to the quicksand north of the fairy ring for a cutscene.")
      :addHighlightZones(self.quicksand)
    local cond = ConditionalStep:new(self, default, "Head north-west to the quicksand north of the fairy ring for a cutscene.")

    local dialogue = Step:new(self, "Go through all possibilities in the dialogue")
      :addDialogStep("Reach for the cactus")
      :addDialogStep("Grasp for the rock")
      :addDialogStep("Lasso a nearby")
      :addDialogStep("Call for help")
      :addDialogStep("Do nothing")

    cond:addStep(ZoneRequirement:new(self.quicksand), dialogue)
    cond:addStep(ozanNotFollowing, ozanRefollowApmeken)
    self.step60 = cond
  end

  local sinkThrough = LocStep:parent(self, "Sink through the quicksand.", id.Loc.OZAN2_QUICKSAND_ENTRANCE_MULTI, C(0, 50, 48, 45, 42))

  ---Steps in the kalphite tunnels route back in via the quicksand when left.
  ---@param step Step
  ---@return ConditionalStep
  local function inKalphite(step)
    return ConditionalStep:new(self, sinkThrough, step:getText()[1]):addStep(ZoneRequirement:new(self.kalphite), step)
  end

  self.step65 = inKalphite(
    LocStep
      :new(
        self,
        "Finish talking to Ozan, then keep entering tunnels until he says he's sitting on something uncomfortable, and talk to him again.",
        id.Loc.KALPHITE_DNG_IMP_WALL_TUNNEL_3X3_VAR1
      )
      :allowMultipleHighlights(false)
      :hideArrow()
  )

  self.step67 = inKalphite(
    sundial(
      id.Loc.OZAN2_SUNDIAL_CRONDIS,
      C(0, 55, 147, 22, 44),
      id.Component.OZAN2_SUNDIAL__BUTTON_10,
      "the sun-like icon at the bottom-right of the outer ring"
    )
  )

  self.step70 = inKalphite(
    LocStep:new(
      self,
      "Enter the south-west tunnel and follow it to the end, then enter the tunnel there.",
      id.Loc.KALPHITE_DNG_IMP_WALL_TUNNEL_3X3_VAR1,
      C(0, 55, 147, 16, 40)
    )
      :allowMultipleHighlights(false)
      :setMaxRange(3)
  )

  self.step72 = inKalphite(DetailedStep:new(self, "Finish the conversation with Ozan."))

  --TODO: add bronze scim location in case user does not have slash weap
  self.step75 = inKalphite(NpcStep:new(self, "Slice open any 3 kalphites.", id.NPC.OZAN2_DUNG_KALPHITE):setAllowMultipleHighlights(false))

  local slice = inKalphite(NpcStep:new(self, "Slice open the twinkling kalphites.", id.NPC.OZAN2_DUNG_KALPHITE_TWINKLING_QUEST))
  self.step76 = slice
  self.step77 = slice
  self.step78 = slice

  self.step79 = inKalphite(
    NpcStep:new(
      self,
      "Slice open the final twinkling kalphite and pick up the Kharid-ib it drops.",
      id.NPC.OZAN2_DUNG_KALPHITE_TWINKLING_QUEST
    )
  )

  self.step80 = inKalphite(LocStep:new(self, "Climb up the rope after the cutscene.", id.Loc.KALPHITE_DNG_IMP_EXIT))

  local leelaCoord = C(0, 50, 48, 21, 43)
  self.step85 = NpcStep:new(self, "Talk with Leela or Ozan.", leela, leelaCoord)
  self.step90 = NpcStep:new(self, "Continue the conversation until Leela fixes the sundial.", leela, leelaCoord)

  self.step92 = sundial(
    id.Loc.OZAN2_SUNDIAL_SCABARAS,
    C(0, 50, 48, 22, 43),
    id.Component.OZAN2_SUNDIAL__BUTTON_13,
    "the pi-like icon on the right of the outer ring"
  )

  self.step95 =
    NpcStep
      :new(self, "Head south-west and talk to Lady Keli.", { id.NPC.OZAN2_LADY_KELI, id.NPC.OZAN2_LADY_KELI_MULTI }, C(0, 50, 48, 7, 9))
      :addRequirements(self.combatGear)
      :addDialogStep("Yes")

  do
    local fight = NpcStep
      :new(
        self,
        "Defeat Apep and Heru Move away when Apep spins up his Whirling Dervish attack or you'll be stunned; damage against them is capped at 50 per hit.",
        { id.NPC.OZAN2_APEP_COMBAT, id.NPC.OZAN2_HERU_SPECIAL }
      )
      :addRequirements(self.combatGear)
    self.step100 = ConditionalStep:new(
      self,
      DetailedStep:new(self, "Return to the stone head south-west of the Shantay Pass to defeat Apep and Heru.", C(0, 50, 48, 5, 8)),
      "Defeat Apep and Heru."
    ):addStep(ZoneRequirement:new(self.fightArena), fight)
  end

  self.step105 =
    NpcStep:new(self, "Talk to Prince Ali Mirza.", { id.NPC.OZAN1_PRINCE_KNEELING, id.NPC.OZAN2_PRINCE_ALI_KIDNAP }, C(0, 50, 48, 5, 11))

  local continue = NpcStep:new(self, "Talk to Osman and Leela in the Al Kharid Palace and watch the cutscene.", osman, osmanCoord)
  self.step110 = continue
  self.step112 = continue
  self.step115 = NpcStep:new(self, "Continue the dialogue with Osman to finish the quest.", osman, osmanCoord)
end

function DiamondInTheRough:loadSteps()
  local steps = {}
  steps[0] = self.step0
  steps[5] = self.step5
  steps[10] = self.step10
  steps[12] = self.step12
  steps[15] = self.step15
  steps[20] = self.step20
  steps[25] = self.step25
  steps[30] = self.step30
  steps[35] = self.step35
  steps[40] = self.step40
  steps[45] = self.step45
  steps[50] = self.step50
  steps[55] = self.step55
  steps[57] = self.step57
  steps[60] = self.step60
  steps[65] = self.step65
  steps[67] = self.step67
  steps[70] = self.step70
  steps[72] = self.step72
  steps[75] = self.step75
  steps[76] = self.step76
  steps[77] = self.step77
  steps[78] = self.step78
  steps[79] = self.step79
  steps[80] = self.step80
  steps[85] = self.step85
  steps[90] = self.step90
  steps[92] = self.step92
  steps[95] = self.step95
  steps[100] = self.step100
  steps[105] = self.step105
  steps[110] = self.step110
  steps[112] = self.step112
  steps[115] = self.step115

  return steps
end

function DiamondInTheRough:getRequiredItems() return self.itemReqs end

function DiamondInTheRough:getSections()
  return {
    Section:new("Stealing the diamond yet again", { self.step0, self.step5, self.step10, self.step12, self.step15 }),
    Section:new(
      "Following the sundials",
      { self.step20, self.step25, self.step30, self.step35, self.step40, self.step45, self.step50, self.step55, self.step57, self.step60 },
      { self.combatGear }
    ),
    Section:new("The Kalphite Nursery", {
      self.step65,
      self.step67,
      self.step70,
      self.step72,
      self.step75,
      self.step76,
      self.step79,
      self.step80,
      self.step85,
      self.step90,
      self.step92,
    }),
    Section:new("Encountering Lady Keli", { self.step95, self.step100, self.step105, self.step110, self.step115 }, { self.combatGear }),
  }
end

---@return CombatEncounter[]
function DiamondInTheRough:getCombatRequirements()
  return {
    Combat:new("Bandits", { id.NPC.OZAN2_BANDIT1_COMBAT, id.NPC.OZAN2_BANDIT2_COMBAT }, 2),
    Combat:new("Apep", id.NPC.OZAN2_APEP_COMBAT, 5),
    Combat:new("Heru", id.NPC.OZAN2_HERU_SPECIAL, 5),
  }
end

function DiamondInTheRough:getRewards()
  return {
    Reward:questPoints(1),
    Reward:experience(SkillType.AGILITY, 250),
    Reward:experience(SkillType.THIEVING, 250),
    Reward:item("250 Constitution XP lamp", 1, id.Obj.OZAN2_HP_LAMP),
    Reward:item("250 combat XP lamp"),
    Reward:new("Access to the Kalphite Nursery"),
  }
end

return DiamondInTheRough
