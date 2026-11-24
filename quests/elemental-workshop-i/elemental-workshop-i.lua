--local variables making sure we have required source material from internal codebases.
local Combat = require("src/requirements/combat")
local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local GroundItemRequirement = require("src/requirements/grounditem")
local ItemRequirement = require("src/requirements/item")
local LocStep = require("src/steps/loc")
local Logic = require("src/requirements/logic")
local NpcRequirement = require("src/requirements/npc")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")
local PuzzleWrapperStep = require("src/steps/puzzle_wrapper")
local QuestHelper = require("src/core/helpers/quest")
local Requirement = require("src/requirements/requirement")
local Reward = require("src/rewards")
local Section = require("src/section")
local SkillRequirement = require("src/requirements/skill")
local VarRequirement = require("src/requirements/var")
local ZoneRequirement = require("src/requirements/zone")

local wp = Coords.worldPoint
local EAST_VALVE = wp(2726, 9908, 0)
local WEST_VALVE = wp(2713, 9908, 0)
local FURNACE = wp(2725, 9874, 0)
local EARTH_ROOM = wp(2703, 9887, 0)

-- Only the elemental raised by mining a rock drops elemental ore.
--Find that rock elemental to mine.
local ROCK_ELEMENTAL = id.NPC.ELEM1_QIP_EARTH_ELEMENTAL_ROCK_VERSION
--find our furnaces and its current state.
local FURNACES = {
  id.Loc.ELEMENTAL_WORKSHOP_FURNACE,
  id.Loc.ELEMENTAL_WORKSHOP_FURNACE_OUT,
  id.Loc.ELEMENTAL_WORKSHOP_FURNACE_LIT,
}
--do we have these flags, this will help progress to the next stage or needed item.
local PROGRESS_FLAGS = {
  "ELEMENTAL_WORKSHOP_BOOK",
  "ELEMENTAL_WORKSHOP_KEY",
  "ELEMENTAL_WORKSHOP_STAIRS",
  "ELEMENTAL_WORKSHOP_GATE2",
  "ELEMENTAL_WORKSHOP_GATE1",
  "ELEMENTAL_WORKSHOP_SWITCH",
  "ELEMENTAL_WORKSHOP_BELLOWS",
  "ELEMENTAL_WORKSHOP_BELLOWS_SWITCH",
  "ELEMENTAL_WORKSHOP_FIRE",
}

---@class EW1ProductionRequirement: Requirement
---@field itemId integer
---@field finished boolean?
local ProductionRequirement = setmetatable({}, Requirement)
ProductionRequirement.__index = ProductionRequirement

---@param itemId integer
---@param finished boolean?
---@return EW1ProductionRequirement
function ProductionRequirement:new(itemId, finished)
  local r = Requirement.new(self, "Making the required item")
  r.itemId, r.finished = itemId, finished
  return r
end

function ProductionRequirement:_check()
  local icon = ui.Interfaces:GetComponent(id.Component.MAKEX2012_PROGRESS_DIALOGUE__INFO_ICON) --[[@as ui.Sprite?]]
  local remaining = var.VarClient.MAKEX2012_TOTAL_REMAINING
  local minimized = var.VarPlayer.MAKEX2012_PRODUCTION_DIALOG_MINIMIZED
  if not icon or icon.associatedObjectID ~= self.itemId or not remaining then return false end
  -- Zero leaves the completed batch visible; a negative count means cancelled.
  if self.finished and remaining.value ~= 0 then return false end
  return remaining.value >= 0 and (icon.visibleGlobal or (minimized and minimized.value == 1)) == true
end

-- Single-bar smelting can consume the inputs without showing a Make-X progress window.
-- Allow five seconds for the output to arrive; this is not a permanent completion flag.
local SMELT_WAIT_TICKS = 5 * 50

--checks for our requirements attached to this quest with the requirement checker.
---@class EW1SmeltingRequirement: Requirement
---@field helper ElementalWorkshopI
---@field private _ref string
---@field private _subscribed boolean?
---@field private _tick integer?
---@field private _deadline integer?
---@field private _ore integer?
---@field private _coal integer?
---@field private _position CoordGrid?
local SmeltingRequirement = setmetatable({}, Requirement)
SmeltingRequirement.__index = SmeltingRequirement

---@param helper ElementalWorkshopI
---@return EW1SmeltingRequirement
function SmeltingRequirement:new(helper)
  local r = Requirement.new(self, "Waiting for an elemental bar")
  r.helper = helper
  r._ref = "ew1:smelting:" .. tostring(r)
  return r
end

function SmeltingRequirement:reset()
  Requirement.reset(self)
  self._deadline, self._ore, self._coal, self._position, self._newResult = nil, nil, nil, nil, nil
end

function SmeltingRequirement:register()
  if self._subscribed then return end
  self:reset()
  self._subscribed = true
  Event.Logic.Subscribe(self._ref, function(e) self._tick = e.logicTick end)
end

function SmeltingRequirement:unregister()
  Event.Logic.Unsubscribe(self._ref)
  self._subscribed, self._tick = false, nil
  self:reset()
end

function SmeltingRequirement:_check()
  local q = self.helper
  local position = Player.IsAvailable() and Player.GetEntity().coordGrid or nil
  local ore, coal, bar = q.ore:totalCount(), q.coal:totalCount(), q.bar:totalCount()
  if
    not self._tick
    or not position
    or position.level ~= FURNACE.level
    or math.abs(position.x - FURNACE.x) > 3
    or math.abs(position.z - FURNACE.z) > 3
    or not q.bookRead:check()
    or not q.furnaceLit:check()
    or not q.wheelRunning:check()
    or not q.bellowsRunning:check()
    or ore == nil
    or coal == nil
    or bar == nil
    or bar > 0
  then
    self:reset()
    return false
  end

  local previous = self._position
  if not previous or previous.x ~= position.x or previous.z ~= position.z then
    self._deadline = nil
  elseif self._ore and self._coal and ore < self._ore and self._coal - coal >= 4 then
    self._deadline = self._tick + SMELT_WAIT_TICKS
  end
  if ore > 0 and coal >= 4 then self._deadline = nil end
  self._ore, self._coal = ore, coal
  self._position = wp(position.x, position.z, position.level)
  return self._deadline ~= nil and self._tick < self._deadline
end

---@class ElementalWorkshopI: QuestHelper
local ElementalWorkshopI = QuestHelper:new("Elemental Workshop I", "ELEMENTAL_WORKSHOP_I")

function ElementalWorkshopI:setupZones()
  self.workshop = Coords.Zone:new(wp(2688, 9856, 0), wp(2751, 9919, 0))
  self.stairwell = Coords.Zone:new(wp(2708, 3496, 0), wp(2711, 3499, 0))
end

function ElementalWorkshopI:setupRequirements()
  self.book = ItemRequirement:new("Battered book", id.Obj.ELEMENTAL_WORKSHOP_SHIELD_BOOK):setHighlightInInventory()
  self.slashedBook = ItemRequirement:new("Slashed book", id.Obj.ELEMENTAL_WORKSHOP_SHIELD_BOOK_SLASHED)
    :setHighlightInInventory()
    :setObtainableDuringQuest(true)
    :setTooltip("Keep the book after cutting it open. You need it to smith the shield before completing the quest.")
  self.knife = ItemRequirement:new("Knife", id.Obj.KNIFE):includeToolBelt("TOOLBELT_KNIFE")
  self.needle = ItemRequirement:new("Needle", id.Obj.NEEDLE):includeToolBelt("TOOLBELT_NEEDLE")
  self.hammer = ItemRequirement:new("Hammer", id.Obj.HAMMER):includeToolBelt("TOOLBELT_HAMMER")
  self.pickaxe = ItemRequirement:new("Pickaxe", {
    id.Obj.BRONZE_PICKAXE,
    id.Obj.IRON_PICKAXE,
    id.Obj.STEEL_PICKAXE,
    id.Obj.MITHRIL_PICKAXE,
    id.Obj.ADAMANT_PICKAXE,
    id.Obj.RUNE_PICKAXE,
    id.Obj.DRAGON_PICKAXE,
  })
    :includeWorn()
    :includeToolBelt("TOOLBELT_PICKAXE")
  self.coal = ItemRequirement:new("Coal", id.Obj.COAL, 4)
    :setTooltip("Bring four unnoted coal in your inventory to smelt one elemental bar.")
  self.thread = ItemRequirement:new("Thread", id.Obj.THREAD)
  self.leather = ItemRequirement:new("Leather", id.Obj.LEATHER)
    :setObtainableDuringQuest(true)
    :setTooltip("Bring one, or search the crate north of the workshop stairs.")
  self.bowl = ItemRequirement:new("Empty stone bowl", id.Obj.ELEMENTAL_WORKSHOP_LAVA_BOWL):setHighlightInInventory()
  self.fullBowl = ItemRequirement:new("Stone bowl of lava", id.Obj.ELEMENTAL_WORKSHOP_LAVA_BOWL_FULL):setHighlightInInventory()
  self.ore =
    ItemRequirement:new("Elemental ore", id.Obj.ELEMENTAL_WORKSHOP_ORE):setObtainableDuringQuest(true):setHighlightInInventory():setTooltip(
      "Mine an elemental rock in the west room, defeat the elemental it becomes, then pick up its ore. Roaming earth elementals drop ordinary rocks instead."
    )
  self.bar = ItemRequirement:new("Elemental bar", id.Obj.ELEMENTAL_WORKSHOP_BAR):setHighlightInInventory()
  self.shield = ItemRequirement:new("Elemental shield", id.Obj.ELEMENTAL_SHIELD):includeWorn():setHighlightInInventory()
  self.makingBar = Logic.OR(ProductionRequirement:new(id.Obj.ELEMENTAL_WORKSHOP_BAR), SmeltingRequirement:new(self))
  self.makingShield = ProductionRequirement:new(id.Obj.ELEMENTAL_SHIELD)
  self.finishedShield = ProductionRequirement:new(id.Obj.ELEMENTAL_SHIELD, true)

  self.bookRead = VarRequirement:new("ELEMENTAL_WORKSHOP_BOOK", 1)
  self.eastValveOpen = VarRequirement:new("ELEMENTAL_WORKSHOP_GATE2", 1)
  self.westValveOpen = VarRequirement:new("ELEMENTAL_WORKSHOP_GATE1", 1)
  self.wheelRunning = VarRequirement:new("ELEMENTAL_WORKSHOP_SWITCH", 1)
  self.bellowsFixed = VarRequirement:new("ELEMENTAL_WORKSHOP_BELLOWS", 1)
  self.bellowsRunning = VarRequirement:new("ELEMENTAL_WORKSHOP_BELLOWS_SWITCH", 1)
  self.furnaceLit = VarRequirement:new("ELEMENTAL_WORKSHOP_FIRE", 1)
  self.leatherCollected = VarRequirement:new("ELEMENTAL_WORKSHOP_LEATHER", 1)
  self.inWorkshop = ZoneRequirement:new(self.workshop)
  self.inStairwell = ZoneRequirement:new(self.stairwell)
  self.oreOnGround = GroundItemRequirement:new(id.Obj.ELEMENTAL_WORKSHOP_ORE, self.workshop)
  self.earthElementalPresent = NpcRequirement:exact("Earth elemental raised from a rock", ROCK_ELEMENTAL, self.workshop)

  self.leather:setConditionToHide(self.bellowsFixed)
  self.thread:setConditionToHide(self.bellowsFixed)
  self.coal:setConditionToHide(self.bar)
end

function ElementalWorkshopI:setupSteps()
  self.searchBookcase = LocStep:new(
    self,
    "Search the bookcase on the east wall of the house south of the Seers' Village smithy for a battered book. "
      .. "If you banked your book, withdraw it instead.",
    id.Loc.ELEMENTAL_WORKSHOP_BOOKCASE,
    wp(2716, 3481, 0)
  )
  self.readBook = DetailedStep:new(self, "Read the battered book and accept Elemental Workshop I.")
    :addRequirements(self.book)
    :addDialogStep("Accept quest")
  self.readSlashedBook = DetailedStep:new(self, "Read the slashed book and accept Elemental Workshop I.")
    :addRequirements(self.slashedBook)
    :addDialogStep("Accept quest")
  self.cutBook = DetailedStep
    :new(self, "Right-click the battered book and choose Cut-open. Keep both the battered key and the slashed book.")
    :addRequirements({ self.book, self.knife })
  self.openWall = LocStep:new(
    self,
    "Open or pass through the odd-looking wall in the north of the smithy. You need the battered key (a keyring also works). "
      .. "If you lost the key, search the bookcase in the house south of the smithy for a replacement.",
    {
      id.Loc.ELEMENTAL_WORKSHOP_ODDWALL_R,
      id.Loc.ELEMENTAL_WORKSHOP_ODDWALL_L,
      id.Loc.ELEMENTAL_WORKSHOP_ODDWALL_R_OPEN,
      id.Loc.ELEMENTAL_WORKSHOP_ODDWALL_L_OPEN,
      id.Loc.ELEMENTAL_WORKSHOP_INVISWALL,
    },
    wp(2710, 3495, 0)
  )
  self.descend =
    LocStep:new(self, "Climb down the stairs into the elemental workshop.", id.Loc.ELEMENTAL_WORKSHOP_SPIRALSTAIRSTOP, wp(2710, 3497, 0))
  self.leaveForBook = LocStep:new(
    self,
    "Climb up the central stairs. Retrieve your slashed book from the bank, or get another book from the house south of the smithy.",
    id.Loc.ELEMENTAL_WORKSHOP_SPIRALSTAIRS,
    wp(2714, 9887, 0)
  )

  local valveIds = {
    id.Loc.ELEMENTAL_WORKSHOP_VALVE_1,
    id.Loc.ELEMENTAL_WORKSHOP_VALVE_2,
    id.Loc.ELEMENTAL_WORKSHOP_VALVE_1_RED,
    id.Loc.ELEMENTAL_WORKSHOP_VALVE_1_GREEN,
  }
  self.openEastValve = LocStep
    :new(self, "In the north room, turn the east water controls until the indicator is green.", valveIds, EAST_VALVE)
    :addCoords(EAST_VALVE)
  self.openWestValve = LocStep:new(self, "Turn the west water controls until the indicator is green.", valveIds, WEST_VALVE)
    :addCoords(WEST_VALVE)
  self.pullWaterLever =
    LocStep:new(self, "Pull the lever beside the water wheel to start it.", id.Loc.ELEMENTAL_WORKSHOP_WATER_LEVER, wp(2722, 9906, 0))
  local waterSolution = ConditionalStep:new(self, self.pullWaterLever)
    :addStep(Logic.NOT(self.eastValveOpen), self.openEastValve)
    :addStep(Logic.NOT(self.westValveOpen), self.openWestValve)
  self.restoreWater = PuzzleWrapperStep:new(self, waterSolution, "Restore the water supply and start the water wheel in the north room.")

  self.waterSteps = {
    PuzzleWrapperStep:new(self, self.openEastValve, self.restoreWater.noSolvingStep),
    PuzzleWrapperStep:new(self, self.openWestValve):withNoHelpHiddenInSidebar(true),
    PuzzleWrapperStep:new(self, self.pullWaterLever):withNoHelpHiddenInSidebar(true),
  }

  self.collectLeather =
    LocStep:new(self, "Search the crate north of the central stairs for leather.", id.Loc.ELEMENTAL_WORKSHOP_BOX_1, wp(2717, 9894, 0))
  self.replaceLeather = DetailedStep:new(self, "Retrieve one leather from your bank. You have already collected the workshop's leather.")
    :addRequirements(self.leather)
  self.repairBellows = LocStep:new(
    self,
    "Fix the bellows in the east room using one leather, a needle and thread.",
    { id.Loc.ELEMENTAL_WORKSHOP_BELLOWS_MULTILOC, id.Loc.ELEMENTAL_WORKSHOP_BELLOWS_NOANIM },
    wp(2734, 9882, 0)
  ):addRequirements({ self.leather, self.needle, self.thread })
  self.pullAirLever = LocStep:new(
    self,
    "Pull the lever in the east room to start the repaired bellows.",
    id.Loc.ELEMENTAL_WORKSHOP_AIR_LEVER,
    wp(2734, 9887, 0)
  )
  self.fixBellows = ConditionalStep:new(self, self.repairBellows)
    :addStep(Logic.AND(Logic.NOT(self.leather), self.leatherCollected), self.replaceLeather)
    :addStep(Logic.NOT(self.leather), self.collectLeather)

  self.mineRock = NpcStep:exact(
    self,
    "Mine an elemental rock in the west room. It will turn into an earth elemental; defeat it to obtain elemental ore.",
    id.NPC.ELEM1_QIP_EARTH_ELEMENTAL_ROCK_VERSION_ROCK,
    EARTH_ROOM
  )
    :addRequirements(self.pickaxe)
    :setAllowMultipleHighlights(false)
  self.fightElemental = NpcStep:exact(
    self,
    "Defeat the earth elemental raised from the rock you mined, then pick up its elemental ore.",
    ROCK_ELEMENTAL,
    EARTH_ROOM
  )
  self.takeOre = ObjStep:new(self, "Pick up the elemental ore dropped by the earth elemental.", id.Obj.ELEMENTAL_WORKSHOP_ORE, EARTH_ROOM)
  self.obtainOre = ConditionalStep:new(self, self.mineRock)
    :addStep(self.oreOnGround, self.takeOre)
    :addStep(self.earthElementalPresent, self.fightElemental)

  self.findBowl = LocStep:new(
    self,
    "Search the small boxes in the north-east corner of the central room for a stone bowl.",
    id.Loc.ELEMENTAL_WORKSHOP_BOX_4,
    wp(2724, 9894, 0)
  )
  self.fillBowl = LocStep:new(self, "Use the empty stone bowl on the lava trough in the south room.", {
    id.Loc.ELEMENTAL_WORKSHOP_TROUGH_1,
    id.Loc.ELEMENTAL_WORKSHOP_TROUGH_2,
    id.Loc.ELEMENTAL_WORKSHOP_TROUGH_3,
    id.Loc.ELEMENTAL_WORKSHOP_TROUGH_4,
    id.Loc.ELEMENTAL_WORKSHOP_TROUGH_5,
  }, wp(2716, 9871, 0))
    :setMaxRange(4)
    :addRequirements(self.bowl)
    :addIcon(id.Obj.ELEMENTAL_WORKSHOP_LAVA_BOWL)
  self.lightFurnace = LocStep:new(self, "Use the bowl of lava on the furnace in the south room to light it.", FURNACES, FURNACE)
    :addRequirements(self.fullBowl)
    :addIcon(id.Obj.ELEMENTAL_WORKSHOP_LAVA_BOWL_FULL)
  self.prepareFurnace = ConditionalStep:new(self, self.findBowl):addStep(self.fullBowl, self.lightFurnace):addStep(self.bowl, self.fillBowl)
  self.fetchCoal = DetailedStep:new(
    self,
    "Bring four unnoted coal in your inventory, then return to the workshop. Coal in the metal bank is not carried coal."
  ):addRequirements(self.coal)
  self.smeltBar = LocStep:new(
    self,
    "Use the elemental ore on the furnace with four coal in your inventory, then wait for the elemental bar.",
    FURNACES,
    FURNACE
  )
    :addRequirements({ self.ore, self.coal })
    :addIcon(id.Obj.ELEMENTAL_WORKSHOP_ORE)
    :makes(id.Obj.ELEMENTAL_WORKSHOP_BAR)
  self.waitForBar = DetailedStep:new(self, "Wait for the furnace to finish smelting your elemental bar.")
  self.waitForShield =
    DetailedStep:new(self, "Finish making the elemental shield, then close the progress window and finish the reward dialogue.")
  self.finishQuest =
    DetailedStep:new(self, "Your elemental shield is made. Close the progress window and finish the quest reward dialogue.")
  self.smithShield = LocStep
    :new(
      self,
      "At a workbench in the central room, select Elemental shield in the crafting window and make it. Keep the slashed book in your inventory and finish the reward dialogue.",
      id.Loc.ELEMENTAL_WORKSHOP_WORKBENCH,
      wp(2717, 9887, 0)
    )
    :addRequirements({ self.bar, self.hammer, self.slashedBook })
    :makes(id.Obj.ELEMENTAL_SHIELD)

  self.doWorkshop = ConditionalStep:new(self, self.smeltBar)
    :addStep(Logic.AND(self.shield, self.finishedShield), self.finishQuest)
    :addStep(self.makingShield, self.waitForShield)
    :addStep(self.bar, self.smithShield)
    :addStep(self.makingBar, self.waitForBar)
    :addStep(Logic.NOT(self.wheelRunning), self.restoreWater)
    :addStep(Logic.NOT(self.bellowsFixed), self.fixBellows)
    :addStep(Logic.NOT(self.bellowsRunning), self.pullAirLever)
    :addStep(Logic.NOT(self.ore), self.obtainOre)
    :addStep(Logic.NOT(self.furnaceLit), self.prepareFurnace)
    :addStep(Logic.NOT(self.coal), self.fetchCoal)
  self.enterWorkshop =
    ConditionalStep:new(self, self.openWall):addStep(self.inWorkshop, self.doWorkshop):addStep(self.inStairwell, self.descend)
  self.prepareBook = ConditionalStep:new(self, self.searchBookcase)
    :addStep(Logic.AND(self.bookRead, self.book), self.cutBook)
    :addStep(self.book, self.readBook)
    :addStep(self.slashedBook, self.readSlashedBook)
    :addStep(self.inWorkshop, self.leaveForBook)
  self.startQuest = self.prepareBook
  self.doQuest = ConditionalStep:new(self, self.prepareBook):addStep(Logic.AND(self.bookRead, self.slashedBook), self.enterWorkshop)

  self.searchBookcase:addSubSteps(self.leaveForBook)
  self.readBook:addSubSteps(self.readSlashedBook)
  self.collectLeather:addSubSteps(self.replaceLeather)
  self.smeltBar:addSubSteps(self.fetchCoal, self.waitForBar)
  self.smithShield:addSubSteps(self.waitForShield, self.finishQuest)
end

-- Watch all workshop flag changes, including starting and finishing.
function ElementalWorkshopI:getProgressVar() return var.VarPlayer.ELEMENTAL_WORKSHOP_BITS end
---@return table<integer, Step>
function ElementalWorkshopI:loadSteps()
  return {
    [0] = self.startQuest,
    [1] = self.doQuest,
  }
end

---@return Step?
function ElementalWorkshopI:resolveTopStep()
  if self:isComplete() then return nil end

  return self.steps[var.VarPlayer.ELEMENTAL_WORKSHOP_BOOK.value]
end

function ElementalWorkshopI:isStarted() return var.VarPlayer.ELEMENTAL_WORKSHOP_BOOK.value == 1 end
function ElementalWorkshopI:isComplete() return var.VarPlayer.ELEMENTAL_WORKSHOP_FINISHED.value == 1 end

function ElementalWorkshopI:getPercentComplete()
  if self:isComplete() then return 100 end
  if not self:isStarted() then return 0 end

  local done = 0
  for _, name in ipairs(PROGRESS_FLAGS) do
    if var.VarPlayer[name].value == 1 then done = done + 1 end
  end
  if self.ore then
    -- Later products and active crafting retain credit for their consumed inputs.
    local shieldMade = self.shield:check() and self.finishedShield:check()
    local barMade = self.bar:check() or self.makingShield:check() or shieldMade
    local oreObtained = self.ore:check() or self.makingBar:check() or barMade
    if oreObtained then done = done + 1 end
    if barMade then done = done + 1 end
    if shieldMade then done = done + 1 end
  end
  -- Ore, bar, shield and the final completion flag are four further milestones.
  return math.floor(done / (#PROGRESS_FLAGS + 4) * 100)
end

function ElementalWorkshopI:getRequiredItems()
  return { self.coal, self.thread, self.leather, self.knife, self.needle, self.hammer, self.pickaxe, self.slashedBook }
end

function ElementalWorkshopI:getRecommendedItems()
  return { Requirement:new("Combat equipment and food for an earth elemental"):setGearPreference("combat_food") }
end

function ElementalWorkshopI:getSkillRequirements()
  return {
    SkillRequirement:new(SkillType.CRAFTING, 20),
    SkillRequirement:new(SkillType.MINING, 20),
    SkillRequirement:new(SkillType.SMITHING, 20),
  }
end

function ElementalWorkshopI:getCombatRequirements() return { Combat:new("Earth elemental raised from a rock", ROCK_ELEMENTAL, 44) } end

function ElementalWorkshopI:getSections()
  return {
    Section:new("The hidden workshop", { self.searchBookcase, self.readBook, self.cutBook, self.openWall, self.descend }, { self.knife }),
    Section:new("Restore the water supply", self.waterSteps),
    Section:new(
      "Repair and start the bellows",
      { self.collectLeather, self.repairBellows, self.pullAirLever },
      { self.leather, self.needle, self.thread }
    ),
    Section:new("Obtain elemental ore", { self.mineRock, self.fightElemental, self.takeOre }, { self.pickaxe }),
    Section:new("Light the furnace", { self.findBowl, self.fillBowl, self.lightFurnace }),
    Section:new("Make the elemental shield", { self.smeltBar, self.smithShield }, { self.coal, self.hammer, self.slashedBook }),
  }
end

function ElementalWorkshopI:getRewards()
  return {
    Reward:questPoints(1),
    Reward:experience(SkillType.CRAFTING, 5000),
    Reward:experience(SkillType.SMITHING, 5000),
    Reward:item("Elemental shield", 1, id.Obj.ELEMENTAL_SHIELD),
    Reward:new("Ability to make elemental equipment"),
  }
end

return ElementalWorkshopI
