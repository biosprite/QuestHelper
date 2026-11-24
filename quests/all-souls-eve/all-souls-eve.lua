local BurnedFoodRequirement = require("quests/all-souls-eve/burned-food")
local BurnedFoodStep = require("quests/all-souls-eve/burned-food-step")
local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local FreeInventorySlotRequirement = require("src/requirements/freeinvslot")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcStep = require("src/steps/npc")
local QuestHelper = require("src/core/helpers/quest")
local Requirement = require("src/requirements/requirement")
local Reward = require("src/rewards")
local Section = require("src/section")
local ZoneRequirement = require("src/requirements/zone")

local C = CoordGrid.new
local wp = Coords.worldPoint
local Zone = Coords.Zone

local HARVEST_HOLLOW = wp(608, 1705, 0)

---@class QuestHalloween26: QuestHelper
local QuestHalloween26 = QuestHelper:new("All Souls' Eve", "QUEST_HALLOWEEN26")

function QuestHalloween26:setupZones()
  self.harvestHollowZone = Zone:new(C(0, 7, 25, 12, 13), C(0, 12, 28, 58, 58))
  self.warsRetreatZone = Zone:new(wp(3200, 10112, 0), wp(3327, 10175, 0))
  self.deathsOfficeZone = Zone:new(wp(393, 648, 0), wp(440, 690, 0))
end

function QuestHalloween26:setupRequirements()
  self.cookedFood5 = Requirement:new("Five cooked food"):setGearPreference("food")
  self.freeSlot = FreeInventorySlotRequirement:new(1)

  self.itemReqs = { self.cookedFood5 }

  self.burnedEnoughFood = BurnedFoodRequirement:new()
  self.inWarsRetreat = ZoneRequirement:new(self.warsRetreatZone)
  self.inDeathsOffice = ZoneRequirement:new(self.deathsOfficeZone)
  self.hasSweets = ItemRequirement:new("Bag of sweets", id.Obj.QUEST_HALLOWEEN26_SWEETS)

  self.hasSetList = ItemRequirement:new("Lady Grey's setlist", id.Obj.QUEST_HALLOWEEN26_SET_LIST)
end

function QuestHalloween26:setupSteps()
  self.talkToDeath = NpcStep:new(self, "Talk to Death in Harvest Hollow", id.NPC.QUEST_HALLOWEEN24_HOST_DEATH, HARVEST_HOLLOW)
    :addDialogStep("Talk about 'All Souls' Eve'.", "Accept quest")

  self.talkToFrank = NpcStep:new(self, "Talk to Frank in Harvest Hollow", id.NPC.QUEST_HALLOWEEN24_HOST_FRANK, HARVEST_HOLLOW)
    :addDialogStep("Talk about 'All Souls' Eve'.")

  self.talkToWar = NpcStep:new(self, "Talk to War in Harvest Hollow", id.NPC.QUEST_HALLOWEEN24_HOST_WAR, HARVEST_HOLLOW)
    :addDialogStep("Talk about 'All Souls' Eve'.")

  self.talkToLadyGrey =
    NpcStep:new(self, "Talk to Lady Grey on the stage in Harvest Hollow", id.NPC.HALLOWEEN_HUB_BAND_GUITARIST, HARVEST_HOLLOW)

  self.findLadyGreysSetList = LocStep
    :parent(
      self,
      "Search the pub tables around the stage in the City of Um for Lady Gray's set list. You may have to search the same table multiple times.",
      {
        id.Loc.UNDERWORLD_NECROPOLIS_FURNITURE_PUB_TABLE,
        id.Loc.UNDERWORLD_NECROPOLIS_FURNITURE_PUB_TABLE_V2,
        id.Loc.UNDERWORLD_NECROPOLIS_FURNITURE_PUB_TABLE_V3,
      },
      wp(1112, 1780, 1)
    )
    :singleArrow(false)
    :addRequirements({ self.freeSlot })

  self.returnLadyGreysSetList = NpcStep:new(
    self,
    "Return the set list to Lady Grey on the stage in Harvest Hollow",
    id.NPC.HALLOWEEN_HUB_BAND_GUITARIST,
    HARVEST_HOLLOW
  )

  self.findAndReturnLadyGreysSetList = ConditionalStep:new(self, self.returnLadyGreysSetList)
    :addStep(Logic.NOT(self.hasSetList), self.findLadyGreysSetList)

  self.talkToFrank2 = NpcStep:new(self, "Talk to Frank in Harvest Hollow", id.NPC.QUEST_HALLOWEEN24_HOST_FRANK, HARVEST_HOLLOW)
    :addDialogStep("Talk about 'All Souls' Eve'.")

  self.talkToFamine = NpcStep:new(self, "Talk to Famine in Harvest Hollow", id.NPC.QUEST_HALLOWEEN24_HOST_FAMINE, HARVEST_HOLLOW)
    :addDialogStep("Talk about 'All Souls' Eve'.")

  self.burnCookedFood = BurnedFoodStep:new(self):addRequirements({ self.cookedFood5 }):addDialogStep("Talk about 'All Souls' Eve'.")

  self.talkToFamine2 = NpcStep:new(self, "Talk to Famine in Harvest Hollow.", id.NPC.QUEST_HALLOWEEN24_HOST_FAMINE, HARVEST_HOLLOW)
    :addDialogStep("Talk about 'All Souls' Eve'.")

  self.burnCookedFoodAndReturnToFamine = ConditionalStep:new(self, self.talkToFamine2)
    :addStep(Logic.NOT(self.burnedEnoughFood), self.burnCookedFood)

  self.talkToFrank3 = NpcStep:new(self, "Talk to Frank in Harvest Hollow.", id.NPC.QUEST_HALLOWEEN24_HOST_FRANK, HARVEST_HOLLOW)
    :addDialogStep("Talk about 'All Souls' Eve'.")

  self.talkToPestilence = NpcStep
    :new(self, "Talk to Pestilence in Harvest Hollow.", id.NPC.QUEST_HALLOWEEN24_HOST_PESTILENCE, HARVEST_HOLLOW)
    :addDialogStep("Talk about 'All Souls' Eve'.")

  self.ringUmBell =
    LocStep:new(self, "Ring the bell at the Last Call in the City of Um.", id.Loc.QUEST_HALLOWEEN26_UNDERWORLD_BAR_BELL, wp(1124, 1771, 1))

  self.talkToFrank4 = NpcStep:new(self, "Talk to Frank in Harvest Hollow.", id.NPC.QUEST_HALLOWEEN24_HOST_FRANK, HARVEST_HOLLOW)
    :addDialogStep("Talk about 'All Souls' Eve'.")

  self.talkToDeath2 = NpcStep:new(self, "Talk to Death in Harvest Hollow", id.NPC.QUEST_HALLOWEEN24_HOST_DEATH, HARVEST_HOLLOW)
    :addDialogStep("Talk about 'All Souls' Eve'.", "Accept quest")

  self.enterDeathsOfficeDraynor = LocStep:new(
    self,
    "Enter Death's office by Death's Hourglass by the Draynor Lodestone.",
    id.Loc.BSLAY_2014_PORTAL_TIMER_OP,
    wp(3101, 3311, 0)
  ):addDialogStep("Continue 'All Souls' Eve'")

  self.enterDeathsOfficeWarsRetreat =
    LocStep:new(self, "Enter Death's office with the War's Retreat exit portal.", id.Loc.PVM_HUB_EXIT, wp(94, 10127, 0))
      :addDialogStep("Continue 'All Souls' Eve'")

  self.talkToDeathInOffice = NpcStep:new(self, "Talk to Death in his office.", id.NPC.QUEST_HALLOWEEN26_OFFICE_DEATH, HARVEST_HOLLOW)
    :addSubSteps(self.enterDeathsOfficeDraynor, self.enterDeathsOfficeWarsRetreat)

  self.goToDeathsOfficeTalkToDeath = ConditionalStep:new(self, self.talkToDeathInOffice)
    :addStep(self.inWarsRetreat, self.enterDeathsOfficeWarsRetreat)
    :addStep(Logic.NOT(self.inDeathsOffice), self.enterDeathsOfficeDraynor)

  self.interactDeathsBowl =
    LocStep:new(self, "Interact with the Trick or Treat bowl.", id.Loc.QUEST_HALLOWEEN26_OFFICE_DEATH_TRICK_OR_TREAT_BOWL, wp(414, 677, 0))

  self.talkToDeathInOffice2 = NpcStep:new(self, "Talk to Death in his office.", id.NPC.QUEST_HALLOWEEN26_OFFICE_DEATH, HARVEST_HOLLOW)

  self.talkToFrank5 = NpcStep:new(self, "Talk to Frank in Harvest Hollow.", id.NPC.QUEST_HALLOWEEN24_HOST_FRANK, HARVEST_HOLLOW)
    :addDialogStep("Talk about 'All Souls' Eve'.")

  self.talkToDeath3 = NpcStep:new(self, "Talk to Death in Harvest Hollow", id.NPC.QUEST_HALLOWEEN24_HOST_DEATH, HARVEST_HOLLOW)
    :addDialogStep("Talk about 'All Souls' Eve'.", "Accept quest")
end

function QuestHalloween26:loadSteps()
  local steps = {
    [0] = self.talkToDeath,
    [5] = self.talkToDeath,
    [10] = self.talkToFrank,

    [15] = self.talkToWar,
    [17] = self.talkToLadyGrey,
    [19] = self.findAndReturnLadyGreysSetList,

    [20] = self.talkToFrank2,
    [25] = self.talkToFamine,
    [27] = self.burnCookedFoodAndReturnToFamine,

    [30] = self.talkToFrank3,
    [35] = self.talkToPestilence,
    [37] = self.ringUmBell,
    [40] = self.talkToFrank4,

    [45] = self.talkToDeath2,
    [47] = self.goToDeathsOfficeTalkToDeath,
    [48] = self.interactDeathsBowl,
    [49] = self.talkToDeathInOffice2,
    [50] = self.talkToFrank5,
    [60] = self.talkToDeath3,
  }

  return steps
end

function QuestHalloween26:getRequiredItems() return self.itemReqs end

function QuestHalloween26:getSections()
  return {
    Section:new("Starting off", {
      self.talkToDeath,
      self.talkToFrank,
    }),
    Section:new("Evening's entertainment", {
      self.talkToWar,
      self.talkToLadyGrey,
      self.findLadyGreysSetList,
      self.returnLadyGreysSetList,
    }, { self.freeSlot }),
    Section:new("Party food", {
      self.talkToFrank2,
      self.talkToFamine,
      self.burnCookedFood,
      self.talkToFamine2,
    }, { self.cookedFood5 }),
    Section:new("A large drinks order", {
      self.talkToFrank3,
      self.talkToPestilence,
      self.ringUmBell,
      self.talkToFrank4,
    }),
    Section:new("Trick of Treat", {
      self.talkToDeath2,
      self.talkToDeathInOffice,
      self.interactDeathsBowl,
      self.talkToDeathInOffice2,
    }),
    Section:new("Finishing up", {
      self.talkToFrank5,
      self.talkToDeath3,
    }),
  }
end

function QuestHalloween26:getRewards()
  return {
    Reward:new("Furniture plans: Trick or Treat bowl (automatically unlocked)"),
    Reward:new("The title the Dead Cool"),
    Reward:new("10,000 spooky tokens"),
    Reward:new("Emotes from previous Halloween events (if not unlocked)"),
    Reward:new("Bursting trick or treat bag (obtained during the quest), which contains:"),
  }
end

return QuestHalloween26
