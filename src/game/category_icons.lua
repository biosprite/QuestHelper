-- The item shown for a category
local Util = require("src/util")

---@class CategoryIcons
local CategoryIcons = {}

local ITEMS_PER_FRAME = 1024
-- a longer run of missing ids is the end
local END_GAP = 1000

-- others get their lowest item, looked up over many frames
---@type table<integer, integer>
local icons = {
  [id.Category.AMMO_ARROW] = id.Obj.BRONZE_ARROW,
  [id.Category.FISH] = id.Obj.SHRIMP,
  [id.Category.LOGS] = id.Obj.LOGS,
  [id.Category.NAIL] = id.Obj.NAILS,
  [id.Category.NECRO_RITUAL_LIGHT_SOURCE] = id.Obj.BASIC_RITUAL_CANDLE,
  [id.Category.SETS_POTION_PRAYER] = id.Obj._4DOSEPRAYERRESTORE,
  [id.Category.WEAPON_AXE] = id.Obj.IRON_AXE,
  [id.Category.WEAPON_BOW] = id.Obj.LONGBOW,
  [id.Category.WEAPON_MATTOCK] = id.Obj.ARCH_TUTORIAL_MATTOCK,
  [id.Category.WEAPON_PICK] = id.Obj.BRONZE_PICKAXE,
  [id.Category.WEAPON_SHORTSWORD] = id.Obj.BRONZE_SWORD,
}
local wanted = {} ---@type table<integer, true>
local nextItem, missing = 0, 0

---@param categoryId integer
---@return integer? objectID nil until found
function CategoryIcons.get(categoryId)
  local objectID = icons[categoryId]
  if not objectID and missing < END_GAP then wanted[categoryId] = true end
  return objectID
end

---Looks through the next items for the wanted icons
---@return boolean found
function CategoryIcons.search()
  if next(wanted) == nil then return false end

  local found = false
  for objectID = nextItem, nextItem + ITEMS_PER_FRAME - 1 do
    local obj = config.Obj.FromID(objectID)
    if obj then
      missing = 0
      local categoryId = obj.category
      if not icons[categoryId] then
        icons[categoryId] = objectID
        found = found or wanted[categoryId] == true
        wanted[categoryId] = nil
      end
    else
      missing = missing + 1
    end
  end
  nextItem = nextItem + ITEMS_PER_FRAME

  if missing >= END_GAP then Util.clear(wanted) end
  return found
end

return CategoryIcons
