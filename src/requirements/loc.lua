-- A LocRequirement is the absense or presense of a certain LocType.
local Nearby = require("src/game/nearby")
local Requirement = require("src/requirements/requirement")

---@class LocRequirement: Requirement
---@field locIds integer[]
---@field coords CoordGrid[]?
---@field range integer?
---@field rangeFrom CoordGrid? If provided, checks the range from the given coord
local LocRequirement = setmetatable({}, { __index = Requirement })
LocRequirement.__index = LocRequirement

---@generic T
---@param self T
---@param text string?
---@param locIds integer|integer[]
---@return T
function LocRequirement:new(text, locIds)
  local l = Requirement.new(self, text or "")
  l.locIds = type(locIds) == "table" and locIds or { locIds }
  return l
end

---Add a maximum range for the loc, calculated from the player position
---@param range integer
---@param rangeFrom CoordGrid? Where to measure the range from, defaulting to the player position
---@return LocRequirement self
function LocRequirement:addRange(range, rangeFrom)
  self.range = range
  self.rangeFrom = rangeFrom
  return self
end

---Add coordinates on which the locs must be. This is an OR operation
---@param coords CoordGrid|CoordGrid[]
function LocRequirement:addCoords(coords)
  coords = type(coords) == "table" and coords or { coords }
  self.coords = coords
  return self
end

function LocRequirement:_check()
  local locs = Nearby.locs(self.locIds, { range = self.range, from = self.rangeFrom })
  if not self.coords then return #locs > 0 end

  for _, loc in ipairs(locs) do
    for _, c in ipairs(self.coords) do
      if Nearby.isAt(loc, c) then return true end
    end
  end
  return false
end

return LocRequirement
