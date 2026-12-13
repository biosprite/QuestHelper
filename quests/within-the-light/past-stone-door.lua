local RegionMap = require("src/game/regionmap")
local Requirement = require("src/requirements/requirement")

---Met past the large stone door.
---@class PastStoneDoor: Requirement
local PastStoneDoor = setmetatable({}, Requirement)
PastStoneDoor.__index = PastStoneDoor

---@return PastStoneDoor
function PastStoneDoor:new() return Requirement.new(self, "Through the large stone door") end

---@return boolean
function PastStoneDoor:_check()
  if not Player.IsAvailable() then return false end
  local here = Player.GetEntity().coordGrid
  local doors = { [id.Loc.WTL_DOOR_OPEN] = true, [id.Loc.WTL_DOOR_CLOSED] = true }
  local messengerNear = false
  for _, loc in ipairs(LocList.ByDistance(here, 30, true) or {}) do
    if doors[loc.configID] then
      local door = RegionMap.toSource(loc.coordGrid) or loc.coordGrid
      local me = RegionMap.toSource(here) or here
      return me.x < door.x
    end
    if loc.configID == id.Loc.WTL_DEAD_ELF_CORRIDOR then messengerNear = true end
  end
  -- door out of range in the corridor
  return messengerNear
end

return PastStoneDoor
