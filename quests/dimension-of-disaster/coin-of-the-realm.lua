--[[ Full Dimension of Disaster reset (fresh-account state)
!setvar Q200_BASEVAR1 0
!setvar Q200_COUNTER1 0
!setvar Q200_CHEST1 0
!setvar Q200_CHEST2 0
!setvar Q200_SOA_BASEVAR1 0
!setvar Q200_DS_BASEVAR1 0
!setvar Q200_DOV_BASEVAR1 0
!setvar Q200_COA_BASEVAR1 0
!setvar Q200_COA_BASEVAR2 0
!setvar Q200_BASEVAR1_RETAINED 0
!setvar Q200_BASEVAR2_RETAINED 2147483648
!setvar Q200_BASEVAR1_ACHIEVEMENTS 0
!setvar Q200_BASEVAR2_ACHIEVEMENTS 0


The first time I used this, it dumped some new varrock items into my inventory.
However, it still keeps the items you had in your inv in New Varrock, as they are stored in a separate 'bank'.
]]

--Just Coin of the Realm reset:
--!setvar Q200_BASEVAR1 0

local ConditionalStep = require("src/steps/conditional")
local DetailedStep = require("src/steps/detailed")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")
local WidgetStep = require("src/steps/widget")

local Coords = require("src/coords")
local ItemRequirement = require("src/requirements/item")
local NewVarrock = require("quests/dimension-of-disaster/new-varrock")
local WidgetRequirement = require("src/requirements/widget")

local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")
local UI = require("src/ui/main")
local wp = Coords.worldPoint

---@class CoinOfTheRealm: QuestHelper
local CoinOfTheRealm = QuestHelper:new("Dimension of Disaster: Coin of the Realm", "Q200_INTRO")

local aris = id.NPC.DEMON_SLAYER_QIP_BLANK_NPC
local arisLoc = wp(3202, 3424, 0)
local zemouregal = id.NPC.Q200_ZEMOUREGAL_IMAGE_FOUNTAIN
local zemouregalLoc = wp(3724, 9054, 0)

local fountain = {
  id.Loc.Q200_VARROCK_FOUNTAIN_UPDATE_WATER,
  id.Loc.Q200_VARROCK_FOUNTAIN_UPDATE_WATER_02,
  id.Loc.Q200_VARROCK_FOUNTAIN_UPDATE_WATER_03,
  id.Loc.Q200_VARROCK_FOUNTAIN_UPDATE_WATER_04,
}
local fountainLoc = wp(3211, 3426, 0)

local flipButton = id.Component.TRH_DIALOG_SELECT__SELECT_BUTTON_ACTIVE_LAYER_4

function CoinOfTheRealm:setupRequirements()
  self.inNewVarrock = NewVarrock.inNewVarrock()
  self.coins = ItemRequirement:new("1 Coin", id.Obj.COINS, 1):includeMoneyPouch()
  self.coinToFlip = ItemRequirement:new("Coin", id.Obj.Q200_FLIP_COIN)
  self.wishCoin = ItemRequirement:new("Double-headed coin", id.Obj.Q200_WISH_COIN)
  self.itemReqs = { self.coins }
  self.skillReqs = {}
  self.coinWindowOpen = WidgetRequirement:new("interface", id.Interface.TRH_DIALOG_SELECT, true, false)
  self.confirmOpen = NewVarrock.confirmOpen()
end

function CoinOfTheRealm:setupZones() end

function CoinOfTheRealm:setupSteps()
  self.startQuest = NpcStep:new(self, "Talk to Aris in her tent in the south-west corner of Varrock Square.", aris, arisLoc, self.coins)
    :addDialogStep(
      "Dimension of Disaster.",
      "Accept quest",
      "Tell my fortune.",
      "Ugh, we've been through this already.",
      "What do you see?",
      "Yes, the world is better because of me.",
      "No, I have harmed Gielinor's people",
      "To be powerful.",
      "To be loved.",
      "To be happy.",
      "To be rich.",
      "All the death inflicted by my hands. I am a murderer.",
      "My selfish pursuit of wealth and treasure. I am covetous.",
      "I have deceived others for my own ends. I am a liar.",
      "I regret nothing.",
      "To gain knowledge and skills.",
      "For the joy of adventuring.",
      "To earn glory and renown.",
      "To get a reward at the end."
    )
  self.showArisCoin = NpcStep:new(self, "Show Aris the double-headed coin.", aris, arisLoc, self.wishCoin):addDialogStep(
    "Dimension of Disaster.",
    "Skip it.",
    "Who's Zemouregal?",
    "Dimintheis drove him out of Varrock.",
    "The Ritual of the Mahjarrat.",
    "I fought him in Guthix's chamber.",
    "The Empyrean Citadel.",
    "Zamorak's heist."
  )
  self.talkToZemouregal = NpcStep:new(self, "Talk to the Image of Zemouregal.", zemouregal, zemouregalLoc)
    :addDialogStep("Get to the point.")
  self.finishDimension = NpcStep:new(
    self,
    "Talk to Aris in her tent to finish Dimension of Disaster. Talk, not complete. Otherwise you won't get the rewards correctly.",
    aris,
    arisLoc
  ):addDialogStep("Dimension of Disaster.")
  self.talkToArisReplay = NpcStep:new(self, "Talk to Aris in her tent to reset Dimension of Disaster.", aris, arisLoc)
    :addDialogStep("Dimension of Disaster.", "Replay Dimension of Disaster")

  self.investigateCoin =
    DetailedStep:new(self, "Investigate the coin in your backpack.", nil, self.coinToFlip:setHighlightInInventory(true))
  self.clickFlip = WidgetStep:new(self, "Click Flip.", flipButton, "static")
  self.confirmReplay = NewVarrock.confirmStep(self, "Click OK to reset Dimension of Disaster.")

  self.makeWish = LocStep
    :new(self, "Use the double-headed coin on one of the fountains in Varrock Square.", fountain, fountainLoc, self.wishCoin)
    :addIcon(id.Obj.Q200_WISH_COIN)

  self.flipTheCoin = ConditionalStep:new(self, self.investigateCoin, "Investigate the coin and flip it.")
    :addStep(self.coinWindowOpen, self.clickFlip)
  self.enterNewVarrock = NewVarrock.enterStep(self)
  self.goToZemouregal = ConditionalStep:new(self, self.enterNewVarrock, "Talk to the Image of Zemouregal.")
    :addStep(self.inNewVarrock, self.talkToZemouregal)
  self.resetDimension = ConditionalStep:new(self, self.talkToArisReplay, "Reset Dimension of Disaster with Aris.")
    :addStep(self.confirmOpen, self.confirmReplay)
end

function CoinOfTheRealm:loadSteps()
  local steps = {}
  steps[0] = self.startQuest
  steps[5] = self.startQuest
  steps[10] = self.flipTheCoin
  steps[15] = self.showArisCoin
  steps[20] = self.makeWish
  steps[25] = self.enterNewVarrock
  steps[30] = self.enterNewVarrock
  steps[35] = self.goToZemouregal
  steps[45] = self.finishDimension

  return steps
end

function CoinOfTheRealm:getRequiredItems() return self.itemReqs end

function CoinOfTheRealm:getSkillRequirements() return self.skillReqs end

function CoinOfTheRealm:getSections()
  return {
    Section:new("Getting started", { self.startQuest, self.flipTheCoin, self.showArisCoin }),
    Section:new("New Varrock", { self.makeWish, self.enterNewVarrock, self.goToZemouregal }),
    Section:new("Finishing up", { self.finishDimension, self.resetDimension }),
  }
end

function CoinOfTheRealm:getRewards()
  return {
    Reward:questPoints(1),
    Reward:new("Access to New Varrock and the Dimension of Disaster subquests"),
    Reward:item("Zemomarks", 10, id.Obj.Q200_ZEMOMARK),
  }
end

--'replay' leads to next subquest
function CoinOfTheRealm:getReplayAction()
  if self._currentVarValue == 40 then return "Next subquest: Shield of Arrav" end
  return "Replay Dimension of Disaster"
end
function CoinOfTheRealm:startReplay()
  if self._currentVarValue == 40 then
    UI.onSelectHelper("quest", "Dimension of Disaster: Shield of Arrav")
  else
    self._replayRequested = true
    self:activateTopStep()
  end
end
function CoinOfTheRealm:isComplete()
  if self._currentVarValue == 45 or self._replayRequested then return false end
  return QuestHelper.isComplete(self)
end
function CoinOfTheRealm:resolveTopStep()
  if self._replayRequested then return self.resetDimension end
  if self._currentVarValue == 45 then return self.steps[45] end
  return QuestHelper.resolveTopStep(self)
end
function CoinOfTheRealm:syncToVar()
  self._replayRequested = nil
  QuestHelper.syncToVar(self)
end

return CoinOfTheRealm
