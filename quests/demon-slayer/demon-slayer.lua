--[[To reset:
!setvar DSLAY_QUEST 0
!setvar DSLAY_TRIAL_OF_BODY 0
!setvar DSLAY_TRIAL_OF_MIND 0
!setvar DSLAY_TRIAL_OF_FAITH 0
!setvar DSLAY_ZAMORAKIANS_DEFEATED_ROOM_1 0
!setvar DSLAY_ZAMORAKIANS_DEFEATED_ROOM_2 0
!setvar DSLAY_ZAMORAKIANS_DEFEATED_ROOM_3 0
!setvar DSLAY_FAITH_FAILS 0

I didn't reset basevar, as that included some vars from the 2012 version of the quest and I was unsure if those would have an impact.
]]

local ConditionalStep = require("src/steps/conditional")
local DetailedStep = require("src/steps/detailed")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")

local Combat = require("src/requirements/combat")
local Coords = require("src/coords")
local DialogRequirement = require("src/requirements/dialog")
local FreeInventorySlotRequirement = require("src/requirements/freeinvslot")
local ItemRequirement = require("src/requirements/item")
local Logic = require("src/requirements/logic")
local NPCRequirement = require("src/requirements/npc")
local Requirement = require("src/requirements/requirement")
local VarRequirement = require("src/requirements/var")
local WidgetTextRequirement = require("src/requirements/widgettext")
local ZoneRequirement = require("src/requirements/zone")

local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")
local Zone = Coords.Zone
local wp = Coords.worldPoint

---@class DemonSlayer: QuestHelper
local DemonSlayer = QuestHelper:new("Demon Slayer", "DEMON_SLAYER")

local gideon = id.NPC.DSLAY_GIDEON_BEDE_MULTI
local gideonLoc = wp(3250, 3483, 0)
local spirits = { id.NPC.DSLAY_SPIRIT_OF_MIND, id.NPC.DSLAY_SPIRIT_OF_BODY, id.NPC.DSLAY_SPIRIT_OF_FAITH }
local spiritsLoc = wp(2592, 5980, 0)
local spiritOfTheMind = id.NPC.DSLAY_SPIRIT_OF_MIND
local spiritOfTheMindLoc = wp(2606, 5983, 0)
local spiritOfFaith = id.NPC.DSLAY_SPIRIT_OF_FAITH
local spiritOfFaithLoc = wp(2592, 5994, 0)
local spiritOfTheBody = id.NPC.DSLAY_SPIRIT_OF_BODY
local spiritOfTheBodyLoc = wp(2579, 5983, 0)
local skeleton = id.NPC.DSLAY_TRIAL_SKELETON
local skeletonLoc = wp(2576, 5981, 0)
local gideonCrypt = id.NPC.DSLAY_GIDEON_BEDE_ZAMOCRYPT_COMBAT
local cultists = {
  id.NPC.DSLAY_CULTIST_1A,
  id.NPC.DSLAY_CULTIST_1B,
  id.NPC.DSLAY_CULTIST_1C,
  id.NPC.DSLAY_CULTIST_1D,
}
local cultistsLoc = wp(2669, 5977, 0)
local delrith = id.NPC.DSLAY_DELRITH_COMBAT
local delrithLoc = wp(2642, 5997, 0)
local gideonShield = id.NPC.DSLAY_GIDEON_BEDE_DELRITH_NORMAL
local gideonResting = id.NPC.DSLAY_GIDEON_BEDE_DELRITH_KNACKERED

local saradominTrapdoor = id.Loc.DSLAY_SARADOMIN_TRAPDOOR
local saradominTrapdoorLoc = wp(3250, 3476, 0)
local altar = id.Loc.DSLAY_ALTAR_SWORD
local altarLoc = wp(2590, 5981, 0)
local saradominLadder = id.Loc.DSLAY_SARADOMIN_LADDER
local saradominLadderLoc = wp(2592, 5959, 0)
local scroll = id.Loc.DSLAY_SCROLL_CHILD
local scrollLoc = wp(3250, 3483, 0)
local zamorakTrapdoor = id.Loc.DSLAY_ZAMORAK_TRAPDOOR
local zamorakTrapdoorLoc = wp(3254, 3386, 0)

function DemonSlayer:setupZones()
  self.saradominCrypt = Zone:new(wp(2560, 5952, 0), wp(2623, 6015, 0))
  self.zamorakCrypt = Zone:new(wp(2624, 5952, 0), wp(2687, 6015, 0))
end

function DemonSlayer:setupRequirements()
  self.silverlight = ItemRequirement:new("Silverlight", id.Obj.SILVERLIGHT)
  self.silverlightEquipped = self.silverlight:copy():equipped()

  self.itemRecs = { Requirement:new("Combat gear") }

  self.inSaradominCrypt = ZoneRequirement:new(self.saradominCrypt)
  self.faithGuiding = DialogRequirement:new({ "each step you take will be a step of faith" }, true, true)
  self.inZamorakCrypt = ZoneRequirement:new(self.zamorakCrypt)

  self.mindNotDone = VarRequirement:new("DSLAY_TRIAL_OF_MIND", 0)
  self.faithNotDone = VarRequirement:new("DSLAY_TRIAL_OF_FAITH", 0)
  self.skeletonsUp = NPCRequirement:new("Skeletons", skeleton)
  self.demonQuestion = WidgetTextRequirement:new("interface", { id.Interface.CHOICE_V2 }, { "Who is the demon" }, true, false)
  self.sendsQuestion = WidgetTextRequirement:new("interface", { id.Interface.CHOICE_V2 }, { "who sent you" }, true, false)

  self.cultistsUp = VarRequirement:new("DSLAY_ZAMORAKIANS_DEFEATED_ROOM_3", 0)
  self.gideonShielding =
    Logic.AND(NPCRequirement:new("Gideon shielding", gideonShield), Logic.ONCEOR(NPCRequirement:new("Gideon resting", gideonResting)))
end

function DemonSlayer:setupSteps()
  self.talkToGideon = NpcStep:new(self, "Talk to Gideon Bede in the church in north-east Varrock.", gideon, gideonLoc)
    :addDialogStep("Accept quest")
  self.talkToSpirits = NpcStep:new(self, "Talk to any of the spirits to the north.", spirits, spiritsLoc)
    :addDialogStep("I come seeking Silverlight.")
  self.talkToSpiritOfTheMind = NpcStep:new(self, "Talk to the Spirit of the Mind in the eastern room.", spiritOfTheMind, spiritOfTheMindLoc)
    :addDialogStep("Yes.", "I seek Silverlight.", "A sword that slays demons.", "A powerful demon threatens Varrock.")
    :addDialogStepWithExclusion("Delrith.", self.sendsQuestion)
    :addDialogStepWithExclusion("Gideon Bede.", self.demonQuestion)
  self.talkToSpiritOfFaith = NpcStep:new(self, "Talk to the Spirit of Faith in the northern room.", spiritOfFaith, spiritOfFaithLoc)
    :addDialogStep("Yes.")
  self.talkToSpiritOfTheBody = NpcStep:new(self, "Talk to the Spirit of the Body in the western room.", spiritOfTheBody, spiritOfTheBodyLoc)
    :addDialogStep("Yes.")
  self.killSkeletons = NpcStep:new(self, "Kill the 10 skeletons as they appear.", skeleton, skeletonLoc)
  self.returnToSpirits = NpcStep:new(self, "Talk to the spirits in the central room.", spirits, spiritsLoc)
  self.getSilverlightBack =
    NpcStep:new(self, "Talk to Gideon Bede to get Silverlight back.", gideonCrypt, nil, FreeInventorySlotRequirement:new(1))
  self.killCultists = NpcStep:new(self, "Kill all the cultists.", cultists, cultistsLoc)
  self.runToGideon = NpcStep:new(self, "Run to Gideon Bede and stand under his shield.", gideonShield)
  self.killDelrith = NpcStep:new(
    self,
    "Kill Delrith. When he shouts 'Prepare to be incinerated!', stand under Gideon's shield.",
    delrith,
    delrithLoc,
    self.silverlightEquipped
  ):addSubSteps(self.runToGideon)
  self.finishQuest = NpcStep:new(self, "Talk to Gideon Bede.", gideon, gideonLoc, FreeInventorySlotRequirement:new(5))

  self.crossFaithPath = DetailedStep:new(self, "Cross the invisible path.", wp(2590, 6003, 0)):addRoute(
    wp(2592, 5995, 0),
    wp(2592, 5997, 0),
    wp(2594, 5997, 0),
    wp(2594, 6000, 0),
    wp(2592, 6000, 0),
    wp(2592, 5999, 0),
    wp(2590, 5999, 0),
    wp(2590, 6003, 0)
  )
  self.equipSilverlight = DetailedStep:new(self, "Equip Silverlight.", nil, self.silverlight:copy():setHighlightInInventory(true))
    :addSubSteps(self.getSilverlightBack)

  self.enterSaradominCrypt = LocStep:new(self, "Climb down the trapdoor south of Gideon Bede.", saradominTrapdoor, saradominTrapdoorLoc)
  self.takeSilverlight = LocStep:new(self, "Take Silverlight from the altar.", altar, altarLoc, FreeInventorySlotRequirement:new(1))
  self.leaveSaradominCrypt = LocStep:new(self, "Climb up the ladder.", saradominLadder, saradominLadderLoc)
  self.readScroll = LocStep:new(self, "Read the scroll north of the trapdoor.", scroll, scrollLoc)
  self.enterZamorakCrypt =
    LocStep:new(self, "Climb down the trapdoor south of Aubury's Rune Shop, in south-east Varrock.", zamorakTrapdoor, zamorakTrapdoorLoc)

  self.faithTrial = ConditionalStep:new(self, self.talkToSpiritOfFaith):addStep(self.faithGuiding, self.crossFaithPath)
  self.bodyTrial = ConditionalStep:new(self, self.talkToSpiritOfTheBody):addStep(self.skeletonsUp, self.killSkeletons)
  self.doTrials = ConditionalStep:new(self, self.bodyTrial, "Pass the three trials.")
    :addStep(self.mindNotDone, self.talkToSpiritOfTheMind)
    :addStep(self.faithNotDone, self.faithTrial)
  self.goToScroll = ConditionalStep:new(self, self.readScroll, "Read Gideon's scroll.")
    :addStep(self.inSaradominCrypt, self.leaveSaradominCrypt)
  self.defeatDelrith = ConditionalStep:new(self, self.enterZamorakCrypt, "Defeat Delrith.")
    :addStep(Logic.AND(self.inZamorakCrypt, Logic.NOT(self.silverlight)), self.getSilverlightBack)
    :addStep(Logic.AND(self.inZamorakCrypt, self.cultistsUp), self.killCultists)
    :addStep(Logic.AND(self.inZamorakCrypt, Logic.NOT(self.silverlightEquipped)), self.equipSilverlight)
    :addStep(Logic.AND(self.inZamorakCrypt, self.gideonShielding), self.runToGideon)
    :addStep(self.inZamorakCrypt, self.killDelrith)
end

function DemonSlayer:loadSteps()
  local inCrypt = ConditionalStep:gated(self, Logic.NOT(self.inSaradominCrypt), self.enterSaradominCrypt)
  local steps = {}
  steps[0] = self.talkToGideon
  steps[1] = self.talkToGideon
  steps[2] = inCrypt(self.talkToSpirits)
  steps[3] = inCrypt(self.doTrials)
  steps[4] = inCrypt(self.returnToSpirits)
  steps[5] = inCrypt(self.takeSilverlight)
  steps[6] = self.goToScroll
  steps[7] = self.defeatDelrith
  steps[8] = self.finishQuest
  return steps
end

function DemonSlayer:getRecommendedItems() return self.itemRecs end

function DemonSlayer:getCombatRequirements()
  return {
    Combat:new("10 Skeletons", skeleton, 1),
    Combat:new("9 Cultists", cultists, 1),
    Combat:new("Delrith, attackable with melee only", delrith, 15),
  }
end

function DemonSlayer:getSections()
  return {
    Section:new("Getting started", { self.talkToGideon, self.enterSaradominCrypt, self.talkToSpirits }),
    Section:new("The trials", {
      self.talkToSpiritOfTheMind,
      self.talkToSpiritOfFaith,
      self.crossFaithPath,
      self.talkToSpiritOfTheBody,
      self.killSkeletons,
    }),
    Section:new("Silverlight", { self.returnToSpirits, self.takeSilverlight, self.leaveSaradominCrypt, self.readScroll }),
    Section:new("Delrith", {
      self.enterZamorakCrypt,
      self.killCultists,
      self.equipSilverlight,
      self.killDelrith,
      self.finishQuest,
    }),
  }
end

function DemonSlayer:getRewards()
  return {
    Reward:questPoints(3),
    Reward:item("Combat XP lamp", 3, id.Obj.DSLAY_XP_LAMP),
    Reward:item("Silverlight", 1, id.Obj.SILVERLIGHT),
    Reward:item("Avernic wand", 1, id.Obj.DSLAY_WAND),
    Reward:item("Avernic book", 1, id.Obj.DSLAY_BOOK),
  }
end

return DemonSlayer
