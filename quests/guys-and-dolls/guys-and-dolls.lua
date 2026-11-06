local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcStep = require("src/steps/npc")
local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")

local C = CoordGrid.new
local wp = Coords.worldPoint
local Zone = Coords.Zone

local HARVEST_HOLLOW = wp(608, 1705, 0)

---@class QuestHalloween25: QuestHelper
local QuestHalloween25 = QuestHelper:new("Guys and Dolls", "QUEST_HALLOWEEN25")

function QuestHalloween25:setupZones() self.harvestHollowZone = Zone:new(C(0, 7, 25, 12, 13), C(0, 12, 28, 58, 58)) end

function QuestHalloween25:setupRequirements()
  self.redDyeReq = ItemRequirement:new("Red dye", id.Obj.REDDYE)
  self.blueDyeReq = ItemRequirement:new("Blue dye", id.Obj.BLUEDYE)
  self.greenDyeReq = ItemRequirement:new("Green dye", id.Obj.GREENDYE)
  self.purpleDyeReq = ItemRequirement:new("Purple dye", id.Obj.PURPLEDYE)

  self.ancientTorsoReq = ItemRequirement:new("Ancient torso", id.Obj.HALLOWEEN_HUB_SKELETON_TORSO)
  self.muspahSpineReq = ItemRequirement:new("Muspah spine", id.Obj.MUSPAH_SPINE)
  self.ancientTorsoOrMuspahSpineReq = Logic.OR(self.ancientTorsoReq, self.muspahSpineReq)

  self.hasHead = ItemRequirement:new("Replacement scarecrow head", id.Obj.QUEST_HALLOWEEN25_PUMPKIN_SCARECROW_HEAD)

  self.itemReqs = { self.redDyeReq, self.blueDyeReq, self.greenDyeReq, self.purpleDyeReq, self.ancientTorsoOrMuspahSpineReq }
end

function QuestHalloween25:setupSteps()
  self.talkToGuy = NpcStep
    :exact(self, "Talk to Guy at the bonfire in Harvest Hollow.", id.NPC.QUEST_HALLOWEEN25_FIREMAKING_HOST, HARVEST_HOLLOW)
    :addDialogStep("Accept quest")

  self.talkToDolly =
    NpcStep:new(self, "Talk to Dolly on the southern docks of City of Um.", id.NPC.QUEST_HALLOWEEN25_FIRELIGHTER_GNOME, wp(1078, 1727, 1))

  self.giveDollyDyes = NpcStep
    :new(self, "Give Dolly all of the requested dyes.", id.NPC.QUEST_HALLOWEEN25_FIRELIGHTER_GNOME, wp(1078, 1727, 1))
    :addRequirements({ self.redDyeReq, self.blueDyeReq, self.greenDyeReq, self.purpleDyeReq })

  self.talkToGuy2 =
    NpcStep:exact(self, "Return to Guy at the bonfire in Harvest Hollow.", id.NPC.QUEST_HALLOWEEN25_FIREMAKING_HOST, HARVEST_HOLLOW)

  self.talkToDoyle = LocStep:new(self, "Talk to Doyle in Harvest Hollow.", {
    id.Loc.HALLOWEEN_HUB_FARMING_HOST_MULTI,
    id.Loc.HALLOWEEN_HUB_FARMING_HOST_YELLOW,
    id.Loc.HALLOWEEN_HUB_FARMING_HOST_QUEST,
    id.Loc.HALLOWEEN_HUB_FARMING_HOST,
    id.Loc.HALLOWEEN_HUB_FARMING_HOST_SCARE,
  }, HARVEST_HOLLOW)

  self.getHeadFromCart = LocStep:new(self, "Deposit at the harvest cart to receive the replacmement scarecrow head.", {
    id.Loc.HALLOWEEN_HUB_FARMING_CART,
  }, HARVEST_HOLLOW)

  self.turnInHeadToDoyle = LocStep:new(self, "Talk to Doyle in Harvest Hollow.", {
    id.Loc.HALLOWEEN_HUB_FARMING_HOST_MULTI,
    id.Loc.HALLOWEEN_HUB_FARMING_HOST_YELLOW,
    id.Loc.HALLOWEEN_HUB_FARMING_HOST_QUEST,
    id.Loc.HALLOWEEN_HUB_FARMING_HOST,
    id.Loc.HALLOWEEN_HUB_FARMING_HOST_SCARE,
  }, HARVEST_HOLLOW)
    :addRequirements(self.ancientTorsoOrMuspahSpineReq)
    :addDialogStep("Yes.")

  self.acquireAndTurnInHead = ConditionalStep:new(self, self.turnInHeadToDoyle):addStep(Logic.NOT(self.hasHead), self.getHeadFromCart)

  self.talkToGuy3 =
    NpcStep:exact(self, "Return to Guy at the bonfire in Harvest Hollow.", id.NPC.QUEST_HALLOWEEN25_FIREMAKING_HOST, HARVEST_HOLLOW)
end

function QuestHalloween25:loadSteps()
  local steps = {
    [0] = self.talkToGuy,
    [10] = self.talkToDolly,
    [15] = self.giveDollyDyes,
    [20] = self.talkToGuy2,
    [25] = self.talkToDoyle,
    [30] = self.talkToDoyle,
    [35] = self.acquireAndTurnInHead,
    [40] = self.turnInHeadToDoyle,
    [45] = self.turnInHeadToDoyle,
    [50] = self.turnInHeadToDoyle,
    [55] = self.talkToGuy3,
  }

  return steps
end

function QuestHalloween25:getRequiredItems() return self.itemReqs end

function QuestHalloween25:getSections()
  return {
    Section:new("Walkthrough", {
      self.talkToGuy,
      self.talkToDolly,
      self.giveDollyDyes,
      self.talkToGuy2,
      self.talkToDoyle,
      self.getHeadFromCart,
      self.turnInHeadToDoyle,
      self.talkToGuy3,
    }, self.itemReqs),
  }
end

function QuestHalloween25:getRewards()
  return {
    Reward:new("Wendle (or its 'Burning' appearance if base pet already unlocked)"),
    Reward:new("Full access to the Farming and Firemaking skilling activities in the Harvest Hollow"),
    Reward:new("10,000 spooky tokens"),
    Reward:new("Emotes from previous Halloween events (if not unlocked)"),
  }
end

return QuestHalloween25
