local Requirement = require("src/requirements/requirement")
local ScaryOutfit = require("quests/field-of-screams/scary-outfit")

-- WORN_DISPLAY already resolves equipment versus cosmetic overrides. Each
-- inventory slot can contribute once, regardless of the object's stack count.
-- Object IDs identify the eligible pieces; no numeric slot mapping is needed.
local qualifyingIds = {}
for _, ids in pairs(ScaryOutfit.items) do
  for objectId in pairs(ids) do
    qualifyingIds[objectId] = true
  end
end

---@class ScaryOutfitRequirement: Requirement
---@field qty integer
---@field lastCount integer?
local ScaryOutfitRequirement = setmetatable({}, Requirement)
ScaryOutfitRequirement.__index = ScaryOutfitRequirement

---@return ScaryOutfitRequirement
function ScaryOutfitRequirement:new()
  local r = Requirement.new(self, "Four pieces of a scary outfit equipped")
  r.qty = ScaryOutfit.requiredSlots
  return r
end

function ScaryOutfitRequirement:_check()
  self.lastCount = nil
  local display = Inventory.Find(id.Inv.WORN_DISPLAY)
  if not display or not display.isValid then return false end

  local slots = display:GetSlots()
  if not slots then return false end

  local count = 0
  for _, slot in pairs(slots) do
    if slot.obj and qualifyingIds[slot.obj.id] then count = count + 1 end
  end
  self.lastCount = count
  return count >= self.qty
end

function ScaryOutfitRequirement:indeterminate()
  self:check()
  return self.lastCount == nil
end

-- The bank filter compares the live outfit branch with the coins alternative.
-- Bank/backpack holdings cannot satisfy the equipped outfit branch.
function ScaryOutfitRequirement:totalCount()
  self:check()
  return self.lastCount, false
end

function ScaryOutfitRequirement:getQuantityText()
  self:check()
  local count = self.lastCount and math.min(self.lastCount, self.qty) or "?"
  return formatStr("[{}/{}]", count, self.qty)
end

function ScaryOutfitRequirement:isDirty()
  local before = self.lastCount
  local dirty = Requirement.isDirty(self)
  if self.lastCount ~= before then dirty = true end
  self._dirtyResult = dirty
  return dirty
end

return ScaryOutfitRequirement
