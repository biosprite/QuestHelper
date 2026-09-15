local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local GroundItemRequirement = require("src/requirements/grounditem")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")
local QuestHelper = require("src/core/helpers/quest")
local Requirement = require("src/requirements/requirement")
local Reward = require("src/rewards")
local Section = require("src/section")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")
local wp = Coords.worldPoint
local Zone = Coords.Zone

---@class SheepHerder: QuestHelper
local SheepHerder = QuestHelper:new("Sheep Herder", "SHEEP_HERDER")

---@return nil
function SheepHerder:setupZones() self.enclosure = Zone:new(wp(2595, 3351, 0), wp(2609, 3364, 0)) end

---@return nil
function SheepHerder:setupRequirements()
  self.coins100 = ItemRequirement:new("Coins", id.Obj.COINS, 100):includeMoneyPouch()
  self.sheepBones1 = ItemRequirement:new("Sheep bones 1", id.Obj.SHEEPBONESA, 1)
  self.sheepBones2 = ItemRequirement:new("Sheep bones 2", id.Obj.SHEEPBONESB, 1)
  self.sheepBones3 = ItemRequirement:new("Sheep bones 3", id.Obj.SHEEPBONESC, 1)
  self.sheepBones4 = ItemRequirement:new("Sheep bones 4", id.Obj.SHEEPBONESD, 1)
  self.sheepbonesc = ItemRequirement:new("Sheepbonesc", id.Obj.SHEEPBONESC, 1)
  self.sheepbonesd = ItemRequirement:new("Sheepbonesd", id.Obj.SHEEPBONESD, 1)
  self.sheepbonesb = ItemRequirement:new("Sheepbonesb", id.Obj.SHEEPBONESB, 1)
  self.sheepbonesa = ItemRequirement:new("Sheepbonesa", id.Obj.SHEEPBONESA, 1)
  self.sheepFeed = ItemRequirement:new("Sheep feed", id.Obj.POISONED_FEED, 1)
  self.cattleProdEquippedEquipped = ItemRequirement:new("Cattle prod (equipped)", id.Obj.CATTLEPROD, 1):equipped()
  self.plagueJacketEquippedEquipped = ItemRequirement:new("Plague jacket (equipped)", id.Obj.PLAGUE_JACKET, 1):equipped()
  self.plagueTrousersEquippedEquipped = ItemRequirement:new("Plague trousers (equipped)", id.Obj.PLAGUE_TROUSERS, 1):equipped()
  self.cattleProd = ItemRequirement:new("Cattle prod", id.Obj.CATTLEPROD, 1):includeWorn()
  self.energyRestoringItems = Requirement:new("Energy restoring items")
  self.plagueJacket = ItemRequirement:new("Plague jacket", id.Obj.PLAGUE_JACKET, 1)
  self.plagueTrousers = ItemRequirement:new("Plague trousers", id.Obj.PLAGUE_TROUSERS, 1)
  self.itemReqs = { self.coins100 }
  self.itemRecs = { self.energyRestoringItems }
end

---@return nil
function SheepHerder:setupSteps()
  self.startQuest =
    NpcStep:new(self, "Talk to Councillor Halgrive outside the East Ardougne church.", id.NPC.COUNCILLOR_HALGRIVE, wp(2615, 3298, 0))
      :addDialogStep("What's wrong?", "Yes.")
  self.talkToOrbon = NpcStep
    :new(self, "Talk to Doctor Orbon in the East Ardougne Church.", id.NPC.DOCTOR_ORBON, wp(2616, 3306, 0), self.coins100)
    :addDialogStep("Talk about something else.", "Ok, I'll take it.")
  self.talkToHalgriveToFinish = NpcStep:new(self, "Return to Councillor Halgrive.", id.NPC.COUNCILLOR_HALGRIVE, wp(2615, 3298, 0))
  self.useBonesOnIncinerator = LocStep:new(
    self,
    "Use the sheep bones on the incinerator.",
    id.Loc.PLAGUESHEEP_FURNACE,
    wp(2606, 3359, 0),
    self.sheepBones1:copy():setHighlightInInventory(true),
    self.sheepBones2:copy():setHighlightInInventory(true),
    self.sheepBones3:copy():setHighlightInInventory(true),
    self.sheepBones4:copy():setHighlightInInventory(true)
  )
    :addCoords({ wp(2606, 3359, 0) })
    :addIcon(id.Obj.SHEEPBONESA)
  self.pickupBones = ObjStep:new(
    self,
    "Pick up the sheep bones.",
    { id.Obj.SHEEPBONESA, id.Obj.SHEEPBONESB, id.Obj.SHEEPBONESC, id.Obj.SHEEPBONESD },
    wp(2597, 3362, 0)
  )
  self.feedSheep = NpcStep:new(
    self,
    "Feed the sheep the sheep feed.",
    { id.NPC.HERDER_PLAGUESHEEP_3, id.NPC.HERDER_PLAGUESHEEP_2, id.NPC.HERDER_PLAGUESHEEP_1, id.NPC.HERDER_PLAGUESHEEP_4 },
    wp(2597, 3361, 0),
    self.sheepFeed:copy():setHighlightInInventory(true)
  )
    :addIcon(id.Obj.POISONED_FEED)
    :setMaxRoamRange(3)
  self.prodRedSheep = NpcStep:new(
    self,
    "Prod one of the red sheep south east of the enclosure to the enclosure gate.",
    id.NPC.HERDER_PLAGUESHEEP_1,
    wp(2609, 3347, 0),
    self.cattleProdEquippedEquipped,
    self.plagueJacketEquippedEquipped,
    self.plagueTrousersEquippedEquipped
  )
  self.prodGreenSheep = NpcStep:new(
    self,
    "Prod one of the green sheep east of the enclosure to the enclosure gate.",
    id.NPC.HERDER_PLAGUESHEEP_2,
    wp(2617, 3371, 0),
    self.cattleProdEquippedEquipped,
    self.plagueJacketEquippedEquipped,
    self.plagueTrousersEquippedEquipped
  )
  self.prodYellowSheep = NpcStep:new(
    self,
    "Prod one of the yellow sheep north of the enclosure to the enclosure gate.",
    id.NPC.HERDER_PLAGUESHEEP_4,
    wp(2610, 3385, 0),
    self.cattleProdEquippedEquipped,
    self.plagueJacketEquippedEquipped,
    self.plagueTrousersEquippedEquipped
  )
  self.prodBlueSheep = NpcStep:new(
    self,
    "Prod one of the blue sheep north west of the enclosure to the enclosure gate.",
    id.NPC.HERDER_PLAGUESHEEP_3,
    wp(2562, 3389, 0),
    self.cattleProdEquippedEquipped,
    self.plagueJacketEquippedEquipped,
    self.plagueTrousersEquippedEquipped
  )
  self.pickupCattleprod = ObjStep:new(self, "Pick up the nearby cattleprod.", id.Obj.CATTLEPROD, wp(2604, 3358, 0))
    :addTileMarkers(wp(2604, 3358, 0))
    :setForceArrow(true)
  self.enterEnclosure = LocStep:new(
    self,
    "Enter the enclosure north of Ardougne wearing the plague jacket and trousers.",
    id.Loc.PLAGUESHEEP_GATEL,
    wp(2594, 3362, 0),
    self.plagueJacketEquippedEquipped,
    self.plagueTrousersEquippedEquipped
  ):addCoords({ wp(2594, 3362, 0) })
  self.goBurnSheep = ConditionalStep:new(self, self.enterEnclosure)
    :addStep(
      Logic.AND(
        VarRequirement:new("SHEEPHERDER_SHEEP_C", 6, "=="),
        VarRequirement:new("SHEEPHERDER_SHEEP_D", 6, "=="),
        VarRequirement:new("SHEEPHERDER_SHEEP_B", 6, "=="),
        VarRequirement:new("SHEEPHERDER_SHEEP_A", 6, "==")
      ),
      self.talkToHalgriveToFinish
    )
    :addStep(
      Logic.AND(
        Logic.OR(self.sheepbonesc, VarRequirement:new("SHEEPHERDER_SHEEP_C", 6, "==")),
        Logic.OR(self.sheepbonesd, VarRequirement:new("SHEEPHERDER_SHEEP_D", 6, "==")),
        Logic.OR(self.sheepbonesb, VarRequirement:new("SHEEPHERDER_SHEEP_B", 6, "==")),
        Logic.OR(self.sheepbonesa, VarRequirement:new("SHEEPHERDER_SHEEP_A", 6, "=="))
      ),
      self.useBonesOnIncinerator
    )
    :addStep(
      GroundItemRequirement:new({ id.Obj.SHEEPBONESC, id.Obj.SHEEPBONESD, id.Obj.SHEEPBONESB, id.Obj.SHEEPBONESA }),
      self.pickupBones
    )
    :addStep(
      Logic.AND(
        Logic.OR(
          VarRequirement:new("SHEEPHERDER_SHEEP_C", 1, "=="),
          Logic.OR(self.sheepbonesc, VarRequirement:new("SHEEPHERDER_SHEEP_C", 6, "=="))
        ),
        Logic.OR(
          VarRequirement:new("SHEEPHERDER_SHEEP_D", 1, "=="),
          Logic.OR(self.sheepbonesd, VarRequirement:new("SHEEPHERDER_SHEEP_D", 6, "=="))
        ),
        Logic.OR(
          VarRequirement:new("SHEEPHERDER_SHEEP_B", 1, "=="),
          Logic.OR(self.sheepbonesb, VarRequirement:new("SHEEPHERDER_SHEEP_B", 6, "=="))
        ),
        Logic.OR(
          VarRequirement:new("SHEEPHERDER_SHEEP_A", 1, "=="),
          Logic.OR(self.sheepbonesa, VarRequirement:new("SHEEPHERDER_SHEEP_A", 6, "=="))
        )
      ),
      self.feedSheep
    )
    :addStep(
      Logic.AND(
        self.cattleProd,
        Logic.OR(
          VarRequirement:new("SHEEPHERDER_SHEEP_C", 1, "=="),
          Logic.OR(self.sheepbonesc, VarRequirement:new("SHEEPHERDER_SHEEP_C", 6, "=="))
        ),
        Logic.OR(
          VarRequirement:new("SHEEPHERDER_SHEEP_D", 1, "=="),
          Logic.OR(self.sheepbonesd, VarRequirement:new("SHEEPHERDER_SHEEP_D", 6, "=="))
        ),
        Logic.OR(
          VarRequirement:new("SHEEPHERDER_SHEEP_B", 1, "=="),
          Logic.OR(self.sheepbonesb, VarRequirement:new("SHEEPHERDER_SHEEP_B", 6, "=="))
        )
      ),
      self.prodRedSheep
    )
    :addStep(
      Logic.AND(
        self.cattleProd,
        Logic.OR(
          VarRequirement:new("SHEEPHERDER_SHEEP_C", 1, "=="),
          Logic.OR(self.sheepbonesc, VarRequirement:new("SHEEPHERDER_SHEEP_C", 6, "=="))
        ),
        Logic.OR(
          VarRequirement:new("SHEEPHERDER_SHEEP_D", 1, "=="),
          Logic.OR(self.sheepbonesd, VarRequirement:new("SHEEPHERDER_SHEEP_D", 6, "=="))
        )
      ),
      self.prodGreenSheep
    )
    :addStep(
      Logic.AND(
        self.cattleProd,
        Logic.OR(
          VarRequirement:new("SHEEPHERDER_SHEEP_C", 1, "=="),
          Logic.OR(self.sheepbonesc, VarRequirement:new("SHEEPHERDER_SHEEP_C", 6, "=="))
        )
      ),
      self.prodYellowSheep
    )
    :addStep(self.cattleProd, self.prodBlueSheep)
    :addStep(ZoneRequirement:new(self.enclosure), self.pickupCattleprod)
end

---@return table<integer, Step>
function SheepHerder:loadSteps()
  return {
    [0] = self.startQuest,
    [1] = self.talkToOrbon,
    [2] = self.goBurnSheep,
  }
end

---@return Requirement[]
function SheepHerder:getRequiredItems() return self.itemReqs end

---@return Requirement[]
function SheepHerder:getRecommendedItems() return self.itemRecs end

---@return Requirement[]
function SheepHerder:getSkillRequirements() return {} end

---@return Section[]
function SheepHerder:getSections()
  return {
    Section:new("Starting out", { self.startQuest, self.talkToOrbon }, { self.coins100 }, {}),
    Section:new("Killing sheep", {
      self.enterEnclosure,
      self.pickupCattleprod,
      self.prodBlueSheep,
      self.prodYellowSheep,
      self.prodGreenSheep,
      self.prodRedSheep,
      self.feedSheep,
      self.pickupBones,
      self.useBonesOnIncinerator,
      self.talkToHalgriveToFinish,
    }, { self.plagueJacket, self.plagueTrousers }, {}),
  }
end

---@return Reward[]
function SheepHerder:getRewards() return { Reward.questPoints(4), Reward.item("Coins", 3100, id.Obj.COINS) } end

return SheepHerder
