local Requirement = require("src/requirements/requirement")

local VAR = "HOUSE_DOOR_GHOST_BEHIND"
local NONE = -1

local subCounter = 0

---@class GhostBehindDoor: Requirement
---@field value any the var's last transmitted value
---@field private _ref string
local GhostBehindDoor = setmetatable({}, { __index = Requirement })
GhostBehindDoor.__index = GhostBehindDoor

---@param text string?
---@return GhostBehindDoor
function GhostBehindDoor:new(text)
  local g = Requirement.new(self, text or "A ghost is behind the door")
  g.value = NONE

  subCounter = subCounter + 1
  g._ref = "bhghost:" .. subCounter
  Event.VarTransmit.Subscribe(g._ref, function(e)
    local name = ""
    pcall(function() name = e.var.configName end)
    if name ~= VAR then return end
    pcall(function() g.value = e.newValue end)
  end)

  return g
end

-- Greater than zero, not "not -1": unread leaves this at its start value and zero must read false.
function GhostBehindDoor:_check() return type(self.value) == "number" and self.value > 0 end

function GhostBehindDoor:unregister()
  if self._ref == nil then return end
  pcall(function() Event.VarTransmit.Unsubscribe(self._ref) end)
  self._ref = nil
end

function GhostBehindDoor:reset() self.value = NONE end

return GhostBehindDoor
