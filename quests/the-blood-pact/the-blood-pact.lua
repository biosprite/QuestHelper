-- Tracked via LUMBCAT_QUEST (varbit in LUMBCAT_BASE, mask 0x3F), values 0 -> 60.
local Combat = require("src/requirements/combat")
local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcStep = require("src/steps/npc")
local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")
local ZoneRequirement = require("src/requirements/zone")
local Zone = Coords.Zone

local C = CoordGrid.new

---@class TheBloodPact : QuestHelper
local TheBloodPact = QuestHelper:new("The Blood Pact", "BLOOD_PACT")

function TheBloodPact:setupRequirements() self.itemReqs = {} end

function TheBloodPact:setupZones()
  self.crypt = Zone:new(C(1, 60, 86, 0, 0), C(1, 60, 86, 63, 63))
  self.cryptLower = Zone:new(C(0, 60, 86, 0, 0), C(0, 60, 86, 63, 63))
end

function TheBloodPact:setupSteps()
  local xenia = { id.NPC.LUMBCAT_XENIA_AT_ENTRANCE, id.NPC.LUMBCAT_XENIA_UNINJURED, id.NPC.LUMBCAT_XENIA_UNINJURED_ICON }
  local xeniaCoord = C(0, 50, 49, 44, 62)
  local kayleCoord = C(1, 60, 86, 37, 39)
  local caitlinCoord = C(1, 60, 86, 23, 35)
  local reeseCoord = C(0, 60, 86, 25, 30)
  local dragithCoord = C(0, 60, 86, 25, 26)

  self.stepStart = NpcStep:new(self, "Talk to Xenia in the Lumbridge cemetery, south of the church.", xenia, xeniaCoord)
    :addDialogStep("What help do you need?")
    :addDialogStep("I'll help you.")

  self.stepEnterTomb =
    LocStep:new(self, "Enter the tomb entrance in the Lumbridge cemetery.", id.Loc.LUMBCAT_LUMBRIDGE_TOMB_ENTRANCE, C(0, 50, 49, 47, 62))

  self.stepStairsUp = LocStep:new(self, "Climb up the grand staircase.", id.Loc.LUMBCAT_GRAND_STAIRS_BOTTOM, C(0, 60, 86, 18, 29))

  self.stepStairsDown = LocStep
    :new(self, "Climb down the grand staircase to the west.", id.Loc.LUMBCAT_GRAND_STAIRS_TOP, C(1, 60, 86, 18, 29))
    :addDialogStep("Go downstairs anyway.")

  self.routeUpper = ConditionalStep:new(self, self.stepEnterTomb, "Enter the catacombs beneath the Lumbridge cemetery.")
    :addStep(ZoneRequirement:new(self.cryptLower), self.stepStairsUp)
  self.routeLower = ConditionalStep:new(self, self.stepEnterTomb, "Make your way to the lower level of the catacombs.")
    :addStep(ZoneRequirement:new(self.crypt), self.stepStairsDown)

  self.condEnter = ConditionalStep:new(self, self.stepEnterTomb, "Enter the tomb in the Lumbridge cemetery and watch the cutscene.")
    :addStep(ZoneRequirement:new(self.crypt), DetailedStep:new(self, "Watch the cutscene."))

  self.condAttackKayle =
    ConditionalStep:new(self, self.routeUpper, "Attempt to attack Kayle.")
      :addStep(ZoneRequirement:new(self.crypt), NpcStep:new(self, "Attempt to attack Kayle.", id.NPC.LUMBCAT_RANGER, kayleCoord))

  self.condXeniaInjured = ConditionalStep:new(self, self.routeUpper, "Talk to the injured Xenia."):addStep(
    ZoneRequirement:new(self.crypt),
    NpcStep:new(self, "Talk to the injured Xenia.", id.NPC.LUMBCAT_XENIA_INJURED_MOBILE, C(1, 60, 86, 37, 26))
  )

  self.condKillKayle = ConditionalStep:new(self, self.routeUpper, "Defeat Kayle. He uses ranged attacks, so fight him with melee."):addStep(
    ZoneRequirement:new(self.crypt),
    NpcStep:new(self, "Defeat Kayle. He uses ranged attacks, so fight him with melee.", id.NPC.LUMBCAT_RANGER, kayleCoord)
  )

  self.condTalkKayle = ConditionalStep:new(self, self.routeUpper, "Talk to the defeated Kayle."):addStep(
    ZoneRequirement:new(self.crypt),
    NpcStep:new(self, "Talk to the defeated Kayle.", id.NPC.LUMBCAT_RANGER_DEFEATED, kayleCoord)
      :addDialogStep("Yes. Now die!")
      :addDialogStep("No. Just give me your stuff and get out of here.")
  )

  local hasBow = ItemRequirement:new("Kayle's chargebow", id.Obj.LUMBCAT_BOW):includeWorn()
  local hasArrows = ItemRequirement:new("Bronze arrows", id.Obj.BRONZE_ARROW, 100):includeWorn()
  local condCaitlinFight = ConditionalStep:new(
    self,
    DetailedStep:new(self, "Take Kayle's chargebow and bronze arrows, and equip both.", kayleCoord):addRequirements({
      ItemRequirement:new("Kayle's chargebow", id.Obj.LUMBCAT_BOW):setHighlightInInventory(),
      ItemRequirement:new("Bronze arrows", id.Obj.BRONZE_ARROW, 100):setHighlightInInventory(),
    }),
    "Take and equip Kayle's chargebow and bronze arrows, then open the door to the west and defeat Caitlin."
  ):addStep(
    Logic.AND(hasBow, hasArrows),
    NpcStep:new(
      self,
      "Open the door to the west and defeat Caitlin. She uses magic, so attack her with the chargebow from range.",
      id.NPC.LUMBCAT_MAGE,
      caitlinCoord
    ):addRequirements({
      ItemRequirement:new("Kayle's chargebow", id.Obj.LUMBCAT_BOW):equipped():setHighlightInInventory(),
      ItemRequirement:new("Bronze arrows", id.Obj.BRONZE_ARROW, 100):equipped():setHighlightInInventory(),
    })
  )
  self.condCaitlin = ConditionalStep:new(
    self,
    self.routeUpper,
    "Take and equip Kayle's chargebow and bronze arrows, then open the door to the west and defeat Caitlin with them."
  ):addStep(ZoneRequirement:new(self.crypt), condCaitlinFight)

  self.condWinch = ConditionalStep:new(self, self.routeUpper, "Operate the winch to the south to open the gates."):addStep(
    ZoneRequirement:new(self.crypt),
    LocStep:new(self, "Operate the winch to the south.", id.Loc.LUMBCAT_CATACOMBS_WINCH, C(1, 60, 86, 31, 30))
  )

  self.condTalkCaitlin = ConditionalStep:new(self, self.routeUpper, "Talk to the defeated Caitlin."):addStep(
    ZoneRequirement:new(self.crypt),
    NpcStep:new(self, "Talk to the defeated Caitlin.", id.NPC.LUMBCAT_MAGE_DEFEATED, caitlinCoord)
      :addDialogStep("Time for you to die!")
      :addDialogStep("I'm not killing you. Just give me your stuff and get out of here.")
  )

  local hasStaff = ItemRequirement:new("Caitlin's staff", id.Obj.LUMBCAT_STAFF):includeWorn()
  local hasAirRunes = ItemRequirement:new("Air runes", id.Obj.AIRRUNE, 100)
  local descendText =
    "Take and equip Caitlin's staff, take her air runes, then climb down the grand staircase. Any dialogue choice is fine."
  local condDescend = ConditionalStep:new(
    self,
    DetailedStep:new(self, "Take Caitlin's staff and air runes, and equip the staff.", caitlinCoord):addRequirements({
      ItemRequirement:new("Caitlin's staff", id.Obj.LUMBCAT_STAFF):setHighlightInInventory(),
      ItemRequirement:new("Air runes", id.Obj.AIRRUNE, 100):setHighlightInInventory(),
    }),
    descendText
  ):addStep(Logic.AND(hasStaff, hasAirRunes), self.stepStairsDown)
  self.condStaffDescend = ConditionalStep:new(self, self.routeUpper, descendText)
    :addStep(
      ZoneRequirement:new(self.cryptLower),
      DetailedStep:new(self, "Watch the scene play out, then answer Reese - all of the choices work.")
        :addDialogStep("I'm an adventurer.")
        :addDialogStep("I'm here to rescue you.")
        :addDialogStep("lackeys. Think you can do better?")
        :addDialogStep("I'm your worst nightmare, Zamorakian scum!")
    )
    :addStep(ZoneRequirement:new(self.crypt), condDescend)

  local reeseText =
    "Defeat Reese. He fights with melee, so cast Air Strike from range with Caitlin's staff and air runes. If you've lost the chargebow or staff, talk to Xenia upstairs for replacements."
  self.condFightReese = ConditionalStep:new(self, self.routeLower, reeseText):addStep(
    ZoneRequirement:new(self.cryptLower),
    NpcStep:new(self, reeseText, id.NPC.LUMBCAT_WARRIOR, reeseCoord):addRequirements({
      ItemRequirement:new("Caitlin's staff", id.Obj.LUMBCAT_STAFF):equipped():setHighlightInInventory(),
      ItemRequirement:new("Air runes", id.Obj.AIRRUNE, 100):setHighlightInInventory(),
    })
  )

  self.condTalkReese = ConditionalStep:new(self, self.routeLower, "Talk to the defeated Reese."):addStep(
    ZoneRequirement:new(self.cryptLower),
    NpcStep:new(self, "Talk to the defeated Reese.", id.NPC.LUMBCAT_WARRIOR_DEFEATED, reeseCoord)
      :addDialogStep("Time for you to die!")
      :addDialogStep("I'm not killing you. Give me your stuff and get out of here.")
  )

  self.condDragith =
    ConditionalStep:new(self, self.routeLower, "Defeat Dragith Nurn, the necromancer who rises after Reese.")
      :addStep(ZoneRequirement:new(self.cryptLower), NpcStep:new(self, "Defeat Dragith Nurn.", id.NPC.LUMBCAT_NECROMANCER, dragithCoord))

  self.condUntie = ConditionalStep:new(self, self.routeLower, "Untie Ilona and return to the surface with her."):addStep(
    ZoneRequirement:new(self.cryptLower),
    NpcStep:new(self, "Untie Ilona.", id.NPC.LUMBCAT_PRISONER_TIED, C(0, 60, 86, 29, 31)):addDialogStep("Yes, rescue Ilona.")
  )

  self.stepFinish = NpcStep:new(self, "Talk to Xenia in the cemetery for your reward. You need a free inventory slot.", xenia, xeniaCoord)
    :addDialogStep("I'm ready for my reward.")

  self.condFinish =
    ConditionalStep:new(self, self.stepFinish, "Talk to Xenia in the cemetery for your reward. You need a free inventory slot."):addStep(
      ZoneRequirement:new(self.cryptLower),
      NpcStep:new(
        self,
        "Talk to Ilona to return to the surface.",
        { id.NPC.LUMBCAT_PRISONER_OUTSIDE, id.NPC.LUMBCAT_PRISONER_UNTIED },
        C(0, 60, 86, 29, 31)
      ):addDialogStep("Yes, rescue Ilona.")
    )
end

function TheBloodPact:loadSteps()
  local steps = {}
  steps[0] = self.stepStart
  steps[10] = self.condEnter
  steps[12] = self.condAttackKayle
  steps[15] = self.condXeniaInjured
  steps[20] = self.condKillKayle
  steps[25] = self.condTalkKayle
  steps[30] = self.condCaitlin
  steps[35] = self.condWinch
  steps[36] = self.condTalkCaitlin
  steps[40] = self.condStaffDescend
  steps[41] = self.condFightReese
  steps[45] = self.condTalkReese
  steps[48] = self.condDragith
  steps[50] = self.condUntie
  steps[55] = self.condFinish
  return steps
end

function TheBloodPact:getRequiredItems() return self.itemReqs end

function TheBloodPact:getSections()
  return {
    Section:new("Xenia's request", { self.stepStart, self.condEnter }, {}, {
      ItemRequirement:new("A melee weapon for the first fight; Xenia shares food if you're hurt"),
    }),
    Section:new("Kayle", {
      self.condAttackKayle,
      self.condXeniaInjured,
      self.condKillKayle,
      self.condTalkKayle,
    }),
    Section:new("Caitlin", {
      self.condCaitlin,
      self.condWinch,
      self.condTalkCaitlin,
    }),
    Section:new("Reese", {
      self.condStaffDescend,
      self.condFightReese,
      self.condTalkReese,
    }),
    Section:new("Dragith Nurn", {
      self.condDragith,
    }),
    Section:new("Ilona's rescue", {
      self.condUntie,
      self.condFinish,
    }),
  }
end

function TheBloodPact:getCombatRequirements()
  return {
    Combat:new("Kayle", id.NPC.LUMBCAT_RANGER),
    Combat:new("Caitlin", id.NPC.LUMBCAT_MAGE),
    Combat:new("Reese", id.NPC.LUMBCAT_WARRIOR),
    Combat:new("Dragith Nurn", id.NPC.LUMBCAT_NECROMANCER),
  }
end

function TheBloodPact:getRewards()
  return {
    Reward:questPoints(1),
    Reward:item("Combat XP lamp (100 XP each in Attack, Strength, Defence, Ranged and Magic)", 1, id.Obj.LUMBCAT_REWARD_LAMP),
    Reward:item("Kayle's chargebow", 1, id.Obj.LUMBCAT_BOW),
    Reward:item("Caitlin's staff", 1, id.Obj.LUMBCAT_STAFF),
    Reward:item("Reese's sword", 1, id.Obj.LUMBCAT_SWORD),
    Reward:new("Access to the Lumbridge Catacombs"),
  }
end

return TheBloodPact
