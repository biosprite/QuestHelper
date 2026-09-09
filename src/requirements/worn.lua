local Requirement = require("src/requirements/requirement")

---@enum (key) WornSlot
local WornSlot = {
  MAINHAND = 4,
  OFFHAND = 6,
  --TODO: add more
}

---@class WornRequirement: Requirement
---@field objIds integer[]
---@field slots integer[]
---@field reverse boolean?
---@field private _worn Inv
local WornRequirement = setmetatable({}, Requirement)
WornRequirement.__index = WornRequirement

---@generic T
---@param self T
---@param text string
---@param objIds integer | integer[] | nil Which objIds to match (ORed). Nil for any object
---@param slots WornSlot | WornSlot[] Which slots to match the objIds in (ORed).
---@return T
function WornRequirement:new(text, objIds, slots)
  objIds = type(objIds) == "table" and objIds or { objIds }
  slots = type(slots) == "table" and slots or { slots }

  local f = Requirement.new(self, text or "")
  f.objIds = objIds
  f.slots = {}
  for _, sn in ipairs(slots) do
    local s = WornSlot[sn]
    if not s then
      log("[WornRequirement] provided slot not yet configured: ", sn)
    else
      f.slots[#f.slots + 1] = s
    end
  end
  f._worn = Inventory.Find(id.Inv.WORN)

  return f
end

---Shorthand of making a follower requirement that is true for any
---object (also none) that is currently our follower, except the given one.
---@param text string
---@param objIds integer | integer[] | nil Which objIds to match (ORed). Nil for any object
---@param slots WornSlot | WornSlot[]  Which slots to match the objIds in (ORed). Nil for any slot
---@return WornRequirement
function WornRequirement:except(text, objIds, slots)
  local w = WornRequirement:new(text, objIds, slots)
  w.reverse = true

  return w
end

function WornRequirement:indeterminate() return not self._worn or not self._worn.isValid end

function WornRequirement:_check()
  if not self._worn or not self._worn.isValid then
    self._worn = Inventory.Find(id.Inv.WORN)
    if not self._worn or not self._worn.isValid then return false end
  end

  local result = false

  for _, i in ipairs(self.slots) do
    local slot = self._worn:GetSlot(i)
    if not slot or not slot.obj or slot.obj.id == -1 then goto continue end

    -- no objIds = any match
    if #self.objIds == 0 then
      result = true
      goto endloop
    end

    for _, obj in ipairs(self.objIds) do
      if obj == slot.obj.id then
        result = true
        goto endloop
      end
    end

    ::continue::
  end

  ::endloop::

  if self.reverse then return not result end
  return result
end

return WornRequirement
