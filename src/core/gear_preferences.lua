---@class Gear
local Gear = { revision = 0 }
local SAVE_KEY = "quest-helper-gear-v1"
local profiles, defaultStyle, food = {}, "melee", { quantity = 10 }
local listeners = {}

Gear.styles = { { "melee", "Melee" }, { "ranged", "Ranged" }, { "magic", "Magic" }, { "necromancy", "Necromancy" } }

Gear.slots = {
  { key = "head", name = "Head", worn = 1, col = 2, row = 1 },
  { key = "cape", name = "Cape", worn = 2, col = 1, row = 2 },
  { key = "neck", name = "Neck", worn = 3, col = 2, row = 2 },
  { key = "ammo", name = "Ammo", worn = 14, col = 3, row = 2 },
  { key = "mainhand", name = "Main hand", worn = 4, col = 1, row = 3 },
  { key = "body", name = "Body", worn = 5, col = 2, row = 3 },
  { key = "offhand", name = "Off hand", worn = 6, col = 3, row = 3 },
  { key = "legs", name = "Legs", worn = 8, col = 2, row = 4 },
  { key = "hands", name = "Hands", worn = 10, col = 1, row = 5 },
  { key = "feet", name = "Feet", worn = 11, col = 2, row = 5 },
  { key = "ring", name = "Ring", worn = 13, col = 3, row = 5 },
  { key = "pocket", name = "Pocket", worn = 18, col = 3, row = 1 },
}
local slotKeys, styleKeys = {}, {}
for _, slot in ipairs(Gear.slots) do
  slotKeys[slot.key] = true
end
for _, style in ipairs(Gear.styles) do
  styleKeys[style[1]] = true
  profiles[style[1]] = {}
end

---@param value any
---@param minimum integer
---@param maximum integer
---@return boolean
local function integer(value, minimum, maximum)
  return type(value) == "number" and math.tointeger(value) ~= nil and value >= minimum and value <= maximum
end

---@return nil
local function changed()
  Gear.revision = Gear.revision + 1
  for _, callback in pairs(listeners) do
    callback()
  end
end

---@return nil
local function save()
  local saved = { defaultStyle = defaultStyle, foodQuantity = food.quantity, foodID = food.id }
  for style, slots in pairs(profiles) do
    for key, objectID in pairs(slots) do
      saved[style .. "_" .. key] = objectID
    end
  end
  PersistentDB:SetStructuredData(SAVE_KEY, saved)
  changed()
end

---@return nil
function Gear.load()
  local saved = PersistentDB:GetStructuredData(SAVE_KEY)
  saved = type(saved) == "table" and saved or {}
  defaultStyle = styleKeys[saved.defaultStyle] and saved.defaultStyle or "melee"
  food = {
    quantity = integer(saved.foodQuantity, 1, 28) and saved.foodQuantity or 10,
    id = integer(saved.foodID, 0, 0xFFFFFF) and saved.foodID or nil,
  }
  for _, style in ipairs(Gear.styles) do
    local slots = {}
    profiles[style[1]] = slots
    for _, slot in ipairs(Gear.slots) do
      local value = saved[style[1] .. "_" .. slot.key]
      if integer(value, 0, 0xFFFFFF) then slots[slot.key] = value end
    end
  end
  changed()
end

---@return string
function Gear.getDefaultStyle() return defaultStyle end

---@param style string
---@return boolean
function Gear.setDefaultStyle(style)
  if not styleKeys[style] then return false end
  if defaultStyle ~= style then
    defaultStyle = style
    save()
  end
  return true
end

---@param style string
---@return table<string, integer>
function Gear.getProfile(style)
  local result = {}
  for key, objectID in pairs(profiles[style] or {}) do
    result[key] = objectID
  end
  return result
end

---@param style string
---@param slots table<string, integer>
---@return boolean
function Gear.setProfile(style, slots)
  if not styleKeys[style] or type(slots) ~= "table" then return false end
  local result = {}
  for key, objectID in pairs(slots) do
    if not slotKeys[key] or not integer(objectID, 0, 0xFFFFFF) then return false end
    result[key] = objectID
  end
  profiles[style] = result
  save()
  return true
end

---@return integer?
---@return integer
function Gear.getFood() return food.id, food.quantity end

---@param objectID integer?
---@param quantity integer
---@return boolean
function Gear.setFood(objectID, quantity)
  if objectID ~= nil and not integer(objectID, 0, 0xFFFFFF) then return false end
  if not integer(quantity, 1, 28) then return false end
  food = { id = objectID, quantity = quantity }
  save()
  return true
end

---@param key string
---@param callback function?
---@return nil
function Gear.subscribe(key, callback) listeners[key] = callback end

return Gear
