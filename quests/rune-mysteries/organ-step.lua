local Coords = require("src/coords")
local LocStep = require("src/steps/loc")

local ORGAN = Coords.worldPoint(3101, 3138, 0)
local ORGANS = { id.Loc.WIZTOWER2012_GRAND_ORGAN, id.Loc.WIZTOWER2012_GRAND_ORGAN_OP, id.Loc.WIZTOWER2012_GRAND_ORGAN_NOOP }
local KEYBOARD = id.Interface.ARIANE1_ORGAN_KEYBOARD
---The component every key hangs off. The outline is built on this rather than on the key itself,
---so one rectangle can be moved from key to key instead of destroyed and remade.
local ROOT = 22

---The organ with one of its keys ringed. The keyboard is the client's, so the outline hangs off
---the organ's root component and goes whenever that does: reopening the organ gives a new one.
---@class RMOrganStep: LocStep
---@field organ table? the keyboard while it is open
---@field host table? the component the outline is built on
---@field outline table?
---@field protected _key integer? the key a step rings whatever the chart says
local RMOrganStep = setmetatable({}, LocStep)
RMOrganStep.__index = RMOrganStep

---Any key on the bottom row will do when the point is only to keep playing.
RMOrganStep.BOTTOM_ROW = 129

---@generic T
---@param self T
---@param helper Helper
---@param text string
---@param key integer? the key to ring while the organ is open
---@param ... Requirement
---@return T
function RMOrganStep:new(helper, text, key, ...)
  local s = LocStep.new(self, helper, text, ORGANS, ORGAN, ...)
  s._key = key
  return s
end

function RMOrganStep:dropOutline()
  if self.outline then pcall(function() self.outline:Destroy() end) end
  self.outline, self.host = nil, nil
end

---@return table? the organ interface while it is open
function RMOrganStep:openOrgan()
  local ok, organ = pcall(function() return ui.Interfaces:GetInterface(KEYBOARD) end)
  self.organ = ok and organ or nil
  if self.organ == nil then self:dropOutline() end
  return self.organ
end

---@param comp integer? a key of the organ, nil to hide the outline
function RMOrganStep:outlineComponent(comp)
  local host = self.organ:GetComponent(ROOT)
  if host ~= self.host then self:dropOutline() end
  self.host = host
  local key = comp and host and self.organ:GetComponent(comp)
  if key == nil then
    if self.outline then self.outline.hidden = true end
    return
  end
  self.outline = self.outline or ui.Rectangle.new(host)
  if self.outline == nil then return end
  self.outline.fill = false
  self.outline.outlineThickness = 3
  self.outline.colour = Vector4.new(0, 1, 1, 1)
  self.outline:SetPos(key.x, key.y)
  self.outline:SetSize(key.width, key.height, 0.0, 0.0)
  self.outline:MoveToFront()
  self.outline.hidden = false
end

---Which key to ring this frame. A step that reads the chart answers with the note that is due.
---@return integer?
function RMOrganStep:keyToOutline() return self._key end

---@return nil
function RMOrganStep:updateDetection()
  LocStep.updateDetection(self)
  if self:openOrgan() ~= nil then self:outlineComponent(self:keyToOutline()) end
end

function RMOrganStep:shutDown()
  self:dropOutline()
  self.organ = nil
  LocStep.shutDown(self)
end

return RMOrganStep
