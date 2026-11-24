local CombatRequirement = require("src/requirements/combat")
local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local FreeInventorySlotRequirement = require("src/requirements/freeinvslot")
local GroundItemRequirement = require("src/requirements/grounditem")
local ItemRequirement = require("src/requirements/item")
local LocRequirement = require("src/requirements/loc")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")
local QuestHelper = require("src/core/helpers/quest")
local QuestRequirement = require("src/requirements/quest")
local Requirement = require("src/requirements/requirement")
local Reward = require("src/rewards")
local ScaryOutfitRequirement = require("quests/field-of-screams/scary-outfit-requirement")
local Section = require("src/section")
local SkillRequirement = require("src/requirements/skill")
local VarRequirement = require("src/requirements/var")
local WidgetTextRequirement = require("src/requirements/widgettext")
local ZoneRequirement = require("src/requirements/zone")

local C = CoordGrid.new
local wp = Coords.worldPoint
local Zone = Coords.Zone

local HARVEST_HOLLOW = wp(608, 1705, 0)

local VARROCK = wp(3153, 3414, 0)

local FALADOR_LEVEL0 = wp(2986, 3343, 0)
local FALADOR_LEVEL1 = wp(2986, 3343, 1)
local FALADOR_LEVEL2 = wp(2986, 3343, 2)

local LUMBRIDGE_LEVEL0 = wp(3211, 3219, 0)
local LUMBRIDGE_LEVEL1 = wp(3211, 3219, 1)
local LUMBRIDGE_LEVEL2 = wp(3211, 3219, 2)

local HORSEMEN = {
  [1] = { name = "Death", id = id.NPC.QUEST_HALLOWEEN24_HOST_DEATH },
  [2] = { name = "War", id = id.NPC.QUEST_HALLOWEEN24_HOST_WAR },
  [3] = { name = "Famine", id = id.NPC.QUEST_HALLOWEEN24_HOST_FAMINE },
  [4] = { name = "Pestilence", id = id.NPC.QUEST_HALLOWEEN24_HOST_PESTILENCE },
  [5] = { name = "Frank", id = id.NPC.QUEST_HALLOWEEN24_HOST_FRANK },
}

---@class QuestHalloween24: QuestHelper
local QuestHalloween24 = QuestHelper:new("Field of Screams", "QUEST_HALLOWEEN24")

function QuestHalloween24:setupZones()
  self.harvestHollowZone = Zone:new(C(0, 7, 25, 12, 13), C(0, 12, 28, 58, 58))
  self.faladorCastleLevel0Zone = Zone:new(wp(2953, 3328, 0), wp(2999, 3353, 0))
  self.faladorCastleLevel1Zone = Zone:new(wp(2953, 3328, 1), wp(2999, 3353, 1))
  self.faladorCastleLevel2Zone = Zone:new(wp(2953, 3328, 2), wp(2999, 3353, 2))

  self.lumbridgeCastleLevel0Zone = Zone:new(wp(3203, 3206, 0), wp(3217, 3231, 0))
  self.lumbridgeCastleLevel1Zone = Zone:new(wp(3203, 3206, 1), wp(3217, 3231, 1))
  self.lumbridgeCastleLevel2Zone = Zone:new(wp(3203, 3206, 2), wp(3217, 3231, 2))
end

function QuestHalloween24:setupRequirements()
  self.horsemanChosen = VarRequirement:new("HALLOWEEN24_TEAM", 0, "~=")
  self:updateChosenHorseman()

  self.scaryOutfit = ScaryOutfitRequirement:new()
  self.zombieOutfitCoins = ItemRequirement:new("Coins", id.Obj.COINS, 3000):includeMoneyPouch()
  self.scaryOutfitOrCoins = Logic.OR(
    "Four pieces of a scary outfit equipped. You can buy the zombie outfit for 3,000 coins.",
    self.scaryOutfit,
    self.zombieOutfitCoins
  )
  self.scaryOutfitOrCoins.note =
    "Scary cosmetic overrides count. Buy the zombie mask, trousers, gloves and boots from Iffie in Varrock for 3,000 coins."
  self.itemReqs = { self.scaryOutfitOrCoins }

  self.hasMazeCompleted =
    VarRequirement:new("HALLOWEEN_HUB_GAUNTLET_MAZE_KILL_COUNT", 1, ">=", "VarPlayer", "Complete the Maize Maze at least once.")
  self.genReqs = { self.hasMazeCompleted }

  self.freeSlot = FreeInventorySlotRequirement:new(1)

  self.inFaladorCastleLevel0Zone = ZoneRequirement:new(self.faladorCastleLevel0Zone)
  self.inFaladorCastleLevel1Zone = ZoneRequirement:new(self.faladorCastleLevel1Zone)
  self.inFaladorCastleLevel2Zone = ZoneRequirement:new(self.faladorCastleLevel2Zone)

  self.inLumbridgeCastleLevel0Zone = ZoneRequirement:new(self.lumbridgeCastleLevel0Zone)
  self.inLumbridgeCastleLevel1Zone = ZoneRequirement:new(self.lumbridgeCastleLevel1Zone)
  self.inLumbridgeCastleLevel2Zone = ZoneRequirement:new(self.lumbridgeCastleLevel2Zone)
end

function QuestHalloween24:getWatchedRequirements() return { self.horsemanChosen } end

function QuestHalloween24:updateChosenHorseman()
  local value = self.horsemanChosen.value
  self._lastHorsemanTeam = value
  local horseman = HORSEMEN[value]
  self.horsemanId = horseman and horseman.id or false
  self.horsemanName = horseman and horseman.name or "your chosen Horseman"
end

function QuestHalloween24:updateHorsemanSteps()
  local name = self.horsemanName
  for _, step in ipairs({ self.checkOutfit, self.returnToHorseman, self.returnToHorsemanAgain }) do
    step.npcIds = self.horsemanId and { self.horsemanId } or {}
  end
  self.checkOutfit:setText("Speak to " .. name .. ", and have him check your outfit.")
  self.returnToHorseman:setText("Return to " .. name .. " in Harvest Hollow.")
  self.returnToHorsemanAgain:setText("Return to " .. name .. " in Harvest Hollow.")
end

function QuestHalloween24:tick()
  if self.horsemanChosen.value ~= self._lastHorsemanTeam then
    self:updateChosenHorseman()
    self:updateHorsemanSteps()
  end
  QuestHelper.tick(self)
end

function QuestHalloween24:getCombatRequirements() return {} end

function QuestHalloween24:getRequiredItems() return self.itemReqs end

function QuestHalloween24:getGeneralRequirements() return self.genReqs end

function QuestHalloween24:setupSteps()
  self.startQuest = NpcStep:new(self, "Go to Harvest Hollow and talk to Death, Famine, Frank, Pestilence, or War", {
    id.NPC.QUEST_HALLOWEEN24_HOST_DEATH,
    id.NPC.QUEST_HALLOWEEN24_HOST_FAMINE,
    id.NPC.QUEST_HALLOWEEN24_HOST_FRANK,
    id.NPC.QUEST_HALLOWEEN24_HOST_PESTILENCE,
    id.NPC.QUEST_HALLOWEEN24_HOST_WAR,
  }, HARVEST_HOLLOW):addDialogStep("Accept quest")

  self.buyEquipOutfit = NpcStep:new(
    self,
    "Equip your scary outfit, or go buy the zombie mask, trousers, gloves, and boots from Iffie in Thessalia's shop in Varrock for 3,000 coins if you don't have one, then equip it.",
    id.NPC.VARROCK_GRANNY_1,
    wp(3204, 3419, 0)
  )

  self.buyEquipOutfitStartQuest = ConditionalStep:new(self, self.buyEquipOutfit):addStep(self.scaryOutfit, self.startQuest)

  self.chooseHorseman = NpcStep:new(self, "Speak to one of The Horsemen again, the one you speak to will determine the rewarded outfit.", {
    id.NPC.QUEST_HALLOWEEN24_HOST_DEATH,
    id.NPC.QUEST_HALLOWEEN24_HOST_FAMINE,
    id.NPC.QUEST_HALLOWEEN24_HOST_FRANK,
    id.NPC.QUEST_HALLOWEEN24_HOST_PESTILENCE,
    id.NPC.QUEST_HALLOWEEN24_HOST_WAR,
  }, HARVEST_HOLLOW):addDialogStep("Yes.")

  self.buyEquipOutfitChooseHorseman = ConditionalStep:new(self, self.buyEquipOutfit):addStep(self.scaryOutfit, self.chooseHorseman)

  self.checkOutfit = NpcStep:new(
    self,
    "Speak to " .. (self.horsemanName or "your chosen Horseman") .. ", and have him check your outfit.",
    self.horsemanId,
    HARVEST_HOLLOW
  ):addDialogStep("Can you check my outfit?")

  -- Gertrude
  self.varrockClanRep = NpcStep:new(
    self,
    "Speak to the Clan representative outside Gertrude's house just west of Varrock",
    id.NPC.QUEST_HALLOWEEN24_CLAN_REP_VARROCK,
    VARROCK
  )

  self.gertrude = NpcStep:new(self, "Talk to Gertrude", id.NPC.GERTRUDE, VARROCK)

  self.varrockClanRepAgain =
    NpcStep:new(self, "Return to the Clan Representative outside Gertrude's house.", id.NPC.QUEST_HALLOWEEN24_CLAN_REP_VARROCK, VARROCK)

  -- Ambassador Spanfipple
  self.faladorEastGoUpToLevel1 =
    LocStep
      :new(self, "Go up the eastern ladder of Falador Castle to get to the 2nd floor.", id.Loc.FAI_FALADOR_CASTLE_LADDER_UP, FALADOR_LEVEL0)
      :addCoords(wp(2994, 3341, 0))

  self.faladorWestGoUpToLevel1 = LocStep:new(
    self,
    "Go up the western stairs of Falador Castle to get to the 2nd floor.",
    id.Loc.FAI_FALADOR_CASTLE_SPIRALSTAIRS,
    FALADOR_LEVEL0
  ):addCoords(wp(2954, 3338, 0))

  self.faladorWestGoUpToLevel2 =
    LocStep:new(self, "Go up the western stairs to get to the 3rd floor.", id.Loc.FAI_FALADOR_CASTLE_SPIRALSTAIRS, FALADOR_LEVEL1)
      :addCoords(wp(2960, 3338, 1))

  self.faladorNorthLadderGoDownToLevel1 =
    LocStep:new(self, "Go down the North-east ladder to the 2nd floor.", id.Loc.FAI_FALADOR_CASTLE_LADDERTOP, FALADOR_LEVEL2)
      :addCoords(wp(2983, 3352, 2))

  self.faladorNorthLadderGoDownToLevel0 =
    LocStep:new(self, "Go down the North-east ladder to the 1st floor.", id.Loc.FAI_FALADOR_CASTLE_LADDERTOP, FALADOR_LEVEL1)

  self.faladorClanRep = NpcStep:new(
    self,
    "Speak to the clan representative on the 2nd floor of the east side of the Falador Castle.",
    id.NPC.QUEST_HALLOWEEN24_CLAN_REP_FALADOR,
    FALADOR_LEVEL1
  )

  self.faladorClanRep:addSubSteps(self.faladorEastGoUpToLevel1)

  self.findFaladorClanRep = ConditionalStep:new(self, self.faladorClanRep)
    :addStep(Logic.NOT(self.inFaladorCastleLevel1Zone), self.faladorEastGoUpToLevel1)
    :setOverviewStep(self.faladorClanRep)

  self.spanfipple = NpcStep:new(self, "Speak to Ambassador Spanfipple", id.NPC.ALUFT_GNOME_DIPLOMAT_FALADOR, FALADOR_LEVEL1)

  self.suitOfArmor1 = NpcStep:exact(
    self,
    "Investigate the talkative suit of armor on the 2nd floor of Falador Castle",
    id.NPC.QUEST_HALLOWEEN24_SUIT_OF_ARMOUR_NOISY,
    FALADOR_LEVEL1
  )

  self.suitOfArmor2 = NpcStep:exact(
    self,
    "Investigate the talkative suit of armor on the 3rd floor of Falador Castle.",
    id.NPC.QUEST_HALLOWEEN24_SUIT_OF_ARMOUR_NOISY,
    FALADOR_LEVEL2
  )

  self.suitOfArmor2:addSubSteps(self.faladorWestGoUpToLevel1, self.faladorWestGoUpToLevel2)

  self.findSuitOfArmor2 = ConditionalStep:new(self, self.faladorWestGoUpToLevel1)
    :addStep(self.inFaladorCastleLevel1Zone, self.faladorWestGoUpToLevel2)
    :addStep(self.inFaladorCastleLevel2Zone, self.suitOfArmor2)

  self.suitOfArmor3 = NpcStep:exact(
    self,
    "Investigate the talkative suit of armor on the 1st floor of Falador Castle.",
    id.NPC.QUEST_HALLOWEEN24_SUIT_OF_ARMOUR_NOISY,
    FALADOR_LEVEL2
  ):addDialogStep("Trick.")

  self.suitOfArmor3:addSubSteps(self.faladorNorthLadderGoDownToLevel1, self.faladorNorthLadderGoDownToLevel0)

  self.findSuitOfArmor3 = ConditionalStep:new(self, self.suitOfArmor3)
    :addStep(self.inFaladorCastleLevel1Zone, self.faladorNorthLadderGoDownToLevel0)
    :addStep(self.inFaladorCastleLevel2Zone, self.faladorNorthLadderGoDownToLevel1)

  self.spanfipple2 = NpcStep:new(
    self,
    "Speak to Ambassador Spanfipple on the 2nd floor of Falador Castle",
    id.NPC.ALUFT_GNOME_DIPLOMAT_FALADOR,
    FALADOR_LEVEL1
  )

  self.spanfipple2:addSubSteps(self.faladorEastGoUpToLevel1)

  self.findSpanfipple2 = ConditionalStep:new(self, self.spanfipple2)
    :addStep(Logic.NOT(self.inFaladorCastleLevel1Zone), self.faladorEastGoUpToLevel1)
    :setOverviewStep(self.spanfipple2)

  self.faladorClanRep2 = NpcStep:new(
    self,
    "Return to the clan representative on the 2nd floor of the east side of the Falador Castle.",
    id.NPC.QUEST_HALLOWEEN24_CLAN_REP_FALADOR,
    FALADOR_LEVEL1
  )

  self.faladorClanRep2:addSubSteps(self.faladorEastGoUpToLevel1)

  self.findFaladorClanRep2 = ConditionalStep:new(self, self.faladorClanRep2)
    :addStep(Logic.NOT(self.inFaladorCastleLevel1Zone), self.faladorEastGoUpToLevel1)
    :setOverviewStep(self.faladorClanRep2)

  -- Duke Horacio
  self.lumbridgeGoUpToLevel1 =
    LocStep:new(self, "Go up the stairs to the 2nd floor of Lumbridge Castle.", id.Loc.FAI_LUMBRIDGE_SPIRAL_STAIRS_BOTTOM, LUMBRIDGE_LEVEL0)
      :addCoords(wp(3204, 3207, 0))
  self.lumbridgeGoUpToLevel2 =
    LocStep:new(self, "Go up the stairs to the 3rd floor of Lumbridge Castle.", id.Loc.FAI_LUMBRIDGE_SPIRAL_STAIRS_MIDDLE, LUMBRIDGE_LEVEL1)
      :addDialogStep("Go up the stairs.")
      :addCoords(wp(3204, 3207, 1))
  self.lumbridgeGoDownToLevel1 =
    LocStep:new(self, "Go down the stairs to the 2nd floor of Lumbridge Castle.", id.Loc.FAI_LUMBRIDGE_SPIRAL_STAIRS_TOP, LUMBRIDGE_LEVEL0)
      :addCoords(wp(3204, 3207, 2))
  self.lumbridgeGoDownToLevel0 =
    LocStep
      :new(self, "Go down the stairs to the 1st floor of Lumbridge Castle.", id.Loc.FAI_LUMBRIDGE_SPIRAL_STAIRS_MIDDLE, LUMBRIDGE_LEVEL0)
      :addDialogStep("Go down the stairs.")
      :addCoords(wp(3204, 3207, 1))

  self.lumbridgeClanRep = NpcStep:new(
    self,
    "Speak to the Clan representative on the 2nd floor of Lumbridge Castle.",
    id.NPC.QUEST_HALLOWEEN24_CLAN_REP_LUMBRIDGE,
    LUMBRIDGE_LEVEL1
  )

  self.findLumbridgeClanRep = ConditionalStep:new(self, self.lumbridgeClanRep)
    :addStep(self.inLumbridgeCastleLevel2Zone, self.lumbridgeGoDownToLevel1)
    :addStep(Logic.NOT(self.inLumbridgeCastleLevel1Zone), self.lumbridgeGoUpToLevel1)
    :setOverviewStep(self.lumbridgeClanRep)

  self.lumbridgeReadDiary = LocStep:new(self, "Read the Duke's diary in his room", id.Loc.QUEST_HALLOWEEN24_DREAM_DIARY, LUMBRIDGE_LEVEL1)

  self.lumbridgeCook = NpcStep:new(self, "Talk to the cook in the Lumbridge Castle's kitchen.", id.NPC.COOK, LUMBRIDGE_LEVEL0)

  self.findLumbridgeCook = ConditionalStep:new(self, self.lumbridgeCook)
    :addStep(self.inLumbridgeCastleLevel2Zone, self.lumbridgeGoDownToLevel1)
    :addStep(self.inLumbridgeCastleLevel1Zone, self.lumbridgeGoDownToLevel0)
    :setOverviewStep(self.lumbridgeCook)

  self.talkToExaminer = NpcStep:new(self, "Speak to any examiner in The Dig Site's Exam Centre", id.NPC.EXAMINER, wp(3361, 3347, 0))
    :addDialogStep("Yes.", "4.", "False.", "Chromatic, ferrous, and gemstone.", "Black.", "Dragonstones.")

  self.lumbridgeCook2 = NpcStep:new(self, "Return to the cook in the Lumbridge Castle's kitchen.", id.NPC.COOK, LUMBRIDGE_LEVEL0)

  self.horacio =
    NpcStep:new(self, "Speak to Duke Horacio on the 2nd floor of the Lumbridge Castle.", id.NPC.DUKE_OF_LUMBRIDGE, LUMBRIDGE_LEVEL1)

  self.findHoracio = ConditionalStep:new(self, self.horacio)
    :addStep(self.inLumbridgeCastleLevel2Zone, self.lumbridgeGoDownToLevel1)
    :addStep(Logic.NOT(self.inLumbridgeCastleLevel1Zone), self.lumbridgeGoUpToLevel1)
    :setOverviewStep(self.horacio)

  self.lumbridgeClanRep2 = NpcStep:new(
    self,
    "Return to the Clan representative on the 2nd floor of Lumbridge Castle.",
    id.NPC.QUEST_HALLOWEEN24_CLAN_REP_LUMBRIDGE,
    LUMBRIDGE_LEVEL1
  )

  -- Maize Maze
  self.returnToHorseman = NpcStep:new(
    self,
    "Return to " .. (self.horsemanName or "your chosen Horseman") .. " in Harvest Hollow.",
    self.horsemanId,
    HARVEST_HOLLOW
  )

  self.completeMaze = LocStep:new(self, "Complete the Maize maze if you haven't already.", id.Loc.HALLOWEEN_HUB_GAUNTLET_MAZE_ENTRANCE)
    :setVisibleWhen(Logic.NOT(self.hasMazeCompleted))
    :addDialogStep("Yes")

  self.returnToHorsemanAgain = NpcStep:new(
    self,
    "Return to " .. (self.horsemanName or "your chosen Horseman") .. " in Harvest Hollow.",
    self.horsemanId,
    HARVEST_HOLLOW
  )

  self.finishQuest = ConditionalStep:new(self, self.completeMaze):addStep(self.hasMazeCompleted, self.returnToHorsemanAgain)
  self:updateHorsemanSteps()
end

function QuestHalloween24:loadSteps()
  local steps = {
    [0] = self.buyEquipOutfitStartQuest,
    [5] = self.buyEquipOutfitStartQuest,
    [10] = self.buyEquipOutfitChooseHorseman,
    [15] = self.checkOutfit,

    [20] = self.varrockClanRep,
    [25] = self.gertrude,
    [30] = self.varrockClanRepAgain,

    [35] = self.findFaladorClanRep,
    [40] = self.spanfipple,
    [41] = self.suitOfArmor1,
    [42] = self.findSuitOfArmor2,
    [43] = self.findSuitOfArmor3,
    [46] = self.findSpanfipple2,
    [50] = self.findFaladorClanRep2,

    [55] = self.findLumbridgeClanRep,
    [60] = self.lumbridgeReadDiary,
    [65] = self.findLumbridgeCook,
    [70] = self.talkToExaminer,
    [75] = self.talkToExaminer,
    [80] = self.lumbridgeCook2,
    [85] = self.findHoracio,
    [90] = self.lumbridgeClanRep2,

    [95] = self.returnToHorseman,
    [100] = self.finishQuest,
  }

  return steps
end

function QuestHalloween24:getSections()
  return {
    Section:new("Scary outfit", {
      self.buyEquipOutfit:setVisibleWhen(Logic.NOT(self.scaryOutfit)),
      self.startQuest,
    }),
    Section:new("Learning about Halloween plans", {
      self.chooseHorseman:setVisibleWhen(Logic.NOT(self.horsemanChosen)),
      self.checkOutfit:setVisibleWhen(self.horsemanChosen),
    }),
    Section:new("Gertrude", {
      self.varrockClanRep,
      self.gertrude,
      self.varrockClanRepAgain,
    }),
    Section:new("Ambassador Spanfipple", {
      self.faladorClanRep,
      self.spanfipple,
      self.suitOfArmor1,
      self.suitOfArmor2,
      self.suitOfArmor3,
      self.spanfipple2,
      self.faladorClanRep2,
    }),
    Section:new("Duke Horacio", {
      self.lumbridgeClanRep,
      self.lumbridgeReadDiary,
      self.lumbridgeCook,
      self.talkToExaminer,
      self.lumbridgeCook2,
      self.horacio,
      self.lumbridgeClanRep2,
    }, {
      self.freeSlot,
    }),
    Section:new("Maize Maze", {
      self.returnToHorseman,
      self.completeMaze,
      self.returnToHorsemanAgain,
    }),
  }
end

function QuestHalloween24:getRewards()
  return {
    Reward:new("The Horsemen's Uniform of chosen captain"),
    Reward:new("Horses the chicken pet, themed around chosen captain"),
    Reward:new("Title for chosen captain"),
    Reward:new("10,000 spooky tokens (capable of surpassing the soft cap of 150,000 spooky tokens)"),
    Reward:new("Emotes from the previous Halloween events (if not unlocked)"),
    Reward:new("Ability to hand in clan confections for further rewards"),
  }
end

return QuestHalloween24
