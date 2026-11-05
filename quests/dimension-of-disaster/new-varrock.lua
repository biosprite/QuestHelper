-- Shared New Varrock pieces for the Dimension of Disaster subquests.

local ConditionalStep = require("src/steps/conditional")
local DetailedStep = require("src/steps/detailed")
local LocStep = require("src/steps/loc")
local NpcStep = require("src/steps/npc")
local ObjStep = require("src/steps/obj")
local ShopStep = require("src/steps/shop")
local WidgetStep = require("src/steps/widget")

local Coords = require("src/coords")
local DistanceRequirement = require("src/requirements/distance")
local FreeInventorySlotRequirement = require("src/requirements/freeinvslot")
local ItemRequirement = require("src/requirements/item")
local Logic = require("src/requirements/logic")
local NPCRequirement = require("src/requirements/npc")
local Requirement = require("src/requirements/requirement")
local VarRequirement = require("src/requirements/var")
local WidgetRequirement = require("src/requirements/widget")
local WidgetTextRequirement = require("src/requirements/widgettext")
local WornRequirement = require("src/requirements/worn")
local ZoneRequirement = require("src/requirements/zone")
local Zone = Coords.Zone
local wp = Coords.worldPoint

local NewVarrock = {}

---@class OverrideShown: Requirement
---@field ids integer[]
local OverrideShown = setmetatable({}, { __index = Requirement })
OverrideShown.__index = OverrideShown

---@param text string
---@param ids integer[] every piece the override has to show
---@return OverrideShown
function OverrideShown:new(text, ids)
  local r = Requirement.new(self, text)
  r.ids = ids
  return r
end

function OverrideShown:_check()
  local display = Inventory.Find(id.Inv.WORN_DISPLAY)
  if not display then return false end
  for _, obj in ipairs(self.ids) do
    if display:GetTotal(obj) == 0 then return false end
  end
  return true
end
NewVarrock.OverrideShown = OverrideShown

NewVarrock.npc = {
  arrav = { id.NPC.Q200_ARRAV_MULTI, id.NPC.Q200_ARRAV },
  thessalia = id.NPC.Q200_THESSALIA,
  aubury = id.NPC.Q200_AUBURY,
  sani = id.NPC.Q200_SANI,
  prysin = id.NPC.Q200_SIR_PRYSIN,
  straven = id.NPC.Q200_STRAVEN,
  katrine = id.NPC.Q200_KATRINE,
  redMist = id.NPC.Q200_RED_MIST,
  armouredZombies = {
    id.NPC.Q200_ARMOURED_ZOMBIE_1A,
    id.NPC.Q200_ARMOURED_ZOMBIE_1B,
    id.NPC.Q200_ARMOURED_ZOMBIE_1C,
    id.NPC.Q200_ARMOURED_ZOMBIE_1D,
  },
}
NewVarrock.loc = {
  arrav = wp(3724, 9122, 0),
  thessalia = wp(3715, 9049, 0),
  aubury = wp(3765, 9034, 0),
  sani = wp(3698, 9055, 0),
  prysin = wp(3753, 9117, 0),
  straven = wp(3759, 9016, 0),
  katrine = wp(3698, 9017, 0),
  redMist = wp(3735, 9109, 1),
  armouredZombies = wp(3737, 9109, 1),
  kitchenVials = wp(3738, 9121, 0),
  palaceStairsUp = wp(3740, 9099, 0),
  palaceStairsDown = wp(3740, 9099, 1),
  stripsCrate = wp(3742, 9114, 1),
}

NewVarrock.locIds = {
  palaceStairsUp = id.Loc.Q200_PALACE_LVL0_STAIRS_UP_TO_LVL1,
  palaceStairsDown = id.Loc.Q200_PALACE_LVL1_STAIRS_DOWN_TO_LVL0,
  stripsCrate = id.Loc.Q200_PALACE_LVL1_CONTAINER_STRIPS,
}

local portal = {
  id.Loc.Q200_PORTAL_OPENING,
  id.Loc.Q200_PORTAL,
  id.Loc.Q200_PORTAL_MULTI,
}
local portalLoc = wp(3212, 3428, 0)

local depositCarriedButton = id.Component.BANK_DEPOSIT_BOX__DEPOSIT_INV
local depositWornButton = id.Component.BANK_DEPOSIT_BOX__DEPOSIT_WORN
local depositCloseButton = id.Component.BANK_DEPOSIT_BOX__MAINMODAL_WINDOW_CLOSE_BUTTON

-- the puzzle decoder is the same between dov and coa
local decoderLine = {
  "372916543",
  "654321904",
  "721876432",
  "907654371",
  "941336248",
  "623241697",
  "021372563",
  "946388019",
  "492310492",
}
-- the column (left to right) that the hole of each strip is located
local stripHoles = { 6, 4, 8, 2 }

---New Varrock zone req
---@return ZoneRequirement
function NewVarrock.inNewVarrock()
  local zones = {}
  for level = 0, 3 do
    table.insert(zones, Zone:new(wp(3648, 8960, level), wp(3839, 9151, level)))
  end
  return ZoneRequirement:new(zones)
end

---return to New Varrock
---@param helper QuestHelper
---@return ConditionalStep
function NewVarrock.enterStep(helper)
  local emptyInventory = FreeInventorySlotRequirement:new(28)
  emptyInventory.text = "Empty inventory"
  local nothingEquipped = WornRequirement:except("Nothing equipped")

  -- the deposit box stays loaded and "visible" when closed; its title is only drawn while it's open
  local depositBoxOpen = WidgetTextRequirement:new(
    "interface",
    { id.Interface.BANK_DEPOSIT_BOX },
    { "Bank of Gielinor - Deposit Box" },
    true,
    false
  )

  local enterPortal = LocStep:new(
    helper,
    "Enter the portal in Varrock.<br>Any items can be deposited at the portal.",
    portal,
    portalLoc,
    emptyInventory,
    nothingEquipped
  )
  local depositCarried = WidgetStep:new(helper, "Deposit Inventory.", depositCarriedButton, "static")
    :addRequirements({ emptyInventory, nothingEquipped })
  local depositWorn = WidgetStep:new(helper, "Deposit Equipment.", depositWornButton, "static")
    :addRequirements({ emptyInventory, nothingEquipped })
  local closeDepositBox = WidgetStep:new(helper, "Close the deposit box.", depositCloseButton, "static")
    :addRequirements({ emptyInventory, nothingEquipped })

  return ConditionalStep:new(helper, enterPortal, "Enter the portal to New Varrock.")
    :addStep(Logic.AND(depositBoxOpen, Logic.NOT(emptyInventory)), depositCarried)
    :addStep(Logic.AND(depositBoxOpen, Logic.NOT(nothingEquipped)), depositWorn)
    :addStep(depositBoxOpen, closeDepositBox)
end

---@param quantity integer?
---@return ItemRequirement
function NewVarrock.zemomarks(quantity) return ItemRequirement:new("Zemomarks", id.Obj.Q200_ZEMOMARK, quantity or 1) end

---The shop window can't tell shops apart, so each shop also checks the player is close to it.
---@param name string e.g. "Aubury's rune shop"
---@param loc CoordGrid where the shopkeeper stands
---@return Requirement
function NewVarrock.shopOpenAt(name, loc)
  return Logic.AND(
    WidgetRequirement:new("static", id.Component.SHOP_MAIN__MAINMODAL_WINDOW, true, false),
    DistanceRequirement:new("At " .. name, loc, 10)
  )
end

---The free-stock row of a shop, related to issue #549
---@param helper QuestHelper
---@param text string
---@param objId integer
---@param loc CoordGrid
---@return ShopStep
function NewVarrock.freeStockStep(helper, text, objId, loc)
  return ShopStep:new(helper, text, objId, loc):setShop(id.Interface.SHOP_MAIN, 17)
end

---@param helper QuestHelper
---@return NpcStep
function NewVarrock.tradeAubury(helper)
  return NpcStep:new(helper, "Trade with Aubury in his rune shop.", NewVarrock.npc.aubury, NewVarrock.loc.aubury)
end

---@param helper QuestHelper
---@return NpcStep
function NewVarrock.tradeSani(helper)
  return NpcStep:new(helper, "Trade with Sani at the west anvils.", NewVarrock.npc.sani, NewVarrock.loc.sani)
end

---The Yes/OK box (MODAL_CONFIRM) used for fights, joining a gang and the throne room. Related to issue #553
---@return WidgetRequirement
function NewVarrock.confirmOpen() return WidgetRequirement:new("static", id.Component.MODAL_CONFIRM__MAINMODAL_WINDOW, true, false) end

---@param helper QuestHelper
---@param text string
---@return WidgetStep
function NewVarrock.confirmStep(helper, text) return WidgetStep:new(helper, text, id.Component.MODAL_CONFIRM__YES_BUTTON_LAYER, "static") end

---@class ZombieOutfit
---@field mask ItemRequirement
---@field shirt ItemRequirement
---@field trousers ItemRequirement
---@field gloves ItemRequirement
---@field boots ItemRequirement
---@field override VarRequirement
---@field shown Requirement
---@field has Requirement
---@field equipped Requirement
---@field itemReqs fun(): Requirement[]

---The zombie outfit, or the New Varrock override that stands in for it.
---@return ZombieOutfit
function NewVarrock.zombieOutfit()
  local o = {
    mask = ItemRequirement:new("Zombie mask", id.Obj.Q200_ZOMBIE_MASK),
    shirt = ItemRequirement:new("Zombie shirt", id.Obj.Q200_ZOMBIE_SHIRT),
    trousers = ItemRequirement:new("Zombie trousers", id.Obj.Q200_ZOMBIE_LEGS),
    gloves = ItemRequirement:new("Zombie gloves", id.Obj.Q200_ZOMBIE_GLOVES),
    boots = ItemRequirement:new("Zombie boots", id.Obj.Q200_ZOMBIE_BOOTS),
    override = VarRequirement:new("Q200_ZOMBIE_OVERRIDE", 1),
  }
  o.shown = OverrideShown:new("Zombie outfit override shown", {
    id.Obj.Q200_ZOMBIE_OUTFIT_HEAD,
    id.Obj.Q200_ZOMBIE_OUTFIT_TORSO,
    id.Obj.Q200_ZOMBIE_OUTFIT_LEGS,
    id.Obj.Q200_ZOMBIE_OUTFIT_HANDS,
    id.Obj.Q200_ZOMBIE_OUTFIT_FEET,
  })
  o.has = Logic.OR(Logic.AND(o.mask, o.shirt, o.trousers, o.gloves, o.boots), o.shown)
  o.equipped = Logic.OR(
    Logic.AND(
      o.mask:copy():equipped(),
      o.shirt:copy():equipped(),
      o.trousers:copy():equipped(),
      o.gloves:copy():equipped(),
      o.boots:copy():equipped()
    ),
    o.shown
  )
  ---Copies for the overview, so they don't set obtainable on the task view.
  function o.itemReqs()
    local note = "Not needed with the New Varrock Zombie override"
    return {
      o.mask:copy():setObtainableDuringQuest():setNote(note),
      o.shirt:copy():setObtainableDuringQuest():setNote(note),
      o.trousers:copy():setObtainableDuringQuest():setNote(note),
      o.gloves:copy():setObtainableDuringQuest():setNote(note),
      o.boots:copy():setObtainableDuringQuest():setNote(note),
    }
  end
  return o
end

---@param helper QuestHelper
---@param outfit ZombieOutfit
---@return ConditionalStep
function NewVarrock.buyZombieOutfitStep(helper, outfit)
  local loc = NewVarrock.loc.thessalia
  local shopOpen = NewVarrock.shopOpenAt("Thessalia's shop", loc)
  local trade = NpcStep:new(
    helper,
    "Trade with Thessalia in her clothes shop, south-west of New Varrock Square, for the zombie outfit (500 zemomarks).",
    NewVarrock.npc.thessalia,
    loc,
    NewVarrock.zemomarks(500)
  )
  return ConditionalStep:new(helper, trade, "Buy the zombie outfit from Thessalia.")
    :addStep(Logic.AND(shopOpen, Logic.NOT(outfit.mask)), ShopStep:new(helper, "Buy the zombie mask.", id.Obj.Q200_ZOMBIE_MASK, loc))
    :addStep(Logic.AND(shopOpen, Logic.NOT(outfit.shirt)), ShopStep:new(helper, "Buy the zombie shirt.", id.Obj.Q200_ZOMBIE_SHIRT, loc))
    :addStep(
      Logic.AND(shopOpen, Logic.NOT(outfit.trousers)),
      ShopStep:new(helper, "Buy the zombie trousers.", id.Obj.Q200_ZOMBIE_LEGS, loc)
    )
    :addStep(Logic.AND(shopOpen, Logic.NOT(outfit.gloves)), ShopStep:new(helper, "Buy the zombie gloves.", id.Obj.Q200_ZOMBIE_GLOVES, loc))
    :addStep(Logic.AND(shopOpen, Logic.NOT(outfit.boots)), ShopStep:new(helper, "Buy the zombie boots.", id.Obj.Q200_ZOMBIE_BOOTS, loc))
    :addStep(
      outfit.override,
      NpcStep:new(
        helper,
        "Equip the Zombie outfit override or buy the zombie outfit from Thessalia.",
        NewVarrock.npc.thessalia,
        loc,
        NewVarrock.zemomarks(500)
      )
    )
end

---@param helper QuestHelper
---@param outfit ZombieOutfit
---@return DetailedStep
function NewVarrock.equipZombieOutfitStep(helper, outfit)
  return DetailedStep:new(
    helper,
    "Equip the zombie outfit to go upstairs.",
    nil,
    outfit.mask:copy():equipped(),
    outfit.shirt:copy():equipped(),
    outfit.trousers:copy():equipped(),
    outfit.gloves:copy():equipped(),
    outfit.boots:copy():equipped()
  )
end

---@class PalaceStairs
---@field upstairs Zone
---@field inUpstairs ZoneRequirement
---@field buyOutfit ConditionalStep
---@field equipOutfit DetailedStep
---@field climbUp LocStep
---@field climbDown LocStep
---@field goUpstairs ConditionalStep outfit first, then the stairs
---@field toUpstairs fun(step: Step, text: string?): ConditionalStep upstairs target, from the ground floor
---@field toDownstairs fun(step: Step, text: string?): ConditionalStep ground-floor target, from upstairs

---@param helper QuestHelper
---@param outfit ZombieOutfit
---@return PalaceStairs
function NewVarrock.palaceStairs(helper, outfit)
  local p = {}
  p.upstairs = Zone:new(wp(3701, 9098, 1), wp(3747, 9147, 1))
  p.inUpstairs = ZoneRequirement:new(p.upstairs)
  p.buyOutfit = NewVarrock.buyZombieOutfitStep(helper, outfit)
  p.equipOutfit = NewVarrock.equipZombieOutfitStep(helper, outfit)
  p.climbUp = LocStep:new(
    helper,
    "Climb up the stairs in the south-east of the palace.",
    NewVarrock.locIds.palaceStairsUp,
    NewVarrock.loc.palaceStairsUp
  )
  p.climbDown = LocStep:new(helper, "Climb down the stairs.", NewVarrock.locIds.palaceStairsDown, NewVarrock.loc.palaceStairsDown)
  p.goUpstairs = ConditionalStep:new(helper, p.climbUp, "Climb up the stairs.")
    :addStep(Logic.NOT(outfit.has), p.buyOutfit)
    :addStep(Logic.NOT(outfit.equipped), p.equipOutfit)
  function p.toUpstairs(step, text) return ConditionalStep:new(helper, p.goUpstairs, text):addStep(p.inUpstairs, step) end
  function p.toDownstairs(step, text) return ConditionalStep:new(helper, step, text):addStep(p.inUpstairs, p.climbDown) end
  return p
end

--since the kitchen vials are free, doing this instead of shop. Text optional, because different amounts needed
---@param helper QuestHelper
---@param text string?
---@return ObjStep
function NewVarrock.kitchenVialsStep(helper, text)
  return ObjStep
    :new(helper, text or "Take empty vials from the table in the palace kitchen.", id.Obj.VIAL_EMPTY, NewVarrock.loc.kitchenVials)
    :setAllowMultiple(true)
end

---@param helper QuestHelper
---@return ConditionalStep
function NewVarrock.redMistStep(helper)
  local kill = NpcStep:new(helper, "Kill an armoured zombie.", NewVarrock.npc.armouredZombies, NewVarrock.loc.armouredZombies)
  local collect = NpcStep:new(
    helper,
    "Collect the red mist the zombie left behind.",
    NewVarrock.npc.redMist,
    NewVarrock.loc.redMist,
    ItemRequirement:new("Vial", id.Obj.VIAL_EMPTY)
  )
  return ConditionalStep:new(helper, kill, "Kill an armoured zombie and collect its red mist.")
    :addStep(NPCRequirement:new("Red mist", NewVarrock.npc.redMist), collect)
end

---@return ItemRequirement
function NewVarrock.decoderStrips() return ItemRequirement:new("Decoder strips", id.Obj.Q200_DECODER_STRIPS) end

---@param helper QuestHelper
---@return LocStep
function NewVarrock.stripsCrateStep(helper)
  return LocStep:new(
    helper,
    "Search the crate of decoder strips in the armoured zombie room.",
    NewVarrock.locIds.stripsCrate,
    NewVarrock.loc.stripsCrate
  )
end

---ok the grid used in the puzzle is static and so are where the holes are.
---so I can figure out the code each time, I just need to know what vars hold the answer
---turns out for DoV, it's "Q200_DOV_STRIPn", but CoA uses the original quest code "MAH3_STRIPn".
---@param stripVarName string
---@return string? code nil while the strip vars aren't set
function NewVarrock.decoderCode(stripVarName)
  local code = ""
  for strip, hole in ipairs(stripHoles) do
    local entry = var.VarPlayer[stripVarName .. strip]
    local line = entry and decoderLine[entry.value]
    if line == nil then return nil end
    code = code .. line:sub(hole, hole)
  end
  return code
end

---A loc step that shows the decoder code once it's known, for a PuzzleWrapperStep's solving step.
---@param helper QuestHelper
---@param stripVarName string
---@param what string
---@param locIds integer|integer[]
---@param loc CoordGrid
---@param ... Requirement
---@return LocStep
function NewVarrock.decoderCodeStep(helper, stripVarName, what, locIds, loc, ...)
  local step = LocStep:new(helper, "Open " .. what .. " and enter the code.", locIds, loc, ...)
  function step:getActiveText()
    local code = NewVarrock.decoderCode(stripVarName)
    if code == nil then return LocStep.getActiveText(self) end
    return "Open " .. what .. " with this code:<br>" .. code .. "<br>Up and down change a digit, left and right move between digits."
  end
  return step
end

return NewVarrock
