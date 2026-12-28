local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local DialogRequirement = require("src/requirements/dialog")
local FreeInvSlot = require("src/requirements/freeinvslot")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Lodestones = require("src/data/lodestones")
local Logic = require("src/requirements/logic")
local NpcStep = require("src/steps/npc")
local QuestHelper = require("src/core/helpers/quest")
local QuestRequirement = require("src/requirements/quest")
local Rewards = require("src/rewards")
local Section = require("src/section")
local SkillRequirement = require("src/requirements/skill")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")
local Zone = Coords.Zone
local wp = Coords.worldPoint

local QUEST = "WHATS_MINE_IS_YOURS_DORIC_TASK7"
local DORIC = wp(2958, 3438, 0)
local SANTIRI = wp(2828, 10229, 0)

---@class DoricsTaskVII: QuestHelper
local DoricsTaskVII = QuestHelper:new("Doric's Task VII (miniquest)", QUEST)

function DoricsTaskVII:setupZones()
  self.keldagrim = {
    Zone:new(wp(2816, 10176, 0), wp(2943, 10262, 0)),
    Zone:new(wp(2898, 10140, 0), wp(2943, 10175, 0)),
  }
  self.upperFloors = {
    Zone:new(wp(2816, 10140, 1), wp(2943, 10262, 1)),
    Zone:new(wp(2816, 10140, 2), wp(2943, 10262, 2)),
  }
  self.firstCave = Zone:new(wp(2754, 10118, 0), wp(2793, 10190, 0))
  self.boatCave = Zone:new(wp(2794, 10114, 0), wp(2897, 10175, 0))
  self.grandExchange = Zone:new(wp(3110, 3440, 0), wp(3205, 3530, 0))
  self.headquarters = Zone:new(wp(2820, 10202, 1), wp(2837, 10218, 1))
end

function DoricsTaskVII:setupRequirements()
  self.warhammer = ItemRequirement:new("Black guard warhammer", id.Obj.PNR_WARHAMMER_NORMAL)
  self.cracked = ItemRequirement:new("Black guard warhammer (cracked)", id.Obj.PNR_WARHAMMER_CRACKED)
  self.crushed = ItemRequirement:new("Black guard warhammer (crushed)", id.Obj.PNR_WARHAMMER_CRUSHED)
  self.rusty = ItemRequirement:new("Black guard warhammer (rusty)", id.Obj.PNR_WARHAMMER_RUSTY)
  self.anyWarhammer = Logic.OR(self.warhammer, self.cracked, self.crushed, self.rusty)
  self.freeSlot = FreeInvSlot:new(1)
  self.luckOfTheDwarves = ItemRequirement:new("Luck of the Dwarves", { id.Obj.LUCKY_RING_DWARVES, id.Obj.MOB_LUCKY_RING_DWARVES })
    :setHighlightInInventory()
    :setRightClick()
  self.ringOfFortune =
    ItemRequirement:new("Ring of Fortune", { id.Obj.LUCKY_ONYX_RING, id.Obj.MOB_LUCKY_ONYX_RING }):setHighlightInInventory():setRightClick()

  self.upstairs = ZoneRequirement:new(self.upperFloors)
  self.inKeldagrim = Logic.OR(ZoneRequirement:new(self.keldagrim), self.upstairs)
  self.inFirstCave = ZoneRequirement:new(self.firstCave)
  self.inBoatCave = ZoneRequirement:new(self.boatCave)
  self.inHeadquarters = ZoneRequirement:new(self.headquarters)
  self.atGrandExchange = ZoneRequirement:new(self.grandExchange)
  -- the ring offers Keldagrim from 5
  self.beenToKeldagrim = VarRequirement:new("GIANTDWARF_QUEST", 5, ">=")

  -- the value stays 1 after this talk
  self.heardSantiri = Logic.OR(
    ItemRequirement:new("Task list", id.Obj.PNR_TASK_LIST),
    self:remember("heardSantiri", DialogRequirement:new("Take this note to remind you"))
  )
  self.crackedShown = Logic.OR(
    VarRequirement:new("PNR_SANTIRI_TASK", 3, ">="),
    self:remember("crackedShown", DialogRequirement:message("You show Santiri the cracked warhammer"))
  )
  self.crushedShown = Logic.OR(
    VarRequirement:new("PNR_SANTIRI_TASK", 5, ">="),
    self:remember("crushedShown", DialogRequirement:message("You show Santiri the crushed warhammer"))
  )
  self.askedLibrarian = Logic.OR(
    VarRequirement:new("PNR_SANTIRI_TASK", 4, ">="),
    self:remember("askedLibrarian", DialogRequirement:new("see what I can find out"))
  )
  self.askedStonemason = self:remember("askedStonemason", DialogRequirement:new("my stone crusher over there"))

  self.skillReqs = { SkillRequirement:new(SkillType.SMITHING, 65) }
  self.generalReqs = { QuestRequirement:new("WHATS_MINE_IS_YOURS_DORIC_TASK6", "Doric's Task VI (miniquest)") }
end

function DoricsTaskVII:setupSteps()
  self.talkToDoric = NpcStep:new(self, "Talk to Doric in his hut north of Falador.", id.NPC.DORIC, DORIC)
    :addDialogStep("Do you have any more Smithing tasks for me?")
    :addDialogStep("Accept Quest")
    :addTele()

  -- Getting to Keldagrim
  self.rubToKeldagrim = DetailedStep:new(
    self,
    "Right-click your Luck of the Dwarves, choose Rub and then Keldagrim. If you're wearing it, right-click it in your worn equipment.",
    nil,
    self.luckOfTheDwarves
  ):addDialogStep("Keldagrim")
  self.rubToExchange = DetailedStep:new(
    self,
    "Right-click your Ring of Fortune, choose Rub and then Grand Exchange. If you're wearing it, right-click it in your worn equipment.",
    nil,
    self.ringOfFortune
  ):addDialogStep("Grand Exchange")
  self.useTrapdoor = LocStep:new(
    self,
    "Right-click the Keldagrim trapdoor in the north-west of the Grand Exchange and choose Quick-travel.",
    id.Loc.EXCHANGE_TRAPDOOR,
    wp(3141, 3507, 0)
  )
    :setRightClick()
    :addTele(Lodestones.Varrock)
  self.enterTunnel = LocStep
    :new(
      self,
      "Go to Keldagrim through the tunnel east of Rellekka. After this first visit you can use the Grand Exchange trapdoor or a Luck of the Dwarves instead.",
      id.Loc.TROLLROMANCE_STRONGHOLD_EXIT_TUNNEL,
      wp(2731, 3712, 0)
    )
    :addTele()
  self.enterCave = LocStep:new(self, "Go through the cave entrance to the river.", id.Loc.DWARF_CAVEWALL_TUNNEL, wp(2781, 10161, 0))
  self.takeBoat = NpcStep:new(
    self,
    "Have the Dwarven Boatman take you to Keldagrim.",
    { id.NPC.DWARF_CITY_BOATMAN_MINES, id.NPC.DWARF_CITY_BOATMAN_1OP },
    wp(2842, 10129, 0)
  )
    :addDialogStep("please")
    :addDialogStep("Yes")
  self.goToKeldagrim = ConditionalStep:new(self, self.useTrapdoor, "Go to Keldagrim.")
    :addStep(self.inFirstCave, self.enterCave)
    :addStep(self.inBoatCave, self.takeBoat)
    :addStep(Logic.NOT(self.beenToKeldagrim), self.enterTunnel)
    :addStep(self.luckOfTheDwarves, self.rubToKeldagrim)
    :addStep(Logic.AND(self.ringOfFortune, Logic.NOT(self.atGrandExchange)), self.rubToExchange)

  -- The warhammer
  self.talkToSantiri = NpcStep
    :new(
      self,
      "Talk to Santiri in the weapon shop in north-west Keldagrim. If he brings up other work first, finish that chat and talk to him again.",
      id.NPC.DWARF_CITY_SHOP_WEAPONS,
      SANTIRI
    )
    :addDialogStep("Doric sent me here to make your dreams come true.")
    :addDialogStep("I'll ask him for it now.")
  self.getWarhammer = NpcStep
    :new(
      self,
      "Talk to the Supreme Commander upstairs in the Black Guard headquarters, south of Santiri. He gives you a warhammer, and a new one if you lose it.",
      id.NPC.RA3_BISI_CHAIR,
      wp(2827, 10209, 1),
      self.freeSlot
    )
    :addDialogStep("I must go now.")
  self.climbToCommander = LocStep:new(
    self,
    "Climb the stairs in the Black Guard headquarters, south of Santiri.",
    id.Loc.DWARF_KELDAGRIM_STAIRS_LOWER,
    wp(2828, 10215, 0),
    self.freeSlot
  )
  self.leaveCommander = LocStep:new(self, "Go back down the stairs.", id.Loc.DWARF_KELDAGRIM_STAIRS_UPPER, wp(2828, 10215, 1))
  self.goDown = DetailedStep:new(self, "Go back down to the street.")
  self.getWarhammer:addSubSteps(self.climbToCommander, self.leaveCommander, self.goDown)
  self.crackWarhammer = LocStep:new(
    self,
    "Use the black guard warhammer on the anvil south of the headquarters to crack it.",
    id.Loc.SMITHING_DWARVEN_ANVIL,
    wp(2828, 10201, 0),
    self.warhammer
  ):addIcon(id.Obj.PNR_WARHAMMER_NORMAL)
  self.showCracked = NpcStep:new(
    self,
    "Show Santiri the cracked warhammer. Don't skip this, he has to see it at every stage or you have to start over.",
    id.NPC.DWARF_CITY_SHOP_WEAPONS,
    SANTIRI,
    self.cracked
  ):addDialogStep("I have your warhammer.")

  self.askLibrarian = NpcStep:new(
    self,
    "Ask the Librarian about the warhammers, in the library east of Santiri's shop.",
    id.NPC.DWARF_CITY_LIBRARIAN,
    wp(2858, 10225, 0)
  )
    :addDialogStep("Can you tell me about first generation black warhammers?")
    :addDialogStep("Can you tell me about first-generation black warhammers?")
  self.askStonemason = NpcStep:new(
    self,
    "Ask the Stonemason about crushing warhammers, in the south of western Keldagrim.",
    id.NPC.POH_STONEMASON,
    wp(2849, 10184, 0)
  ):addDialogStep("Do you know anything about crushing warhammers?")
  self.crushWarhammer = LocStep:new(
    self,
    "Use the cracked warhammer on the stone crusher in the north-west corner of the Stonemason's shop.",
    id.Loc.POH_STONEMASONS_LOC_ITEM,
    wp(2846, 10186, 0),
    self.cracked
  ):addIcon(id.Obj.PNR_WARHAMMER_CRACKED)
  self.showCrushed = NpcStep:new(
    self,
    "Show Santiri the crushed warhammer before you do anything else with it.",
    id.NPC.DWARF_CITY_SHOP_WEAPONS,
    SANTIRI,
    self.crushed
  ):addDialogStep("I have your warhammer.")
  self.rustWarhammer = LocStep:new(
    self,
    "Use the crushed warhammer on the well in eastern Keldagrim to rust it.",
    id.Loc.DWARF_KELDAGRIM_WELL,
    wp(2897, 10219, 0),
    self.crushed
  ):addIcon(id.Obj.PNR_WARHAMMER_CRUSHED)
  self.showRusty = NpcStep
    :new(self, "Show Santiri the rusty warhammer to finish the task.", id.NPC.DWARF_CITY_SHOP_WEAPONS, SANTIRI, self.rusty)
    :addDialogStep("I have your warhammer.")

  local toCommander = ConditionalStep:new(self, self.climbToCommander):addStep(self.inHeadquarters, self.getWarhammer)
  local toSantiri = ConditionalStep:new(self, self.talkToSantiri)
    :addStep(self.inHeadquarters, self.getWarhammer)
    :addStep(self.heardSantiri, self.climbToCommander)

  local function workOnTheWarhammer(withoutOne)
    return ConditionalStep:new(self, withoutOne)
      :addStep(Logic.NOT(self.inKeldagrim), self.goToKeldagrim)
      :addStep(Logic.AND(self.inHeadquarters, self.anyWarhammer), self.leaveCommander)
      :addStep(Logic.AND(self.upstairs, Logic.NOT(self.inHeadquarters)), self.goDown)
      :addStep(self.rusty, self.showRusty)
      :addStep(Logic.AND(self.crushed, self.crushedShown), self.rustWarhammer)
      :addStep(self.crushed, self.showCrushed)
      :addStep(Logic.AND(self.cracked, self.crackedShown, self.askedStonemason), self.crushWarhammer)
      :addStep(Logic.AND(self.cracked, self.crackedShown, self.askedLibrarian), self.askStonemason)
      :addStep(Logic.AND(self.cracked, self.crackedShown), self.askLibrarian)
      :addStep(self.cracked, self.showCracked)
      :addStep(self.warhammer, self.crackWarhammer)
  end

  self.hearSantiriOut = workOnTheWarhammer(toSantiri)
  self.afterSantiri = workOnTheWarhammer(toCommander)
  self.crackAndShow = workOnTheWarhammer(toCommander)
  self.crushAndShow = workOnTheWarhammer(toCommander)
  self.rustAndShow = workOnTheWarhammer(toCommander)
end

function DoricsTaskVII:loadSteps()
  local steps = {}
  steps[0] = self.talkToDoric
  steps[1] = self.hearSantiriOut
  steps[2] = self.afterSantiri
  steps[3] = self.crackAndShow
  steps[4] = self.crushAndShow
  steps[5] = self.rustAndShow

  return steps
end

function DoricsTaskVII:getRecommendedItems() return { self.luckOfTheDwarves } end
function DoricsTaskVII:getSkillRequirements() return self.skillReqs end
function DoricsTaskVII:getGeneralRequirements() return self.generalReqs end

function DoricsTaskVII:getSections()
  return {
    Section:new("Santiri's order", { self.talkToDoric, self.goToKeldagrim, self.talkToSantiri }),
    Section:new("Cracked", { self.getWarhammer, self.crackWarhammer, self.showCracked }, { self.freeSlot }),
    Section:new("Crushed", { self.askLibrarian, self.askStonemason, self.crushWarhammer, self.showCrushed }),
    Section:new("Rusty", { self.rustWarhammer, self.showRusty }),
  }
end

function DoricsTaskVII:getRewards()
  return {
    Rewards:experience(SkillType.SMITHING, 12000),
    Rewards:new("36,000 charges on the Gofannon amulet"),
  }
end

return DoricsTaskVII
