--[[To reset:
!setvar MINIQUEST_EGWD_PRERELEASE_VAR_1 0
!setvar QUEST_SENNTISTEN_PERM1 0
!setvar MINIQUEST_DUEL_ARENA_REMOVAL_BASEVAR1 0
!setvar QUEST_EGW_FINALE_BASEVAR1 0
!setvar QUEST_ZAMORAK_PERM 0
!setvar MINIQUEST_AFTERMATH_BASEVAR1 0
]]

local ConditionalStep = require("src/steps/conditional")
local DetailedStep = require("src/steps/detailed")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")
local PuzzleWrapperStep = require("src/steps/puzzle_wrapper")
local WidgetStep = require("src/steps/widget")

local Combat = require("src/requirements/combat")
local Coords = require("src/coords")
local DistanceRequirement = require("src/requirements/distance")
local FreeInventorySlotRequirement = require("src/requirements/freeinvslot")
local ItemRequirement = require("src/requirements/item")
local Logic = require("src/requirements/logic")
local NpcRequirement = require("src/requirements/npc")
local QuestRequirement = require("src/requirements/quest")
local RegionRequirement = require("src/requirements/region")
local Requirement = require("src/requirements/requirement")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")

local QuestHelper = require("src/core/helpers/quest")
local RegionMap = require("src/game/regionmap")
local Reward = require("src/rewards")
local Section = require("src/section")
local UI = require("src/ui/main")

local wp = Coords.worldPoint
local Zone = Coords.Zone

local npc = {
  ali = {
    id = { id.NPC.MINIQUEST_EGWD_PRERELEASE_WAHISIETEL, id.NPC.MINIQUEST_EGWD_PRERELEASE_WAHISIETEL_PRESENT },
    loc = wp(3346, 3398, 0),
  },
  aliAndTrindy = {
    id = {
      id.NPC.MINIQUEST_EGWD_PRERELEASE_WAHISIETEL,
      id.NPC.MINIQUEST_EGWD_PRERELEASE_WAHISIETEL_PRESENT,
      id.NPC.MINIQUEST_EGWD_PRERELEASE_TRINDINE,
      id.NPC.MINIQUEST_EGWD_PRERELEASE_TRINDINE_DURING,
    },
    loc = wp(3346, 3398, 0),
  },
  aliAfterBattles = {
    id = {
      id.NPC.MINIQUEST_EGWD_PRERELEASE_WAHISIETEL,
      id.NPC.MINIQUEST_EGWD_PRERELEASE_WAHISIETEL_PRESENT,
      id.NPC.MINIQUEST_EGWD_PRERELEASE_TRINDINE,
      id.NPC.MINIQUEST_EGWD_PRERELEASE_TRINDINE_DURING,
    },
    loc = wp(3348, 3377, 0),
  },
  azzanadra = {
    id = { id.NPC.MINIQUEST_EGWD_PRERELEASE_AZZANADRA, id.NPC.MINIQUEST_EGWD_PRERELEASE_AZZANADRA_GOD_POST_QUEST },
    loc = wp(3349, 3375, 0),
  },
  hok = { id = id.NPC.TZHAAR2_HOK, loc = wp(4062, 5092, 1) },
  firstThaerisk = { id = id.NPC.MINIQUEST_EGWD_PRERELEASE_COMBAT_GUTHIX_THAERISK, loc = wp(3338, 3346, 0) },
  firstZilyana = { id = id.NPC.MINIQUEST_EGWD_PRERELEASE_COMBAT_TOWER_SARADOMIN_ZILYANA, loc = wp(3327, 3348, 0) },
  firstHelwyr = { id = id.NPC.MINIQUEST_EGWD_PRERELEASE_COMBAT_TOWER_SEREN_HELWYR, loc = wp(3326, 3339, 0) },
  secondHelwyr = { id = id.NPC.MINIQUEST_EGWD_PRERELEASE_COMBAT_TOWER_SEREN_HELWYR, loc = wp(3363, 3370, 0) },
  secondNex = { id = id.NPC.MINIQUEST_EGWD_PRERELEASE_COMBAT_ZAROS_NEX, loc = wp(3374, 3383, 0) },
  secondZilyana = { id = id.NPC.MINIQUEST_EGWD_PRERELEASE_COMBAT_TOWER_SARADOMIN_ZILYANA, loc = wp(3346, 3390, 0) },
  secondThaerisk = { id = id.NPC.MINIQUEST_EGWD_PRERELEASE_COMBAT_GUTHIX_THAERISK, loc = wp(3359, 3396, 0) },
  thirdHelwyr = { id = id.NPC.MINIQUEST_EGWD_PRERELEASE_COMBAT_TOWER_SEREN_HELWYR, loc = wp(3294, 3377, 0) },
  thirdZilyana = { id = id.NPC.MINIQUEST_EGWD_PRERELEASE_COMBAT_TOWER_SARADOMIN_ZILYANA, loc = wp(3300, 3343, 0) },
  thirdThaerisk = { id = id.NPC.MINIQUEST_EGWD_PRERELEASE_COMBAT_GUTHIX_THAERISK, loc = wp(3301, 3338, 0) },
  thirdNex = { id = id.NPC.MINIQUEST_EGWD_PRERELEASE_COMBAT_ZAROS_NEX, loc = wp(3297, 3332, 0) },
  thirdXil = { id = id.NPC.MINIQUEST_EGWD_PRERELEASE_COMBAT_TOKHAAR_XIL, loc = wp(3289, 3415, 0) },
  thirdMej = { id = id.NPC.MINIQUEST_EGWD_PRERELEASE_COMBAT_TOKHAAR_MEJ, loc = wp(3299, 3428, 0) },
  thirdHok = { id = id.NPC.MINIQUEST_EGWD_PRERELEASE_COMBAT_TOKHAAR_HOK, loc = wp(3287, 3448, 0) },
  fourthHelwyr = { id = id.NPC.MINIQUEST_EGWD_PRERELEASE_COMBAT_TOWER_SEREN_HELWYR, loc = wp(3302, 3355, 0) },
  fourthThaerisk = { id = id.NPC.MINIQUEST_EGWD_PRERELEASE_COMBAT_GUTHIX_THAERISK, loc = wp(3330, 3432, 0) },
  fourthNex = { id = id.NPC.MINIQUEST_EGWD_PRERELEASE_COMBAT_ZAROS_NEX, loc = wp(3299, 3369, 0) },
  fourthZilyana = { id = id.NPC.MINIQUEST_EGWD_PRERELEASE_COMBAT_TOWER_SARADOMIN_ZILYANA, loc = wp(3323, 3402, 0) },
  tokHaarAttackers = {
    id = {
      id.NPC.MINIQUEST_EGWD_PRERELEASE_COMBAT_TOKHAAR_MELEE,
      id.NPC.MINIQUEST_EGWD_PRERELEASE_COMBAT_TOKHAAR_MAGIC,
      id.NPC.MINIQUEST_EGWD_PRERELEASE_COMBAT_TOKHAAR_RANGED,
      id.NPC.MINIQUEST_EGWD_PRERELEASE_COMBAT_TOKHAAR_ELITE,
    },
    loc = wp(3330, 3395, 0),
  },
}

local loc = {
  cityEntrance = { id = id.Loc.TZHAAR_KARAMJA_ENTRANCE, loc = wp(2845, 3171, 0) },
  kilnEntrance = { id = id.Loc.TZHAAR2_CAVE_ENTRANCE_TO_NETWORK_FROM_CITY, loc = wp(4742, 5175, 0) },
  bankChest = { id = id.Loc.BANK_CHEST_OPEN, loc = wp(3362, 3358, 0) },
}

-- Was this ally in its zone the last time it was rendered? Forgotten once it stops being checked.
---@class AllyPlaced: Requirement
---@field allyId integer
---@field zone Zone
---@field private _placed boolean
---@field private _lastTick integer
local AllyPlaced = setmetatable({}, { __index = Requirement })
AllyPlaced.__index = AllyPlaced

function AllyPlaced:new(text, allyId, zone)
  local r = Requirement.new(self, text)
  r.allyId = allyId
  r.zone = zone
  r._placed = false
  r._lastTick = 0
  return r
end

function AllyPlaced:_check()
  if Requirement.tick() - self._lastTick > 1 then self._placed = false end
  self._lastTick = Requirement.tick()
  for _, ally in ipairs(NPCList.ByParentConfigID(self.allyId) or {}) do
    self._placed = self.zone:contains(RegionMap.toSource(ally.coordGrid))
  end
  return self._placed
end

---@class WaveOverlayOpen: Requirement
---@field componentId integer
---@field minHeight integer?
local WaveOverlayOpen = setmetatable({}, { __index = Requirement })
WaveOverlayOpen.__index = WaveOverlayOpen

function WaveOverlayOpen:new(text, componentId, minHeight)
  local r = Requirement.new(self, text)
  r.componentId = componentId
  r.minHeight = minHeight
  return r
end

function WaveOverlayOpen:_check()
  local window = ui.Interfaces:GetComponent(self.componentId)
  return window ~= nil and window.width > 0 and window.height > (self.minHeight or 0)
end

-- Lights only the allies that still have to be moved into the zone instead of all of them at once.
---@class PlaceStep: NpcStep
---@field allies { id: integer, start: CoordGrid, placed: AllyPlaced }[]
local PlaceStep = setmetatable({}, { __index = NpcStep })
PlaceStep.__index = PlaceStep

---@param helper Helper
---@param text string
---@param allies { id: integer, start: CoordGrid, placed: AllyPlaced }[]
---@param zone Zone
---@return PlaceStep
function PlaceStep:new(helper, text, allies, zone)
  local s = NpcStep.new(self, helper, text, nil, allies[1].start)
  s.allies = allies
  s:addHighlightZones(zone:showArrow())
  return s
end

function PlaceStep:getActiveStep()
  self.npcIds = {}
  for _, ally in ipairs(self.allies) do
    if not ally.placed:check() then
      if #self.npcIds == 0 then self:setWorldPoint(ally.start) end
      self.npcIds[#self.npcIds + 1] = ally.id
    end
  end
  return self
end

---@class EgwdPrerelease: QuestHelper
local EgwdPrerelease = QuestHelper:new("Battle of the Monolith", "EGWD_PRERELEASE")

function EgwdPrerelease:setupZones()
  self.tzhaarCity = Zone:new(wp(4544, 5056, 0), wp(4799, 5183, 0))
  self.kilnArea = Zone:new(wp(4032, 5056, 1), wp(4095, 5119, 1))
  self.firstBarricade = Zone:new(wp(3332, 3354, 0), wp(3339, 3358, 0))
  self.secondSouth = Zone:new(wp(3335, 3355, 0), wp(3337, 3357, 0))
  self.secondNorth = Zone:new(wp(3328, 3396, 0), wp(3331, 3399, 0))
  self.farmNorth = Zone:new(wp(3266, 3364, 0), wp(3268, 3365, 0))
  self.farmSouth = Zone:new(wp(3265, 3341, 0), wp(3267, 3344, 0))
  self.varrockGate = Zone:new(wp(3282, 3426, 0), wp(3286, 3430, 0))
  self.fourthSouth = Zone:new(wp(3331, 3351, 0), wp(3333, 3353, 0))
  self.fourthNorth = Zone:new(wp(3347, 3405, 0), wp(3349, 3407, 0))
  self.crossroads = Zone:new(wp(3286, 3429, 0), wp(3288, 3431, 0))
  self.northWestBarricade = Zone:new(wp(3338, 3392, 0), wp(3340, 3395, 0))
  self.pastCrossroads = Zone:new(wp(3295, 3391, 0), wp(3335, 3411, 0))
end

function EgwdPrerelease:setupRequirements()
  self.nearCampus = DistanceRequirement:new("Near the Archaeology Campus", npc.ali.loc, 60)
  self.nearTzhaar = DistanceRequirement:new("Near the TzHaar City entrance", loc.cityEntrance.loc, 40)
  self.inTzhaarCity = ZoneRequirement:new(self.tzhaarCity)
  self.inKilnArea = ZoneRequirement:new(self.kilnArea)
  self.atNorthWestBarricade = ZoneRequirement:new(self.northWestBarricade)
  self.inInstance = RegionRequirement:new()
  self.overlayOpen = WaveOverlayOpen:new("Wave overlay open", id.Component.NPC_SPAWNER_WAVE_OVERLAY__BESPOKE_WINDOW)
  self.startShown = WaveOverlayOpen:new("Start button shown", id.Component.NPC_SPAWNER_WAVE_OVERLAY__BESPOKE_WINDOW, 37)
  self.battleRunning = Logic.AND(self.inInstance, self.overlayOpen, Logic.NOT(self.startShown))

  self.firstThaeriskPlaced = AllyPlaced:new("Thaerisk placed", npc.firstThaerisk.id, self.firstBarricade)
  self.firstZilyanaPlaced = AllyPlaced:new("Zilyana placed", npc.firstZilyana.id, self.firstBarricade)
  self.firstHelwyrPlaced = AllyPlaced:new("Helwyr placed", npc.firstHelwyr.id, self.firstBarricade)
  self.firstPlaced = Logic.AND(self.firstThaeriskPlaced, self.firstZilyanaPlaced, self.firstHelwyrPlaced)

  self.secondHelwyrPlaced = AllyPlaced:new("Helwyr placed", npc.secondHelwyr.id, self.secondSouth)
  self.secondNexPlaced = AllyPlaced:new("Nex placed", npc.secondNex.id, self.secondSouth)
  self.secondZilyanaPlaced = AllyPlaced:new("Zilyana placed", npc.secondZilyana.id, self.secondNorth)
  self.secondThaeriskPlaced = AllyPlaced:new("Thaerisk placed", npc.secondThaerisk.id, self.secondNorth)
  self.secondSouthPlaced = Logic.AND(self.secondHelwyrPlaced, self.secondNexPlaced)
  self.secondNorthPlaced = Logic.AND(self.secondZilyanaPlaced, self.secondThaeriskPlaced)

  self.thirdHelwyrPlaced = AllyPlaced:new("Helwyr placed", npc.thirdHelwyr.id, self.farmNorth)
  self.thirdZilyanaPlaced = AllyPlaced:new("Zilyana placed", npc.thirdZilyana.id, self.farmNorth)
  self.thirdThaeriskPlaced = AllyPlaced:new("Thaerisk placed", npc.thirdThaerisk.id, self.farmSouth)
  self.thirdNexPlaced = AllyPlaced:new("Nex placed", npc.thirdNex.id, self.farmSouth)
  self.thirdXilPlaced = AllyPlaced:new("TokHaar-Xil placed", npc.thirdXil.id, self.varrockGate)
  self.thirdMejPlaced = AllyPlaced:new("TokHaar-Mej placed", npc.thirdMej.id, self.varrockGate)
  self.thirdHokPlaced = AllyPlaced:new("TokHaar-Hok placed", npc.thirdHok.id, self.varrockGate)
  self.farmNorthPlaced = Logic.AND(self.thirdHelwyrPlaced, self.thirdZilyanaPlaced)
  self.farmSouthPlaced = Logic.AND(self.thirdThaeriskPlaced, self.thirdNexPlaced)
  self.varrockGatePlaced = Logic.AND(self.thirdXilPlaced, self.thirdMejPlaced, self.thirdHokPlaced)

  self.fourthHelwyrPlaced = AllyPlaced:new("Helwyr placed", npc.fourthHelwyr.id, self.fourthSouth)
  self.fourthThaeriskPlaced = AllyPlaced:new("Thaerisk placed", npc.fourthThaerisk.id, self.crossroads)
  self.fourthNexPlaced = AllyPlaced:new("Nex placed", npc.fourthNex.id, self.crossroads)
  self.fourthZilyanaPlaced = AllyPlaced:new("Zilyana placed", npc.fourthZilyana.id, self.fourthNorth)
  self.crossroadsPlaced = Logic.AND(self.fourthThaeriskPlaced, self.fourthNexPlaced)
  self.tokHaarPastCrossroads = NpcRequirement:new("TokHaar past the crossroads", npc.tokHaarAttackers.id, self.pastCrossroads)

  self.archTutorialDone = VarRequirement:new("ARCH_TUTORIAL", 100, ">=")
  self.elderKilnDone = QuestRequirement:new("TZHAAR2", "The Elder Kiln")
  self.journal = ItemRequirement:new("Archaeology journal", id.Obj.ARCH_JOURNAL)
    :setHighlightInInventory()
    :hideConditioned(Logic.NOT(self.archTutorialDone))
  self.tokkulZo = ItemRequirement:new("TokKul-Zo (charged)", id.Obj.TZHAAR2_REWARD_RING)
    :setHighlightInInventory()
    :hideConditioned(Logic.NOT(self.elderKilnDone))
  self.farWithJournal = Logic.AND(self.journal, Logic.NOT(self.nearCampus))
  self.food = Requirement:new("Food")
  self.combatGear = Requirement:new("Combat gear")
  self.shardSlot = FreeInventorySlotRequirement:new(1)

  self.itemRecs = { self.journal, self.tokkulZo, self.combatGear, self.food }
end

function EgwdPrerelease:setupSteps()
  local function viaJournal(target, text)
    return ConditionalStep:new(self, target, text):addStep(self.farWithJournal, self.teleportWithJournal)
  end

  self.teleportWithJournal = DetailedStep:new(self, "Teleport with your Archaeology journal.", nil, self.journal)
  self.teleportToKiln = DetailedStep:new(self, "Use your TokKul-Zo to teleport to the Fight Kiln.", nil, self.tokkulZo)
    :addDialogStep("Fight Kiln")
  self.waitFirst = LocStep:new(
    self,
    "Wait for your allies to win the battle.<br><br>You can use the bank chest in the Exam Centre while you wait.",
    loc.bankChest.id,
    loc.bankChest.loc
  ):addCoords(loc.bankChest.loc)
  self.waitSecond = LocStep:new(
    self,
    "Wait for your allies to win the battle.<br><br>You can use the bank chest in the Exam Centre while you wait.",
    loc.bankChest.id,
    loc.bankChest.loc
  ):addCoords(loc.bankChest.loc)
  self.waitThird = LocStep:new(
    self,
    "Wait for your allies to win the battle.<br><br>You can use the bank chest in the Exam Centre while you wait.",
    loc.bankChest.id,
    loc.bankChest.loc
  ):addCoords(loc.bankChest.loc)
  self.standNorthWest = DetailedStep
    :new(self, "Stand by the north-west barricade in case any TokHaar get through.", self.northWestBarricade:centre())
    :addHighlightZones(self.northWestBarricade)
  self.goToNorthWest = DetailedStep:new(self, "Go to the north-west barricade.", self.northWestBarricade:centre())
    :addHighlightZones(self.northWestBarricade)

  self.acceptQuest =
    NpcStep
      :new(self, "Talk to Ali the Wise or Wizard Trindy north-east of the Archaeology Guild.", npc.aliAndTrindy.id, npc.aliAndTrindy.loc)
      :addDialogStep("Accept quest", "Yes.", "No.")
      :addRecommended(self.journal)
      :addTele()
  self.introScene = NpcStep:new(self, "Talk to Ali the Wise or Wizard Trindy.", npc.aliAndTrindy.id, npc.aliAndTrindy.loc)
    :addDialogStep("Yes.", "No.")
  self.beginFirst = NpcStep:new(self, "Talk to Ali the Wise to begin the first battle.", npc.ali.id, npc.ali.loc)
    :addDialogStep("Begin the first battle.")
    :addRecommended(self.journal)
    :addTele()
  self.talkAfterFirst = NpcStep:new(self, "Talk to Ali the Wise.", npc.ali.id, npc.ali.loc):addDialogStep("Yes.", "No.")
  self.zarosScene = NpcStep:new(self, "Talk to Ali the Wise.", npc.ali.id, npc.ali.loc):addDialogStep("Yes.", "No.")
  self.beginSecond =
    NpcStep:new(self, "Talk to Ali the Wise or Wizard Trindy to begin the second battle.", npc.aliAndTrindy.id, npc.aliAndTrindy.loc)
      :addDialogStep("Begin the second battle.")
      :addRecommended(self.journal)
      :addTele()
  self.askForHelp = NpcStep:new(self, "Talk to Ali the Wise or Wizard Trindy.", npc.aliAndTrindy.id, npc.aliAndTrindy.loc)
    :addDialogStep("The TokHaar?")
  self.talkToHok = NpcStep:new(self, "Talk to TokHaar-Hok.", npc.hok.id, npc.hok.loc)
  self.beginThird = NpcStep:new(self, "Talk to Ali the Wise north-east of the Archaeology Guild.", npc.ali.id, npc.ali.loc)
    :addDialogStep("Begin the third battle.", "Yes.", "No.")
    :addRecommended(self.journal)
    :addTele()
  self.tokHaarScene = NpcStep:new(self, "Talk to Ali the Wise.", npc.ali.id, npc.ali.loc):addDialogStep("Yes.", "No.")
  self.retryThird = NpcStep:new(self, "Talk to Ali the Wise to begin the third battle.", npc.ali.id, npc.ali.loc)
    :addDialogStep("Begin the third battle.")
    :addRecommended(self.journal)
    :addTele()
  self.talkAfterThird = NpcStep:new(self, "Talk to Ali the Wise.", npc.ali.id, npc.ali.loc)
    :addDialogStep("Yes.", "No.")
    :addRecommended(self.combatGear, self.food)
  self.azzanadraScene = NpcStep:new(self, "Talk to Ali the Wise.", npc.ali.id, npc.ali.loc):addDialogStep("Yes.", "No.")
  self.beginFourth = NpcStep:new(self, "Talk to Ali the Wise to begin the fourth battle.", npc.ali.id, npc.ali.loc)
    :addDialogStep("Begin the fourth battle.")
    :addRecommended(self.journal)
    :addTele()
  self.killTokHaar = NpcStep
    :new(self, "Kill the TokHaar heading for the north-west barricade.", npc.tokHaarAttackers.id, npc.tokHaarAttackers.loc)
    :setMaxRoamRange(30)
  self.talkAfterFourth = NpcStep:new(self, "Talk to Ali the Wise.", npc.ali.id, npc.ali.loc, self.shardSlot):addDialogStep("Yes.", "No.")
  self.restartRetreat = NpcStep:new(self, "Talk to Ali the Wise.", npc.ali.id, npc.ali.loc):addDialogStep("Yes.", "No.")
  self.watchRetreat = DetailedStep:new(self, "Watch the cutscene.")
  self.returnToAzzanadra = NpcStep:new(self, "Talk to Ali the Wise.", npc.ali.id, npc.ali.loc, self.shardSlot)
  self.talkToAzzanadra = NpcStep:new(self, "Talk to Azzanadra.", npc.azzanadra.id, npc.azzanadra.loc, self.shardSlot)
  self.leave = NpcStep:new(self, "Talk to Ali the Wise or Wizard Trindy to leave.", npc.aliAfterBattles.id, npc.aliAfterBattles.loc)
    :addDialogStep("Leave.", "Yes!", "Yes.", "No.")

  self.enterCity =
    LocStep:new(self, "Go into TzHaar City.", loc.cityEntrance.id, loc.cityEntrance.loc):addRecommended(self.tokkulZo):addTele()
  self.enterKiln = LocStep:parent(self, "Enter the Fight Kiln.", loc.kilnEntrance.id, loc.kilnEntrance.loc)
    :addDialogStep("The Battle of the Monolith.")

  self.pressStartFirst = WidgetStep:new(self, "Press Start.", { id.Component.NPC_SPAWNER_WAVE_OVERLAY__START_ENCOUNTER_BUTTON })
  self.pressStartSecond = WidgetStep:new(self, "Press Start.", { id.Component.NPC_SPAWNER_WAVE_OVERLAY__START_ENCOUNTER_BUTTON })
  self.pressStartThird = WidgetStep:new(self, "Press Start.", { id.Component.NPC_SPAWNER_WAVE_OVERLAY__START_ENCOUNTER_BUTTON })
  self.pressStartFourth = WidgetStep:new(self, "Press Start.", { id.Component.NPC_SPAWNER_WAVE_OVERLAY__START_ENCOUNTER_BUTTON })

  self.placeFirst = PlaceStep:new(self, "Move Thaerisk, Commander Zilyana and Helwyr south-west of the barricade.", {
    { id = npc.firstThaerisk.id, start = npc.firstThaerisk.loc, placed = self.firstThaeriskPlaced },
    { id = npc.firstZilyana.id, start = npc.firstZilyana.loc, placed = self.firstZilyanaPlaced },
    { id = npc.firstHelwyr.id, start = npc.firstHelwyr.loc, placed = self.firstHelwyrPlaced },
  }, self.firstBarricade):addDialogStep("Yes")
  self.placeSecondSouth = PlaceStep:new(self, "Move Helwyr and Nex next to the southern barricade.", {
    { id = npc.secondHelwyr.id, start = npc.secondHelwyr.loc, placed = self.secondHelwyrPlaced },
    { id = npc.secondNex.id, start = npc.secondNex.loc, placed = self.secondNexPlaced },
  }, self.secondSouth)
  self.placeSecondNorth = PlaceStep:new(self, "Move Commander Zilyana and Thaerisk next to the northern barricade.", {
    { id = npc.secondZilyana.id, start = npc.secondZilyana.loc, placed = self.secondZilyanaPlaced },
    { id = npc.secondThaerisk.id, start = npc.secondThaerisk.loc, placed = self.secondThaeriskPlaced },
  }, self.secondNorth)
  self.placeFarmSouth = PlaceStep:new(self, "Move Thaerisk and Nex south of the farm enclosure.", {
    { id = npc.thirdThaerisk.id, start = npc.thirdThaerisk.loc, placed = self.thirdThaeriskPlaced },
    { id = npc.thirdNex.id, start = npc.thirdNex.loc, placed = self.thirdNexPlaced },
  }, self.farmSouth)
  self.placeFarmNorth = PlaceStep:new(self, "Move Helwyr and Commander Zilyana north of the farm enclosure.", {
    { id = npc.thirdHelwyr.id, start = npc.thirdHelwyr.loc, placed = self.thirdHelwyrPlaced },
    { id = npc.thirdZilyana.id, start = npc.thirdZilyana.loc, placed = self.thirdZilyanaPlaced },
  }, self.farmNorth)
  self.placeVarrockGate = PlaceStep:new(self, "Move TokHaar-Xil, TokHaar-Mej and TokHaar-Hok to Varrock's east gate.", {
    { id = npc.thirdXil.id, start = npc.thirdXil.loc, placed = self.thirdXilPlaced },
    { id = npc.thirdMej.id, start = npc.thirdMej.loc, placed = self.thirdMejPlaced },
    { id = npc.thirdHok.id, start = npc.thirdHok.loc, placed = self.thirdHokPlaced },
  }, self.varrockGate)
  self.placeFourthSouth = PlaceStep:new(self, "Move Helwyr next to the southern barricade.", {
    { id = npc.fourthHelwyr.id, start = npc.fourthHelwyr.loc, placed = self.fourthHelwyrPlaced },
  }, self.fourthSouth)
  self.placeFourthNorth = PlaceStep:new(self, "Move Commander Zilyana next to the northern barricade.", {
    { id = npc.fourthZilyana.id, start = npc.fourthZilyana.loc, placed = self.fourthZilyanaPlaced },
  }, self.fourthNorth)
  self.placeCrossroads = PlaceStep:new(self, "Move Thaerisk and Nex to the crossroads at Varrock's east gate.", {
    { id = npc.fourthThaerisk.id, start = npc.fourthThaerisk.loc, placed = self.fourthThaeriskPlaced },
    { id = npc.fourthNex.id, start = npc.fourthNex.loc, placed = self.fourthNexPlaced },
  }, self.crossroads)

  self.startQuest = viaJournal(self.acceptQuest, "Talk to Ali the Wise or Wizard Trindy at the Archaeology Campus.")
  self.firstBattle = ConditionalStep:new(self, self.beginFirst, "Win the first battle.")
    :addStep(self.battleRunning, self.waitFirst)
    :addStep(
      self.inInstance,
      PuzzleWrapperStep:new(
        self,
        ConditionalStep:new(self, self.pressStartFirst, "Place your allies and press Start.")
          :addStep(Logic.NOT(self.firstPlaced), self.placeFirst),
        "Place your allies to defend the barricade, then press Start."
      )
    )
    :addStep(self.farWithJournal, self.teleportWithJournal)
  self.secondBattle = ConditionalStep:new(self, self.beginSecond, "Win the second battle.")
    :addStep(self.battleRunning, self.waitSecond)
    :addStep(
      self.inInstance,
      PuzzleWrapperStep:new(
        self,
        ConditionalStep:new(self, self.pressStartSecond, "Place your allies and press Start.")
          :addStep(Logic.NOT(self.secondSouthPlaced), self.placeSecondSouth)
          :addStep(Logic.NOT(self.secondNorthPlaced), self.placeSecondNorth),
        "Place your allies to defend the barricades, then press Start."
      )
    )
    :addStep(self.farWithJournal, self.teleportWithJournal)
  self.recruitTokHaar = ConditionalStep:new(self, self.enterCity, "Ask TokHaar-Hok at the Fight Kiln for help.")
    :addStep(self.inKilnArea, self.talkToHok)
    :addStep(self.inTzhaarCity, self.enterKiln)
    :addStep(Logic.AND(self.tokkulZo, Logic.NOT(self.nearTzhaar)), self.teleportToKiln)
  self.startThird = viaJournal(self.beginThird, "Go back to Ali the Wise and begin the third battle.")
  self.thirdBattle = ConditionalStep:new(self, self.retryThird, "Win the third battle.")
    :addStep(self.battleRunning, self.waitThird)
    :addStep(
      self.inInstance,
      PuzzleWrapperStep:new(
        self,
        ConditionalStep:new(self, self.pressStartThird, "Place your allies and press Start.")
          :addStep(Logic.NOT(self.farmSouthPlaced), self.placeFarmSouth)
          :addStep(Logic.NOT(self.farmNorthPlaced), self.placeFarmNorth)
          :addStep(Logic.NOT(self.varrockGatePlaced), self.placeVarrockGate),
        "Place your allies to defend the farm enclosure and Varrock's east gate, then press Start."
      )
    )
    :addStep(self.farWithJournal, self.teleportWithJournal)
  self.fourthBattle = ConditionalStep:new(self, self.beginFourth, "Win the fourth battle.")
    :addStep(Logic.AND(self.battleRunning, self.tokHaarPastCrossroads), self.killTokHaar)
    :addStep(self.battleRunning, self.standNorthWest)
    :addStep(
      self.inInstance,
      PuzzleWrapperStep:new(
        self,
        ConditionalStep:new(self, self.pressStartFourth, "Place your allies and press Start.")
          :addStep(Logic.NOT(self.fourthHelwyrPlaced), self.placeFourthSouth)
          :addStep(Logic.NOT(self.fourthZilyanaPlaced), self.placeFourthNorth)
          :addStep(Logic.NOT(self.crossroadsPlaced), self.placeCrossroads)
          :addStep(Logic.NOT(self.atNorthWestBarricade), self.goToNorthWest),
        "Place your allies to defend the three barricades, then press Start."
      )
    )
    :addStep(self.farWithJournal, self.teleportWithJournal)
    :addRecommended(self.combatGear, self.food)
  self.meetAzzanadra = ConditionalStep:new(self, self.returnToAzzanadra, "Talk to Azzanadra.")
    :addStep(self.inInstance, self.talkToAzzanadra)
  self.retreatScene = ConditionalStep:new(self, self.restartRetreat, "Watch the cutscene."):addStep(self.inInstance, self.watchRetreat)

  self._battleTicks = 0
  self.countdowns = { --all the minutes are just what I measured on my side, roughly. It's more like a 'can you go make a coffee' timer
    {
      step = self.waitFirst,
      text = "Wait for your allies to win the battle.<br><br>You can use the bank chest in the Exam Centre while you wait.",
      minutes = 5,
    },
    {
      step = self.waitSecond,
      text = "Wait for your allies to win the battle.<br><br>You can use the bank chest in the Exam Centre while you wait.",
      minutes = 7,
    },
    {
      step = self.waitThird,
      text = "Wait for your allies to win the battle.<br><br>You can use the bank chest in the Exam Centre while you wait.",
      minutes = 11,
    },
    { step = self.standNorthWest, text = "Stand by the north-west barricade in case any TokHaar get through.", minutes = 15 },
    { step = self.killTokHaar, text = "Kill the TokHaar heading for the north-west barricade.", minutes = 15 },
  }
end

-- I wanted to give a rough countdown to the player, this counts the time
function EgwdPrerelease:updateCountdown()
  self._battleTicks = self.battleRunning:check() and self._battleTicks + 1 or 0
  local minutesGone = self._battleTicks // 100
  if minutesGone == self._minutesShown then return end
  self._minutesShown = minutesGone

  for _, countdown in ipairs(self.countdowns) do
    local left = countdown.minutes - minutesGone
    local note = "(It should be over any moment now)"
    if left > 1 then note = formatStr("(There should be about {} minutes left)", left) end
    if left == 1 then note = "(There should be about 1 minute left)" end
    countdown.step:setText(countdown.text .. "<br><br>" .. note)
  end
  UI:refreshDetail()
end

function EgwdPrerelease:start()
  local started = QuestHelper.start(self)
  Event.ServerLogic.Subscribe("battle-of-the-monolith:countdown", function() self:updateCountdown() end)
  return started
end

function EgwdPrerelease:stop()
  Event.ServerLogic.Unsubscribe("battle-of-the-monolith:countdown")
  QuestHelper.stop(self)
end

function EgwdPrerelease:loadSteps()
  return {
    [0] = self.startQuest,
    [10] = self.startQuest,
    [20] = self.introScene,
    [25] = self.firstBattle,
    [30] = self.talkAfterFirst,
    [40] = self.talkAfterFirst,
    [45] = self.zarosScene,
    [50] = self.zarosScene,
    [55] = self.zarosScene,
    [56] = self.zarosScene,
    [57] = self.secondBattle,
    [60] = self.askForHelp,
    [70] = self.askForHelp,
    [80] = self.recruitTokHaar,
    [90] = self.startThird,
    [110] = self.tokHaarScene,
    [115] = self.thirdBattle,
    [120] = self.talkAfterThird,
    [130] = self.azzanadraScene,
    [134] = self.azzanadraScene,
    [136] = self.azzanadraScene,
    [140] = self.fourthBattle,
    [150] = self.talkAfterFourth,
    [160] = self.retreatScene,
    [170] = self.meetAzzanadra,
    [175] = self.leave,
  }
end

function EgwdPrerelease:getCombatRequirements()
  return {
    Combat:new("TokHaar", npc.tokHaarAttackers.id, 119),
  }
end

function EgwdPrerelease:getRecommendedItems() return self.itemRecs end

function EgwdPrerelease:getSections()
  return {
    Section:new("Starting off", { self.startQuest, self.introScene }, nil, { self.journal }),
    Section:new("First battle", { self.firstBattle }),
    Section:new("Second battle", { self.talkAfterFirst, self.zarosScene, self.secondBattle }),
    Section:new(
      "Third battle",
      { self.askForHelp, self.recruitTokHaar, self.startThird, self.tokHaarScene, self.thirdBattle },
      nil,
      { self.journal, self.tokkulZo }
    ),
    Section:new("Fourth battle", { self.talkAfterThird, self.azzanadraScene, self.fourthBattle }, nil, { self.combatGear, self.food }),
    Section:new("Aftermath", { self.talkAfterFourth, self.retreatScene, self.meetAzzanadra, self.leave }, { self.shardSlot }),
  }
end

function EgwdPrerelease:getRewards()
  return {
    Reward:item("Shard of Erebus", 1, id.Obj.EGWD_PRERELEASE_SHARD),
  }
end

return EgwdPrerelease
