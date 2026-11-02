local Combat = require("src/requirements/combat")
local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local FollowerRequirement = require("src/requirements/follower")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcStep = require("src/steps/npc")
local PassphraseStep = require("quests/stolen-hearts/passphrase")
local QuestHelper = require("src/core/helpers/quest")
local RegionRequirement = require("src/requirements/region")
local Reward = require("src/rewards")
local ScaleStep = require("quests/stolen-hearts/scale-step")
local Section = require("src/section")
local Step = require("src/steps/step")
local VarRequirement = require("src/requirements/var")
local WidgetRequirement = require("src/requirements/widget")
local WidgetStep = require("src/steps/widget")
local ZoneRequirement = require("src/requirements/zone")

local C = CoordGrid.new

---@class StolenHearts: QuestHelper
local StolenHearts = QuestHelper:new("Stolen Hearts", "OZAN1")

function StolenHearts:setupRequirements()
  self.itemReqs = {}
  self.khnumBasementReq = ZoneRequirement:new(self.khnumBasement)
end

function StolenHearts:setupZones()
  self.khnumBasement = Coords.Zone:new(C(0, 22, 73, 39, 28), C(0, 22, 73, 27, 37))
  self.ozanStart = C(0, 48, 51, 23, 12)
end

function StolenHearts:setupSteps()
  local ozan = { id.NPC.OZAN1_OZAN_SKULLERY_MULTI, id.NPC.OZAN1_OZAN_AL_KHARID_MULTI }
  local khnum = { id.NPC.OZAN1_KHNUM_BARMAN, id.NPC.OZAN1_KHNUM_SKULLERY_MULTI }
  local khnum2 = { id.NPC.OZAN1_KHNUM_OLD_JAIL_MULTI }

  local withOzan = ConditionalStep:gated(
    self,
    FollowerRequirement:except("Not Ozan following", id.Obj.OZAN1_OZAN_FOLLOWER_OBJ),
    NpcStep:new(self, "Talk to Ozan to get him to follow you.", ozan, C(0, 51, 49, 31, 44))
  )

  local continue = ConditionalStep:gated(
    self,
    Logic.NOT(RegionRequirement:new("In instance")),
    NpcStep:new(self, "Talk to Ozan to continue the quest.", ozan, C(0, 51, 49, 31, 44))
  )

  self.step0 = NpcStep:new(self, "Talk to Ozan in Draynor Village.", ozan, self.ozanStart)

  do
    local default = LocStep:new(self, "Open the trapdoor in the western house.", id.Loc.OZAN1_TRAPDOOR, C(0, 48, 51, 19, 13))
      :addDialogStep("Let me in or I'll poke your eyes out")
    local cond = ConditionalStep:new(self, default, "Open the trapdoor to the west and talk to Khnum")
    cond:addStep(self.khnumBasementReq, NpcStep:new(self, "Talk to Khnum.", khnum):addDialogStep("Nod your head"))
    self.step5 = cond
  end

  do
    local default = LocStep:new(self, "Open the trapdoor in the western house.", id.Loc.OZAN1_TRAPDOOR, C(0, 48, 51, 19, 13))
    local cond = ConditionalStep:new(self, default, "Continue the conversation with Khnum.")
    local talk = NpcStep:new(self, "Continue the conversation with Khnum, answering any of the possibilities.", khnum)
      :addDialogStep("Take their bags", "Incite a prison riot", "Kick them in the")
    cond:addStep(self.khnumBasementReq, talk)

    self.step10 = cond
  end

  do
    local default = LocStep:new(self, "Open the trapdoor in the western house.", id.Loc.OZAN1_TRAPDOOR, C(0, 48, 51, 19, 13))
    local cond = ConditionalStep:new(self, default, "Finish the dialogue with Khnum and dismiss any followers you have.")
    local talk = NpcStep:new(self, "Finish the dialogue with Khnum and dismiss any followers you have.", khnum)
      :addDialogStep("Tell me what jobs you have in the works")
    cond:addStep(self.khnumBasementReq, talk)

    self.step15 = cond
  end

  do
    local default = NpcStep:new(self, "Talk to Ozan.", ozan, self.ozanStart):addDialogStep("How do we find the HQ")
    local cond = ConditionalStep:new(self, default, "Go back up and talk to Ozan. Ensure you have no followers active.")

    cond:addStep(self.khnumBasementReq, LocStep:new(self, "Exit the basement via the ladder", id.Loc.OZAN1_SKULLERY_EXIT))
    cond:addStep(Logic.NOT(FollowerRequirement:none()), Step:new(self, "Dismiss your follower."))

    self.step20 = cond
  end

  do
    local default = NpcStep:new(self, "Talk to Ozan to start following Khnum.", ozan, self.ozanStart):addDialogStep("Yes.")
    local cond = ConditionalStep:new(self, default, "Follow Khnum. Ozan will warn of getting too close or too far.")

    cond:addStep(RegionRequirement:new(), NpcStep:new(self, "Follow Khnum. Ozan will warn of getting too close or too far.", khnum))
    self.step25 = cond
  end

  self.step30 = LocStep:new(self, "Open the door Khnum went through and watch the cutscene.", id.Loc.OZAN1_PRISON_DOOR_CLOSED)

  self.step35 =
    NpcStep:new(self, "Interrogate Khnum.", khnum2, C(0, 48, 50, 50, 45))
      :addDialogStep("I'll beat the truth out of him", "How about some sort of truth serum", "I'll lock you up and throw away the key")

  self.step40 = NpcStep:new(self, "Continue the conversation with Khnum.", khnum2, C(0, 48, 50, 50, 45))

  self.step45 = NpcStep:new(
    self,
    "Head south of the jail, past the pale wisps and talk to the mercenary.",
    id.NPC.OZAN1_MERC_LEADER_MULTI,
    C(0, 48, 50, 56, 4)
  )

  self.step50 = NpcStep:new(
    self,
    "Defeat the three Skulls mercenaries.",
    { id.NPC.OZAN1_MERC_LEADER_MULTI, id.NPC.OZAN1_MERC_LEADER_COMBAT, id.NPC.OZAN1_MERC_1_COMBAT, id.NPC.OZAN1_MERC_2_COMBAT }
  )

  self.step55 = DetailedStep:new(self, "Pick up the ransom note and continue the conversation.")
  --TODO: add when gorund item highlight works :addItemRequirements(ItemRequirement:new("Ransom Note", id.Obj.OZAN1_RANSOM_NOTE))

  self.step60 = withOzan(DetailedStep:new(self, "Home teleport to Al Kharid."), "Home teleport to Al Kharid.")

  self.step65 = withOzan(
    NpcStep:new(self, "Talk to the palace guard in front of the palace entrance.", id.NPC.OZAN1_PALACE_GUARD_MULTI, C(0, 51, 49, 29, 28)),
    "Talk to the palace guard in front of the palace entrance."
  )

  ---@param cond ConditionalStep
  ---@param c1 CoordGrid
  ---@param c2 CoordGrid
  ---@param loc integer
  local function parkour(cond, c1, c2, loc, text) cond:addStep(ZoneRequirement:new(Coords.Zone:new(c1, c2)), LocStep:new(self, text, loc)) end

  do
    local default = LocStep:new(
      self,
      "Go up the stairs in the crafting shop, north-east Al Kharid.",
      id.Loc.DESERT2012_BANK_INDOOR_STAIRS_VAR1_M,
      C(0, 51, 49, 59, 56)
    )
    local cond = ConditionalStep:new(self, default, "Parkour up into the palace.")

    parkour(cond, C(1, 51, 49, 59, 59), C(1, 51, 49, 54, 55), id.Loc.OZAN1_AGILITY_LADDER_1, "Climb the ladder.")
    parkour(cond, C(2, 51, 49, 59, 55), C(2, 51, 49, 54, 59), id.Loc.OZAN1_AGILITY_WOODEN_PLANK, "Walk across the plank.")
    parkour(cond, C(2, 51, 49, 54, 50), C(2, 51, 49, 48, 44), id.Loc.OZAN1_AGILITY_ANWNING_OP_VAR1, "Slide down the anwing.")
    parkour(cond, C(1, 51, 49, 54, 37), C(1, 51, 49, 48, 50), id.Loc.OZAN1_AGILITY_WASHING_LINE_TIGHT_ROPE, "Walk across the washing line.")
    parkour(cond, C(1, 51, 49, 32, 57), C(1, 51, 49, 41, 49), id.Loc.OZAN1_AGILITY_LADDER_2, "Climb the ladder.")
    parkour(cond, C(2, 51, 49, 36, 52), C(2, 51, 49, 31, 54), id.Loc.OZAN1_AGILITY_STEPPING_PLANKS, "Cross the planks.")
    parkour(cond, C(2, 51, 49, 20, 50), C(2, 51, 49, 25, 54), id.Loc.OZAN1_AGILITY_LADDER_3, "Climb the ladder.")
    parkour(cond, C(3, 51, 49, 25, 56), C(3, 51, 49, 21, 52), id.Loc.OZAN1_AGILITY_BUILDING_JUMP_VAR1, "Jump from the scaffold.")
    parkour(cond, C(2, 51, 49, 7, 56), C(2, 51, 49, 14, 52), id.Loc.OZAN1_AGILITY_CITY_WALL_DROP_DOWN, "Climb down the rug.")
    parkour(cond, C(1, 51, 49, 15, 52), C(1, 51, 49, 13, 51), id.Loc.OZAN1_AGILITY_MONKEY_BARS, "Swing across the wooden frame.")
    parkour(
      cond,
      C(1, 51, 49, 12, 62),
      C(1, 51, 49, 6, 51),
      id.Loc.OZAN1_AGILITY_CITY_WALL_LVL2_BALCONY_PATH_STRAIGHT_VAR3,
      "Jump from the scaffold."
    )
    parkour( -- cause there is some overlap we do it in 2 shapes here
      cond,
      C(1, 51, 49, 13, 53),
      C(1, 51, 49, 13, 53),
      id.Loc.OZAN1_AGILITY_CITY_WALL_LVL2_BALCONY_PATH_STRAIGHT_VAR3,
      "Jump from the scaffold."
    )
    parkour(cond, C(1, 51, 49, 8, 49), C(1, 51, 49, 5, 45), id.Loc.OZAN1_AGILITY_AWNING_INVISIBLE_OP, "Bounce on the awning.")
    parkour(cond, C(1, 51, 49, 6, 38), C(1, 51, 49, 4, 38), id.Loc.OZAN1_AGILITY_BANK_CLIMB, "Climb up the brickwork.")
    parkour(cond, C(2, 51, 49, 4, 37), C(2, 51, 49, 8, 25), id.Loc.OZAN1_AGILITY_FLAG_POLE_OP, "'Leave it to Ozan' on the flagpole.")

    self.step70 = withOzan(cond, "Go up the stairs in the crafting shop, north-east Al Kharid and parkour up into the palace.")
  end

  do
    local default = LocStep:new(self, "Shimmy across the rope.", id.Loc.OZAN1_AGILITY_ROPE_ATTACHED)
    local cond = ConditionalStep:new(self, default)

    parkour(cond, C(1, 51, 49, 18, 35), C(1, 51, 49, 18, 22), id.Loc.OZAN1_PALACE_WALLS_LVL2_OUTER_CLIMB, "Climb up the brickwork.")

    self.step72 = withOzan(cond, "Shimmy across the rope and climb up the brickwork to activate a cutscene.")
  end
  self.step75 = Step:new(self, "Watch the cutscene.")

  do
    local default = LocStep:new(self, "Climb up the brickwork.", id.Loc.OZAN1_PALACE_WALLS_LVL2_OUTER_CLIMB)
    local cond = ConditionalStep:new(self, default)

    parkour(cond, C(2, 51, 49, 19, 35), C(2, 51, 49, 40, 7), id.Loc.OZAN1_PALACE_ROOF_ENTRANCE_HATCH, "Break in through the skylight.")

    self.step80 = withOzan(
      cond,
      "Climb up the brickwork and break in through the skylight. Do not log out once inside as you will respawn out of the palace."
    )
  end

  do
    local default = LocStep:new(self, "Inspect the Het Scales", id.Loc.OZAN1_HET_STATUE)
    local cond = ConditionalStep:new(self, default)

    local puzDef = WidgetStep:new(
      self,
      "Drag any weight on the scale.",
      { id.Component.OZAN1_SCALES_PUZZLE__WEIGHT1, id.Component.OZAN1_SCALES_PUZZLE__SCALES_LEFT1 }
    )
    local puzzle = ConditionalStep:new(self, puzDef)

    local takeWeight = ScaleStep:new(self)
    puzzle:addStep(WidgetRequirement:new("static", { id.Component.OZAN1_SCALES_PUZZLE__FINISHED_LAYER }, true), takeWeight)

    puzzle:addStep(
      Logic.OR(
        VarRequirement:new("OZAN1_SCALES_LEFT1", 1),
        VarRequirement:new("OZAN1_SCALES_LEFT2", 1),
        VarRequirement:new("OZAN1_SCALES_LEFT3", 1),
        VarRequirement:new("OZAN1_SCALES_RIGHT1", 1),
        VarRequirement:new("OZAN1_SCALES_RIGHT2", 1),
        VarRequirement:new("OZAN1_SCALES_RIGHT3", 1)
      ),
      WidgetStep:new(
        self,
        "Click the button to start the weighing process twice, until you get the inventory icon.",
        { id.Component.OZAN1_SCALES_PUZZLE__WEIGHING_BUTTON }
      )
    )

    local addWeight = LocStep:new(self, "Place the weight on the pedestal.", id.Loc.OZAN1_HEART_PEDESTAL_WITH_DIAMOND)
    cond:addStep(ItemRequirement:new("Weight", id.Obj.OZAN1_WEIGHT), addWeight)

    cond:addStep(WidgetRequirement:new("static", { id.Component.OZAN1_SCALES_PUZZLE__MAIN_LAYER }), puzzle)

    self.step85 = continue(cond, "Inspect the Het Scales, make any weighing twice and move the heaviest scale in to your inventory.")
  end

  local passphrase = PassphraseStep:new(self)
  self.step90 = continue(passphrase, "Say the passphrase.")
  self.passphraseStep = passphrase

  self.step95 = continue(
    Step:new(self, "Continue the cutscene and choose either dialogue option."):addDialogStep("Pressure"),
    "Continue the cutscene and choose either dialogue option."
  )

  self.step100 = NpcStep:new(self, "Finish the quest by talking to Osman.", id.NPC.OZAN1_OSMAN_MULTI)
end

function StolenHearts:loadSteps()
  local steps = {}
  steps[0] = self.step0
  steps[5] = self.step5
  steps[10] = self.step10
  steps[15] = self.step15
  steps[20] = self.step20
  steps[25] = self.step25
  steps[30] = self.step30
  steps[35] = self.step35
  steps[40] = self.step40
  steps[45] = self.step45
  steps[50] = self.step50
  steps[55] = self.step55
  steps[60] = self.step60
  steps[65] = self.step65
  steps[70] = self.step70
  steps[72] = self.step72
  steps[75] = self.step75
  steps[80] = self.step80
  steps[85] = self.step85
  steps[90] = self.step90
  steps[95] = self.step95
  steps[100] = self.step100

  return steps
end

function StolenHearts:getRequiredItems() return self.itemReqs end

function StolenHearts:getSections()
  return {
    Section:new("The Skulls", { self.step0, self.step5, self.step10, self.step15, self.step20 }),
    Section:new("The headquarters and the jail", { self.step25, self.step30, self.step35, self.step40 }),
    Section:new("Lady Keli kidnapping Prince Ali", { self.step45, self.step50, self.step55, self.step60 }),
    Section:new("Getting into Al kharid palace", { self.step65, self.step70, self.step72, self.step75, self.step80 }),
    Section:new("Weight on Kharid-ib", { self.step85, self.passphraseStep, self.step95, self.step100 }),
  }
end

function StolenHearts:getCombatRequirements()
  return {
    Combat:new("2 Skulls mercenaries", { id.NPC.OZAN1_MERC_1_COMBAT, id.NPC.OZAN1_MERC_2_COMBAT }, 2),
    Combat:new("Mercenary Joe", id.NPC.OZAN1_MERC_LEADER_COMBAT, 2),
  }
end

function StolenHearts:getRewards()
  return {
    Reward:questPoints(3),
    Reward:item("250 Constitution XP lamp", 1, id.Obj.OZAN1_HP_LAMP),
    Reward:item("250 Agility XP lamp (members only)", 1, id.Obj.OZAN1_MEMBER_REWARD_LAMP_AGILITY),
    Reward:item("250 Thieving XP lamp (members only)", 1, id.Obj.OZAN1_MEMBER_REWARD_LAMP_THIEVING),
    Reward:new("250 XP lamp for any combat skill (except summoning)."),
  }
end

return StolenHearts
