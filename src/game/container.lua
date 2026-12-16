local Requirement = require("src/requirements/requirement")

---@class Container
---@field inv InvType
---@field private _open Inv? the last one found
---@field private _wasValid boolean?
---@field private _foundAt integer? its tick
local Container = {}
Container.__index = Container

---@param invTypeName string
---@return Container
function Container:new(invTypeName)
  local c = setmetatable({}, Container)

  local t = config.Inv[invTypeName]
  if not t then
    log("[Inventory] initialised with an invalid invType:", invTypeName)
    c.inv = config.Inv["INV"] -- fallback to inventory
  else
    c.inv = t --[[@as InvType]]
  end

  return c
end

---@return Inv?
---@private
function Container:get()
  local i = self._open
  local valid = i ~= nil and i.isValid
  local now = Requirement.tick()
  if self._foundAt ~= now or valid ~= self._wasValid then
    i = Inventory.Find(self.inv)
    valid = i ~= nil and i.isValid
    self._open, self._wasValid, self._foundAt = i, valid, now
  end
  return valid and i or nil
end

---@param objId integer
---@return integer?
function Container:count(objId)
  local i = self:get()
  if not i then return nil end

  return i:GetTotal(objId)
end

function Container:countCategory(catId)
  local i = self:get()
  if not i then return nil end

  return i:GetCategoryTotal(catId)
end

function Container:emptySlots()
  local i = self:get()
  if not i then return nil end

  return i.freeSlotCount
end

function Container:findSlots(objId)
  local i = self:get()
  if not i then return nil end

  local slots = {}
  local allSlots = i:GetSlots()
  for j, s in ipairs(allSlots) do
    if s.obj.id == objId then slots[#slots + 1] = j - 1 end
  end

  return slots
end

return Container
