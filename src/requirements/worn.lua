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
---@field anySlot boolean Named no slots, so every slot counts
---@field reverse boolean?
---@field allowedObjIds table<integer, boolean>?
---@field private _worn InvHandle?
local WornRequirement = setmetatable({}, Requirement)
WornRequirement.__index = WornRequirement

---@generic T
---@param self T
---@param text string
---@param objIds integer | integer[] | nil Which objIds to match (ORed). Nil for any object
---@param slots WornSlot | WornSlot[] | nil Which slots to match the objIds in (ORed). Nil for any slot
---@return T
function WornRequirement:new(text, objIds, slots)
  objIds = type(objIds) == "table" and objIds or { objIds }
  slots = type(slots) == "table" and slots or { slots }

  local f = Requirement.new(self, text or "")
  f.objIds = objIds
  f.slots = {}
  -- Asked for before the loop drops any name it cannot map, so a slot that is not configured yet
  -- stays one slot rather than silently widening to all of them.
  f.anySlot = #slots == 0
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

---The reverse: met when the given objects are NOT worn in the given slots. Both nil is the useful
---degenerate case, "nothing worn at all".
---@param text string
---@param objIds integer | integer[] | nil Which objIds to match (ORed). Nil for any object
---@param slots WornSlot | WornSlot[] | nil Which slots to match the objIds in (ORed). Nil for any slot
---@return WornRequirement
function WornRequirement:except(text, objIds, slots)
  local w = WornRequirement:new(text, objIds, slots)
  w.reverse = true

  return w
end

---@param text string
---@param objIds integer[]
---@return WornRequirement
function WornRequirement:only(text, objIds)
  local w = WornRequirement:except(text)
  w.allowedObjIds = {}
  for _, objId in ipairs(objIds) do
    w.allowedObjIds[objId] = true
  end
  return w
end

---@return boolean
function WornRequirement:indeterminate() return not self._worn or not self._worn.isValid end

---@return boolean
function WornRequirement:_check()
  self._worn = Inventory.Find(id.Inv.WORN)
  if not self._worn or not self._worn.isValid then return false end

  -- Every slot when none was named, which is what `except` needs to say nothing is worn at all.
  -- Naming none used to check none, so its reverse answered true however dressed you were.
  local slots = {}
  if self.anySlot then
    slots = self._worn:GetSlots() or {}
  else
    for _, i in ipairs(self.slots) do
      slots[#slots + 1] = self._worn:GetSlot(i)
    end
  end

  local result = false

  for _, slot in ipairs(slots) do
    if not slot.obj or slot.obj.id == -1 then goto continue end
    if self.allowedObjIds and self.allowedObjIds[slot.obj.id] then goto continue end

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
