local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")
local PuzzleStep = require("quests/tribal-totem/puzzle-step")
local PuzzleWrapperStep = require("src/steps/puzzle_wrapper")
local QuestHelper = require("src/core/helpers/quest")
local Requirement = require("src/requirements/requirement")
local Reward = require("src/rewards")
local Section = require("src/section")
local SkillRequirement = require("src/requirements/skill")
local WidgetRequirement = require("src/requirements/widget")
local ZoneRequirement = require("src/requirements/zone")
local wp = Coords.worldPoint
local Zone = Coords.Zone

---@class TribalTotem: QuestHelper
local TribalTotem = QuestHelper:new("Tribal Totem", "TRIBAL_TOTEM")

---@return nil
function TribalTotem:setupZones()
  self.houseGroundFloor = Zone:new(wp(2629, 3321, 0), wp(2632, 3325, 0))
  self.houseFirstFloor = Zone:new(wp(2629, 3318, 1), wp(2643, 3325, 1))
  self.houseFirstFloorStairway = Zone:new(wp(2629, 3318, 1), wp(2631, 3325, 1))
  self.houseGroundFloorEntrance = Zone:new(wp(2637, 3320, 0), wp(2639, 3325, 0))
  self.houseGroundFloorMiddleRoom = Zone:new(wp(2633, 3320, 0), wp(2643, 3325, 0))
end

---@return nil
function TribalTotem:setupRequirements()
  self.addressLabel = ItemRequirement:new("Address label", id.Obj.TRIBAL_TOTEM_LABEL, 1)
  self.totem = ItemRequirement:new("Totem", id.Obj.TRIBAL_TOTEM, 1)
  self.tribalTotem = ItemRequirement:new("Tribal Totem", id.Obj.TRIBAL_TOTEM, 1)
  self.coinsForBoatTrips90 = ItemRequirement:new("Coins for boat trips", id.Obj.COINS, 90):includeMoneyPouch()
  self.amuletOfGloryOrTravelToKaramja = Requirement:new("Amulet of glory or travel to Karamja")
  self.travelToArdougne = Requirement:new("Travel to Ardougne")
  self.travelToBrimhaven2Trips = Requirement:new("Travel to Brimhaven (2 trips)")
  self.itemReqs = {}
  self.itemRecs = { self.coinsForBoatTrips90, self.amuletOfGloryOrTravelToKaramja, self.travelToArdougne, self.travelToBrimhaven2Trips }
end

---@return nil
function TribalTotem:setupSteps()
  self.startQuest = NpcStep:new(self, "Talk to Kangai Mau in the Brimhaven food store.", id.NPC.KANGAI_MAU, wp(2794, 3182, 0))
    :addDialogStep("I'm in search of adventure!", "Ok, I will get it back.", "Yes.")
  self.useLabel = LocStep:new(
    self,
    "Use the label on the highlighted crate.",
    id.Loc.TELEPORTCRATE,
    wp(2650, 3272, 0),
    self.addressLabel:copy():setHighlightInInventory(true)
  )
    :addCoords({ wp(2650, 3272, 0) })
    :addIcon(id.Obj.TRIBAL_TOTEM_LABEL)
  self.investigateCrate =
    LocStep
      :new(self, "Travel to the RPDT depot in Ardougne and investigate the marked crate for a label.", id.Loc.HORNCRATE, wp(2650, 3271, 0))
      :addCoords({ wp(2650, 3271, 0) })
  self.stage1 = ConditionalStep:new(self, self.investigateCrate):addStep(self.addressLabel, self.useLabel)
  self.talkToEmployee = NpcStep:new(self, "Talk to a nearby RPDT employee.", id.NPC.RPDT_EMPLOYEE, wp(2647, 3276, 0))
    :addDialogStep("So, when are you going to deliver this crate?")
  self.talkToCromperty =
    NpcStep:new(self, "Talk to Wizard Cromperty in northeast Ardougne.", { id.NPC.ARDOUNGE_WIZARD, id.NPC.CROMPERTY }, wp(2684, 3319, 0))
      :addDialogStep("Chat.", "So what have you invented?", "Can I be teleported please?", "Yes, that sounds good. Teleport me!")
  self.talkToKangaiMauAgain = NpcStep:new(self, "Return to Kangai Mau in Brimhaven.", id.NPC.KANGAI_MAU, wp(2794, 3182, 0), self.totem)
  self.climbStairs = LocStep:new(
    self,
    "FIRST Right-click 'Investigate' the stairs to disable a trap, then climb the stairs.",
    id.Loc.TOTEMTRAPSTAIRS,
    wp(2630, 3324, 0)
  ):addCoords({ wp(2630, 3324, 0) })
  self.openUpstairsDoor = LocStep:new(
    self,
    "Open the door east of the upstairs landing, then search the chest in the next room.",
    id.Loc.AREA_ARDOUGNE_DOOR1_CLOSED,
    wp(2632, 3321, 1)
  ):addCoords({ wp(2632, 3321, 1) })
  self.searchChest = LocStep:new(
    self,
    "Open the chest on the top floor and search it for the totem.",
    { id.Loc.TOTEMSHUTCHEST, id.Loc.TOTEMOPENCHEST },
    wp(2636, 3324, 1)
  ):addCoords({ wp(2636, 3324, 1) })
  self.enterPassword =
    LocStep
      :new(self, "Open the western door and set its combination to KURT using the highlighted arrows.", id.Loc.COMBODOOR, wp(2633, 3322, 0))
      :addCoords({ wp(2633, 3322, 0) })
  self.enterPassword = PuzzleWrapperStep:new(
    self,
    self.enterPassword,
    self.enterPassword:copy():setText("Open the western door and work out its combination.")
  )
  self.solvePassword = PuzzleWrapperStep:new(self, PuzzleStep:new(self), "Solve the combination lock on the door.")
  self.stage4 = ConditionalStep:new(self, self.talkToCromperty)
    :addStep(self.tribalTotem:copy():alsoCheckBank(), self.talkToKangaiMauAgain)
    :addStep(WidgetRequirement:new("static", id.Component.TRIBAL_DOOR__TRIBALA, true, false), self.solvePassword)
    :addStep(ZoneRequirement:new(self.houseGroundFloor), self.climbStairs)
    :addStep(ZoneRequirement:new(self.houseFirstFloorStairway), self.openUpstairsDoor)
    :addStep(ZoneRequirement:new(self.houseFirstFloor), self.searchChest)
    :addStep(ZoneRequirement:new(self.houseGroundFloorEntrance), self.enterPassword)
    :addStep(ZoneRequirement:new(self.houseGroundFloorMiddleRoom), self.enterPassword)
end

---@return table<integer, Step>
function TribalTotem:loadSteps()
  return {
    [0] = self.startQuest,
    [1] = self.stage1,
    [2] = self.talkToEmployee,
    [3] = self.talkToCromperty,
    [4] = self.stage4,
  }
end

---@return Requirement[]
function TribalTotem:getRequiredItems() return self.itemReqs end

---@return Requirement[]
function TribalTotem:getRecommendedItems() return self.itemRecs end

---@return Requirement[]
function TribalTotem:getSkillRequirements() return { SkillRequirement:new(SkillType.THIEVING, 21, true) } end

---@return Section[]
function TribalTotem:getSections()
  return {
    Section:new("Retrieving the totem", {
      self.startQuest,
      self.investigateCrate,
      self.useLabel,
      self.talkToEmployee,
      self.talkToCromperty,
      self.enterPassword,
      self.solvePassword,
      self.climbStairs,
      self.openUpstairsDoor,
      self.searchChest,
      self.talkToKangaiMauAgain,
    }, {}, {}),
  }
end

---@return Reward[]
function TribalTotem:getRewards()
  return { Reward:questPoints(1), Reward:experience(SkillType.THIEVING, 1775), Reward:item("Swordfish", 5, id.Obj.SWORDFISH) }
end

return TribalTotem
