--[[To reset:
!setvar DAVE_MAIN 0
!setvar DAVE_VARBIT 0
!setvar DAVE_VARBIT_2 0
]]
local ConditionalStep = require("src/steps/conditional")
local DetailedStep = require("src/steps/detailed")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")
local PuzzleWrapperStep = require("src/steps/puzzle_wrapper")
local WidgetStep = require("src/steps/widget")

local Coords = require("src/coords")
local FollowerRequirement = require("src/requirements/follower")
local FreeInventorySlotRequirement = require("src/requirements/freeinvslot")
local GroundItemRequirement = require("src/requirements/grounditem")
local ItemRequirement = require("src/requirements/item")
local Logic = require("src/requirements/logic")
local RegionMap = require("src/game/regionmap")
local RegionRequirement = require("src/requirements/region")
local Requirement = require("src/requirements/requirement")
local SkillRequirement = require("src/requirements/skill")
local VarRequirement = require("src/requirements/var")
local WidgetRequirement = require("src/requirements/widget")
local ZoneRequirement = require("src/requirements/zone")

local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")

local wp = Coords.worldPoint
local Zone = Coords.Zone

local evilDave = id.NPC.HUNDRED_EVIL_DAVE
local evilDaveLoc = wp(3077, 9894, 0)
local doris = id.NPC.HUNDRED_DAVE_MUM
local dorisLoc = wp(3081, 3491, 0)
local dorisFinalLoc = wp(3078, 3493, 0)
local trapdoor = id.Loc._100_DAVE_CELLER_TRAPDOOR
local trapdoorLoc = wp(3077, 3493, 0)
local cellarStairs = id.Loc._100_DAVE_CELLER_STAIRS
local cellarStairsLoc = wp(3076, 9893, 0)
local mirror = id.Loc.DAVE_QUEST_MIRROR_MULTI
local mirrorLoc = wp(3073, 9897, 0)
local wardrobe = id.Loc.DAVE_WARDROBE_MULTILOC
local wardrobeLoc = wp(3081, 3496, 0)
local rug = id.Loc.DAVE_RUG_MULTILOC
local rugLoc = wp(3079, 3493, 0)
local shelf = id.Loc.DAVE_SHELF_MULTILOC
local shelfLoc = wp(3077, 3492, 0)
local sink = id.Loc.DAVE_SINK_MULTILOC
local sinkLoc = wp(3077, 3490, 0)
local vegetableTable = id.Loc.DAVE_TABLE_MULTILOC
local vegetableTableLoc = wp(3079, 3489, 0)
local bed = id.Loc.DAVE_BED_MULTILOC
local bedLoc = wp(3081, 9898, 0)
local bookcase = id.Loc.DAVE_BOOKCASE_MULTILOC
local bookcaseLoc = wp(3078, 9891, 0)
local boiler = id.Loc.DAVE_BOILER_MULTILOC
local boilerLoc = wp(3086, 9881, 0)
local drapes = id.Loc.DAVE_DRAPES_MULTILOC
local drapesLoc = wp(3078, 9898, 0)
local frontDoor = id.Loc.BUILD_IMP_EDGEVILLE_DOOR2
local frontDoorLoc = wp(3079, 3497, 0)
local shopkeeper = id.NPC.DAVE_GENERAL_SHOP_KEEPER5
local shopkeeperLoc = wp(3080, 3511, 0)

local bankers = { id.NPC.DAVE_EXCHANGE_BANKER_FEMALE_NORTH, id.NPC.DAVE_EXCHANGE_BANKER_MALE_SOUTH }
local bankersLoc = wp(3170, 3493, 0)
local clerks = { id.NPC.DAVE_EXCHANGE_CLERK_MALE_EAST, id.NPC.DAVE_EXCHANGE_CLERK_MALE_WEST }
local clerksLoc = wp(3170, 3490, 0)
local fountains = {
  id.Loc.BUILD_IMP_GRAND_EXCHANGE_FOUNTAIN_SMALL_01,
  id.Loc.BUILD_IMP_GRAND_EXCHANGE_FOUNTAIN_SMALL_02,
  id.Loc.BUILD_IMP_GRAND_EXCHANGE_FOUNTAIN_SMALL_04,
}
local makeoverMage = { id.NPC.MAKEOVER_MAGE_FEMALE, id.NPC.MAKEOVER_MAGE }
local makeoverMageLoc = wp(2921, 3323, 0)

local noteLoc = wp(2987, 3332, 2)
local armourStand = id.Loc.FALADOR2015_CASTLE_ARMOUR_STAND_01
local armourStandLoc = wp(2978, 3330, 2)
local crate = id.Loc.FAI_FALADOR_CRATE
local crateLoc = wp(2970, 3329, 2)
local torch = id.Loc.FALADOR2015_TORCH
local torchLoc = wp(2972, 3328, 2)
local bombGuardLoc = wp(2989, 3337, 2)
local patrolGuard = id.NPC.DAVE_WHITE_KNIGHT_SENTRY_GUARD_PATROLLING
local roofDoorLoc = wp(2982, 3348, 2)
local safespotLoc = wp(2973, 3350, 2)
local towerDoor = { id.Loc.FAI_FALADOR_CASTLEDOUBLEDOORR_TALL, id.Loc.FAI_FALADOR_CASTLEDOUBLEDOORL_TALL }
local towerDoorLoc = wp(2961, 3342, 2)
local towerDoorLeftLoc = wp(2960, 3342, 2)
local amik = id.NPC.DAVE_SIR_AMIK_VARZE
local amikLoc = wp(2963, 3339, 3)
local keg = id.Loc.DAVE_QUEST_ALCHOHOL_BARREL
local kegLoc = wp(2961, 3342, 3)

local ratLeaders = { id.NPC.DAVE_HELLRAT_TASKFORCE_FELICITY, id.NPC.DAVE_HELLRAT_TASKFORCE_MARGARET }
local ratLeadersLoc = wp(3075, 9886, 0)
local recruits = {
  id.NPC.DAVE_HELLRAT_TASKFORCE_DARREN,
  id.NPC.DAVE_HELLRAT_TASKFORCE_KEVIN,
  id.NPC.DAVE_HELLRAT_TASKFORCE_TERRY,
  id.NPC.DAVE_HELLRAT_TASKFORCE_ALAN,
  id.NPC.DAVE_HELLRAT_TASKFORCE_PAMELA,
  id.NPC.DAVE_HELLRAT_TASKFORCE_RYAN,
}
local shantay = id.NPC.DAVE_SHANTAY
local shantayLoc = wp(3304, 3118, 0)
local coconutTree = id.Loc.DAVE_SHANTAY_TREE_MULTI
local coconutTreeLoc = wp(3300, 3126, 0)
local coconutLoc = wp(3302, 3126, 0)
local wallRope = id.Loc.DAVE_SHANTAY_ROPE
local wallRopeLoc = wp(3308, 3130, 0)
local wallRopeDown = id.Loc.DAVE_DESERT_SHANTAY_CLIMB_DOWN
local wallRopeDownLoc = wp(3309, 3132, 0)
local jailDoor = id.Loc.DESERT2012_JAIL_DOOR
local jailDoorLoc = wp(3300, 3123, 0)
local shadyMan = id.NPC.DAVE_SHANTAY_JAIL_SHADY_MAN
local shadyManLoc = wp(3299, 3122, 0)
local cellBarrel = id.Loc.DAVE_SHANTAY_BARREL_SEARCHABLE
local cellBarrelLoc = wp(3299, 3121, 0)
local borderGuard = id.Loc.DAVE_BORDER_GUARD
local borderGuardLoc = wp(3303, 3132, 0)
local borderGuardEastLoc = wp(3305, 3132, 0)
local shantayChest = id.Loc.THBANKCHEST
local shantayChestLoc = wp(3308, 3120, 0)
local twinklingHole = id.Loc.DAVE_DESERT_POT_HOLE_VAR_2
local twinklingHoleLoc = wp(3316, 3067, 0)
local ratHole = id.Loc.DAVE_DESERT_POT_HOLE
local entrance = id.Loc.DAVE_QUEST_DESERT_SINKHOLE
local entranceLoc = wp(2975, 1187, 0)
local cookingRange = id.Loc.DAVE_QUEST_EGG_HOLE
local cookingRangeLoc = wp(2981, 1297, 0)
local catchableRat = id.NPC.DAVE_CATCHABLE_HELLRAT

local guardOneGoTiles = { wp(2977, 3349, 2), wp(2977, 3350, 2), wp(2978, 3350, 2) }
local guardTwoGoTiles = { wp(2967, 3350, 2), wp(2966, 3350, 2), wp(2966, 3351, 2), wp(2966, 3352, 2) }
local guardThreeGoTiles = { wp(2963, 3351, 2), wp(2963, 3350, 2), wp(2962, 3350, 2), wp(2961, 3350, 2) }

local drinks = {
  { name = "Dwarven stout", item = id.Obj.DAVE_DWARF_STOUT },
  { name = "Wizard's mind bomb", item = id.Obj.DAVE_WIZARDS_MIND_BOMB },
  { name = "Moonlight mead", item = id.Obj.DAVE_MOONLIGHT_MEAD },
  { name = "Bandit's brew", item = id.Obj.DAVE_BANDIT_BREW },
  { name = "Saradomin brewlée", item = id.Obj.DAVE_SARADOMIN_BREWLEE },
}

--boxes an item in Dave's bank wherever it sits (the slots change as items are taken)
---@class DaveBankItemStep: WidgetStep
---@field itemId integer
local DaveBankItemStep = setmetatable({}, { __index = WidgetStep })
DaveBankItemStep.__index = DaveBankItemStep

---@param itemId integer
function DaveBankItemStep:new(helper, text, itemId)
  local s = WidgetStep.new(self, helper, text, {}, "dynamic")
  s.itemId = itemId
  return s
end

function DaveBankItemStep:_renderContent()
  local slot
  local bank = ui.Interfaces:GetComponent(id.Component.DAVE_QUEST_BANK__DAVE_BANK_CONTENT_LAYER) --[[@as ui.ComponentCollection?]]
  if bank then
    bank:IterateDynamicComponents(function(c)
      if
        c.type == ui.ComponentType.SPRITE and (c --[[@as ui.Sprite]]).associatedObjectID == self.itemId
      then
        slot = c
      end
      return false
    end)
  end

  self.dynamicPairs = {}
  if bank and slot then
    self.dynamicPairs[1] =
      { interfaceId = slot.interfaceID, staticId = bank.staticID, categoryId = slot.categoryID, dynamicId = slot.dynamicID }
  end
  WidgetStep._renderContent(self)
end

--a patrolling White Knight on one of the tiles; NpcRequirement's zone check reads the instance coord
---@class GuardOnTiles: Requirement
---@field tiles CoordGrid[]
local GuardOnTiles = setmetatable({}, { __index = Requirement })
GuardOnTiles.__index = GuardOnTiles

---@param tiles CoordGrid[]
function GuardOnTiles:new(tiles)
  local r = Requirement.new(self, "")
  r.tiles = tiles
  return r
end

function GuardOnTiles:_check()
  for _, npc in ipairs(NPCList.ByParentConfigID(patrolGuard) or {}) do
    local at = RegionMap.toSource(npc.coordGrid)
    for _, t in ipairs(self.tiles) do
      if at and at.x == t.x and at.z == t.z then return true end
    end
  end
  return false
end

--Sir Amik's request shows for about a second, so the last one is held until its drink leaves the backpack, a new request comes in or you leave the rooftop
---@class AmikRequest: Requirement
---@field carried ItemRequirement[]
---@field drink integer?
---@field text string?
---@field held boolean
---@field onRooftop Requirement
local AmikRequest = setmetatable({}, { __index = Requirement })
AmikRequest.__index = AmikRequest

---@param onRooftop Requirement
function AmikRequest:new(onRooftop)
  local r = Requirement.new(self, "Holding Sir Amik's drink")
  r.onRooftop = onRooftop
  r.carried = {}
  for i, d in ipairs(drinks) do
    r.carried[i] = ItemRequirement:new(d.name, d.item)
  end
  r.held = false
  return r
end

--met while you hold the drink he asked for
function AmikRequest:_check()
  if not self.onRooftop:check() then
    self.drink, self.held = nil, false
    return false
  end
  local infoBox = ui.Interfaces:GetComponent(id.Component.TOPLEVEL_V2__INFOBOX_TOP_LAYER) --[[@as ui.ComponentCollection?]]
  local box = infoBox and infoBox:GetChild(0, 9)
  --the game empties the box before every request, so a text after a gap is new even for the same drink
  if not box then self.text = nil end
  if box and box.type == ui.ComponentType.LABEL then
    local text = (box --[[@as ui.Text]]).content:lower()
    if text ~= self.text then
      for i, d in ipairs(drinks) do
        if i ~= self.drink and text:find(formatStr("demanding some {}", d.name:lower()), 1, true) then
          self.drink, self.held = i, false
        end
      end
    end
    self.text = text
  end
  if not self.drink then return false end

  local holding = self.carried[self.drink]:check()
  if holding then
    self.held = true
  elseif self.held then
    self.drink, self.held = nil, false
  end
  return holding
end

--met while he's asking for drink i
function AmikRequest:asks(i)
  local request = self
  local r = Requirement:new(drinks[i].name)
  function r:_check()
    request:check()
    return request.drink == i
  end
  return r
end

--NPCStep list of ids can't be edited, so small custom step
---@class RecruitStep: NpcStep
local RecruitStep = setmetatable({}, { __index = NpcStep })
RecruitStep.__index = RecruitStep

function RecruitStep:getActiveStep()
  local taken = {}
  for _, slot in ipairs({ "DAVE_HELLRAT_TASKFORCE_MEMBER_1", "DAVE_HELLRAT_TASKFORCE_MEMBER_2", "DAVE_HELLRAT_TASKFORCE_MEMBER_3" }) do
    taken[var.VarPlayer[slot].value] = true
  end
  self.npcIds = {}
  for i, rat in ipairs(recruits) do
    if not taken[i] then self.npcIds[#self.npcIds + 1] = rat end
  end
  return self
end

---@class Dave: QuestHelper
local Dave = QuestHelper:new("Evil Dave's Big Day Out", "DAVE")

function Dave:setupZones()
  self.basement = Zone:new(wp(3073, 9879, 0), wp(3087, 9898, 0))
  self.grandExchange = Zone:new(wp(3136, 3456, 0), wp(3199, 3519, 0))
  self.house = Zone:new(wp(3077, 3489, 0), wp(3081, 3496, 0))
  self.roofSafespot = Zone:new(wp(2971, 3349, 2), wp(2975, 3350, 2))
  self.roofCorridor = Zone:new(wp(2960, 3342, 2), wp(2961, 3348, 2))
  self.roofDoor = Zone:new(roofDoorLoc, roofDoorLoc)
  self.roofSouthEdge = Zone:new(wp(2976, 3347, 2), wp(2981, 3349, 2))
  self.roofWall = Zone:new(wp(2960, 3349, 2), wp(2970, 3350, 2))
  self.amikRooftop = Zone:new(wp(2956, 3335, 3), wp(2964, 3342, 3))
  self.shantayPass = Zone:new(wp(3292, 3113, 0), wp(3314, 3132, 0))
  self.wallTop = Zone:new(wp(3309, 3132, 0), wp(3309, 3132, 0))
  self.cell = Zone:new(wp(3297, 3121, 0), wp(3299, 3125, 0))
  self.entranceArea = Zone:new(wp(2969, 1172, 0), wp(2983, 1195, 0))
end

function Dave:setupRequirements()
  self.inQuest = RegionRequirement:new("In the quest")
  self.inBasement = ZoneRequirement:new(self.basement)
  self.inGrandExchange = ZoneRequirement:new(self.grandExchange)
  self.inHouse = ZoneRequirement:new(self.house)
  self.onSafespot = ZoneRequirement:new(self.roofSafespot)
  self.inCorridor = ZoneRequirement:new(self.roofCorridor)
  self.atRoofDoor = ZoneRequirement:new(self.roofDoor)
  self.onSouthEdge = ZoneRequirement:new(self.roofSouthEdge)
  self.onRoofWall = ZoneRequirement:new(self.roofWall)
  self.onAmikRooftop = ZoneRequirement:new(self.amikRooftop)
  self.inShantayPass = ZoneRequirement:new(self.shantayPass)
  self.onWall = ZoneRequirement:new(self.wallTop)
  self.inCell = ZoneRequirement:new(self.cell)
  self.atEntrance = ZoneRequirement:new(self.entranceArea)

  self.noFollower = FollowerRequirement:none()
  self.emptyBackpack = FreeInventorySlotRequirement:new(28):named("Empty backpack")

  self.rugSwept = VarRequirement:new("DAVE_CHORES_RUG", 1)
  self.dishesWashed = VarRequirement:new("DAVE_CHORES_SINK", 1)
  self.vegetablesChopped = VarRequirement:new("DAVE_CHORES_TABLE", 1)
  self.bedCleaned = VarRequirement:new("DAVE_CHORES_BED", 1)
  self.broomUnbroken = VarRequirement:new("DAVE_CHORES_BROKEN_SWEEP", 0)
  self.dishesUnbroken = VarRequirement:new("DAVE_CHORES_BROKEN_SINK", 0)
  self.knifeUnbroken = VarRequirement:new("DAVE_CHORES_TABLE_BROKEN", 0)
  self.toolsReplaced = Logic.AND(
    VarRequirement:new("DAVE_CHORES_BROKEN_SWEEP", 2),
    VarRequirement:new("DAVE_CHORES_BROKEN_SINK", 2),
    VarRequirement:new("DAVE_CHORES_TABLE_BROKEN", 2)
  )

  self.broom = ItemRequirement:new("Tattered old broom", id.Obj.DAVE_BROOM)
  self.soap = ItemRequirement:new("Dishwashing soap", id.Obj.DAVE_SOAP)
  self.knife = ItemRequirement:new("Vegetable chopping knife", id.Obj.DAVE_KNIFE)
  self.bedBugCleaner = ItemRequirement:new("Bed bug cleaner", id.Obj.DAVE_POLISH)
  self.needWardrobe = Logic.OR(
    Logic.AND(Logic.NOT(self.rugSwept), Logic.NOT(self.broom)),
    Logic.AND(Logic.NOT(self.bedCleaned), Logic.NOT(self.bedBugCleaner))
  )

  self.bookcaseSearched = VarRequirement:new("DAVE_SEARCH_BOOKSHELF", 1)
  self.boilerSearched = VarRequirement:new("DAVE_SEARCH_BOILER", 1)
  self.spellbookRead = VarRequirement:new("DAVE_MAGICAL_BOOK_READ", 1)
  self.spellbook = ItemRequirement:new("Dave's spellbook", id.Obj.DAVE_MAGICAL_BOOK)
  self.spellbookToClick = ItemRequirement:new("Dave's spellbook", id.Obj.DAVE_MAGICAL_BOOK):setHighlightInInventory()

  self.bankOpen = WidgetRequirement:new("static", id.Component.DAVE_QUEST_BANK__MAINMODAL_WINDOW, true, false)
  self.earthRune = ItemRequirement:new("Earth rune", id.Obj.DAVE_EARTHRUNE)
  self.lawRune = ItemRequirement:new("Law rune", id.Obj.DAVE_LAWRUNE)
  self.stewFlask = ItemRequirement:new("Emergency flask of stew", id.Obj.DAVE_STEW_SATCHEL)
  self.stewFlaskToDrink = ItemRequirement:new("Emergency flask of stew", id.Obj.DAVE_STEW_SATCHEL):setHighlightInInventory()
  self.emptyFlask = ItemRequirement:new("Empty flask of stew", id.Obj.DAVE_EMPTY_STEW_SATCHEL)
  self.stewWater = ItemRequirement:new("Flask of stew-water", id.Obj.DAVE_STEW_SATCHEL_WATER)
  self.airRune = ItemRequirement:new("Air rune", id.Obj.DAVE_AIRRUNE):setHighlightInInventory()
  self.oldRug = ItemRequirement:new("Old rug", id.Obj.DAVE_OLD_CARPET):setHighlightInInventory()
  self.anyFlask = Logic.OR(self.stewFlask, self.emptyFlask, self.stewWater)
  self.withdrawn = Logic.AND(self.earthRune, self.lawRune, self.stewFlask, self.oldRug)

  self.note = ItemRequirement:new("Hand-written note", id.Obj.DAVE_WKC_NOTE):setHighlightInInventory()
  self.helmet = ItemRequirement:new("Knight's helmet", id.Obj.DAVE_HELMET):setHighlightInInventory()
  self.gunpowder = ItemRequirement:new("Lump of gunpowder", id.Obj.DAVE_GUNPOWDER):setHighlightInInventory()
  self.helmetWithGunpowder = ItemRequirement:new("Knight's helmet filled with gunpowder", id.Obj.DAVE_HELMET_GUNPOWDER)
    :setHighlightInInventory()
  self.decoyHelmet = ItemRequirement:new("Knight's helmet filled with gunpowder and a fuse", id.Obj.DAVE_DECOY_HELMET)
  self.litBomb = ItemRequirement:new("Lit decoy bomb", id.Obj.DAVE_LIT_DECOY_HELMET):setHighlightInInventory()
  self.hadLitBomb = Logic.ONCEOR(self.litBomb)
  --a destroyed bomb puts the note back on the ground, a thrown one doesn't
  self.bombThrowing = Logic.AND(
    self.hadLitBomb,
    Logic.NOT(Logic.OR(self.note, self.helmet, self.gunpowder, self.helmetWithGunpowder, self.decoyHelmet, self.litBomb)),
    Logic.NOT(GroundItemRequirement:new(id.Obj.DAVE_WKC_NOTE))
  )
  self.bombThrown = VarRequirement:new("DAVE_SNEAK_CHECKPOINT_EARNED", 1)
  self.guardOneGo = GuardOnTiles:new(guardOneGoTiles)
  self.guardsTwoThreeGo = Logic.AND(GuardOnTiles:new(guardTwoGoTiles), GuardOnTiles:new(guardThreeGoTiles))

  self.amikRequest = AmikRequest:new(self.onAmikRooftop)
  self.amikAsks = {}
  for i in ipairs(drinks) do
    self.amikAsks[i] = self.amikRequest:asks(i)
  end

  self.ratLeadersSpokenTo = VarRequirement:new("DAVE_HELLRAT_TASKFORCE_MUM_SPOKEN_TO", 1)

  self.shantaySpokenTo = VarRequirement:new("DAVE_SHANTAY_SPOKEN_TO", 1)
  self.ropeSmuggled = VarRequirement:new("DAVE_HELLRAT_SMUGGLED_1", 1)
  self.barrelSmuggled = VarRequirement:new("DAVE_HELLRAT_SMUGGLED_2", 1)
  self.shellSmuggled = VarRequirement:new("DAVE_HELLRAT_SMUGGLED_3", 1)
  self.allSmuggled = Logic.AND(self.ropeSmuggled, self.barrelSmuggled, self.shellSmuggled)
  self.strangerBribed = VarRequirement:new("DAVE_SHANTAY_BRIBED_STANGER", 1)
  self.guardBribed = VarRequirement:new("DAVE_SHANTAY_BRIBED_BORDER_GUARD", 1)
  self.coconut = ItemRequirement:new("Coconut", id.Obj.DAVE_SHANTAY_COCONUT)
  self.coconutOnGround = GroundItemRequirement:new(id.Obj.DAVE_SHANTAY_COCONUT)
  self.coconutDrink = ItemRequirement:new("Coconut drink", id.Obj.DAVE_SHANTAY_COCONUT_DRINK)
  self.shell = ItemRequirement:new("Coconut shell", id.Obj.DAVE_SHANTAY_COCONUT_SHELL):setHighlightInInventory()
  self.shellRat = ItemRequirement:new("Shell-rat", id.Obj.DAVE_SHANTAY_COCONUT_SHELL_WITH_RAT)
  self.shellRatToThrow = ItemRequirement:new("Shell-rat", id.Obj.DAVE_SHANTAY_COCONUT_SHELL_WITH_RAT):setHighlightInInventory()
  self.jewel = ItemRequirement:new("Jewel", id.Obj.DAVE_SHANTAY_DIAMOND)
  self.rope = ItemRequirement:new("Rope", id.Obj.DAVE_SHANTAY_ROPE)
  self.barrel = ItemRequirement:new("Barrel", id.Obj.DAVE_SHANTAY_BARREL):setHighlightInInventory()
  self.barrelWithRat = ItemRequirement:new("Barrel", id.Obj.DAVE_SHANTAY_BARREL_WITH_RAT):setHighlightInInventory()
  self.carpetBarrel = ItemRequirement:new("Carpet barrel", id.Obj.DAVE_SHANTAY_BARREL_WITH_RATS_WITH_CARPET):setHighlightInInventory()
  self.needCoconut = Logic.AND(
    Logic.NOT(Logic.OR(self.coconutDrink, self.shell, self.shellRat)),
    Logic.NOT(Logic.AND(self.shellSmuggled, self.strangerBribed))
  )
  self.needJewel = Logic.NOT(Logic.OR(self.jewel, self.guardBribed))
  self.needBarrel = Logic.NOT(Logic.OR(self.barrel, self.barrelWithRat, self.carpetBarrel, self.barrelSmuggled))

  self.holesDone = VarRequirement:new("DAVE_DESERT_RAT_PUZZLE_PROGRESS", 4, ">=")

  self.skillReqs = {
    SkillRequirement:new(SkillType.AGILITY, 30, false),
    SkillRequirement:new(SkillType.COOKING, 30, false),
    SkillRequirement:new(SkillType.HERBLORE, 30, false),
    SkillRequirement:new(SkillType.MAGIC, 30, false),
  }
end

function Dave:setupSteps()
  self.enterBasement = LocStep:parent(self, "Go down the trapdoor in the house west of Edgeville bank.", trapdoor, trapdoorLoc)
  self.goDownTrapdoor = LocStep:parent(self, "Go down the trapdoor.", trapdoor, trapdoorLoc)
  self.climbStairs = LocStep:new(self, "Climb up the cellar stairs.", cellarStairs, cellarStairsLoc)
  self.admireMirror = LocStep:parent(self, "Admire yourself in the mirror.", mirror, mirrorLoc)
  self.searchWardrobe = LocStep:parent(self, "Search the wardrobe for a broom and bed bug cleaner.", wardrobe, wardrobeLoc)
    :addDialogStepWithExclusion("Broom", self.broom)
    :addDialogStepWithExclusion("Bed bug cleaner", self.bedBugCleaner)
  self.sweepRug = LocStep:parent(self, "Sweep the rug.", rug, rugLoc, self.broom):makes(id.Obj.DAVE_SWEEP_RUG)
  self.getSoap = LocStep:parent(self, "Search the shelf for soap.", shelf, shelfLoc)
  self.washDishes = LocStep:parent(self, "Wash the dishes in the sink.", sink, sinkLoc, self.soap):makes(id.Obj.DAVE_CLEAN_DISHES)
  self.takeKnife = LocStep:parent(self, "Right-click the sink and take the knife.", sink, sinkLoc)
  self.chopVegetables = LocStep:parent(self, "Chop the vegetables on the table.", vegetableTable, vegetableTableLoc, self.knife)
    :makes(id.Obj.DAVE_CHOPPED_VEGETABLES)
  self.cleanBed = LocStep:parent(self, "Clean your filthy bed.", bed, bedLoc, self.bedBugCleaner):makes(id.Obj.DAVE_CLEAN_BED)
  self.breakBroom = LocStep:parent(self, "Try to sweep the rug.", rug, rugLoc, self.broom)
  self.breakDishes = LocStep:parent(self, "Try to wash the dishes.", sink, sinkLoc, self.soap)
  self.breakKnife = LocStep:parent(self, "Try to chop the vegetables.", vegetableTable, vegetableTableLoc, self.knife)
  self.leaveHouse = LocStep:new(self, "Go out the front door to carry on with the quest.", frontDoor, frontDoorLoc)
    :addCoords(frontDoorLoc)
    :addDialogStep("Carry on with the quest.", "I'm ready to sneak in.")
  self.sneakOut = LocStep:new(self, "Sneak out the front door.", frontDoor, frontDoorLoc)
    :addCoords(frontDoorLoc)
    :addDialogStep("Carry on with the quest.", "I'm ready to sneak in.")
  self.searchBookcase = LocStep:parent(self, "Search the bookcase by the stairs.", bookcase, bookcaseLoc)
    :addCoords(bookcaseLoc)
    :addDialogStep("No, I need to find the spellbook.")
  self.searchBoiler = LocStep:parent(self, "Search behind the boiler in the south-east corner.", boiler, boilerLoc)
  self.searchDrapes = LocStep:parent(self, "Search the drapes by the bed.", drapes, drapesLoc)
  self.fillFlask = LocStep:new(self, "Use the empty flask on a fountain.", fountains, nil, self.emptyFlask)
    :addIcon(id.Obj.DAVE_EMPTY_STEW_SATCHEL)
  self.pickUpNote = ObjStep:new(self, "Pick up the hand-written note.", id.Obj.DAVE_WKC_NOTE, noteLoc)
  self.searchArmour = LocStep:new(self, "Search the suit of armour for a helmet.", armourStand, armourStandLoc):addCoords(armourStandLoc)
  self.searchCrate = LocStep:new(self, "Search the crates for gunpowder.", crate, crateLoc):addCoords(crateLoc)
  self.lightFuse = LocStep:new(self, "Use the helmet on the torch.", torch, torchLoc, self.decoyHelmet):addIcon(id.Obj.DAVE_DECOY_HELMET)
  self.enterTower = LocStep:new(self, "Go through the tower door.", towerDoor, towerDoorLoc):addCoords({ towerDoorLoc, towerDoorLeftLoc })
  self.useShantayChest = LocStep:new(self, "Open the Shantay chest to reach Dave's bank.", shantayChest, shantayChestLoc)
  self.shakeTree = LocStep:parent(self, "Shake the coconut tree.", coconutTree, coconutTreeLoc)
  self.pickUpCoconut = ObjStep:new(self, "Pick up the coconut.", id.Obj.DAVE_SHANTAY_COCONUT, coconutLoc)
  self.climbWall = LocStep:new(self, "Climb the rope up the wall.", wallRope, wallRopeLoc, self.shellRat)
  self.climbDownWall = LocStep:new(self, "Climb down the rope.", wallRopeDown, wallRopeDownLoc)
  self.enterCell = LocStep:new(self, "Open the jail door.", jailDoor, jailDoorLoc)
  self.leaveCell = LocStep:new(self, "Open the jail door to get out.", jailDoor, jailDoorLoc)
  self.searchCellBarrel = LocStep:new(self, "Search the barrel in the cell.", cellBarrel, cellBarrelLoc)
  self.bribeBorderGuard = LocStep:new(self, "Trade the jewel with a border guard for a rope.", borderGuard, borderGuardLoc, self.jewel)
    :addCoords({ borderGuardLoc, borderGuardEastLoc })
  self.askGuardForRope = LocStep:new(self, "Ask a border guard for another rope.", borderGuard, borderGuardLoc)
    :addCoords({ borderGuardLoc, borderGuardEastLoc })
  self.ropeOnTree = LocStep:parent(self, "Use the rope on the coconut tree.", coconutTree, coconutTreeLoc, self.rope)
    :addIcon(id.Obj.DAVE_SHANTAY_ROPE)
  self.searchTwinklingHole = LocStep:new(self, "Search the hole with a slight twinkle.", twinklingHole, twinklingHoleLoc)
  self.enterRatHole = LocStep:new(self, "Enter the hole with the rat icon.", ratHole)
  self.tryEntrance = LocStep:new(self, "Try to enter the mysterious entrance.", entrance, entranceLoc)
  self.enterMeeting = LocStep:new(self, "Enter the mysterious entrance.", entrance, entranceLoc)
  self.grabDave = LocStep:parent(self, "Grab Dave from the empty cooking range.", cookingRange, cookingRangeLoc)
  self.finalPlan = LocStep:parent(self, "Clean your bed.", bed, bedLoc)
  self.getDrink = {}
  for i, d in ipairs(drinks) do
    self.getDrink[i] = LocStep:new(self, formatStr("Get a {} from the keg.", d.name), keg, kegLoc):addDialogStep(d.name)
  end

  self.startQuest = NpcStep:new(self, "Talk to Evil Dave.", evilDave, evilDaveLoc, self.noFollower, self.emptyBackpack)
    :addDialogStep("'Evil Dave's Big Day Out'.", "I was looking for a quest.", "Accept quest")
  self.reenterQuest = NpcStep:new(self, "Talk to Evil Dave to get back into the quest.", evilDave, evilDaveLoc)
    :addDialogStep("'Evil Dave's Big Day Out'.", "Yes.")
  self.talkToDoris = NpcStep:new(self, "Talk to Doris.", doris, dorisLoc)
  self.talkToDorisGrounded = NpcStep:new(self, "Talk to Doris.", doris, dorisLoc):addDialogStep(
    "I took a shower.",
    "It's just pot pourri.",
    "I was playing in the wardrobe.",
    "My life got flipped, turned upside down.",
    "I invented a new spell called 'Fresh Air Blast'.",
    "I hugged a cloud.",
    "I found a secret portal to the breeze dimension! Jeez!",
    "I just smell really good today. Okay?!",
    "Why do YOU smell so fresh mum? Huh? Think about that!"
  )
  self.talkToDorisMuddy = NpcStep:new(self, "Talk to Doris.", doris, dorisLoc):addDialogStep(
    "It's created when rainwater mixes with soil.",
    "I was grounded, but the ground got wet.",
    "From outside...",
    "I've decided to become a druid, mother.",
    "I've taken up horticulture, mother.",
    "I had to go to Falador, mother."
  )
  self.talkToDorisFinal = NpcStep:new(self, "Talk to Doris.", doris, dorisFinalLoc)
  self.talkToShopkeeper = NpcStep:new(self, "Go to the shops for new tools.", shopkeeper, shopkeeperLoc):addDialogStep("Go to the shops.")
  self.talkToBanker = NpcStep:new(self, "Talk to Kara or Chris, the bankers.", bankers, bankersLoc)
  self.askForAirRunes = NpcStep:new(self, "Ask Clark or Kent, the clerks, for air runes.", clerks, clerksLoc):addDialogStep("Air Runes.")
  self.giveStewWater = NpcStep:new(self, "Give the stew-water to Clark or Kent.", clerks, clerksLoc, self.stewWater)
  self.talkToMage =
    NpcStep:new(self, "Talk to the Makeover Mage.", makeoverMage, makeoverMageLoc)
      :addDialogStep("I killed a defenceless cow", "I've chopped down forests of trees.", "I've murdered someone in the Wilderness.")
  self.talkToAmik = NpcStep:new(self, "Talk to Sir Amik, then watch for his request over your head.", amik, amikLoc)
  self.giveDrink = NpcStep:new(self, "Give Sir Amik his drink.", amik, amikLoc)
  self.talkToRatLeaders = NpcStep:new(self, "Talk to Felicity or Margaret, the hell-rats.", ratLeaders, ratLeadersLoc)
  self.recruitRats = RecruitStep:new(self, "Recruit any 3 of the other hell-rats.", recruits):addDialogStep("Yes")
  self.talkToShantay = NpcStep:new(self, "Talk to Shantay.", shantay, shantayLoc)
  self.useCoconutOnShantay = NpcStep:new(self, "Use the coconut on Shantay.", shantay, shantayLoc, self.coconut)
    :addIcon(id.Obj.DAVE_SHANTAY_COCONUT)
  self.talkToShadyMan = NpcStep:new(self, "Talk to the shady man for a jewel.", shadyMan, shadyManLoc)
  self.catchRats = NpcStep:new(self, "Catch 5 hell-rats.", catchableRat)

  self.readSpellbook = DetailedStep:new(self, "Investigate Dave's spellbook.", nil, self.spellbookToClick)
  self.teleportToMage = DetailedStep
    :new(self, "Investigate the spellbook again to teleport to the Makeover Mage.", nil, self.spellbookToClick)
    :addDialogStep("Yes")
  self.drinkStew = DetailedStep:new(self, "Drink the emergency flask of stew.", nil, self.stewFlaskToDrink)
  self.teleportWithAirRune = DetailedStep:new(self, "Click the air rune to teleport to the Makeover Mage.", nil, self.airRune)
  self.gunpowderOnHelmet = DetailedStep:new(self, "Use the gunpowder on the helmet.", nil, self.gunpowder, self.helmet)
  self.noteOnHelmet = DetailedStep:new(self, "Use the note on the helmet.", nil, self.note, self.helmetWithGunpowder)
  self.throwBomb = DetailedStep:new(self, "Go near the knight by the door and throw the lit decoy bomb.", bombGuardLoc, self.litBomb)
  self.watchBomb = DetailedStep:new(self, "Watch the knight inspect the helmet.")
  self.waitForGuardOne = DetailedStep:new(self, "Stand by the door until the knight walks up the far side.", roofDoorLoc)
    :addSafeTiles(roofDoorLoc)
  self.runSouthEdge = DetailedStep:new(self, "Run along the south edge to the marked tile.", safespotLoc):addSafeTiles(safespotLoc)
  self.waitForGuardTwo = DetailedStep:new(self, "Wait here until the next two knights walk up the far side.", safespotLoc)
    :addSafeTiles(safespotLoc)
  self.fillShell = DetailedStep:new(self, "Click the coconut shell to put a hell-rat in it.", nil, self.shell)
  self.throwShellRat = DetailedStep:new(self, "Throw the shell-rat.", nil, self.shellRatToThrow)
  self.fillBarrel = DetailedStep:new(self, "Click the barrel to put a hell-rat in it.", nil, self.barrel)
  self.rugOnBarrel = DetailedStep:new(self, "Use the old rug on the barrel.", nil, self.oldRug, self.barrelWithRat)
  self.rollBarrel = DetailedStep:new(self, "Roll the carpet barrel past Shantay.", nil, self.carpetBarrel)

  self.takeStewFlask = DaveBankItemStep:new(self, "Take the emergency flask of stew.", id.Obj.DAVE_STEW_SATCHEL)
  self.takeLawRune = DaveBankItemStep:new(self, "Take the law rune.", id.Obj.DAVE_LAWRUNE)
  self.takeOldRug = DaveBankItemStep:new(self, "Take the old rug.", id.Obj.DAVE_OLD_CARPET)
  self.closeBank = WidgetStep:new(self, "Close Dave's bank.", id.Component.DAVE_QUEST_BANK__MAINMODAL_WINDOW_CLOSE_BUTTON)

  local fromBasement = ConditionalStep:gated(self, self.inBasement, self.climbStairs)
  local fromHouse = ConditionalStep:gated(self, Logic.NOT(self.inBasement), self.goDownTrapdoor)

  self.returnToDave = ConditionalStep:new(self, self.reenterQuest, "Talk to Evil Dave in his basement to get back into the quest.")
    :addStep(Logic.NOT(self.inBasement), self.enterBasement)

  self.goToDave = ConditionalStep:new(self, self.startQuest, "Talk to Evil Dave in his basement, west of Edgeville bank.")
    :addStep(Logic.NOT(self.inBasement), self.enterBasement)
  self.meetDoris = fromBasement(self.talkToDoris, "Talk to Doris upstairs.")

  self.doChores = ConditionalStep:new(self, self.cleanBed, "Do your chores: sweep, wash up, chop the vegetables and clean your bed.")
    :addStep(Logic.AND(self.inBasement, Logic.NOT(self.bedCleaned), Logic.NOT(self.bedBugCleaner)), self.climbStairs)
    :addStep(self.needWardrobe, self.searchWardrobe)
    :addStep(Logic.NOT(self.rugSwept), self.sweepRug)
    :addStep(Logic.AND(Logic.NOT(self.dishesWashed), Logic.NOT(self.soap)), self.getSoap)
    :addStep(Logic.NOT(self.dishesWashed), self.washDishes)
    :addStep(Logic.AND(Logic.NOT(self.vegetablesChopped), Logic.NOT(self.knife)), self.takeKnife)
    :addStep(Logic.NOT(self.vegetablesChopped), self.chopVegetables)
    :addStep(Logic.NOT(self.inBasement), self.goDownTrapdoor)
  self.choresOne = PuzzleWrapperStep:new(self, self.doChores, "Do Doris's chores.")
  self.tellDoris = fromBasement(self.talkToDoris, "Tell Doris your chores are done.")
  self.searchBasement = ConditionalStep:new(self, self.searchDrapes, "Search the basement for Dave's spellbook.")
    :addStep(Logic.NOT(self.inBasement), self.goDownTrapdoor)
    :addStep(Logic.NOT(self.bookcaseSearched), self.searchBookcase)
    :addStep(Logic.NOT(self.boilerSearched), self.searchBoiler)
  self.findSpellbook = PuzzleWrapperStep:new(self, self.searchBasement, "Find Dave's spellbook in the basement.")
  self.withdrawRunes = ConditionalStep:new(self, self.askForAirRunes, "Get Dave's things from the bankers, then ask a clerk for air runes.")
    :addStep(Logic.AND(self.bankOpen, Logic.NOT(self.stewFlask)), self.takeStewFlask)
    :addStep(Logic.AND(self.bankOpen, Logic.NOT(self.lawRune)), self.takeLawRune)
    :addStep(Logic.AND(self.bankOpen, Logic.NOT(self.oldRug)), self.takeOldRug)
    :addStep(self.bankOpen, self.closeBank)
    :addStep(Logic.NOT(self.withdrawn), self.talkToBanker)
  self.runeHunt = PuzzleWrapperStep:new(self, self.withdrawRunes, "Acquire the runes for a teleport.")
  self.useSpellbook = ConditionalStep:new(self, self.teleportToMage, "Use Dave's spellbook to teleport to the Makeover Mage.")
    :addStep(self.inGrandExchange, self.runeHunt)
    :addStep(Logic.NOT(self.spellbook), self.searchBookcase)
    :addStep(Logic.NOT(self.spellbookRead), self.readSpellbook)
  self.makeStewWater = ConditionalStep:new(self, self.talkToBanker, "Offer a refreshing drink for an air rune.")
    :addStep(Logic.AND(self.bankOpen, Logic.NOT(self.lawRune)), self.takeLawRune)
    :addStep(Logic.AND(self.bankOpen, Logic.NOT(self.anyFlask)), self.takeStewFlask)
    :addStep(self.bankOpen, self.closeBank)
    :addStep(Logic.NOT(Logic.AND(self.earthRune, self.lawRune)), self.talkToBanker)
    :addStep(self.airRune, self.teleportWithAirRune)
    :addStep(self.stewWater, self.giveStewWater)
    :addStep(self.emptyFlask, self.fillFlask)
    :addStep(self.stewFlask, self.drinkStew)
  self.lastRune = PuzzleWrapperStep:new(self, self.makeStewWater, "Acquire the runes for a teleport.")

  self.meetDorisGrounded = fromBasement(self.talkToDorisGrounded, "Talk to Doris upstairs.")
  self.choresAgain = PuzzleWrapperStep:new(self, self.doChores:copy(), "Do Doris's chores.")
  self.breakTools = ConditionalStep:new(self, self.talkToShopkeeper, "Redo the chores, then get new tools from the shop.")
    :addStep(self.toolsReplaced, self.choresAgain)
    :addStep(self.inBasement, self.climbStairs)
    :addStep(Logic.AND(self.broomUnbroken, Logic.NOT(self.broom)), self.searchWardrobe)
    :addStep(self.broomUnbroken, self.breakBroom)
    :addStep(Logic.AND(self.dishesUnbroken, Logic.NOT(self.soap)), self.getSoap)
    :addStep(self.dishesUnbroken, self.breakDishes)
    :addStep(Logic.AND(self.knifeUnbroken, Logic.NOT(self.knife)), self.takeKnife)
    :addStep(self.knifeUnbroken, self.breakKnife)
  self.choresTwo = PuzzleWrapperStep:new(self, self.breakTools, "Do Doris's chores.")
  self.tellDorisAgain = fromBasement(self.talkToDoris, "Tell Doris your chores are done.")
  self.goToFalador = fromBasement(self.sneakOut, "Sneak out the front door.")

  self.makeBomb = ConditionalStep:new(self, self.searchCrate, "Make a decoy bomb and throw it near the knight by the door.")
    :addStep(self.bombThrowing, self.watchBomb)
    :addStep(self.litBomb, self.throwBomb)
    :addStep(self.decoyHelmet, self.lightFuse)
    :addStep(Logic.AND(self.helmetWithGunpowder, self.note), self.noteOnHelmet)
    :addStep(Logic.AND(self.helmet, self.gunpowder), self.gunpowderOnHelmet)
    :addStep(Logic.NOT(self.note), self.pickUpNote)
    :addStep(Logic.AND(Logic.NOT(self.helmet), Logic.NOT(self.helmetWithGunpowder)), self.searchArmour)
  self.passGuards = ConditionalStep:new(self, self.waitForGuardOne, "Sneak past the White Knights to the tower door.")
    :addStep(Logic.NOT(self.bombThrown), self.makeBomb)
    :addStep(self.inCorridor, self.enterTower)
    :addStep(self.onRoofWall, self.enterTower)
    :addStep(Logic.AND(self.onSafespot, self.guardsTwoThreeGo), self.enterTower)
    :addStep(self.onSafespot, self.waitForGuardTwo)
    :addStep(self.onSouthEdge, self.runSouthEdge)
    :addStep(Logic.AND(self.atRoofDoor, self.guardOneGo), self.runSouthEdge)
  self.roof = PuzzleWrapperStep:new(self, self.passGuards, "Sneak past the White Knights to the tower door.")
  self.drinkGame = ConditionalStep:new(self, self.talkToAmik, "Serve Sir Amik the drinks he asks for.")
    :addStep(Logic.NOT(self.onAmikRooftop), self.passGuards)
    :addStep(self.amikRequest, self.giveDrink)
  for i in ipairs(drinks) do
    self.drinkGame:addStep(self.amikAsks[i], self.getDrink[i])
  end
  self.serveAmik = PuzzleWrapperStep:new(self, self.drinkGame, "Serve Sir Amik the drinks he demands.")

  self.meetDorisMuddy = fromBasement(self.talkToDorisMuddy, "Talk to Doris upstairs.")
  self.choresThree = PuzzleWrapperStep:new(self, self.doChores:copy(), "Do Doris's chores.")

  self.formTaskforce = fromHouse(
    ConditionalStep:new(self, self.recruitRats, "Form a hell-rat taskforce in the basement.")
      :addStep(Logic.NOT(self.ratLeadersSpokenTo), self.talkToRatLeaders),
    "Form a hell-rat taskforce in the basement."
  )
  self.smuggleRats = ConditionalStep:new(self, self.enterCell, "Smuggle three hell-rats past Shantay.")
    :addStep(Logic.NOT(self.inShantayPass), self.climbStairs)
    :addStep(Logic.NOT(self.shantaySpokenTo), self.talkToShantay)
    :addStep(Logic.AND(self.onWall, self.shellRat), self.throwShellRat)
    :addStep(self.onWall, self.climbDownWall)
    :addStep(Logic.AND(self.inCell, self.needJewel), self.talkToShadyMan)
    :addStep(Logic.AND(self.inCell, self.needBarrel), self.searchCellBarrel)
    :addStep(self.inCell, self.leaveCell)
    :addStep(Logic.AND(self.needCoconut, self.coconut), self.useCoconutOnShantay)
    :addStep(Logic.AND(self.needCoconut, self.coconutOnGround), self.pickUpCoconut)
    :addStep(self.needCoconut, self.shakeTree)
    :addStep(self.shell, self.fillShell)
    :addStep(self.shellRat, self.climbWall)
    :addStep(Logic.AND(Logic.NOT(self.strangerBribed), self.coconutDrink), self.enterCell)
    :addStep(Logic.AND(Logic.NOT(self.ropeSmuggled), self.rope), self.ropeOnTree)
    :addStep(Logic.AND(Logic.NOT(self.ropeSmuggled), self.jewel), self.bribeBorderGuard)
    :addStep(Logic.AND(Logic.NOT(self.ropeSmuggled), self.guardBribed), self.askGuardForRope)
    :addStep(self.barrel, self.fillBarrel)
    :addStep(Logic.AND(self.barrelWithRat, self.bankOpen, Logic.NOT(self.oldRug)), self.takeOldRug)
    :addStep(Logic.AND(self.barrelWithRat, Logic.NOT(self.oldRug)), self.useShantayChest)
    :addStep(self.bankOpen, self.closeBank)
    :addStep(self.barrelWithRat, self.rugOnBarrel)
    :addStep(self.carpetBarrel, self.rollBarrel)
    :addStep(self.allSmuggled, self.talkToShantay)
  self.smuggle = PuzzleWrapperStep:new(self, self.smuggleRats, "Smuggle your three hell-rats past Shantay.")
  self.findHole = PuzzleWrapperStep:new(self, self.searchTwinklingHole, "Find the way to the meeting through the holes.")
  self.followVoices = ConditionalStep:new(self, self.enterRatHole, "Follow the voices through the holes.")
    :addStep(Logic.AND(self.holesDone, self.atEntrance), self.tryEntrance)
  self.ratHoles = PuzzleWrapperStep:new(self, self.followVoices, "Find the way to the meeting through the holes.")
  self.cleanBedAgain = fromHouse(self.finalPlan, "Clean your bed in the basement.")
  self.gatherRats = fromHouse(self.catchRats, "Catch 5 hell-rats in the basement.")
  self.finishQuest = fromBasement(self.talkToDorisFinal, "Talk to Doris upstairs.")
end

function Dave:loadSteps()
  local steps = {
    [0] = self.goToDave,
    [5] = self.goToDave,
    [10] = self.admireMirror,
    [11] = self.meetDoris,
    [15] = self.meetDoris,
    [20] = self.meetDoris,
    [25] = self.choresOne,
    [30] = self.tellDoris,
    [40] = self.findSpellbook,
    [45] = self.useSpellbook,
    [51] = self.lastRune,
    [55] = self.talkToMage,
    [60] = self.meetDorisGrounded,
    [65] = self.choresTwo,
    [70] = self.choresTwo,
    [75] = self.tellDorisAgain,
    [76] = self.goToFalador,
    [80] = self.goToFalador,
    [85] = self.roof,
    [86] = self.serveAmik,
    [90] = self.meetDorisMuddy,
    [95] = self.choresThree,
    [96] = self.choresThree,
    [100] = self.formTaskforce,
    [101] = self.smuggle,
    [102] = self.findHole,
    [103] = self.ratHoles,
    [105] = self.enterMeeting,
    [110] = self.grabDave,
    [115] = self.grabDave,
    [121] = self.grabDave,
    [125] = self.cleanBedAgain,
    [130] = self.gatherRats,
    [140] = self.gatherRats,
    [145] = self.finishQuest,
  }
  --re-entry at an away stage lands you in the house so it needs another gate
  for _, stage in ipairs({ 51, 55, 85, 86, 101, 102, 103, 105, 110, 115, 121 }) do
    steps[stage] = ConditionalStep:gated(self, self.inHouse, self.leaveHouse)(steps[stage])
  end
  --I couldn't be bothered to wrap everything, so this just loops
  for v, step in pairs(steps) do
    if v >= 10 and v ~= 145 then steps[v] = ConditionalStep:gated(self, Logic.NOT(self.inQuest), self.returnToDave)(step) end
  end
  return steps
end

function Dave:getGeneralRequirements() return { self.emptyBackpack, self.noFollower } end

function Dave:getWatchedRequirements() return self.amikRequest.carried end

function Dave:getSkillRequirements() return self.skillReqs end

function Dave:getSections()
  return {
    Section:new("Getting started", {
      self.goToDave,
      self.admireMirror,
      self.meetDoris,
    }),
    Section:new("Chores of doom", {
      self.choresOne,
      self.tellDoris,
      self.findSpellbook,
      self.readSpellbook,
      self.teleportToMage,
    }),
    Section:new("Making a withdrawal", {
      self.runeHunt,
      self.lastRune,
    }),
    Section:new("Double trouble", {
      self.talkToMage,
      self.meetDorisGrounded,
      self.choresTwo,
      self.tellDorisAgain,
      self.goToFalador,
    }),
    Section:new("Sneaking in", {
      self.roof,
      self.serveAmik,
    }),
    Section:new("Busted again", {
      self.meetDorisMuddy,
      self.choresThree,
    }),
    Section:new("Infiltrating", {
      self.formTaskforce,
      self.smuggle,
      self.findHole,
      self.ratHoles,
      self.enterMeeting,
      self.grabDave,
      self.cleanBedAgain,
      self.gatherRats,
    }),
    Section:new("Finishing up", {
      self.finishQuest,
    }),
  }
end

function Dave:getRewards()
  return {
    Reward:questPoints(2),
    Reward:experience(SkillType.MAGIC, 50000, true),
    Reward:experience(SkillType.HERBLORE, 20000, true),
    Reward:experience(SkillType.AGILITY, 20000, true),
    Reward:experience(SkillType.COOKING, 20000, true),
    Reward:new("Ability to catch Hell-Rats bare handed."),
    Reward:new("Eating spicy stew has a better chance to give positive stats and is guaranteed to boost stats by 2-6 levels."),
    Reward:new("Ability to chip teleport tablets to alternate teleport destination by using the tablet on Dave's spellbook."),
    Reward:item("Dave's spellbook (talk to Dave after quest)", 1, id.Obj.DAVE_REWARD_BOOK),
  }
end

return Dave
