local BankSlotIcons = require("src/requirements/bank_slot_icons")
local Gear = require("src/core/gear_preferences")

---@class Preferred
local Preferred = {}

local cache = setmetatable({}, { __mode = "k" })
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

---@param req table
---@return string?
function Preferred.kind(req)
  if req.categoryId or req.logic or req.objIds then return nil end
  for _, objectID in ipairs(req.ids or {}) do
    if type(objectID) == "number" and objectID >= 0 then return nil end
  end
  return req.gearPreference or names[(req.text or ""):lower()]
end

---@param req table
---@return table?
local function resolve(req)
  local kind = Preferred.kind(req)
  if not kind then return nil end

  local entry = cache[req]
  local signature = table.concat(
    { kind, tostring(req.qty), tostring(req.equippedOnly), tostring(req.displayItemId), req.tooltip or "", req.note or "" },
    "\n"
  )

  if entry and entry.revision == Gear.revision and entry.signature == signature then return entry end
  local result, groups, complete = {}, {}, true
  local current

  ---@param objectID integer
  ---@param quantity integer
  ---@param worn boolean
  ---@return nil
  local function add(objectID, quantity, worn)
    local obj = config.Obj.FromID(objectID)
    if not obj or obj.id ~= objectID then
      complete = false
      return
    end

    local ItemRequirement = require("src/requirements/item")
    local item = ItemRequirement:new(obj.name, objectID, quantity)
    item.checkWorn, item.equippedOnly = worn, req.equippedOnly == true
    item.tooltip, item.note = req.tooltip, req.note

    result[#result + 1] = item
    current.items[#current.items + 1] = item
  end

  if kind ~= "food" then
    local generic = kind == "combat" or kind == "combat_food" or kind == "armour"
    local style = generic and Gear.getDefaultStyle() or kind
    local name = style

    for _, innerEntry in ipairs(Gear.styles) do
      if innerEntry[1] == style then name = innerEntry[2] end
    end

    current = {
      key = (kind == "armour" and "armour:" or "gear:") .. style,
      kind = "gear",
      style = style,
      title = name .. (kind == "armour" and " armour" or " gear"),
      items = {},
    }

    local icon = kind == "armour" and BankSlotIcons.getArmour
      or style == "magic" and BankSlotIcons.getMagicCombatGear
      or style == "ranged" and BankSlotIcons.getRangedCombatGear
      or BankSlotIcons.getCombatGear

    current.icon = req.displayItemId or icon()
    groups[#groups + 1] = current

    local slots = Gear.getProfile(style)
    for _, slot in ipairs(Gear.slots) do
      if slots[slot.key] and (kind ~= "armour" or slot.key ~= "mainhand" and slot.key ~= "offhand" and slot.key ~= "ammo") then
        add(slots[slot.key], 1, true)
      end
    end

    if #result == 0 then complete = false end
  end

  if kind == "food" or kind == "combat_food" then
    current = {
      key = "food",
      kind = "food",
      title = "Food",
      icon = kind == "food" and req.displayItemId or BankSlotIcons.getFood(),
      items = {},
    }
    groups[#groups + 1] = current

    local objectID, quantity = Gear.getFood()
    if objectID then
      add(objectID, req.qty and req.qty > 0 and req.qty or quantity, false)
    else
      complete = false
    end
  end

  cache[req] = { revision = Gear.revision, signature = signature, items = complete and result or nil, groups = groups }
  return cache[req]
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
