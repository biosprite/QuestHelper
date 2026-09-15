local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcStep = require("src/steps/npc")
local QuestHelper = require("src/core/helpers/quest")
local QuestRequirement = require("src/requirements/quest")
local Requirement = require("src/requirements/requirement")
local Reward = require("src/rewards")
local Section = require("src/section")
local SkillRequirement = require("src/requirements/skill")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")
local wp = Coords.worldPoint
local Zone = Coords.Zone

---@class DeviousMinds: QuestHelper
local DeviousMinds = QuestHelper:new("Devious Minds", "DEVIOUS_MINDS")

---@return nil
function DeviousMinds:setupZones()
  self.entrana = Zone:new(wp(2794, 3327, 0), wp(2878, 3393, 0))
  self.lawAltar = Zone:new(wp(2429, 4801, 0), wp(2480, 4850, 0))
  self.abyss = Zone:new(wp(3005, 4800, 0), wp(3070, 4860, 0))
  self.entranaBoat = Zone:new(wp(2824, 3328, 1), wp(2841, 3333, 1))
end

---@return nil
function DeviousMinds:setupRequirements()
  self.bowSword = ItemRequirement:new("Bow Sword", id.Obj.DEVIOUS_BOWSWORD, 1)
  self.deviousBowsword = ItemRequirement:new("Devious Bowsword", id.Obj.DEVIOUS_BOWSWORD, 1)
  self.bowString = ItemRequirement:new("Bow String", id.Obj.BOW_STRING, 1)
  self.slenderBlade = ItemRequirement:new("Slender Blade", id.Obj.DEVIOUS_SLENDERBLADE, 1)
  self.deviousSlenderblade = ItemRequirement:new("Devious Slenderblade", id.Obj.DEVIOUS_SLENDERBLADE, 1)
  self.mithril2hSword = ItemRequirement:new("Mithril 2h Sword", id.Obj.MITHRIL_2H_SWORD, 1)
  self.illuminatedPouch = ItemRequirement:new("Illuminated Pouch", id.Obj.DEVIOUS_GLOWINGPOUCH, 1)
  self.deviousGlowingpouch = ItemRequirement:new("Devious Glowingpouch", id.Obj.DEVIOUS_GLOWINGPOUCH, 1)
  self.bankedAllEquipmentAndWeapons = Requirement:new("Banked all equipment and weapons")
  self.orb = ItemRequirement:new("Orb", id.Obj.DEVIOUS_GLOWINGORB, 1)
  self.largeColossalPouchNonDegraded =
    ItemRequirement:new("Large/Colossal Pouch (non-degraded)", { id.Obj.RCU_POUCH_LARGE, id.Obj.DEVIOUS_GLOWINGPOUCH }, 1)
  self.faladorTeleports2 = ItemRequirement:new("Falador Teleports", id.Obj.POH_TABLET_FALADORTELEPORT, 2)
  self.lumberyardTeleports3 = ItemRequirement:new("Lumberyard Teleports", id.Obj.TELEPORTSCROLL_LUMBERYARD, 3)
  self.glory = Requirement:new("Amulet of Glory (Teleports to Port Sarim and Edgeville)")
  self.morytaniaAccess = VarRequirement:new("MORYTANIA_ENTRY_ALLOWED", 1, "==", nil, "Ability to enter Morytania")
  self.enterTheAbyss = QuestRequirement:new("ABYSS", "Enter the Abyss (strongly recommended)")
    :setNote("Unlocks the Abyss route to the law altar. A law altar teleport tablet is an alternative.")
  self.lawAltarTeleportTablet = ItemRequirement:new("Law altar teleport tablet", id.Obj.RCGUILD_TABLET_LAW)
    :setNote("Alternative to completing Enter the Abyss; available from minigames.")
  self.itemReqs = { self.mithril2hSword, self.bowString, self.largeColossalPouchNonDegraded }
  self.itemRecs = { self.enterTheAbyss, self.lawAltarTeleportTablet, self.faladorTeleports2, self.lumberyardTeleports3, self.glory }
end

---@return nil
function DeviousMinds:setupSteps()
  self.startQuest = NpcStep:new(
    self,
    "Start by talking to the Monk outside the Paterdomus temple, east of Varrock.",
    id.NPC.DEVIOUS_MONK_HOODED_VISABLE,
    wp(3402, 3492, 0)
  ):addDialogStep("Sure thing, what do you need?")
  self.talkToMonk2 = NpcStep:new(
    self,
    "Return to the monk near the Paterdomus temple with the bow-sword.",
    id.NPC.DEVIOUS_MONK_HOODED_VISABLE,
    wp(3402, 3492, 0),
    self.bowSword
  ):addDialogStep("Yep, got it right here for you.")
  self.continueTalkingToMonk = NpcStep:new(
    self,
    "Keep talking to the monk to receive the orb.",
    id.NPC.DEVIOUS_MONK_HOODED_VISABLE,
    wp(3402, 3492, 0)
  )
  self.makeBowSword = DetailedStep:new(
    self,
    "Use the bow-string on the Slender blade to make the Bow-sword.",
    nil,
    self.bowString:copy():setHighlightInInventory(true),
    self.slenderBlade:copy():setHighlightInInventory(true)
  )
  self.makeBlade = LocStep:new(
    self,
    "Use the Mithril 2H sword on Doric's Whetstone. (Doric is located north of Falador).",
    id.Loc.PNR_WHETSTONE,
    wp(2953, 3443, 0),
    self.mithril2hSword:copy():setHighlightInInventory(true)
  )
    :addCoords({ wp(2953, 3443, 0) })
    :addIcon(id.Obj.MITHRIL_2H_SWORD)
  self.makeEntireBowSword = ConditionalStep:new(self, self.makeBlade)
    :addStep(self.deviousBowsword:copy():alsoCheckBank(), self.talkToMonk2)
    :addStep(self.deviousSlenderblade:copy():alsoCheckBank(), self.makeBowSword)
  self.usePouchOnAltar = LocStep:new(
    self,
    "Use the illuminated pouch on the Altar in the Entrana Church.",
    { id.Loc.DEVIOUS_ALTAR, id.Loc.DEVIOUS_ALTAR_DEFAULT, id.Loc.DEVIOUS_ALTAR_POUCH, id.Loc.DEVIOUS_ALTAR_SCORCHED },
    wp(2853, 3348, 0),
    self.illuminatedPouch:copy():setHighlightInInventory(true)
  )
    :addCoords({ wp(2853, 3348, 0) })
    :addIcon(id.Obj.DEVIOUS_GLOWINGPOUCH)
  self.leaveLawAltar = LocStep:new(
    self,
    "Enter the portal to leave the Law Altar.",
    id.Loc.LAWTEMPLE_EXIT_PORTAL,
    wp(2464, 4817, 0),
    self.illuminatedPouch,
    self.bankedAllEquipmentAndWeapons
  ):addCoords({ wp(2464, 4817, 0) })
  self.enterLawRift = LocStep:new(
    self,
    "Enter the central area through a gap/passage/eyes. Enter the Law Rift.",
    id.Loc.ABYSS_EXIT_TO_LAW,
    wp(3049, 4839, 0),
    self.illuminatedPouch,
    self.bankedAllEquipmentAndWeapons
  ):addCoords({ wp(3049, 4839, 0) })
  self.teleToAbyss = NpcStep:new(
    self,
    "Teleport with the Mage of Zamorak north of Edgeville to enter the Abyss. Be ready for aggressive monsters.",
    id.NPC.RCU_ZAMMY_MAGE_TALK,
    wp(3108, 3562, 0),
    self.illuminatedPouch,
    self.bankedAllEquipmentAndWeapons
  )
  self.prepareLawAltarRoute = NpcStep:new(
    self,
    "Complete Enter the Abyss with the Mage of Zamorak to unlock the strongly recommended Abyss route, or obtain a law altar teleport tablet from minigames.",
    id.NPC.RCU_ZAMMY_MAGE_TALK,
    wp(3108, 3562, 0),
    self.illuminatedPouch,
    self.bankedAllEquipmentAndWeapons
  ):addRecommended(self.enterTheAbyss, self.lawAltarTeleportTablet)
  self.useLawAltarTablet = DetailedStep:new(
    self,
    "Break the law altar teleport tablet to travel to the law altar with the illuminated pouch.",
    nil,
    self.illuminatedPouch,
    self.lawAltarTeleportTablet:copy():setHighlightInInventory(true),
    self.bankedAllEquipmentAndWeapons
  )
  self.travelToLawAltar = ConditionalStep:new(self, self.prepareLawAltarRoute)
    :addStep(self.lawAltarTeleportTablet, self.useLawAltarTablet)
    :addStep(self.enterTheAbyss, self.teleToAbyss)
  self.makeIllumPouch = DetailedStep:new(
    self,
    "Use the Orb on the large pouch. Bank all combat gear before travelling to Entrana through the law altar, via the Abyss or a law altar teleport tablet.",
    nil,
    self.orb:copy():setHighlightInInventory(true),
    self.largeColossalPouchNonDegraded:copy():setHighlightInInventory(true)
  )
  self.entranaAltarPouch = ConditionalStep:new(self, self.makeIllumPouch)
    :addStep(Logic.AND(self.deviousGlowingpouch:copy():alsoCheckBank(), ZoneRequirement:new(self.entrana)), self.usePouchOnAltar)
    :addStep(Logic.AND(self.deviousGlowingpouch:copy():alsoCheckBank(), ZoneRequirement:new(self.lawAltar)), self.leaveLawAltar)
    :addStep(Logic.AND(self.deviousGlowingpouch:copy():alsoCheckBank(), ZoneRequirement:new(self.abyss)), self.enterLawRift)
    :addStep(self.deviousGlowingpouch:copy():alsoCheckBank(), self.travelToLawAltar)
  self.gotoDeadMonk = NpcStep:new(
    self,
    "Go back to the monk near Paterdomus temple and search the dead monk's body.",
    id.NPC.DEVIOUS_MONK_DEAD_VISABLE,
    wp(3402, 3492, 0)
  )
  self.talkToHighPriest = NpcStep:new(
    self,
    "Talk to the High Priest in the Entrana Church (Rat Pits Port Sarim Minigame teleport is the closest teleport).",
    id.NPC.HIGH_PRIEST_OF_ENTRANA,
    wp(2851, 3349, 0)
  )
  self.useGangPlank = LocStep:new(self, "Use the gangplank to disembark the boat.", id.Loc.SHIP_FROM_ENTRANA_OFF, wp(2834, 3333, 1))
    :addCoords({ wp(2834, 3333, 1) })
  self.talkToEntranaMonk = NpcStep:new(
    self,
    "Talk to the Monk of Entrana to go to Entrana.",
    id.NPC.SHIPMONK,
    wp(3045, 3236, 0),
    self.bankedAllEquipmentAndWeapons
  )
  self.backToEntrana = ConditionalStep:new(self, self.talkToEntranaMonk)
    :addStep(ZoneRequirement:new(self.entrana), self.talkToHighPriest)
    :addStep(ZoneRequirement:new(self.entranaBoat), self.useGangPlank)
  self.talkToSirTiffy =
    NpcStep:new(self, "Talk to Sir Tiffy Cashien in Falador park to complete the quest.", id.NPC.RD_TELEPORTER_GUY, wp(2997, 3373, 0))
      :addDialogStep("Devious Minds.")
  self.talkToHighPriest:addSubSteps(self.useGangPlank, self.talkToEntranaMonk)
end

---@return table<integer, Step>
function DeviousMinds:loadSteps()
  return {
    [0] = self.startQuest,
    [10] = self.makeEntireBowSword,
    [20] = self.continueTalkingToMonk,
    [30] = self.entranaAltarPouch,
    [40] = self.entranaAltarPouch,
    [50] = self.gotoDeadMonk,
    [60] = self.backToEntrana,
    [70] = self.talkToSirTiffy,
  }
end

---@return Requirement[]
function DeviousMinds:getRequiredItems() return self.itemReqs end

---@return Requirement[]
function DeviousMinds:getRecommendedItems() return self.itemRecs end

---@return Requirement[]
function DeviousMinds:getGeneralRequirements() return { self.morytaniaAccess } end

---@return Requirement[]
function DeviousMinds:getSkillRequirements()
  return {
    SkillRequirement:new(SkillType.SMITHING, 65, true),
    SkillRequirement:new(SkillType.RUNECRAFTING, 50, false),
    SkillRequirement:new(SkillType.FLETCHING, 50, true),
  }
end

---@return Section[]
function DeviousMinds:getSections()
  return {
    Section:new("Starting off", { self.startQuest }, {}, {}),
    Section:new("Making the Bow-sword", { self.makeBlade, self.makeBowSword }, { self.mithril2hSword, self.bowString }, {}),
    Section:new(
      "A Gift for Entrana",
      {
        self.talkToMonk2,
        self.continueTalkingToMonk,
        self.makeIllumPouch,
        self.prepareLawAltarRoute,
        self.useLawAltarTablet,
        self.teleToAbyss,
        self.enterLawRift,
        self.leaveLawAltar,
        self.usePouchOnAltar,
      },
      { self.largeColossalPouchNonDegraded },
      {}
    ),
    Section:new(
      "Surprise!",
      { self.gotoDeadMonk, self.talkToHighPriest, self.talkToSirTiffy, self.useGangPlank, self.talkToEntranaMonk },
      {},
      {}
    ),
  }
end

---@return Reward[]
function DeviousMinds:getRewards()
  return {
    Reward.questPoints(1),
    Reward.experience(SkillType.FLETCHING, 5000),
    Reward.experience(SkillType.RUNECRAFTING, 5000),
    Reward.experience(SkillType.SMITHING, 6500),
  }
end

return DeviousMinds
