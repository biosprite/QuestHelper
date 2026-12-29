--[[To reset:
!setvar CATCON_1 0
!setvar CATCON_2 0
!setvar CATCON_3 0
!setvar CATCON_4 0
!setvar ME3_BASE 0
!setvar ME3_BASE2 0
!setvar ME3_BASE3 0
!setvar SEREN_PERM 0
!setvar SEREN_PERM_2 0
!setvar FOTG2_PERM 0

To meet the requirements:
!setvar ELENAQUEST 29
!setvar BIOHAZARD 16
!setvar UPASS 10
!setvar REGICIDE_QUEST 15
]]
local ConditionalStep = require("src/steps/conditional")
local DetailedStep = require("src/steps/detailed")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")
local PuzzleWrapperStep = require("src/steps/puzzle_wrapper")
local ShopStep = require("src/steps/shop")
local WidgetStep = require("src/steps/widget")

local Coords = require("src/coords")
local CostRequirement = require("src/requirements/cost")
local FreeInventorySlotRequirement = require("src/requirements/freeinvslot")
local FreeSlotsRequirement = require("src/requirements/freeslots")
local ItemRequirement = require("src/requirements/item")
local Lodestones = require("src/data/lodestones")
local Logic = require("src/requirements/logic")
local Requirement = require("src/requirements/requirement")
local SkillRequirement = require("src/requirements/skill")
local VarRequirement = require("src/requirements/var")
local WidgetRequirement = require("src/requirements/widget")
local ZoneRequirement = require("src/requirements/zone")

local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")
local Settings = require("src/core/settings")

local wp = Coords.worldPoint
local Zone = Coords.Zone

local npc = {
  guard = { id = id.NPC.REGICIDE_TYRAS_LAZY_GUARD, loc = wp(2181, 3186, 0) },
  hining = { id = id.NPC.REGICIDE_GENERAL_HINING, loc = wp(2186, 3149, 0) },
  engineer = { id = { id.NPC.CATCON_CATAPULT_ENGINEER_VISIBLE, id.NPC.CATCON_CATAPULT_ENGINEER }, loc = wp(2183, 3200, 0) },
  shopkeeper = { id = { id.NPC.GENERALSHOPKEEPER4, id.NPC.GENERALASSISTANT4 }, loc = wp(2957, 3386, 0) },
  rolad = { id = id.NPC.DWARFROCK_ROLAD, loc = wp(3019, 3453, 0) },
  thaki = { id = id.NPC.CATCON_NPC_DELIVERY_DWARF, loc = wp(3051, 3259, 0) },
  sailor = { id = { id.NPC.CATCON_DRUNKEN_SAILOR_SITTING, id.NPC.CATCON_SLEEPING_DRUNKEN_SAILOR }, loc = wp(3055, 3254, 0) },
}

local loc = {
  oldCampForest1 = { id = id.Loc.REGICIDE_CROSS_OVER3, loc = wp(2238, 3148, 0) },
  oldCampForest2 = { id = id.Loc.REGICIDE_CROSS_OVER2, loc = wp(2235, 3148, 0) },
  oldCampForest3 = { id = id.Loc.REGICIDE_CROSS_OVER1, loc = wp(2232, 3148, 0) },
  tripwire1 = { id = id.Loc.REGICIDE_TRAP_TRIPWIRE, loc = wp(2220, 3153, 0) },
  tripwire2 = { loc = wp(2215, 3154, 0) },
  northForest1 = { id = id.Loc.REGICIDE_CROSS_OVER3, loc = wp(2216, 3161, 0) },
  northForest2 = { id = id.Loc.REGICIDE_CROSS_OVER2, loc = wp(2216, 3164, 0) },
  northForest3 = { id = id.Loc.REGICIDE_CROSS_OVER3, loc = wp(2216, 3167, 0) },
  campForest1 = { id = id.Loc.REGICIDE_CROSS_OVER2_TYRAS_CAMP, loc = wp(2187, 3169, 0) },
  campForest2 = { id = id.Loc.REGICIDE_CROSS_OVER3, loc = wp(2187, 3166, 0) },
  campForest3 = { id = id.Loc.REGICIDE_CROSS_OVER1_TYRAS_CAMP, loc = wp(2187, 3163, 0) },
  leaves = { id = id.Loc.REGICIDE_PITFALL_MID, loc = wp(2209, 3203, 0) },
  pitRocks = { id = id.Loc.REGICIDE_TRAP_HAND_HOLDS },
  sticks = { id = id.Loc.REGICIDE_TRAP_WOODSPRING, loc = wp(2181, 3209, 0) },
}

local route = {
  lodestoneToLeaves = {
    wp(2253, 3150, 0),
    wp(2242, 3161, 0),
    wp(2233, 3173, 0),
    wp(2232, 3177, 0),
    wp(2221, 3183, 0),
    wp(2218, 3190, 0),
    wp(2212, 3196, 0),
    wp(2209, 3201, 0),
    wp(2209, 3202, 0),
  },
  leavesToSticks = {
    wp(2209, 3205, 0),
    wp(2209, 3208, 0),
    wp(2207, 3211, 0),
    wp(2202, 3217, 0),
    wp(2193, 3219, 0),
    wp(2188, 3219, 0),
    wp(2188, 3218, 0),
    wp(2186, 3218, 0),
    wp(2186, 3215, 0),
    wp(2184, 3215, 0),
    wp(2184, 3212, 0),
    wp(2181, 3212, 0),
    wp(2181, 3210, 0),
  },
}

local antipoisons = {}
--all antipoison potions share a param, so no id list
---@class CatapultConstructionAntipoison: Requirement
local CatapultConstructionAntipoison = setmetatable({}, { __index = Requirement })
CatapultConstructionAntipoison.__index = CatapultConstructionAntipoison

function CatapultConstructionAntipoison:_check()
  local backpack = Inventory.Find(config.Inv.INV) --[[@as Inv?]]
  for _, slot in ipairs(backpack and backpack:GetSlots() or {}) do
    local objId = slot.obj and slot.obj.id or -1
    if objId >= 0 then
      if antipoisons[objId] == nil then
        local item = config.Obj.FromID(objId)
        local doses = item:HasParam(config.Param.POTION_STRUCT) and item:GetParamValue(config.Param.POTION_STRUCT)
        local info = doses and doses:HasParam(config.Param.POTION_INFO) and doses:GetParamValue(config.Param.POTION_INFO)
        antipoisons[objId] = info and info:GetParamValue(config.Param.POTION_INFO_ANTI_POISON) == 1 or false
      end
      if antipoisons[objId] then return true end
    end
  end
  return false
end

function CatapultConstructionAntipoison:indeterminate() return false end

local button = {
  showPurple = id.Component.CATCON_REPAIR_PUZZLE__LEFT_SIDE_SELECTOR,
  showOrange = id.Component.CATCON_REPAIR_PUZZLE__RIGHT_SIDE_SELECTOR,
  rotateLeft = id.Component.CATCON_REPAIR_PUZZLE_SIDE__CATCON_ROTATE_LEFT,
  rotateRight = id.Component.CATCON_REPAIR_PUZZLE_SIDE__CATCON_ROTATE_RIGHT,
  left = id.Component.CATCON_REPAIR_PUZZLE_SIDE__CATCON_CATAPULT_LEFT_ARROW,
  right = id.Component.CATCON_REPAIR_PUZZLE_SIDE__CATCON_CATAPULT_RIGHT_ARROW,
  up = id.Component.CATCON_REPAIR_PUZZLE_SIDE__CATCON_CATAPULT_UP_ARROW,
  down = id.Component.CATCON_REPAIR_PUZZLE_SIDE__CATCON_CATAPULT_DOWN_ARROW,
  moreCounterweight = id.Component.CATCON_CALIBRATION_PUZZLE_CONTROL__32PX_ARROW_UP,
  lessCounterweight = id.Component.CATCON_CALIBRATION_PUZZLE_CONTROL__32PX_ARROW_DOWN,
  aimLeft = id.Component.CATCON_CALIBRATION_PUZZLE_CONTROL__32PX_ARROW_LEFT,
  aimRight = id.Component.CATCON_CALIBRATION_PUZZLE_CONTROL__32PX_ARROW_RIGHT,
  fire = id.Component.CATCON_CALIBRATION_PUZZLE_CONTROL__POSITIVE_CLICK,
}

--each part in the order we place them, what x and y they need to be at and at what rotation, side 0 is purple, side 1 is orange
local parts = {
  { name = "3X1", selected = 1, x = 5, y = 9, rot = 0, side = 0 },
  { name = "R_4X2", selected = 8, x = 8, y = 8, rot = 2, side = 0 },
  { name = "T", selected = 4, x = 11, y = 8, rot = 1, side = 0 },
  { name = "2X1", selected = 0, x = 14, y = 9, rot = 0, side = 0 },
  { name = "R_3X2", selected = 7, x = 11, y = 7, rot = 0, side = 0 },
  { name = "4X1", selected = 2, x = 11, y = 4, rot = 1, side = 0 },
  { name = "T_LEFT", selected = 5, x = 5, y = 8, rot = 3, side = 1 },
  { name = "5X1", selected = 3, x = 4, y = 4, rot = 3, side = 1 },
  { name = "Z", selected = 9, x = 7, y = 7, rot = 0, side = 1 },
  { name = "T_RIGHT", selected = 6, x = 10, y = 8, rot = 2, side = 1 },
}

--each target, counterweight and direction needed to hit
local rocks = {
  { hit = "CATCON_TARGET_ROCK1", counterweight = 0, direction = 3 },
  { hit = "CATCON_TARGET_ROCK3", counterweight = 6, direction = 1 },
  { hit = "CATCON_TARGET_ROCK2", counterweight = 5, direction = 7 },
}

local function repairClicks()
  local vars = var.VarPlayer
  for _, part in ipairs(parts) do --for each part
    local prefix = "CATCON_" .. part.name
    local x, y, rot, side =
      vars[prefix .. "_X"].value, vars[prefix .. "_Y"].value, vars[prefix .. "_ROT"].value, vars[prefix .. "_SIDE"].value --get current value from vars
    if x ~= part.x or y ~= part.y or rot ~= part.rot or side ~= part.side then --if they don't match the solved values
      if vars.CATCON_SELECTED_SIDE.value ~= part.side then --if found part isn't on the current side
        return { { component = part.side == 0 and button.showPurple or button.showOrange } } --return the 'flip' button
      end
      if vars.CATCON_SELECTED.value ~= part.selected or side ~= part.side then --if part isn't selected
        return { { component = id.Component["CATCON_REPAIR_PUZZLE__" .. part.name .. "_ICON_SELECT"] } } --return the part icon
      end
      local turns = (part.rot - rot) % 4
      return { --negative numbers get filtered out upstream, couldn't be bothered
        { component = button.rotateRight, clicks = turns < 3 and turns or 0 },
        { component = button.rotateLeft, clicks = turns == 3 and 1 or 0 },
        { component = button.right, clicks = part.x - x },
        { component = button.left, clicks = x - part.x },
        { component = button.down, clicks = part.y - y },
        { component = button.up, clicks = y - part.y },
      }
    end
  end
  return {}
end

local function aimingClicks()
  local vars = var.VarPlayer
  for _, rock in ipairs(rocks) do
    if vars[rock.hit].value == 0 then
      local counterweight, direction = vars.CATCON_2X1_X.value, vars.CATCON_2X1_Y.value
      if counterweight == rock.counterweight and direction == rock.direction then return { { component = button.fire } } end
      return {
        { component = button.moreCounterweight, clicks = rock.counterweight - counterweight },
        { component = button.lessCounterweight, clicks = counterweight - rock.counterweight },
        { component = button.aimLeft, clicks = rock.direction - direction },
        { component = button.aimRight, clicks = direction - rock.direction },
      }
    end
  end
  return {}
end

---@class CatapultPuzzleClick
---@field component integer
---@field clicks integer? nothing is drawn at 0 or less, left out = box without a number

--writes on each button how many clicks it still needs
---@class CatapultPuzzleStep: WidgetStep
---@field counts fun(): CatapultPuzzleClick[]
---@field private _shown string
---@field private _labels table<integer, ui.Text>
local CatapultPuzzleStep = setmetatable({}, WidgetStep)
CatapultPuzzleStep.__index = CatapultPuzzleStep

---@param helper Helper
---@param text string
---@param counts fun(): CatapultPuzzleClick[] called every render interval
---@return CatapultPuzzleStep
function CatapultPuzzleStep:new(helper, text, counts)
  local s = WidgetStep.new(self, helper, text, {})
  s.counts = counts
  s._shown = ""
  s._labels = {}
  return s
end

---@protected
function CatapultPuzzleStep:clear()
  WidgetStep.clear(self)
  for _, label in pairs(self._labels) do
    label:Destroy()
  end
  self._labels = {}
end

---@protected
function CatapultPuzzleStep:_renderContent()
  local ids, clicks, signature = {}, {}, ""
  for _, count in ipairs(self.counts()) do
    if not count.clicks or count.clicks > 0 then
      ids[#ids + 1] = count.component
      clicks[count.component] = count.clicks
      signature = signature .. count.component .. ":" .. (count.clicks or "") .. ","
    end
  end

  if signature ~= self._shown then
    self:clear()
    self._shown = signature
  end
  self.staticIds = ids
  WidgetStep._renderContent(self)
  if not Settings.get("widgets") then return end
  for _, component in ipairs(ids) do
    local target = ui.Interfaces:GetComponent(component)
    if clicks[component] and not self._labels[component] and target and target.parent then
      local parent = target.parent
      ---@cast parent ui.ComponentCollection
      local label = ui.Text.new(parent)
      label:SetPos(target.x, target.y)
      label:SetSize(target.width, target.height)
      label:AlignTo(ui.AlignMode.CENTRE)
      label.font = id.Font.MUSEO_SANS_27PT_BOLD
      label.colour = Settings.vector("inProgressColour", 1)
      label.isShadowed = true
      label.content = tostring(clicks[component])
      label.clickthrough = true
      self._labels[component] = label
    end
  end
end

---@class CatapultConstruction: QuestHelper
local CatapultConstruction = QuestHelper:new("Catapult Construction", "CATAPULT_CONSTRUCTION")

function CatapultConstruction:setupZones()
  self.pits = Zone:new(wp(2311, 9640, 0), wp(2359, 9661, 0))
  self.lodestoneArea = {
    Zone:new(wp(2239, 3121, 0), wp(2274, 3171, 0)),
    Zone:new(wp(2207, 3180, 0), wp(2233, 3197, 0)),
    Zone:new(wp(2229, 3153, 0), wp(2238, 3180, 0)),
    Zone:new(wp(2274, 3115, 0), wp(2283, 3128, 0)),
    Zone:new(wp(2249, 3114, 0), wp(2258, 3120, 0)),
    Zone:new(wp(2203, 3191, 0), wp(2212, 3202, 0)),
    Zone:new(wp(2225, 3175, 0), wp(2235, 3184, 0)),
    Zone:new(wp(2236, 3136, 0), wp(2238, 3145, 0)),
  }
  self.bearArea = {
    Zone:new(wp(2186, 3208, 0), wp(2227, 3232, 0)),
    Zone:new(wp(2214, 3233, 0), wp(2222, 3244, 0)),
    Zone:new(wp(2202, 3203, 0), wp(2210, 3237, 0)),
    Zone:new(wp(2181, 3209, 0), wp(2229, 3215, 0)),
  }
  self.clearing = {
    Zone:new(wp(2175, 3198, 0), wp(2188, 3207, 0)),
    Zone:new(wp(2176, 3208, 0), wp(2181, 3208, 0)),
    Zone:new(wp(2176, 3209, 0), wp(2180, 3211, 0)),
  }
  self.ambushArea = {
    Zone:new(wp(2212, 3119, 0), wp(2232, 3152, 0)),
    Zone:new(wp(2205, 3116, 0), wp(2217, 3130, 0)),
    Zone:new(wp(2233, 3125, 0), wp(2238, 3131, 0)),
    Zone:new(wp(2225, 3153, 0), wp(2228, 3159, 0)),
  }
  self.pastTripwire = {
    Zone:new(wp(2212, 3154, 0), wp(2221, 3160, 0)),
    Zone:new(wp(2217, 3153, 0), wp(2221, 3153, 0)),
  }
  self.catapultArea = {
    Zone:new(wp(2162, 3170, 0), wp(2202, 3197, 0)),
    Zone:new(wp(2145, 3136, 0), wp(2169, 3256, 0)),
    Zone:new(wp(2203, 3169, 0), wp(2224, 3179, 0)),
    Zone:new(wp(2170, 3142, 0), wp(2174, 3212, 0)),
    Zone:new(wp(2170, 3241, 0), wp(2172, 3256, 0)),
    Zone:new(wp(2203, 3180, 0), wp(2206, 3185, 0)),
    Zone:new(wp(2225, 3166, 0), wp(2227, 3170, 0)),
    Zone:new(wp(2175, 3156, 0), wp(2177, 3165, 0)),
  }
  self.tyrasCamp = {
    Zone:new(wp(2178, 3125, 0), wp(2200, 3164, 0)),
    Zone:new(wp(2175, 3123, 0), wp(2178, 3155, 0)),
  }
  self.oldCampForest1Gap = Zone:new(wp(2236, 3148, 0), wp(2238, 3150, 0))
  self.oldCampForest2Gap = Zone:new(wp(2233, 3148, 0), wp(2235, 3150, 0))
  self.northForest1Gap = Zone:new(wp(2216, 3161, 0), wp(2218, 3163, 0))
  self.northForest2Gap = Zone:new(wp(2216, 3164, 0), wp(2218, 3168, 0))
  self.campForest1Gap = Zone:new(wp(2187, 3167, 0), wp(2189, 3169, 0))
  self.campForest2Gap = Zone:new(wp(2187, 3165, 0), wp(2189, 3166, 0))
end

function CatapultConstruction:setupRequirements()
  self.inPit = ZoneRequirement:new(self.pits)
  self.inLodestoneArea = ZoneRequirement:new(self.lodestoneArea)
  self.inBearArea = ZoneRequirement:new(self.bearArea)
  self.inClearing = ZoneRequirement:new(self.clearing)
  self.inAmbushArea = ZoneRequirement:new(self.ambushArea)
  self.inPastTripwire = ZoneRequirement:new(self.pastTripwire)
  self.inCatapultArea = ZoneRequirement:new(self.catapultArea)
  self.inTyrasCamp = ZoneRequirement:new(self.tyrasCamp)
  self.inOldCampForest1 = ZoneRequirement:new(self.oldCampForest1Gap)
  self.inOldCampForest2 = ZoneRequirement:new(self.oldCampForest2Gap)
  self.inNorthForest1 = ZoneRequirement:new(self.northForest1Gap)
  self.inNorthForest2 = ZoneRequirement:new(self.northForest2Gap)
  self.inCampForest1 = ZoneRequirement:new(self.campForest1Gap)
  self.inCampForest2 = ZoneRequirement:new(self.campForest2Gap)

  self.letterOpen = WidgetRequirement:new("static", id.Component.CATCON_ENGINEER_LETTER__MAINMODAL_WINDOW, true, false)
  self.shopOpen = WidgetRequirement:new("static", id.Component.SHOP_MAIN__MAINMODAL_WINDOW, true, false)
  self.repairOpen = WidgetRequirement:new("static", id.Component.CATCON_REPAIR_PUZZLE__MAIN_LAYER, true, false)
  self.aimingOpen = WidgetRequirement:new("static", id.Component.CATCON_CALIBRATION_PUZZLE_CONTROL__BASE, true, false)
  self.allRocksHit = Logic.AND(
    VarRequirement:new("CATCON_TARGET_ROCK1", 1),
    VarRequirement:new("CATCON_TARGET_ROCK2", 1),
    VarRequirement:new("CATCON_TARGET_ROCK3", 1)
  )

  self.agility56 = SkillRequirement:new(SkillType.AGILITY, 56, true, "56 Agility")
  self.antipoison = CatapultConstructionAntipoison:new("Antipoison"):setDisplayItemId(id.Obj._4DOSEANTIPOISON):setNote("For the tripwire")

  self.planks = ItemRequirement:new("Mahogany plank", id.Obj.PLANK_MAHOGANY, 10)
  self.nails = ItemRequirement:new("Mithril nails (or better)", { id.Obj.NAILS_MITHRIL, id.Obj.NAILS_ADAMANT, id.Obj.NAILS_RUNE }, 90)
  self.saw = ItemRequirement:new("Saw", id.Obj.POH_SAW):includeToolBelt("TOOLBELT_SAW"):costs(13)
  self.hammer = ItemRequirement:new("Hammer", id.Obj.HAMMER):includeToolBelt("TOOLBELT_HAMMER"):costs(13)
  self.knife = ItemRequirement:new("Knife", id.Obj.KNIFE):includeToolBelt("TOOLBELT_KNIFE"):costs(25)

  self.letter = ItemRequirement:new("Engineer's letter", id.Obj.CATCON_LETTER)
  self.schematics = ItemRequirement:new("Catapult schematics", id.Obj.CATCON_CATAPULT_PLANS)
  self.schematicsToRead = ItemRequirement:new("Catapult schematics", id.Obj.CATCON_CATAPULT_PLANS):setHighlightInInventory()
  self.hat = ItemRequirement:new("Sailor's hat", id.Obj.CATCON_SAILOR_HAT)
  self.hatWorn = ItemRequirement:new("Sailor's hat", id.Obj.CATCON_SAILOR_HAT):equipped()
  self.metalParts = ItemRequirement:new("Metal catapult parts", id.Obj.CATCON_METAL_PARTS)
  self.woodenParts = ItemRequirement:new("Mahogany catapult part", {
    id.Obj.CATCON_WOODEN_PART_1,
    id.Obj.CATCON_WOODEN_PART_2,
    id.Obj.CATCON_WOODEN_PART_3,
    id.Obj.CATCON_WOODEN_PART_4,
    id.Obj.CATCON_WOODEN_PART_5,
    id.Obj.CATCON_WOODEN_PART_6,
    id.Obj.CATCON_WOODEN_PART_7,
    id.Obj.CATCON_WOODEN_PART_8,
    id.Obj.CATCON_WOODEN_PART_9,
    id.Obj.CATCON_WOODEN_PART_10,
  }, 10)
  self.anyWoodenPart = self.woodenParts:quantity(1)

  self.toolCost = CostRequirement:new({ self.saw, self.hammer, self.knife })
  self.toolSlots = FreeSlotsRequirement:new({ self.saw, self.hammer, self.knife })
  self.oneFreeSlot = FreeInventorySlotRequirement:new(1)
  self.twoFreeSlots = FreeInventorySlotRequirement:new(2)

  self.partsMissing = Logic.NOT(self.woodenParts)
  self.toolsMissing = Logic.NAND(self.saw, self.hammer, self.knife)
  self.needsTools = Logic.AND(self.partsMissing, self.toolsMissing)
  self.canBuySaw = Logic.AND(self.shopOpen, Logic.NOT(self.saw))
  self.canBuyHammer = Logic.AND(self.shopOpen, Logic.NOT(self.hammer))
  self.canMakeParts = Logic.AND(
    self.schematics,
    self.saw,
    self.hammer,
    self.knife,
    Logic.OR(
      Logic.AND(Logic.NOT(self.anyWoodenPart), self.planks, self.nails),
      Logic.AND(self.anyWoodenPart, self.partsMissing, self.planks:quantity(1), self.nails:quantity(9))
    )
  )

  self.itemReqs = {
    self.planks,
    self.nails,
    self.saw:copy():setObtainableDuringQuest(),
    self.hammer:copy():setObtainableDuringQuest(),
    self.knife:copy():setObtainableDuringQuest(),
  }
  self.itemRecs = { self.antipoison }
  self.skillReqs = {
    SkillRequirement:new(SkillType.CONSTRUCTION, 44),
    SkillRequirement:new(SkillType.FLETCHING, 42),
    SkillRequirement:new(SkillType.AGILITY, 56, true),
    SkillRequirement:new(SkillType.SMITHING, 30):setNote("To smith the mithril nails"):ironman(),
    SkillRequirement:new(SkillType.WOODCUTTING, 60):setNote("To cut mahogany logs. Carnillean Rising also rewards 10 planks"):ironman(),
  }
end

function CatapultConstruction:setupSteps()
  self.teleportToTirannwn = DetailedStep:new(self, "Teleport to the Tirannwn lodestone."):addTele(Lodestones.Tirannwn)
  self.enterOldCampForest1 =
    LocStep:new(self, "Enter the dense forest west of the lodestone.", loc.oldCampForest1.id, loc.oldCampForest1.loc, self.agility56)
      :addCoords({ loc.oldCampForest1.loc })
  self.enterOldCampForest2 =
    LocStep:new(self, "Keep going west through the dense forest.", loc.oldCampForest2.id, loc.oldCampForest2.loc, self.agility56)
      :addCoords({ loc.oldCampForest2.loc })
  self.enterOldCampForest3 =
    LocStep:new(self, "Keep going west through the dense forest.", loc.oldCampForest3.id, loc.oldCampForest3.loc, self.agility56)
      :addCoords({ loc.oldCampForest3.loc })
  self.stepOverTripwire = LocStep:new(self, "Head north-west and step over the tripwire.", loc.tripwire1.id, loc.tripwire1.loc)
    :addCoords({ loc.tripwire1.loc, loc.tripwire2.loc })
    :addRecommended(self.antipoison)
  self.enterNorthForest1 = LocStep
    :new(self, "Enter the dense forest to the north.", loc.northForest1.id, loc.northForest1.loc, self.agility56)
    :addCoords({ loc.northForest1.loc })
  self.enterNorthForest2 =
    LocStep:new(self, "Keep going north through the dense forest.", loc.northForest2.id, loc.northForest2.loc, self.agility56)
      :addCoords({ loc.northForest2.loc })
  self.enterNorthForest3 =
    LocStep:new(self, "Keep going north through the dense forest.", loc.northForest3.id, loc.northForest3.loc, self.agility56)
      :addCoords({ loc.northForest3.loc })
  self.enterCampForest1 =
    LocStep:new(self, "Enter the dense forest south of the catapult.", loc.campForest1.id, loc.campForest1.loc, self.agility56)
      :addCoords({ loc.campForest1.loc })
  self.enterCampForest2 = LocStep
    :new(self, "Keep going south through the dense forest.", loc.campForest2.id, loc.campForest2.loc, self.agility56)
    :addCoords({ loc.campForest2.loc })
  self.enterCampForest3 = LocStep
    :new(self, "Keep going south through the dense forest.", loc.campForest3.id, loc.campForest3.loc, self.agility56)
    :addCoords({ loc.campForest3.loc })
  self.jumpLeaves = LocStep:new(self, "Head north-west and jump over the leaves.", loc.leaves.id, loc.leaves.loc)
    :addCoords({ loc.leaves.loc })
    :addRoute(route.lodestoneToLeaves, true)
  self.climbOutOfPit = LocStep:new(self, "Climb the protruding rocks to get out of the pit.", loc.pitRocks.id)
    :allowMultipleHighlights(false)
  self.passSticks = LocStep:new(self, "Head west past the bears and pass the sticks to the south.", loc.sticks.id, loc.sticks.loc)
    :addCoords({ loc.sticks.loc })
    :addRoute(route.leavesToSticks, true)

  local function toTyras(step, there, text)
    return ConditionalStep:new(self, self.teleportToTirannwn, text)
      :addStep(there, step)
      :addStep(self.inLodestoneArea, self.enterOldCampForest1)
      :addStep(self.inOldCampForest1, self.enterOldCampForest2)
      :addStep(self.inOldCampForest2, self.enterOldCampForest3)
      :addStep(self.inAmbushArea, self.stepOverTripwire)
      :addStep(self.inPastTripwire, self.enterNorthForest1)
      :addStep(self.inNorthForest1, self.enterNorthForest2)
      :addStep(self.inNorthForest2, self.enterNorthForest3)
      :addStep(self.inCatapultArea, self.enterCampForest1)
      :addStep(self.inCampForest1, self.enterCampForest2)
      :addStep(self.inCampForest2, self.enterCampForest3)
  end

  local function toEngineer(step, text)
    return ConditionalStep:new(self, self.teleportToTirannwn, text)
      :addStep(self.inClearing, step)
      :addStep(self.inBearArea, self.passSticks)
      :addStep(self.inPit, self.climbOutOfPit)
      :addStep(self.inLodestoneArea, self.jumpLeaves)
  end

  self.talkToGuard = NpcStep:new(self, "Talk to the Tyras guard by the catapult.", npc.guard.id, npc.guard.loc):addDialogStep(
    "Accept quest",
    "I guess you're going to get fired, then.",
    "What do you suggest?",
    "Alright, I'll go and speak to General Hining."
  )
  self.startQuest = toTyras(self.talkToGuard, self.inCatapultArea, "Talk to the Tyras guard by the catapult north of Tyras Camp.")
  self.talkToHining = NpcStep:new(self, "Talk to General Hining.", npc.hining.id, npc.hining.loc):addDialogStep(
    "So, the Tyras Camp catapult is broken?",
    "Perhaps I can help to repair it?",
    "General, I believe I can be of service to you."
  )
  self.visitHining = toTyras(self.talkToHining, self.inTyrasCamp, "Talk to General Hining in Tyras Camp."):addRequirements(self.oneFreeSlot)

  self.askForLetter = NpcStep:new(self, "Talk to General Hining for another engineer's letter.", npc.hining.id, npc.hining.loc)
    :addDialogStep("I'd better carry on trying to fix the catapult.")
  self.replaceLetter =
    toTyras(self.askForLetter, self.inTyrasCamp, "Talk to General Hining for another engineer's letter."):addRequirements(self.oneFreeSlot)
  self.talkToEngineer = NpcStep:new(self, "Talk to the catapult engineer.", npc.engineer.id, npc.engineer.loc)
    :addDialogStep("General Hining asked me to find you.", "I'm quite an experienced carpenter.")
  self.findEngineer = toEngineer(self.talkToEngineer, "Take the engineer's letter to the catapult engineer.")
  self.deliverLetter =
    ConditionalStep:new(self, self.findEngineer):addStep(Logic.NOT(self.letter), self.replaceLetter):setOverviewStep(self.findEngineer)
  self.askToReadLetter = NpcStep:new(self, "Ask the catapult engineer to let you read the letter.", npc.engineer.id, npc.engineer.loc)
    :addDialogStep("Can I read the letter?")
  self.closeLetter = WidgetStep:new(self, "Close the letter.", id.Component.CATCON_ENGINEER_LETTER__MAINMODAL_WINDOW_CLOSE_BUTTON)
  self.askForSchematics =
    NpcStep:new(self, "Talk to the catapult engineer for new schematics.", npc.engineer.id, npc.engineer.loc, self.oneFreeSlot)
  self.readLetter =
    toEngineer(self.askToReadLetter, "Ask the engineer to let you read the letter."):addSubSteps(self.closeLetter, self.askForSchematics)

  self.tradeShopkeeper = NpcStep:new(
    self,
    "Trade the shopkeeper at the Falador general store.<br><br>You can add the tools to your tool belt.",
    npc.shopkeeper.id,
    npc.shopkeeper.loc
  )
    :setRightClick()
    :addTele()
  self.buySaw = ShopStep:new(self, "Buy a saw.", id.Obj.POH_SAW, npc.shopkeeper.loc)
  self.buyHammer = ShopStep:new(self, "Buy a hammer.", id.Obj.HAMMER, npc.shopkeeper.loc)
  self.buyKnife = ShopStep:new(self, "Buy a knife.", id.Obj.KNIFE, npc.shopkeeper.loc)
  self.buyTools = ConditionalStep:new(self, self.tradeShopkeeper, "Buy a saw, hammer and knife at the Falador general store.")
    :addRequirements({ self.toolCost, self.toolSlots })
    :addStep(self.canBuySaw, self.buySaw)
    :addStep(self.canBuyHammer, self.buyHammer)
    :addStep(self.shopOpen, self.buyKnife)
    :setVisibleWhen(self.needsTools)
  self.buyToolsLate = ConditionalStep:new(self, self.tradeShopkeeper, "Buy the tools you're missing at the Falador general store.")
    :addRequirements({ self.toolCost, self.toolSlots })
    :addStep(self.canBuySaw, self.buySaw)
    :addStep(self.canBuyHammer, self.buyHammer)
    :addStep(self.shopOpen, self.buyKnife)
  self.makeParts = DetailedStep:new(
    self,
    "Read the catapult schematics and make the repair parts.",
    nil,
    self.schematicsToRead,
    self.planks,
    self.nails,
    self.saw,
    self.hammer,
    self.knife
  ):addDialogStep("Make the repair parts.")
  self.remakeParts = DetailedStep:new(
    self,
    "Read the catapult schematics and make the missing parts.<br><br>Each missing part takes 1 mahogany plank and 9 nails.",
    nil,
    self.schematicsToRead,
    self.saw,
    self.hammer,
    self.knife
  ):addDialogStep("Make the repair parts.")
  self.makeWoodenParts = ConditionalStep:new(self, self.makeParts, "Read the schematics and make the wooden parts.")
    :addStep(self.anyWoodenPart, self.remakeParts)
  self.makePartsLate = ConditionalStep:new(self, self.makeParts, "Read the schematics and make the wooden parts.")
    :addStep(self.anyWoodenPart, self.remakeParts)
  self.talkToRolad = NpcStep:new(self, "Talk to Rolad at the Dwarven Mine entrance south of Ice Mountain.", npc.rolad.id, npc.rolad.loc)
    :addDialogStep("Can I have the metal parts for the Tyras Camp catapult please?")
    :addTele(Lodestones.Falador)
  self.gatherParts = ConditionalStep:new(self, self.talkToRolad)
    :addStep(self.letterOpen, self.closeLetter)
    :addStep(Logic.AND(self.inClearing, self.partsMissing, Logic.NOT(self.schematics)), self.askForSchematics)
    :addStep(self.canMakeParts, self.makeWoodenParts)
    :addStep(self.needsTools, self.buyTools)

  self.talkToThaki = NpcStep:new(self, "Talk to Thaki in the Port Sarim pub.", npc.thaki.id, npc.thaki.loc, self.twoFreeSlots):addTele()
  self.searchSailor = NpcStep:new(self, "Search the drunken sailor outside the pub.", npc.sailor.id, npc.sailor.loc, self.twoFreeSlots)
    :addDialogStep("You're right, I'm not a sailor.", "I am a sailor, honest.")
    :setRightClick()
    :addTele()
  self.wearHat = DetailedStep:new(self, "Wear the sailor's hat.", nil, self.hatWorn)
    :addDialogStep("You're right, I'm not a sailor.", "I am a sailor, honest.")
  self.sailorRow = DetailedStep:new(self, "Search the drunken sailor outside and wear his hat.")
    :addSubSteps(self.searchSailor, self.wearHat)
  self.showHatToThaki =
    NpcStep:new(self, "Talk to Thaki again with the hat on.", npc.thaki.id, npc.thaki.loc, self.hatWorn, self.oneFreeSlot):addTele()
  self.getMetalParts =
    ConditionalStep:new(self, self.searchSailor):addStep(self.hatWorn, self.showHatToThaki):addStep(self.hat, self.wearHat)

  self.replaceSchematics = toEngineer(self.askForSchematics, "Talk to the catapult engineer for new schematics.")
  self.showPartsToGuard = NpcStep:new(
    self,
    "Talk to the Tyras guard by the catapult.",
    npc.guard.id,
    npc.guard.loc,
    self.woodenParts,
    self.metalParts,
    self.saw,
    self.hammer,
    self.knife
  )
  self.bringParts = toTyras(self.showPartsToGuard, self.inCatapultArea, "Return to the Tyras guard by the catapult.")
  self.returnToGuard = ConditionalStep:new(self, self.bringParts, "Return to the Tyras guard with all the parts.")
    :addStep(Logic.NOT(self.metalParts), self.getMetalParts)
    :addStep(Logic.AND(self.partsMissing, Logic.NOT(self.schematics)), self.replaceSchematics)
    :addStep(self.toolsMissing, self.buyToolsLate)
    :addStep(self.partsMissing, self.makePartsLate)

  self.askGuard = NpcStep:new(self, "Talk to the Tyras guard.", npc.guard.id, npc.guard.loc)
    :addDialogStep("Yes, I'll have another go.", "Yes, I'll have a go.")
  self.repairSolver = CatapultPuzzleStep:new(self, "Click each highlighted button the number of times it says.", repairClicks)
  self.repairPuzzle = PuzzleWrapperStep:new(self, self.repairSolver, "Fit all ten parts onto the two sides of the catapult.")
  self.closeRepair = WidgetStep:new(self, "Close the window.", id.Component.CATCON_REPAIR_PUZZLE__COMPLETED_CLOSE_BUTTON)
  self.askToRepair = NpcStep:new(self, "Talk to the Tyras guard.", npc.guard.id, npc.guard.loc, self.saw, self.hammer, self.knife)
    :addDialogStep("Yes, I'll have another go.")
  self.resumeRepair = toTyras(self.askToRepair, self.inCatapultArea, "Talk to the Tyras guard to carry on with the repair.")
  self.repairCatapult = ConditionalStep:new(self, self.resumeRepair, "Repair the catapult.")
    :addStep(self.repairOpen, self.repairPuzzle)
    :addStep(self.toolsMissing, self.buyToolsLate)
    :addSubSteps(self.closeRepair)
  self.offerToTest = toTyras(self.askGuard, self.inCatapultArea, "Tell the guard you'll test the catapult.")
  self.finishRepair = ConditionalStep:new(self, self.offerToTest):addStep(self.repairOpen, self.closeRepair)

  self.watchCutscene = DetailedStep:new(self, "Watch the cutscene."):setAllowInCutscene()
  self.aimingSolver = CatapultPuzzleStep:new(self, "Click each highlighted button the number of times it says.", aimingClicks)
    :setAllowInCutscene()
  self.aimingHint = DetailedStep:new(self, "Hit the three target rocks."):setAllowInCutscene()
  self.aimingPuzzle = PuzzleWrapperStep:new(self, self.aimingSolver, self.aimingHint)
  self.testCatapult = ConditionalStep:new(self, self.offerToTest, "Hit the three target rocks.")
    :addStep(self.allRocksHit, self.watchCutscene)
    :addStep(self.aimingOpen, self.aimingPuzzle)

  self.claimReward = NpcStep:new(self, "Talk to the Tyras guard.", npc.guard.id, npc.guard.loc, self.twoFreeSlots)
  self.finishQuest = toTyras(self.claimReward, self.inCatapultArea, "Talk to the guard.")
end

function CatapultConstruction:loadSteps()
  return {
    [0] = self.startQuest,
    [2] = self.startQuest,
    [4] = self.startQuest,
    [5] = self.visitHining,
    [7] = self.visitHining,
    [9] = self.visitHining,
    [10] = self.deliverLetter,
    [15] = self.findEngineer,
    [16] = self.findEngineer,
    [18] = self.readLetter,
    [19] = self.gatherParts,
    [20] = self.talkToThaki,
    [25] = self.getMetalParts,
    [30] = self.returnToGuard,
    [35] = self.repairCatapult,
    [40] = self.finishRepair,
    [45] = self.offerToTest,
    [50] = self.testCatapult,
    [55] = self.finishQuest,
  }
end

function CatapultConstruction:getRequiredItems() return self.itemReqs end

function CatapultConstruction:getRecommendedItems() return self.itemRecs end

function CatapultConstruction:getSkillRequirements() return self.skillReqs end

function CatapultConstruction:getSections()
  return {
    Section:new("A rotten catapult", { self.startQuest, self.visitHining }, {}, { self.antipoison }),
    Section:new("The parts", {
      self.findEngineer,
      self.readLetter,
      self.buyTools,
      self.makeWoodenParts,
      self.talkToRolad,
      self.talkToThaki,
      self.sailorRow,
      self.showHatToThaki,
    }, { self.planks, self.nails, self.saw, self.hammer, self.knife }),
    Section:new(
      "Repairs and testing",
      { self.returnToGuard, self.repairCatapult, self.offerToTest, self.testCatapult, self.finishQuest },
      { self.woodenParts, self.metalParts, self.saw, self.hammer, self.knife },
      { self.antipoison }
    ),
  }
end

function CatapultConstruction:getRewards()
  return {
    Reward:questPoints(2),
    Reward:experience(SkillType.CONSTRUCTION, 15000),
    Reward:experience(SkillType.FLETCHING, 5000),
    Reward:item("Teak plank", 30, id.Obj.PLANK_TEAK),
    Reward:item("Coins", 2000, id.Obj.COINS),
    Reward:item("Adamant halberd", 1, id.Obj.ADAMANT_HALBERD),
    Reward:new("Increased damage when using the Castle Wars catapults"),
    Reward:item("Sailor's hat", 1, id.Obj.CATCON_SAILOR_HAT),
  }
end

return CatapultConstruction
