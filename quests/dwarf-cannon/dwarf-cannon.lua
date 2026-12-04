local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local FreeInvSlotReq = require("src/requirements/freeinvslot")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NPCRequirement = require("src/requirements/npc")
local NpcStep = require("src/steps/npc")
local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")
local VarRequirement = require("src/requirements/var")
local WidgetRequirement = require("src/requirements/widget")
local WidgetStep = require("src/steps/widget")
local ZoneRequirement = require("src/requirements/zone")
local Zones = require("src/data/zones")

---@class DwarfCannon: QuestHelper
local DwarfCannon = QuestHelper:new("Dwarf Cannon", "DWARF_CANNON")

function DwarfCannon:setupZones()
  self.coalMineCenter = CoordGrid.new(0, 40, 54, 8, 6)
  self.coalMineZone = Coords.Zone:new(CoordGrid.new(0, 39, 54, 63, 28), CoordGrid.new(0, 40, 54, 19, 0))

  self.level1Remains = Coords.Zone:new(CoordGrid.new(1, 40, 53, 9, 52), CoordGrid.new(1, 40, 53, 11, 48))
  self.level2Remains = Coords.Zone:new(CoordGrid.new(2, 40, 53, 11, 52), CoordGrid.new(2, 40, 53, 7, 50))

  self.goblinCave = Coords.Zone:new(CoordGrid.new(0, 40, 153, 62, 1), CoordGrid.new(0, 40, 153, 0, 61))
  self.crateArea = Coords.Zone:new(CoordGrid.new(0, 40, 153, 18, 46), CoordGrid.new(0, 40, 153, 0, 61))
end

function DwarfCannon:setupRequirements()
  self.itemReqs = {}
  self.inCoalMine = ZoneRequirement:new(self.coalMineZone)

  self.level1RemainsReq = ZoneRequirement:new(self.level1Remains)
  self.level2RemainsReq = ZoneRequirement:new(self.level2Remains)

  self.dwarvenRemains = ItemRequirement:new("Dwarven Remains", id.Obj.MCANNONREMAINS)
  self.toolkitReq = ItemRequirement:new("Toolkit", id.Obj.MCANNONTOOLKIT)
end

function DwarfCannon:setupSteps()
  local lawgof = id.NPC.LAWGOF2
  local ladder1 = id.Loc.LADDER
  local ladder2 = id.Loc.MCANNONLADDER
  local ladderDown = id.Loc.LADDERTOP

  do
    local default = DetailedStep:new(self, "Head to the coal truck mining site west of Seers' Village"):addTileMarkers(self.coalMineCenter)
    self.headToQuest = default

    local cond = ConditionalStep:new(self, default)

    local talk = NpcStep:new(self, "Talk to Captain Lawgof.", lawgof):addRequirements(FreeInvSlotReq:new(1))

    cond:addStep(NPCRequirement:new("Lawgof", { lawgof }), talk)
    self.talkToLawgof = talk

    self.step0 = cond
  end

  do
    local damagedRailing = id.Loc.MCANNON_DWARF_RAILING_DAMAGED
    local default = LocStep:new(self, "Repair from the inside all the damaged railings.", damagedRailing):allowMultipleHighlights(true)

    local amtRailings = 6
    local varReqs = {}
    for i = 1, amtRailings do
      varReqs[#varReqs + 1] = VarRequirement:new(formatStr("MCANNON_RAILING{}_FIXED", i), 1)
    end
    local allFixed = Logic.AND(varReqs)

    local cond = ConditionalStep:new(self, default, "Repair from the inside all the damaged railings.")

    local talkAgain = NpcStep:new(self, "Talk to Captain Lawgof again.", lawgof)
    cond:addStep(allFixed, talkAgain)

    cond:addStep(
      Logic.NOT(ItemRequirement:new("Stone", id.Obj.MCANNONRAILING1_OBJ)),
      NpcStep:new(self, "Talk to Captain Lawgof to receive the stones, ensuring you have one free backpack space.", lawgof)
        :addRequirements(FreeInvSlotReq:new(1))
    )

    self.step1 = cond
  end

  do
    local default = LocStep:new(self, "Go up the ladder.", ladder1):addTileMarkers(CoordGrid.new(0, 40, 53, 10, 49))
    local cond = ConditionalStep:new(self, default, "Go south, east of Glarial's tombstone, and go up two ladders.")

    local gateHL = LocStep:new(
      self,
      "Exit the coal mine through the gate.",
      { id.Loc.MCANNON_DWARF_RAILING_GATE_MIR, id.Loc.MCANNON_DWARF_RAILING_GATE }
    )
    cond:addStep(self.inCoalMine, gateHL)

    cond:addStep(self.level1RemainsReq, LocStep:new(self, "Go up the ladder next to Glarial's tombstone.", ladder2))

    self.step2 = cond
  end

  do
    local remains = { id.Loc.MCANNONREMAINS_MULTILOC, id.Loc.MCANNONREMAINS_LOCATION }
    local default = LocStep:new(self, "Get the dwarven remains", remains):addRequirements(FreeInvSlotReq:new(1))
    local cond = ConditionalStep:new(self, default, "Get the dwarven remains and report back to Captain Lawguf")

    cond:addStep(
      Logic.AND(self.dwarvenRemains, self.level2RemainsReq),
      LocStep:new(self, "Climb down the ladder to the floor below.", ladderDown)
    )
    cond:addStep(
      Logic.AND(self.dwarvenRemains, self.level1RemainsReq),
      LocStep:new(self, "Climb down the ladder to the ground floor.", ladderDown)
    )
    cond:addStep(self.dwarvenRemains, NpcStep:new(self, "Report back to Captain Lawgof", lawgof, self.coalMineCenter))

    -- in case player leaves w/o remains
    cond:addStep(ZoneRequirement:new(Zones.level0), LocStep:new(self, "Go back up the ladder towards the dwarven remains.", ladder1))
    cond:addStep(self.level1RemainsReq, LocStep:new(self, "Go back up the ladder towards the dwarven remains.", ladder2))

    self.step3 = cond
  end

  do
    local default = LocStep:new(self, "Enter the Goblin Cave.", id.Loc.MCANNONCAVE, CoordGrid.new(0, 41, 52, 3, 63))
    local cond = ConditionalStep:new(self, default, "Go south-east to the goblin cave entrance at the Fishing Guild and enter.")

    local gateHL = LocStep:new(
      self,
      "Exit the coal mine through the gate.",
      { id.Loc.MCANNON_DWARF_RAILING_GATE_MIR, id.Loc.MCANNON_DWARF_RAILING_GATE }
    )
    cond:addStep(self.inCoalMine, gateHL)

    self.step4 = cond
  end

  do
    local default = DetailedStep:new(self, "Go to the north-west corner of the cave.", CoordGrid.new(0, 40, 153, 10, 58))
    local cond = ConditionalStep:new(self, default, "Search the crates in the north-west corner of the cave to find Lollk.")

    cond:addStep(ZoneRequirement:new(self.crateArea), LocStep:new(self, "Search the crate to find Lollk.", id.Loc.MCANNONCRATEBOY))

    self.step5 = cond
  end
  self.step6 = NpcStep:new(self, "Return to Captain Lawgof.", lawgof, self.coalMineCenter)
    :addDialogStep("Okay, I'll see what I can do")
    :addRequirements(FreeInvSlotReq:new(1))

  do
    local default = LocStep:new(self, "Inspect the broken dwarven multicannon.", id.Loc.BROKEN_MULTICANNON)
      :addRequirements(self.toolkitReq:setHighlightInInventory())
    local cond = ConditionalStep:new(self, default)
    self.inspectCannon = default

    local retrieveToolkit = NpcStep:new(self, "Talk to Captain Lawgof again to get the toolkit.", lawgof)
      :addRequirements(FreeInvSlotReq:new(1))
    cond:addStep(Logic.NOT(self.toolkitReq), retrieveToolkit)
    default:addSubSteps(retrieveToolkit)

    local selectHook = WidgetStep:new(self, "Select the hook (right).", id.Component.MCANNON_INTERFACE__MCANNON_TOOL3)
    local setSpring = ConditionalStep:new(self, selectHook, "Use the hook (right) on the spring.")
    setSpring:addStep(
      VarRequirement:new("MCANNONMULTI_TOOL3", 1),
      WidgetStep:new(self, "Select the spring.", id.Component.MCANNON_INTERFACE__MCANNON_SPRING)
    )
    local toolCond = ConditionalStep:new(self, setSpring)
    self.setSpring = setSpring

    local selectTooth = WidgetStep:new(self, "Select the tooth tool (left).", id.Component.MCANNON_INTERFACE__MCANNON_TOOL1)
    local fix = ConditionalStep:new(self, selectTooth, "Use the tooth tool (left) on the gear.")
    fix:addStep(
      VarRequirement:new("MCANNONMULTI_TOOL1", 1),
      WidgetStep:new(self, "Select the gear.", id.Component.MCANNON_INTERFACE__MCANNON_GEAR)
    )
    toolCond:addStep(VarRequirement:new("MCANNON_SAFETY_ON", 1), fix)
    self.fixMachine = fix

    local selectPliers = WidgetStep:new(self, "Select the pliers (middle).", id.Component.MCANNON_INTERFACE__MCANNON_TOOL2)
    local setSafety = ConditionalStep:new(self, selectPliers, "Use the pliers (middle) on the safety switch.")
    setSafety:addStep(
      VarRequirement:new("MCANNONMULTI_TOOL2", 1),
      WidgetStep:new(self, "Select the safety switch.", id.Component.MCANNON_INTERFACE__MCANNON_SAFETY)
    )
    toolCond:addStep(VarRequirement:new("MCANNON_SPRING_SET", 1), setSafety)
    self.setSafety = setSafety

    cond:addStep(WidgetRequirement:new("static", { id.Component.MCANNON_INTERFACE__CONTENT_LAYER }, true, false), toolCond)

    self.step7 = cond
  end
  self.step8 = NpcStep:new(self, "Talk to Captain Lawgof.", lawgof):addDialogStep("Okay then")

  self.step9 = NpcStep
    :new(
      self,
      "Go to the Dwarven Mines north-east of Falador and talk with Nulodion.<br>You can drop the ammo mould he gives and speak to him again to receive a second mould which you can add to your toolbelt.",
      id.NPC.NULODION,
      CoordGrid.new(0, 47, 53, 4, 50)
    )
    :addRequirements(FreeInvSlotReq:new(2))

  self.step10 = NpcStep:new(self, "Go back to the coal mine and speak to Captain Lawgof again.", lawgof, self.coalMineCenter)
  self.step11 = DetailedStep:new(self, "I helped the dwarves keep out the goblins, and found the remains of their friend")
  self.step12 = DetailedStep:new(self, "Quest complete")
end

function DwarfCannon:loadSteps()
  local steps = {}
  steps[0] = self.step0
  steps[1] = self.step1
  steps[2] = self.step2
  steps[3] = self.step3
  steps[4] = self.step4
  steps[5] = self.step5
  steps[6] = self.step6
  steps[7] = self.step7
  steps[8] = self.step8
  steps[9] = self.step9
  steps[10] = self.step10
  steps[11] = self.step11
  steps[12] = self.step12

  return steps
end

function DwarfCannon:getRequiredItems() return self.itemReqs end

function DwarfCannon:getSections()
  return {
    Section:new("Getting started", { self.headToQuest, self.talkToLawgof }),
    Section:new("Repair and retrieval", {
      self.step1,
      self.step2,
      self.step3,
      self.step4,
      self.step5,
      self.step6,
      self.inspectCannon,
      self.setSpring,
      self.setSafety,
      self.fixMachine,
      self.step8,
    }),
    Section:new("Finishing up", { self.step9, self.step10 }),
  }
end

function DwarfCannon:getRewards()
  return {
    Reward:questPoints(1),
    Reward:experience(SkillType.CRAFTING, 750),
    Reward:new("The ability to buy and use a Dwarf multicannon"),
    Reward:new("The ability to smith cannonballs"),
    Reward:new("The ability add the ammo mould to your tool belt"),
  }
end

return DwarfCannon
