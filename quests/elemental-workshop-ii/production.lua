local Coords = require("src/coords")
local Requirement = require("src/requirements/requirement")

---@class EW2ProductionRequirement: Requirement
---@field itemId integer
local Production = setmetatable({}, Requirement)
Production.__index = Production

---@param itemId integer
---@return EW2ProductionRequirement
function Production:new(itemId)
  local r = Requirement.new(self, "Making the required item")
  r.itemId = itemId
  return r
end

function Production:_check()
  local icon = ui.Interfaces:GetComponent(id.Component.MAKEX2012_PROGRESS_DIALOGUE__INFO_ICON) --[[@as ui.Sprite?]]
  local remaining = var.VarClient.MAKEX2012_TOTAL_REMAINING
  local minimized = var.VarPlayer.MAKEX2012_PRODUCTION_DIALOG_MINIMIZED
  return icon ~= nil
    and icon.associatedObjectID == self.itemId
    and remaining ~= nil
    and remaining.value >= 0
    and (icon.visibleGlobal or (minimized and minimized.value == 1)) == true
end

local FURNACE = Coords.worldPoint(2725, 9874, 0)
local WAIT_TICKS = 5 * 50

---@class EW2SmeltingRequirement: Requirement
---@field helper ElementalWorkshopII
---@field private _ref string
---@field private _tick integer?
---@field private _deadline integer?
---@field private _ore integer?
---@field private _coal integer?
---@field private _bars integer?
---@field private _position CoordGrid?
---@field private _subscribed boolean?
local Smelting = setmetatable({}, Requirement)
Smelting.__index = Smelting

---@param helper ElementalWorkshopII
---@return EW2SmeltingRequirement
function Smelting:new(helper)
  local r = Requirement.new(self, "Waiting for the furnace")
  r.helper = helper
  r._ref = "ew2:smelting:" .. tostring(r)
  return r
end

function Smelting:reset()
  Requirement.reset(self)
  self._deadline, self._ore, self._coal, self._bars, self._position, self._newResult = nil, nil, nil, nil, nil, nil
end

function Smelting:register()
  if self._subscribed then return end
  self:reset()
  self._subscribed = true
  Event.Logic.Subscribe(self._ref, function(e) self._tick = e.logicTick end)
end

function Smelting:unregister()
  Event.Logic.Unsubscribe(self._ref)
  self._subscribed, self._tick = false, nil
  self:reset()
end

function Smelting:_check()
  local q = self.helper
  local p = Player.IsAvailable() and Player.GetEntity().coordGrid or nil
  local ore, coal, bars = q.ore:totalCount(), q.coalPerBar:totalCount(), q.bar:totalCount()
  if
    not self._tick
    or not p
    or p.level ~= 0
    or math.abs(p.x - FURNACE.x) > 3
    or math.abs(p.z - FURNACE.z) > 3
    or not q:isStarted()
    or not q.wheelRunning:check()
    or not q.bellowsRunning:check()
    or ore == nil
    or coal == nil
    or bars == nil
  then
    self:reset()
    return false
  end

  local previous = self._position
  if not previous or previous.x ~= p.x or previous.z ~= p.z or (self._bars and bars > self._bars) then
    self._deadline = nil
  elseif self._ore and self._coal and ore < self._ore and self._coal - coal >= 4 then
    -- Inputs disappear before the output exists; never send the player back to the rocks here.
    self._deadline = self._tick + WAIT_TICKS
  end
  self._ore, self._coal, self._bars = ore, coal, bars
  self._position = Coords.worldPoint(p.x, p.z, p.level)
  return self._deadline ~= nil and self._tick < self._deadline
end

return { Production = Production, Smelting = Smelting }
