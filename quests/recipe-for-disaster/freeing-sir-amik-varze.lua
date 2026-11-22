--[[To reset:
!setvar CHICKENQUEST 0
!setvar CHICKENQUEST_THINGS_DONE 0
!setvar CHICKENQUEST_DRAGON_DROP 0
!setvar CHICKENQUEST_CHICKEN_DEAD 0
!setvar CHICKENQUEST_WOM_WARNING 0
!setvar 100AMIKVISIBLE 1
!setvar 100VARZE_ALREADY_COMPLETED 0
!setvar HUNDRED_TIMEBUBBLE_EXPOSITION 0
!setvar HUNDRED_SUBQUEST_TALLY 6

Every Sir Amik var shares its base var with other quests, so it's reset per varbit.
]]
local ConditionalStep = require("src/steps/conditional")
local DetailedStep = require("src/steps/detailed")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")
local ShopStep = require("src/steps/shop")
local WidgetStep = require("src/steps/widget")

local Combat = require("src/requirements/combat")
local Coords = require("src/coords")
local CostRequirement = require("src/requirements/cost")
local FreeInventorySlotRequirement = require("src/requirements/freeinvslot")
local FreeSlotsRequirement = require("src/requirements/freeslots")
local GroundItemRequirement = require("src/requirements/grounditem")
local ItemRequirement = require("src/requirements/item")
local Lodestones = require("src/data/lodestones")
local Logic = require("src/requirements/logic")
local NpcRequirement = require("src/requirements/npc")
local QuestRequirement = require("src/requirements/quest")
local Requirement = require("src/requirements/requirement")
local VarRequirement = require("src/requirements/var")
local WidgetTextRequirement = require("src/requirements/widgettext")
local ZoneRequirement = require("src/requirements/zone")

local QuestHelper = require("src/core/helpers/quest")
local Reward = require("src/rewards")
local Section = require("src/section")
local UI = require("src/ui/main")

local RfdShared = require("quests/recipe-for-disaster/rfd-shared")

local wp = Coords.worldPoint
local Zone = Coords.Zone

local amik = id.Loc.HUNDRED_VARZE_BASE
local amikLoc = wp(1865, 5321, 0)

local millPotLoc = wp(3167, 3309, 0)
local millLadderGround = id.Loc.FAI_LUMBRIDGE_WINDMILL_LADDER_UP
local millLadderGroundLoc = wp(3164, 3307, 0)
local millLadderMiddle = id.Loc.FAI_LUMBRIDGE_WINDMILL_LADDER_UPDOWN
local millLadderMiddleLoc = wp(3164, 3307, 1)
local millLadderTop = id.Loc.FAI_LUMBRIDGE_WINDMILL_LADDER_DOWN
local millLadderTopLoc = wp(3164, 3307, 2)
local hopper = id.Loc.FAI_LUMBRIDGE_WINDMILL_HOPPER_UPDATE
local hopperLoc = wp(3166, 3307, 2)
local hopperControls = id.Loc.HOPPERLEVERS1
local hopperControlsLoc = wp(3165, 3305, 2)
local flourBin = id.Loc.FAI_LUMBRIDGE_WINDMILL_BASE
local flourBinLoc = wp(3166, 3306, 0)
local grocers = { id.NPC.WENDLE_MARKET_SELLER_GROCER, id.NPC.WENDLE_GROCER }
local grocersLoc = wp(3490, 1551, 0)

local vanillaPlant = id.Loc.CHICKENQUEST_VANILLA_PLANT
local vanillaPlantLoc = wp(2818, 2896, 0)
local jungleBush = id.Loc.KHARAZI_JUNGLE_PLANT2
local outerBushLoc = wp(2819, 2939, 0)
local innerBushLoc = wp(2819, 2937, 0)

local monks = { id.NPC.SHIPMONK1_B, id.NPC.SHIPMONK1_C }
local monksLoc = wp(3049, 3236, 0)
local entranaLadder = id.Loc.ENTRANALADDERTOP
local entranaLadderLoc = wp(2820, 3374, 0)
local dramenTree = id.Loc.DRAMENTREE
local dramenTreeLoc = wp(2860, 9734, 0)

local wiseOldMan = { id.NPC.WOM_MULTI, id.NPC.LOVE_WOM_WALKOUTSIDE1 }
local wiseOldManLoc = wp(3088, 3255, 0)
local shedDoor = id.Loc.ZANARISDOOR_MULTI
local shedDoorLoc = wp(3201, 3169, 0)
local chicken = { id.NPC.CHICKEN, id.NPC.CHICKEN_BROWN }
local chickenLoc = wp(2454, 4476, 0)
local shrine = id.Loc.FAIRY_CHICKEN_SHRINE
local shrineLoc = wp(2452, 4477, 0)
local evilChicken = id.NPC.CHICKENQUEST_EVIL_CHICKEN
local evilChickenLoc = wp(1563, 4395, 0)
local nest = id.Loc.CHICKENQUEST_EVIL_CHICKEN_NEST
local nestLoc = wp(1557, 4402, 0)
local blackDragon = id.NPC.BLACK_DRAGON
local blackDragonLoc = wp(1558, 4368, 0)
local lairPortal = id.Loc._100_PORTAL_CHICKEN
local lairPortalLoc = wp(1563, 4354, 0)

local hopperFilledText = { interfaceId = 1177, staticId = 0, dynamicId = 9 } --INFO_BOX, from the editor's findtext

local supremeId = id.Obj.CHICKENQUEST_BRULEE_MIXTURE_SUPREME
local cinnamonBruleeId = id.Obj.CHICKENQUEST_BRULEE_MIXTURE_CINAMON
local eggBruleeId = id.Obj.CHICKENQUEST_BRULEE_MIXTURE_EGG
local bruleeId = id.Obj.CHICKENQUEST_BRULEE_MIXTURE
local cornflourMixtureId = id.Obj.CHICKENQUEST_CORNFLOUR_MILKY_MIXTURE

local toolButtons = {
  { button = id.Component.OBJECT_CHOICE__BUTTON_1, title = id.Component.OBJECT_CHOICE__BUTTON_TITLE_1 },
  { button = id.Component.OBJECT_CHOICE__BUTTON_2, title = id.Component.OBJECT_CHOICE__BUTTON_TITLE_2 },
  { button = id.Component.OBJECT_CHOICE__BUTTON_3, title = id.Component.OBJECT_CHOICE__BUTTON_TITLE_3 },
  { button = id.Component.OBJECT_CHOICE__BUTTON_4, title = id.Component.OBJECT_CHOICE__BUTTON_TITLE_4 },
}

local blocksDragonfire = {}
--checks whether the item is a type of dragonfire shield. there's like almost 40 in the game, I wasn't gonna list them.
local function isDragonfireShield(objId)
  if blocksDragonfire[objId] == nil then --so we don't recheck every time
    blocksDragonfire[objId] = config.Obj.FromID(objId):GetParamValue(config.Param.DRAGONFIRE_SHIELD) == 1
  end
  return blocksDragonfire[objId]
end

local antifirePotions = {}
--checks whether the item is a type of antifire.
local function isAntifirePotion(objId)
  if antifirePotions[objId] == nil then
    local potion = config.Obj.FromID(objId)
    local isAntifire = false
    if potion:HasParam(config.Param.POTION_STRUCT) then
      local doses = potion:GetParamValue(config.Param.POTION_STRUCT)
      if doses:HasParam(config.Param.POTION_INFO) then
        local info = doses:GetParamValue(config.Param.POTION_INFO)
        isAntifire = info:GetParamValue(config.Param.POTION_INFO_ANTIFIRE_TYPE) > 0 --antifire is 1, super is 2, wyvern is 3, all count
      end
    end
    antifirePotions[objId] = isAntifire
  end
  return antifirePotions[objId]
end

--custom little requirement that loops until it finds a match or fails
---@class FlaggedItem: Requirement
---@field matches fun(objId: integer): boolean
---@field wornOnly boolean
local FlaggedItem = setmetatable({}, { __index = Requirement })
FlaggedItem.__index = FlaggedItem

function FlaggedItem:new(text, matches, wornOnly)
  local r = Requirement.new(self, text)
  r.matches = matches
  r.wornOnly = wornOnly == true
  return r
end

function FlaggedItem:_check()
  local invTypes = self.wornOnly and { config.Inv.WORN } or { config.Inv.WORN, config.Inv.INV }
  for _, invType in ipairs(invTypes) do
    local inventory = Inventory.Find(invType) --[[@as Inv?]]
    for _, slot in ipairs(inventory and inventory:GetSlots() or {}) do
      if slot.obj and slot.obj.id ~= -1 and self.matches(slot.obj.id) then return true end
    end
  end
  return false
end

function FlaggedItem:indeterminate() return false end

--antifire potion effect running
---@class AntifireActive: Requirement
local AntifireActive = setmetatable({}, { __index = Requirement })
AntifireActive.__index = AntifireActive

function AntifireActive:register()
  if self._subscribed then return end
  self._subscribed = true
  Event.Logic.Subscribe("rfd:antifire-" .. tostring(self), function(e) self._now = e.logicTick end)
end

function AntifireActive:unregister()
  if not self._subscribed then return end
  self._subscribed = false
  Event.Logic.Unsubscribe("rfd:antifire-" .. tostring(self))
end

function AntifireActive:_check()
  if not self._now then return false end
  for _, name in ipairs({ "COMBATV2_COOLDOWN_DRAGONFIRE_END_EFFECT_CLIENT", "COMBATV2_COOLDOWN_SUPER_DRAGONFIRE_END_EFFECT_CLIENT" }) do --wyrmfire doesn't have its own effect, but this covers it
    local endTick = var.VarClient[name]
    if endTick and endTick.value > self._now then return true end
  end
  return false
end

function AntifireActive:indeterminate() return false end

---@class FreeingSirAmikVarze: QuestHelper
local FreeingSirAmikVarze = QuestHelper:new("Recipe for Disaster: Freeing Sir Amik Varze", "RECIPE_FOR_DISASTER_VARZE")

function FreeingSirAmikVarze:setupZones()
  self.millMiddle = Zone:new(wp(3160, 3300, 1), wp(3172, 3313, 1))
  self.millTop = Zone:new(wp(3160, 3300, 2), wp(3172, 3313, 2))
  self.kharazi = Zone:new(wp(2752, 2880, 0), wp(2943, 2936, 0)) --north edge is the tile you land on after the second bush
  self.junglePocket = Zone:new(wp(2819, 2938, 0))
  self.entrana = Zone:new(wp(2798, 3327, 0), wp(2878, 3394, 0))
  self.entranaDungeon = Zone:new(wp(2817, 9722, 0), wp(2879, 9784, 0))
  self.zanaris = Zone:new(wp(2368, 4352, 0), wp(2495, 4479, 0))
  self.lair = Zone:new(wp(1536, 4352, 0), wp(1599, 4415, 0))
  self.chickenArea = Zone:new(wp(1552, 4390, 0), wp(1579, 4408, 0))
  self.lumbridge = Zone:new(wp(3200, 3199, 0), wp(3263, 3263, 0))
  self.kklikArea = Zone:new(wp(1856, 4929, 0), wp(1919, 4991, 0))
end

function FreeingSirAmikVarze:setupRequirements()
  self.milk = ItemRequirement:new("Bucket of milk", id.Obj.BUCKET_MILK):costs(12)
  self.cream = ItemRequirement:new("Pot of cream", id.Obj.POT_OF_CREAM):costs(19)
  self.emptyPot = ItemRequirement:new("Empty pot", id.Obj.POT_EMPTY)
  self.sweetcorn = ItemRequirement:new("Sweetcorn", id.Obj.SWEETCORN):costs(9)
  self.milky = ItemRequirement:new("Milky mixture", id.Obj.CHICKENQUEST_MILKY_MIXTURE):setHighlightInInventory()
  self.potOfCornflour = ItemRequirement:new("Pot of cornflour", id.Obj.CHICKENQUEST_POT_CORNFLOUR):setHighlightInInventory()
  self.cornflourMixture = ItemRequirement:new("Cornflour mixture", cornflourMixtureId):setHighlightInInventory()
  self.vanillaPod = ItemRequirement:new("Vanilla pod", id.Obj.CHICKENQUEST_VANILLA_POD):setHighlightInInventory()
  self.brulee = ItemRequirement:new("Brulee", bruleeId):setHighlightInInventory()
  self.eggBrulee = ItemRequirement:new("Brulee", eggBruleeId):setHighlightInInventory()
  self.cinnamonBrulee = ItemRequirement:new("Brulee", cinnamonBruleeId)
  self.supreme = ItemRequirement:new("Brulee supreme", supremeId)
  self.egg = ItemRequirement:new("Evil chicken's egg", id.Obj.CHICKENQUEST_EVIL_CHICKEN_EGG):setHighlightInInventory()
  self.token = ItemRequirement:new("Dragon token", id.Obj.CHICKENQUEST_DRAGON_COIN):setHighlightInInventory()
  self.cinnamon = ItemRequirement:new("Cinnamon", id.Obj.CHICKENQUEST_CINAMON):setHighlightInInventory()
  self.branch = ItemRequirement:new("Dramen branch", id.Obj.DRAMEN_BRANCH):setHighlightInInventory()
  self.staff = ItemRequirement:new("Dramen or lunar staff", { id.Obj.DRAMEN_STAFF, id.Obj.LUNAR_MOONCLAN_LIMINAL_STAFF }):includeWorn()
  self.rawChicken = ItemRequirement:new("Raw chicken", id.Obj.RAW_CHICKEN)
  self.dragonfireProtection =
    Logic.OR(FlaggedItem:new("Anti-dragon shield", isDragonfireShield), FlaggedItem:new("Antifire", isAntifirePotion))
      :setText("Anti-dragon shield or antifire potion")
      :setDisplayItemId(id.Obj.ANTIDRAGONBREATHSHIELD)
  self.shieldWorn = FlaggedItem:new("Anti-dragon shield", isDragonfireShield, true)
  self.kklikProtection = Logic.OR(ItemRequirement:new("Ice gloves", id.Obj.ICE_GLOVES):equipped(), self.shieldWorn)
    :setText("Ice gloves or anti-dragon shield (equipped)")
  self.dragonfireWorn = Logic.OR(self.shieldWorn, AntifireActive:new("Antifire potion in effect"))
    :setText("Anti-dragon shield (equipped) or antifire potion in effect")
    :setDisplayItemId(id.Obj.ANTIDRAGONBREATHSHIELD)
  self.iceGloves = ItemRequirement:new("Ice gloves", id.Obj.ICE_GLOVES)
  self.combatGear = Requirement:new("Combat gear"):setGearPreference("combat")

  --each ingredient counts as held once it's mixed into a later brulee stage
  self.hasMilky = ItemRequirement:new(
    "Milky mixture",
    { id.Obj.CHICKENQUEST_MILKY_MIXTURE, cornflourMixtureId, bruleeId, eggBruleeId, cinnamonBruleeId, supremeId }
  )
  self.hasCornflour = ItemRequirement:new(
    "Pot of cornflour",
    { id.Obj.CHICKENQUEST_POT_CORNFLOUR, cornflourMixtureId, bruleeId, eggBruleeId, cinnamonBruleeId, supremeId }
  )
  self.hasPod = ItemRequirement:new("Vanilla pod", { id.Obj.CHICKENQUEST_VANILLA_POD, bruleeId, eggBruleeId, cinnamonBruleeId, supremeId })
  self.hasEgg =
    ItemRequirement:new("Evil chicken's egg", { id.Obj.CHICKENQUEST_EVIL_CHICKEN_EGG, eggBruleeId, cinnamonBruleeId, supremeId })
  self.hasCinnamon = ItemRequirement:new("Cinnamon", { id.Obj.CHICKENQUEST_CINAMON, cinnamonBruleeId, supremeId })
  self.hasToken = ItemRequirement:new("Dragon token", { id.Obj.CHICKENQUEST_DRAGON_COIN, supremeId })

  self.ft3Done = QuestRequirement:new("FAIRY_TALE_III", "A Fairy Tale III - Battle at Ork's Rift") --used in a bunch of 'do we need dramen staff' logic
  self.legendsDone = QuestRequirement:new("LEGENDS", "Legends' Quest") --determines whether we need notes
  self.visionsDone = VarRequirement:new("QUEST_WENDLE_CONNECTIONS_MAIN", 51, ">=") --makes sweetcorn obtainable
  self.legendsStarted = VarRequirement:new("LEGENDSQUEST", 1, ">="):named("Legends' Quest (started)")
  self.radimusNotes = ItemRequirement:new("Radimus notes", { id.Obj.THKARAMJAMAP, id.Obj.THKARAMJAMAPCOMP })
    :hideConditioned(self.legendsDone)
  self.staffWielded = self.staff:copy():equipped():setHighlightInInventory():hideConditioned(self.ft3Done)
  self.staffAnywhere = self.staff:copy():alsoCheckBank()

  self.womTalked = VarRequirement:new("CHICKENQUEST_WOM_WARNING", 1, ">=") --evil chicken doesn't spawn otherwise
  self.chickenDead = VarRequirement:new("CHICKENQUEST_CHICKEN_DEAD", 1) --this makes the egg respawn in the nest
  self.flourInBin = VarRequirement:new("MILLCHECK_MULTI", 1)
  self.ringUnlocked = VarRequirement:new("FAIRYRING_KHARAZI_UNLOCKED", 1) --if the fairy ring is unlock, I always guide to it instead of the jungle path

  --the game has no var for a loaded hopper, so these latch on its messages (reset when the mill trip ends)
  self.hopperFilledMessage = WidgetTextRequirement:new(
    "dynamic",
    { hopperFilledText },
    { "You put the sweetcorn in the hopper" },
    true,
    true
  )
  self.hopperFullMessage = WidgetTextRequirement:new(
    "static",
    { id.Component.MESBOX_V2__MESBOX_TEXT },
    { "There is already sweetcorn in the hopper" },
    true,
    true
  )
  self.hopperLoaded = Logic.OR(self.hopperFilledMessage, self.hopperFullMessage)
  self.sweetcornForHopper = self.sweetcorn:copy():hideConditioned(self.hopperLoaded)
  self.wheatInHopper = WidgetTextRequirement:new(
    "static",
    { id.Component.MESBOX_V2__MESBOX_TEXT },
    { "There is already wheat in the hopper" },
    true,
    true
  )

  self.inFrozenRoom = RfdShared.inFrozenRoom()
  self.inMillMiddle = ZoneRequirement:new(self.millMiddle)
  self.inMillTop = ZoneRequirement:new(self.millTop)
  self.inKharazi = ZoneRequirement:new(self.kharazi)
  self.inJunglePocket = ZoneRequirement:new(self.junglePocket)
  self.onEntrana = ZoneRequirement:new(self.entrana)
  self.inEntranaDungeon = ZoneRequirement:new(self.entranaDungeon)
  self.inZanaris = ZoneRequirement:new(self.zanaris)
  self.inLair = ZoneRequirement:new(self.lair)
  self.inChickenArea = ZoneRequirement:new(self.chickenArea)
  self.inLumbridge = ZoneRequirement:new(self.lumbridge)
  self.inKklikArea = ZoneRequirement:new(self.kklikArea)
  self.grocerShopOpen = RfdShared.shopOpenAt("At the Wendlewick grocery store", grocersLoc)
  self.chickenOnGround = GroundItemRequirement:new(id.Obj.RAW_CHICKEN)
  self.eggOnGround = GroundItemRequirement:new(id.Obj.CHICKENQUEST_EVIL_CHICKEN_EGG)
  self.tokenOnGround = GroundItemRequirement:new(id.Obj.CHICKENQUEST_DRAGON_COIN)
  self.evilChickenHere = NpcRequirement:new("Evil Chicken", evilChicken)
  self.chickenGone = Logic.ONCEAND(self.inChickenArea, Logic.NOT(self.evilChickenHere))

  self.gatherSlots = FreeSlotsRequirement:new(self)
  self.coins = CostRequirement:new(self)
  self.freeSlot = FreeInventorySlotRequirement:new(1)

  self.itemReqs = {
    self.milk:copy():setObtainableDuringQuest(),
    self.cream:copy():setObtainableDuringQuest(),
    self.emptyPot:copy():setObtainableDuringQuest(),
    self.sweetcorn:copy():setObtainableDuringQuest():hideConditioned(Logic.NOT(self.visionsDone)),
    self.sweetcorn:copy():hideConditioned(self.visionsDone),
    ItemRequirement:new("Dramen branch", { id.Obj.DRAMEN_BRANCH, id.Obj.CHICKENQUEST_CINAMON }):setObtainableDuringQuest(),
    self.rawChicken:copy():setObtainableDuringQuest(),
    self.staff:copy():setObtainableDuringQuest():hideConditioned(self.ft3Done),
    self.radimusNotes,
    self.dragonfireProtection,
    CostRequirement:new({ self.milk, self.cream, self.sweetcorn:copy():hideConditioned(Logic.NOT(self.visionsDone)) }),
  }
  self.itemRecs = {
    self.combatGear,
    self.iceGloves,
  }
end

function FreeingSirAmikVarze:setupSteps()
  local needLair = Logic.OR(Logic.NOT(self.hasEgg), Logic.NOT(self.hasToken))
  local readyForBin = Logic.OR(self.hopperLoaded, self.sweetcorn)
  local staffNeeded = Logic.AND(Logic.NOT(self.ft3Done), Logic.NOT(self.staffAnywhere))

  --Shows `craftStep` until the tool window opens, then highlights the button titled `tool`, wherever it sits
  local function chooseTool(tool, craftStep)
    local step = ConditionalStep:new(self, craftStep)
    for _, b in ipairs(toolButtons) do
      step:addStep(
        WidgetTextRequirement:new("static", { b.title }, { tool }, true, false),
        WidgetStep:new(self, formatStr("Choose the {}.", tool:lower()), b.button)
      )
    end
    return step
  end

  self.inspect = LocStep:new(self, "Inspect Sir Amik Varze.", amik, amikLoc)
  self.climbToMiddle =
    LocStep
      :new(self, "Climb up the ladder in the windmill north of Lumbridge.", millLadderGround, millLadderGroundLoc, self.sweetcornForHopper)
      :addTele()
  self.climbToTop = LocStep:new(self, "Climb up the ladder.", millLadderMiddle, millLadderMiddleLoc):addDialogStep("Go up the ladder.")
  self.fillHopper = LocStep:new(self, "Put the sweetcorn in the hopper.", hopper, hopperLoc, self.sweetcorn):addIcon(id.Obj.SWEETCORN)
  self.operateControls = LocStep:new(self, "Operate the hopper controls.", hopperControls, hopperControlsLoc)
  self.climbDownFromTop = LocStep:new(self, "Climb down the ladder.", millLadderTop, millLadderTopLoc)
  self.climbDownFromMiddle = LocStep:new(self, "Climb down the ladder.", millLadderMiddle, millLadderMiddleLoc)
    :addDialogStep("Go down the ladder.")
  self.collectCornflour = LocStep:parent(self, "Take the flour from the flour bin.", flourBin, flourBinLoc, self.emptyPot)
  self.searchVanilla =
    LocStep:new(self, "Search a vanilla plant on the south-west beach.", vanillaPlant, vanillaPlantLoc, self.freeSlot, self.radimusNotes)
  self.cutOuterBush =
    LocStep:new(self, "Cut through the jungle bush far south of the Karamja lodestone.", jungleBush, outerBushLoc, self.radimusNotes)
      :addCoords(outerBushLoc)
      :addTele()
  self.cutInnerBush = LocStep:new(self, "Cut through the next jungle bush.", jungleBush, innerBushLoc, self.radimusNotes)
    :addCoords(innerBushLoc)
  self.climbDownEntrana = LocStep:new(self, "Climb down the ladder in the north-west of Entrana.", entranaLadder, entranaLadderLoc)
    :addDialogStep("Well, that is a risk I will have to take.")
  self.cutBranch =
    LocStep:new(self, "Cut a branch from the dramen tree in the south of the dungeon.", dramenTree, dramenTreeLoc, self.freeSlot)
  self.enterZanaris = LocStep:parent(self, "Enter the shed in Lumbridge Swamp.", shedDoor, shedDoorLoc, self.staffWielded)
    :addDialogStep("Yes, I'll go to Zanaris!")
    :addTele()
  self.useChickenOnShrine =
    LocStep:new(self, "Use the raw chicken on the Chicken Shrine.", shrine, shrineLoc, self.rawChicken, self.dragonfireProtection)
      :addIcon(id.Obj.RAW_CHICKEN)
      :addRecommended(self.combatGear)
  local chickenGone = self.chickenGone
  function self.useChickenOnShrine:startUp() --a new trip into the lair brings the Evil Chicken back
    chickenGone:reset()
    LocStep.startUp(self)
  end
  self.useSupreme = LocStep:new(self, "Use the brulee supreme on Sir Amik Varze.", amik, amikLoc, self.supreme)
    :addIcon(id.Obj.CHICKENQUEST_BRULEE_MIXTURE_SUPREME)

  self.talkToCook = RfdShared.talkToCook(self, "Talk to the Lumbridge Cook."):addDialogStep("More...", "Protecting Sir Amik Varze")
  self.tradeGrocer =
    NpcStep:new(self, "Trade a grocer at the Wendlewick market.", grocers, grocersLoc, self.sweetcorn, self.freeSlot, self.coins):addTele()
  self.takeBoat =
    NpcStep:new(self, "Bank your weapons and armour, then talk to a Monk of Entrana on the northern pier of Port Sarim.", monks, monksLoc)
      :addTele()
  self.talkToWiseOldMan = NpcStep:new(self, "Talk to the Wise Old Man in Draynor Village.", wiseOldMan, wiseOldManLoc)
    :addDialogStep("I'd just like to ask you something.", "Strange beasts", "The Evil Chicken")
    :addTele()
  self.killChicken = NpcStep:new(self, "Kill a chicken next to the Chicken Shrine.", chicken, chickenLoc)
  self.killEvilChicken = NpcStep:new(self, "Kill the Evil Chicken in the north of the lair.", evilChicken, evilChickenLoc)
    :addRecommended(self.combatGear)
  self.leaveLair = LocStep:new(self, "Leave the lair through the portal in the south.", lairPortal, lairPortalLoc)
  self.searchNest = LocStep:new(self, "Search the nest in the north of the lair.", nest, nestLoc)
  self.killDragon = NpcStep:new(self, "Kill a black dragon in the south of the lair.", blackDragon, blackDragonLoc, self.dragonfireWorn)
    :addRecommended(self.combatGear)
  self.protectFromDragonfire = DetailedStep:new(self, "Wear your anti-dragon shield or drink an antifire potion.", nil, self.dragonfireWorn)

  self.getPot = ObjStep:new(self, "Pick up the empty pot on the ground floor of the windmill.", id.Obj.POT_EMPTY, millPotLoc, self.freeSlot)
  self.pickUpChicken = ObjStep:new(self, "Pick up the raw chicken.", id.Obj.RAW_CHICKEN)
  self.pickUpEgg = ObjStep:new(
    self,
    "Right-click the loot pile and take the Evil chicken's egg.",
    id.Obj.CHICKENQUEST_EVIL_CHICKEN_EGG,
    nil,
    self.freeSlot
  )
  self.pickUpToken =
    ObjStep:new(self, "Right-click the loot pile and take the dragon token.", id.Obj.CHICKENQUEST_DRAGON_COIN, nil, self.freeSlot)

  self.buySweetcorn = ShopStep:new(self, "Buy 1 sweetcorn.", id.Obj.SWEETCORN, grocersLoc, self.sweetcorn, self.freeSlot, self.coins)

  self.mixMilk = DetailedStep:new(
    self,
    "Use the bucket of milk on the pot of cream.",
    nil,
    self.milk:copy():setHighlightInInventory(),
    self.cream:copy():setHighlightInInventory()
  ):makes(id.Obj.CHICKENQUEST_MILKY_MIXTURE)
  self.addCornflour = DetailedStep:new(self, "Use the milky mixture on the pot of cornflour.", nil, self.milky, self.potOfCornflour)
    :makes(cornflourMixtureId)
  self.useFairyRing = DetailedStep:new(self, "Use fairy ring CJS to reach the Kharazi Jungle.", nil, self.staffWielded, self.radimusNotes)
  self.addPod = DetailedStep:new(self, "Use the vanilla pod on the cornflour mixture.", nil, self.vanillaPod, self.cornflourMixture)
    :makes(bruleeId)
  self.craftCinnamon = DetailedStep:new(self, "Craft the dramen branch with the pestle and mortar.", nil, self.branch)
  self.craftStaff = DetailedStep:new(self, "Craft the dramen branch into a dramen staff with the knife.", nil, self.branch)
  self.addEgg = DetailedStep:new(self, "Use the Evil chicken's egg on the brulee.", nil, self.egg, self.brulee):makes(eggBruleeId)
  self.addCinnamon = DetailedStep:new(self, "Use the cinnamon on the brulee.", nil, self.cinnamon, self.eggBrulee):makes(cinnamonBruleeId)
  self.teleportToLumbridge = DetailedStep:new(self, "Teleport to Lumbridge."):addTele(Lodestones.Lumbridge)
  self.rubToken = DetailedStep:new(self, "Rub the dragon token.", nil, self.token, self.cinnamonBrulee):addRecommended(self.kklikProtection)
  self.talkToKklik = DetailedStep:new(self, "Talk to K'klik.")
    :addDialogStep("Please flambe this creme brulee for me.", "Go ahead, I'll be fine.")
    :setAllowInCutscene()

  self.makeCinnamon = chooseTool("Pestle and mortar", self.craftCinnamon)
  self.makeStaff = chooseTool("Knife", self.craftStaff)

  self.inspectAmik = RfdShared.goToFrozenRoom(self, "Inspect Sir Amik Varze in the Lumbridge Castle dining room.", self.inspect)
  self.leaveToKitchen = RfdShared.leaveToKitchen(self)
  self.askCook = ConditionalStep:new(self, self.talkToCook, "Talk to the Cook in the Lumbridge Castle kitchen.")
    :addStep(self.inFrozenRoom, self.leaveToKitchen)
  self.buyMilkAndCream = RfdShared.buyAtChest(self, { self.milk, self.cream })
    :addRequirements({ self.milk, self.cream, self.gatherSlots, self.coins })

  self.mill = ConditionalStep:new(self, self.climbToMiddle, "Make a pot of cornflour at the windmill north of Lumbridge.")
    :addStep(Logic.AND(self.wheatInHopper, Logic.NOT(self.flourInBin), self.inMillTop), self.operateControls)
    :addStep(Logic.AND(self.flourInBin, self.inMillTop), self.climbDownFromTop)
    :addStep(Logic.AND(self.flourInBin, self.inMillMiddle), self.climbDownFromMiddle)
    :addStep(Logic.AND(self.flourInBin, readyForBin, self.emptyPot), self.collectCornflour)
    :addStep(Logic.AND(self.flourInBin, readyForBin), self.getPot)
    :addStep(Logic.AND(self.inMillTop, Logic.OR(self.hopperLoaded, Logic.NOT(self.sweetcorn))), self.operateControls)
    :addStep(self.inMillTop, self.fillHopper)
    :addStep(Logic.AND(Logic.NOT(self.sweetcorn), Logic.NOT(self.hopperLoaded), self.visionsDone, self.grocerShopOpen), self.buySweetcorn)
    :addStep(Logic.AND(Logic.NOT(self.sweetcorn), Logic.NOT(self.hopperLoaded), self.visionsDone), self.tradeGrocer)
    :addStep(self.inMillMiddle, self.climbToTop)

  local hopperMessages = { self.hopperFilledMessage, self.hopperFullMessage, self.wheatInHopper }
  function self.mill:shutDown() --if player messes up, the hopper message stays latched. this resets it.
    for _, message in ipairs(hopperMessages) do
      message:reset()
    end
    ConditionalStep.shutDown(self)
  end
  local wheatInHopper = self.wheatInHopper
  function self.collectCornflour:startUp() --the wheat is milled by the time the bin is emptied
    wheatInHopper:reset()
    LocStep.startUp(self)
  end

  self.getVanilla = ConditionalStep:new(self, self.cutOuterBush, "Get a vanilla pod from the Kharazi Jungle.")
    :addStep(self.inKharazi, self.searchVanilla)
    :addStep(self.inJunglePocket, self.cutInnerBush)
    :addStep(Logic.AND(self.ringUnlocked, Logic.NOT(staffNeeded)), self.useFairyRing)

  self.getBranch = ConditionalStep:new(self, self.takeBoat, "Get a dramen branch from the dungeon under Entrana.")
    :addStep(Logic.AND(self.branch, Logic.NOT(self.hasCinnamon)), self.makeCinnamon)
    :addStep(self.branch, self.makeStaff)
    :addStep(self.inEntranaDungeon, self.cutBranch)
    :addStep(self.onEntrana, self.climbDownEntrana)

  self.getEggAndToken = ConditionalStep:new(self, self.enterZanaris, "Get the Evil Chicken's egg and a dragon token.")
    :addRequirements({ self.hasEgg, self.hasToken, self.gatherSlots })
    :addStep(Logic.AND(self.inLair, Logic.NOT(self.hasEgg), self.chickenDead), self.searchNest)
    :addStep(Logic.AND(self.inLair, Logic.NOT(self.hasEgg), self.chickenGone), self.leaveLair)
    :addStep(Logic.AND(self.inLair, Logic.NOT(self.hasEgg)), self.killEvilChicken)
    :addStep(Logic.AND(self.inLair, Logic.NOT(self.dragonfireWorn)), self.protectFromDragonfire)
    :addStep(self.inLair, self.killDragon)
    :addStep(Logic.NOT(self.womTalked), self.talkToWiseOldMan)
    :addStep(Logic.AND(self.inZanaris, self.rawChicken), self.useChickenOnShrine)
    :addStep(Logic.AND(self.inZanaris, self.chickenOnGround), self.pickUpChicken)
    :addStep(self.inZanaris, self.killChicken)

  self.flambe = ConditionalStep:new(self, self.teleportToLumbridge, "Have K'klik flambé the brulee.")
    :addStep(self.inKklikArea, self.talkToKklik)
    :addStep(self.inLumbridge, self.rubToken)
    :addStep(self.inFrozenRoom, self.leaveToKitchen)

  self.feedAmik =
    RfdShared.goToFrozenRoom(self, "Use the brulee supreme on Sir Amik Varze in the Lumbridge Castle dining room.", self.useSupreme)

  self.freeAmik = ConditionalStep:new(self, self.flambe)
    :addStep(self.supreme, self.feedAmik)
    :addStep(Logic.AND(self.eggOnGround, Logic.NOT(self.hasEgg)), self.pickUpEgg)
    :addStep(Logic.AND(self.tokenOnGround, Logic.NOT(self.hasToken)), self.pickUpToken)
    :addStep(Logic.AND(self.cinnamon, self.eggBrulee), self.addCinnamon)
    :addStep(Logic.AND(self.egg, self.brulee), self.addEgg)
    :addStep(Logic.AND(self.vanillaPod, self.cornflourMixture), self.addPod)
    :addStep(Logic.AND(self.milky, self.potOfCornflour), self.addCornflour)
    :addStep(Logic.AND(self.milk, self.cream), self.mixMilk)
    :addStep(Logic.NOT(self.hasMilky), self.buyMilkAndCream)
    :addStep(Logic.NOT(self.hasCornflour), self.mill)
    :addStep(Logic.NOT(self.hasPod), self.getVanilla)
    :addStep(Logic.OR(Logic.NOT(self.hasCinnamon), Logic.AND(needLair, staffNeeded)), self.getBranch)
    :addStep(needLair, self.getEggAndToken)

  self.useChickenOnShrine:addSubSteps(self.killChicken, self.pickUpChicken)
  self.killEvilChicken:addSubSteps(self.pickUpEgg, self.leaveLair, self.searchNest)
  self.killDragon:addSubSteps(self.pickUpToken, self.protectFromDragonfire)
  self.rubToken:addSubSteps(self.teleportToLumbridge)
end

function FreeingSirAmikVarze:loadSteps()
  return {
    [0] = self.inspectAmik,
    [5] = self.askCook,
    [10] = self.freeAmik,
  }
end

function FreeingSirAmikVarze:getQuestRequirements()
  local reqs = QuestHelper.getQuestRequirements(self)
  reqs[#reqs + 1] = self.legendsStarted --it's not getting this by default
  return reqs
end

function FreeingSirAmikVarze:getRequiredItems() return self.itemReqs end

function FreeingSirAmikVarze:getRecommendedItems() return self.itemRecs end

function FreeingSirAmikVarze:getWatchedRequirements() return { self.visionsDone } end

function FreeingSirAmikVarze:getCombatRequirements()
  return {
    Combat:new("Chicken, only without a raw chicken", chicken, 1),
    Combat:new("Evil Chicken", evilChicken, 77),
    Combat:new("Black dragon", blackDragon, 100),
  }
end

function FreeingSirAmikVarze:getSections()
  return {
    Section:new("Starting out", {
      self.inspectAmik,
      self.askCook,
    }),
    Section:new("The brulee", {
      self.buyMilkAndCream,
      self.mixMilk,
      self.mill,
      self.addCornflour,
      self.getVanilla,
      self.addPod,
    }),
    Section:new("Egg, token and cinnamon", {
      self.getBranch,
      self.talkToWiseOldMan,
      self.enterZanaris,
      self.useChickenOnShrine,
      self.killEvilChicken,
      self.killDragon,
      self.addEgg,
      self.addCinnamon,
    }),
    Section:new("Freeing Sir Amik", {
      self.rubToken,
      self.talkToKklik,
      self.feedAmik,
    }),
  }
end

function FreeingSirAmikVarze:getRewards()
  return {
    Reward:questPoints(1),
    Reward:experience(SkillType.COOKING, 4000),
    Reward:experience(SkillType.HITPOINTS, 4000),
    Reward:new("Access to the Evil Chicken's Lair"),
    Reward:new("Further access to the Culinaromancer's chest"),
  }
end

function FreeingSirAmikVarze:getReplayAction() return "Next subquest: Freeing King Awowogei" end

function FreeingSirAmikVarze:startReplay() UI.onSelectHelper("quest", "Recipe for Disaster: Freeing King Awowogei") end

return FreeingSirAmikVarze
