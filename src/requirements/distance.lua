-- How far the player is from a point, and which of two points is closer.
local Distance = require("src/game/distance")
local RegionMap = require("src/game/regionmap")
local Requirement = require("src/requirements/requirement")

---@class DistanceRequirement: Requirement
---@field to CoordGrid
---@field than CoordGrid? The point `to` is measured against, when comparing two
---@field range integer? Tiles, when it is a plain reach check
---@field private _met boolean? the last answer while the player was placed
local DistanceRequirement = setmetatable({}, Requirement)
DistanceRequirement.__index = DistanceRequirement

---Met while the player is within `range` tiles of `to`. Nil range is for `nearer`, which measures
---against a second point instead.
---@generic T
---@param self T
---@param text string
---@param to CoordGrid
---@param range integer?
---@return T
function DistanceRequirement:new(text, to, range)
  local d = Requirement.new(self, text or "")
  d.to = to
  d.range = range

  return d
end

---Met while the player is no further from `to` than from `than`, for a step that has two ways in
---and wants the nearer one.
---@param text string
---@param to CoordGrid
---@param than CoordGrid
---@return DistanceRequirement
function DistanceRequirement:nearer(text, to, than)
  local d = DistanceRequirement:new(text, to, nil)
  d.than = than

  return d
end

---@return CoordGrid?
---@return boolean placed false while the player or their instance is still loading
function DistanceRequirement:playerCoord()
  if not Player.IsAvailable() then return nil, false end
  local entity = Player.GetEntity()
  local coord = entity and entity.coordGrid or nil
  if coord == nil then return nil, false end
  if not RegionMap.isRegion() then return coord, true end
  -- The points are authored in source space, so a region coord has to come back before measuring
  local source = RegionMap.toSource(coord)
  if source then return source, true end
  return coord, false
end

function DistanceRequirement:indeterminate() return self:playerCoord() == nil end

---@private
---@param coord CoordGrid
---@return boolean
function DistanceRequirement:measure(coord)
  if self.than then return Distance.chebyshev(coord, self.to) <= Distance.chebyshev(coord, self.than) end
  return Distance.chebyshev(coord, self.to) <= (self.range or 0)
end

function DistanceRequirement:_check()
  local coord, placed = self:playerCoord()
  local met = coord ~= nil and self:measure(coord)

  -- unplaced, keep the last answer
  if not placed and (self.than or not met) then return self._met == true end
  self._met = met
  return met
end

return DistanceRequirement
