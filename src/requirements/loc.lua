-- A LocRequirement is the absense or presense of a certain LocType.
local Coords = require("src/coords")
local LocLookup = require("src/game/loclookup")
local Requirement = require("src/requirements/requirement")

---@class LocRequirement: Requirement
---@field locIdMap table<integer, boolean>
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
  l.locIdMap = {}

  locIds = type(locIds) == "table" and locIds or { locIds }

  for _, loc in ipairs(locIds) do
    l.locIdMap[loc] = true
  end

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
  local near
  if self.range then
    near = { range = self.range, coordGrid = self.rangeFrom }
    if not near.coordGrid then
      if not Player.IsAvailable() then return false end
      near.coordGrid = Player.GetEntity().coordGrid
    end
  end

  local locs = LocLookup.find(self.locIdMap, "configID", near)
  if not self.coords then return #locs > 0 end

  for _, l in ipairs(locs) do
    local ec = l.coordGrid
    for _, c in ipairs(self.coords) do
      local rc = Coords.resolve(c) or c
      if rc.level == ec.level and rc.x == ec.x and rc.z == ec.z then return true end
    end
  end
  return false
end

return LocRequirement
