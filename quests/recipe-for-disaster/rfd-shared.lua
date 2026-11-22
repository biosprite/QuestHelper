local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DistanceRequirement = require("src/requirements/distance")
local LocStep = require("src/steps/loc")
local Lodestones = require("src/data/lodestones")
local Logic = require("src/requirements/logic")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")
local QuestRequirement = require("src/requirements/quest")
local Requirement = require("src/requirements/requirement")
local ShopStep = require("src/steps/shop")
local WidgetRequirement = require("src/requirements/widget")
local WidgetStep = require("src/steps/widget")
local ZoneRequirement = require("src/requirements/zone")

local wp = Coords.worldPoint
local Zone = Coords.Zone

local cook = id.NPC.COOK
local cookLoc = wp(3209, 3215, 0)
local gliderPilot = id.NPC.PILOT_AL_KHARID
local gliderPilotLoc = wp(3283, 3212, 0)

local hallDoors = { id.Loc.HUNDRED_LUMBRIDGE_DOOR, id.Loc.HUNDRED_LUMBRIDGE_DOUBLEDOORL, id.Loc.HUNDRED_LUMBRIDGE_DOUBLEDOORR }
local hallDoorLoc = wp(3213, 3221, 0)
local kitchenBarrier = id.Loc.HUNDRED_PORTAL_DOOR1
local kitchenBarrierLoc = wp(1861, 5316, 0)
local sink = id.Loc.BUILD_IMP_LUMBRIDGE_SINK
local sinkLoc = wp(3205, 3215, 0)
local kitchenRange = id.Loc.COOKSQUESTRANGE
local kitchenRangeLoc = wp(3212, 3215, 0)
local trapdoor = id.Loc.QIP_COOK_TRAPDOOR_OPEN
local trapdoorLoc = wp(3209, 3216, 0)
local chest = id.Loc.HUNDRED_GOODCHEST
local chestLoc = wp(3219, 9623, 0)
local cellarLadder = id.Loc.DI1_LADDER_FROM_CELLAR
local cellarLadderLoc = wp(3209, 9616, 0)
local strongholdGate = id.Loc.GNOME_AREA_IMP_GATE
local strongholdGateLoc = wp(2459, 3383, 0)
local grandTreeDoors = { id.Loc.GNOME_IMP_TREEDOORL, id.Loc.GNOME_IMP_TREEDOORR }
local grandTreeDoorsLoc = wp(2465, 3492, 0)
local grandTreeLadderBottom = id.Loc.GNOME_GRAND_TREE_LADDERBOTTOM
local grandTreeLadderBottomLoc = wp(2466, 3495, 0)
local grandTreeLadderMiddle = id.Loc.GNOME_GRAND_TREE_LADDERMIDDLE
local grandTreeLadderMiddleLoc = wp(2466, 3495, 2)
local grandTreeLadderTop = id.Loc.GNOME_GRAND_TREE_LADDERTOP
local grandTreeLadderTopLoc = wp(2466, 3495, 3)
local villageSpiritTree = id.Loc.GNOME_AREA_IMP_ENT
local villageSpiritTreeLoc = wp(2543, 3168, 0)
local geSpiritTree = id.Loc.SPIRITTREE_SMALL
local geSpiritTreeLoc = wp(3186, 3509, 0)

local bowlLoc = wp(3208, 3214, 0)

---The glider map stays loaded with its visible flags after closing; only its width shows it's open
---@class GliderMapOpen: Requirement
local GliderMapOpen = setmetatable({}, { __index = Requirement })
GliderMapOpen.__index = GliderMapOpen

function GliderMapOpen:_check()
  local window = ui.Interfaces:GetComponent(id.Component.GLIDERMAP__WINDOW)
  return window ~= nil and window.width > 0
end

local RfdShared = {}

---Any shop window is open
---@return WidgetRequirement
function RfdShared.shopOpen() return WidgetRequirement:new("static", id.Component.SHOP_MAIN__MAINMODAL_WINDOW, true, false) end

---@param text string
---@param shopLoc CoordGrid
---@return Composite
function RfdShared.shopOpenAt(text, shopLoc) return Logic.AND(RfdShared.shopOpen(), DistanceRequirement:new(text, shopLoc, 10)) end

---@return ZoneRequirement
function RfdShared.inFrozenRoom() return ZoneRequirement:new(Zone:new(wp(1859, 5316, 0), wp(1868, 5331, 0))) end

---@return ZoneRequirement
function RfdShared.inCellar() return ZoneRequirement:new(Zone:new(wp(3208, 9615, 0), wp(3219, 9625, 0))) end

---@param helper QuestHelper
---@param text string
---@param ... Requirement
---@return DetailedStep
function RfdShared.talkToCook(helper, text, ...)
  return NpcStep:new(helper, text, cook, cookLoc, ...):addTele():addDialogStep("Yes, please.", "No, thanks.") --if you have lumbridge tasks done, it offers a hamper before anything else
end

---Goes into the dining room, then shows `stepInRoom`
---@param helper QuestHelper
---@param text string
---@param stepInRoom Step
---@return ConditionalStep
function RfdShared.goToFrozenRoom(helper, text, stepInRoom)
  local enterFrozenRoom = LocStep:new(helper, "Go into the Lumbridge Castle dining room.", hallDoors, hallDoorLoc):addTele()
  return ConditionalStep:new(helper, enterFrozenRoom, text):addStep(RfdShared.inFrozenRoom(), stepInRoom)
end

---@param helper QuestHelper
---@return LocStep
function RfdShared.leaveToKitchen(helper)
  return LocStep:new(helper, "Go through the barrier into the kitchen.", kitchenBarrier, kitchenBarrierLoc)
end

---@param helper QuestHelper
---@return LocStep
function RfdShared.leaveCellar(helper) return LocStep:new(helper, "Climb up the ladder.", cellarLadder, cellarLadderLoc) end

---The range in the Lumbridge Castle kitchen; it only cooks what's used on it, so add the item with addIcon
---@param helper QuestHelper
---@param text string
---@param ... Requirement
---@return DetailedStep
function RfdShared.kitchenRange(helper, text, ...) return LocStep:new(helper, text, kitchenRange, kitchenRangeLoc, ...):addTele() end

---@param helper QuestHelper
---@param emptyContainer ItemRequirement
---@param ... integer the filled container ids
---@return ConditionalStep
function RfdShared.getKitchenWater(helper, emptyContainer, ...)
  local takeBowl = ObjStep:new(helper, "Pick up the bowl in the Lumbridge kitchen.", id.Obj.BOWL_EMPTY, bowlLoc):addTele()
  local fillAtSink = LocStep:new(helper, "Fill your container at the sink.", sink, sinkLoc, emptyContainer):addCoords(sinkLoc):makes(...)

  return ConditionalStep:new(helper, takeBowl, "Fill a bowl with water in the Lumbridge Castle kitchen.")
    :addStep(RfdShared.inCellar(), RfdShared.leaveCellar(helper))
    :addStep(emptyContainer, fillAtSink)
end

---Buys whichever of `items` are missing at the Culinaromancer's chest
---@param helper QuestHelper
---@param items ItemRequirement[]
---@return ConditionalStep
function RfdShared.buyAtChest(helper, items)
  local chestOpen = RfdShared.shopOpenAt("At the Culinaromancer's chest", chestLoc)
  local climbDownTrapdoor = LocStep:new(helper, "Climb down the trapdoor next to the Lumbridge Cook.", trapdoor, trapdoorLoc):addTele()
  local openChest = LocStep:parent(helper, "Right-click buy-food on the chest.", chest, chestLoc)

  local route = ConditionalStep:new(helper, climbDownTrapdoor, "Buy food from the Culinaromancer's chest in the Lumbridge Castle cellar.")
  for _, item in ipairs(items) do
    route:addStep(
      Logic.AND(chestOpen, Logic.NOT(item)),
      ShopStep:new(helper, formatStr("Buy 1 {}.", item.text:lower()), item.ids, chestLoc)
    )
  end
  return route:addStep(RfdShared.inCellar(), openChest)
end

---basically sends the player to the Grand Tree's first floor, ready to trade with the drinks or food shop. Or Ape Atoll
---extra arguments are to optimize route - if I'm right next to a spirit tree anyway, it's quicker than glider etc.
---default order is glider, spirit tree, stronghold gate, depending on quests
---@param helper QuestHelper
---@param destination Step
---@param opts { spiritTreeLoc: CoordGrid?, spiritTreeText: string?, useGlider: boolean? }? Defaults: the GE spirit tree, glider on
---@return ConditionalStep
function RfdShared.toGrandTreeFirstFloor(helper, destination, opts)
  opts = opts or {}
  local grandTree = QuestRequirement:new("GRAND_TREE", "The Grand Tree") --needed for glider
  local treeGnomeVillage = QuestRequirement:new("TREE_GNOME_VILLAGE", "Tree Gnome Village") --needed for spirit tree
  local gliderMapOpen = GliderMapOpen:new("Glider map open")
  local spiritTreeMapOpen = WidgetRequirement:new("static", id.Component.SPIRITTREE2__SPIRITTREE_WINDOW, true, false)
  local inStronghold = ZoneRequirement:new({
    Zone:new(wp(2457, 3385, 0), wp(2465, 3390, 0)), --little bit poking out that holds the gate
    Zone:new(wp(2416, 3391, 0), wp(2495, 3518, 0)), --super rough square covering the eastern stronghold, really
  })
  local onGroundFloor = ZoneRequirement:new(Zone:new(wp(2463, 3493, 0), wp(2468, 3498, 0)))
  local onFirstFloor = ZoneRequirement:new(Zone:new(wp(2432, 3475, 1), wp(2495, 3519, 1)))
  local onSecondFloor = ZoneRequirement:new(Zone:new(wp(2447, 3478, 2), wp(2484, 3512, 2)))
  local onTopPlatform = ZoneRequirement:new(Zone:new(wp(2460, 3491, 3), wp(2473, 3508, 3)))
  local atTreeGnomeVillage = ZoneRequirement:new(Zone:new(wp(2522, 3157, 0), wp(2548, 3176, 0))) --if you're not deep into the gnome quests, it takes you to tree gnome village by default

  local useSpiritTree = LocStep:new(
    helper,
    opts.spiritTreeText or "Teleport with the spirit tree north-east of the Grand Exchange.",
    geSpiritTree,
    opts.spiritTreeLoc or geSpiritTreeLoc
  ):addTele(Lodestones.Edgeville)
  local useVillageSpiritTree = LocStep:new(helper, "Teleport with the spirit tree.", villageSpiritTree, villageSpiritTreeLoc)
  local enterStronghold = LocStep:new(
    helper,
    "Go through the Tree Gnome Stronghold's front gate, north-west of the Ardougne lodestone.",
    strongholdGate,
    strongholdGateLoc
  )
    :addDialogStep("OK then.")
    :addTele()
  local enterGrandTree = LocStep:new(helper, "Go into the Grand Tree.", grandTreeDoors, grandTreeDoorsLoc)
  local climbUp = LocStep:new(helper, "Climb up the ladder.", grandTreeLadderBottom, grandTreeLadderBottomLoc)
  local climbDownFromTop = LocStep:new(helper, "Climb down the ladder.", grandTreeLadderTop, grandTreeLadderTopLoc)
  local climbDownToFirstFloor = LocStep:new(helper, "Climb down the ladder.", grandTreeLadderMiddle, grandTreeLadderMiddleLoc)
    :addDialogStep("Climb down.")

  local flyToGrandTree = WidgetStep:new(helper, "Fly to Ta Quir Priw.", id.Component.GLIDERMAP__GRANDTREE_BUTTON_LAYER)
  local teleportToStronghold = WidgetStep:new(helper, "Teleport to the Tree Gnome Stronghold.", id.Component.SPIRITTREE2__STRONGHOLD)

  local route = ConditionalStep:new(helper, enterStronghold, "Go to the first floor of the Grand Tree.")
    :addStep(onFirstFloor, destination)
    :addStep(onSecondFloor, climbDownToFirstFloor)
    :addStep(onTopPlatform, climbDownFromTop)
    :addStep(onGroundFloor, climbUp)
    :addStep(inStronghold, enterGrandTree)
    :addStep(gliderMapOpen, flyToGrandTree)
    :addStep(spiritTreeMapOpen, teleportToStronghold)
    :addStep(atTreeGnomeVillage, useVillageSpiritTree)
  if opts.useGlider ~= false then
    route:addStep(
      grandTree,
      NpcStep:new(helper, "Talk to Captain Dalbur in Al Kharid to take the gnome glider.", gliderPilot, gliderPilotLoc):addTele()
    )
  end
  return route:addStep(treeGnomeVillage, useSpiritTree)
end

return RfdShared
