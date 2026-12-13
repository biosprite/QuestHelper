local Requirement = require("src/requirements/requirement")

-- glow gone 68 s after the altar, measured
local CHARGE_SECONDS = 70
local LOGIC_TICKS_PER_SECOND = 50

---Met while the altar charge lasts.
---@class ChargeTimer: Requirement
---@field onAltar Requirement
---@field resets Requirement[]
---@field now integer
---@field lastOnAltar integer?
---@field private _subscriptions integer
---@field private _ref string
local ChargeTimer = setmetatable({}, Requirement)
ChargeTimer.__index = ChargeTimer

---@param onAltar Requirement
---@param resets Requirement[]
---@return ChargeTimer
function ChargeTimer:new(onAltar, resets)
  local r = Requirement.new(self, "Charged by the death altar")
  r.onAltar = onAltar
  r.resets = resets
  r.now = 0
  r.lastOnAltar = nil
  r._subscriptions = 0
  r._ref = "wtl-charge-timer-" .. tostring(r)
  return r
end

-- shared by several branches
function ChargeTimer:register()
  self._subscriptions = self._subscriptions + 1
  if self._subscriptions > 1 then return end
  Event.Logic.Subscribe(self._ref, function(e) self.now = e.logicTick end)
end

function ChargeTimer:unregister()
  if self._subscriptions == 0 then return end
  self._subscriptions = self._subscriptions - 1
  if self._subscriptions == 0 then Event.Logic.Unsubscribe(self._ref) end
end

---@return boolean
function ChargeTimer:_check()
  -- the zone's cached check() never refreshes here
  if self.onAltar:_check() then
    self.lastOnAltar = self.now
    for _, r in ipairs(self.resets) do
      r:reset()
    end
    return true
  end
  if not self.lastOnAltar then return false end
  return self.now - self.lastOnAltar <= CHARGE_SECONDS * LOGIC_TICKS_PER_SECOND
end

return ChargeTimer
