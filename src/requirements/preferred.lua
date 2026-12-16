local BankSlotIcons = require("src/data/bank_slot_icons")
local Gear = require("src/core/gear_preferences")
---@class Preferred
local Preferred = {}
local cache = setmetatable({}, { __mode = "k" })
local NONE = {}
local names = {
  ["combat equipment"] = "combat",
  ["combat gear"] = "combat",
  ["melee equipment"] = "melee",
  ["melee gear"] = "melee",
  ["melee combat equipment"] = "melee",
  ["ranged equipment"] = "ranged",
  ["ranged gear"] = "ranged",
  ["ranged combat equipment"] = "ranged",
  ["magic equipment"] = "magic",
  ["magic gear"] = "magic",
  ["magic combat equipment"] = "magic",
  ["necromancy equipment"] = "necromancy",
  ["necromancy gear"] = "necromancy",
  ["armour"] = "armour",
  ["armor"] = "armour",
  ["food"] = "food",
  ["combat equipment and food"] = "combat_food",
  ["combat gear and food"] = "combat_food",
  ["combat gear + food"] = "combat_food",
}

-- requirement text to its kind, false for none
local kinds = {} ---@type table<string, string|false>

---@param text string
---@return string?
local function kindOfText(text)
  local kind = kinds[text]
  if kind == nil then
    kind = names[text:lower()] or false
    kinds[text] = kind
  end
  return kind or nil
end

---@param req table
---@return string?
function Preferred.kind(req)
  if req.categoryId or req.logic or req.objIds then return nil end
  for _, objectID in ipairs(req.ids or NONE) do
    if type(objectID) == "number" and objectID >= 0 then return nil end
  end
  return req.gearPreference or kindOfText(req.text or "")
end

---@param kind string
---@param displayItemId integer?
---@return table
local function gearGroup(kind, displayItemId)
  local generic = kind == "combat" or kind == "combat_food" or kind == "armour"
  local style = generic and Gear.getDefaultStyle() or kind
  local name = style
  for _, entry in ipairs(Gear.styles) do
    if entry[1] == style then
      name = entry[2]
      break
    end
  end

  local icon = BankSlotIcons.getCombatGear
  if kind == "armour" then
    icon = BankSlotIcons.getArmour
  elseif style == "magic" then
    icon = BankSlotIcons.getMagicCombatGear
  elseif style == "ranged" then
    icon = BankSlotIcons.getRangedCombatGear
  end

  return {
    key = (kind == "armour" and "armour:" or "gear:") .. style,
    kind = "gear",
    style = style,
    title = name .. (kind == "armour" and " armour" or " gear"),
    icon = displayItemId or icon(),
    items = {},
  }
end

---@param slot string
---@return boolean
local function isWeaponSlot(slot) return slot == "mainhand" or slot == "offhand" or slot == "ammo" end

---@param req table
---@return table?
local function resolve(req)
  local kind = Preferred.kind(req)
  if not kind then return nil end

  local entry = cache[req]
  if
    entry
    and entry.revision == Gear.revision
    and entry.kind == kind
    and entry.qty == req.qty
    and entry.equippedOnly == req.equippedOnly
    and entry.displayItemId == req.displayItemId
    and entry.tooltip == req.tooltip
    and entry.note == req.note
  then
    return entry
  end

  local ItemRequirement = require("src/requirements/item")
  local items, groups, complete = {}, {}, true

  ---@param group table
  ---@param objectID integer
  ---@param quantity integer
  ---@param checkWorn boolean
  ---@return nil
  local function addItem(group, objectID, quantity, checkWorn)
    local obj = config.Obj.FromID(objectID)
    if not obj or obj.id ~= objectID then
      complete = false
      return
    end
    local item = ItemRequirement:new(obj.name, objectID, quantity)
    item.checkWorn, item.equippedOnly = checkWorn, req.equippedOnly == true
    item.tooltip, item.note = req.tooltip, req.note
    items[#items + 1] = item
    group.items[#group.items + 1] = item
  end

  if kind ~= "food" then
    local group = gearGroup(kind, req.displayItemId)
    groups[#groups + 1] = group
    local profile = Gear.getProfile(group.style)
    for _, slot in ipairs(Gear.slots) do
      local objectID = profile[slot.key]
      if objectID and (kind ~= "armour" or not isWeaponSlot(slot.key)) then addItem(group, objectID, 1, true) end
    end
    if #group.items == 0 then complete = false end
  end

  if kind == "food" or kind == "combat_food" then
    local group = {
      key = "food",
      kind = "food",
      title = "Food",
      icon = kind == "food" and req.displayItemId or BankSlotIcons.getFood(),
      items = {},
    }
    groups[#groups + 1] = group
    local objectID, quantity = Gear.getFood()
    if objectID then
      local requiredQuantity = req.qty and req.qty > 0 and req.qty or quantity
      addItem(group, objectID, requiredQuantity, false)
    else
      complete = false
    end
  end

  -- Partial groups remain useful to the bank UI; only complete preferences satisfy a requirement.
  entry = {
    revision = Gear.revision,
    kind = kind,
    qty = req.qty,
    equippedOnly = req.equippedOnly,
    displayItemId = req.displayItemId,
    tooltip = req.tooltip,
    note = req.note,
    items = complete and items or nil,
    groups = groups,
  }
  cache[req] = entry
  return entry
end

---@param req table
---@return ItemRequirement[]?
function Preferred.resolve(req)
  local entry = resolve(req)
  return entry and entry.items
end

---@param req table
---@return table[]?
function Preferred.bankGroups(req)
  local entry = resolve(req)
  return entry and entry.groups
end

return Preferred
