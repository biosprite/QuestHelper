-- A LocRequirement is the absense or presense of a certain LocType.
local Coords = require("src/coords")
local Requirement = require("src/requirements/requirement")

---@class LocRequirement: Requirement
---@field locIdMap table<integer, boolean>
---@field coords CoordGrid[]?
---@field range integer?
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
---@return self
function LocRequirement:addRange(range)
  self.range = range
  return self
end

---Add coordinates on which the locs must be. This is an OR operation
---@param coords CoordGrid|CoordGrid[]
function LocRequirement:addCoords(coords)
  coords = type(coords) == "table" and coords or { coords }
  self.coords = coords
  return self
end

function LocRequirement:check()
  local filter = {}

  if self.coords then
    filter.func = function(entity)
      if entity.isHidden then return false end
      if not self.locIdMap[entity.configID] then return false end
      local ec = entity.coordGrid

      for _, c in ipairs(self.coords) do
        local rc = Coords.resolve(c) or c
        if rc.level == ec.level and rc.x == ec.x and rc.z == ec.z then return true end
      end
      return false
    end
  else
    filter.func = function(entity)
      if entity.isHidden then return false end
      if self.locIdMap[entity.configID] then return true end
      return false
    end
  end

  if self.range then
    local srcCoord = Player.GetEntity().coordGrid
    filter.range = self.range
    filter.coordGrid = srcCoord
  end

  local locs = LocList.Filter(filter)
  if locs and #locs > 0 then return true end
  return false
end

return LocRequirement
