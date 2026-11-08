-- Zone presence requirement.
local RegionMap = require("src/game/regionmap")
local Requirement = require("src/requirements/requirement")

---@class ZoneRequirement: Requirement
---@field zones Zone[]
---@field zone Zone
---@field checkNotIn boolean
---@field private _inside boolean? the last answer while the player was placed
local ZoneRequirement = setmetatable({}, Requirement)
ZoneRequirement.__index = ZoneRequirement

---@generic T
---@param self T
---@param zones Zone | Zone[]
---@param checkNotIn boolean? Whether to inverse the check
---@param text string?
---@return T
function ZoneRequirement:new(zones, checkNotIn, text)
  checkNotIn = checkNotIn or false

  if not zones[1] then zones = { zones } end

  local z = Requirement.new(self, text or "")
  z.zones = zones
  z.zone = zones[1]
  z.checkNotIn = checkNotIn

  return z
end

---@return CoordGrid?
---@return boolean placed false while the player or their instance is still loading
function ZoneRequirement:playerCoord()
  if not Player.IsAvailable() then return nil, false end
  local entity = Player.GetEntity()
  local coord = entity and entity.coordGrid or nil
  if coord == nil then return nil, false end
  if not RegionMap.isRegion() then return coord, true end
  -- zones are source-space; translate the player's region coord back before the check
  local source = RegionMap.toSource(coord)
  if source then return source, true end
  return coord, false
end

function ZoneRequirement:_check()
  local coord, placed = self:playerCoord()
  local inside = false
  for _, z in ipairs(coord and self.zones or {}) do
    if z:contains(coord) then
      inside = true
      break
    end
  end

  -- unplaced, keep the last answer
  if not placed and not inside then
    if self._inside == nil then return false end
    inside = self._inside
  else
    self._inside = inside
  end

  if self.checkNotIn then return not inside end
  return inside
end

return ZoneRequirement
