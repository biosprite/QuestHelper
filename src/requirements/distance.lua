-- How far the player is from a point, and which of two points is closer.
local RegionMap = require("src/game/regionmap")
local Distance = require("src/game/distance")
local Requirement = require("src/requirements/requirement")

---@class DistanceRequirement: Requirement
---@field to CoordGrid
---@field than CoordGrid? The point `to` is measured against, when comparing two
---@field range integer? Tiles, when it is a plain reach check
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
function DistanceRequirement:playerCoord()
  if not Player.IsAvailable() then return nil end
  local entity = Player.GetEntity()
  local coord = entity and entity.coordGrid or nil
  -- The points are authored in source space, so a region coord has to come back before measuring
  if coord ~= nil and RegionMap.isRegion() then return RegionMap.toSource(coord) or coord end
  return coord
end

function DistanceRequirement:indeterminate() return self:playerCoord() == nil end

function DistanceRequirement:_check()
  local coord = self:playerCoord()
  if not coord then return false end

  if self.than then return Distance.chebyshev(coord, self.to) <= Distance.chebyshev(coord, self.than) end
  return Distance.chebyshev(coord, self.to) <= (self.range or 0)
end

return DistanceRequirement
