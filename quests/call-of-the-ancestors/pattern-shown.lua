local RegionMap = require("src/game/regionmap")
local Requirement = require("src/requirements/requirement")

---@class PatternShown: Requirement
---@field platform Zone
---@field blank integer
---@field faces integer[]
local PatternShown = setmetatable({}, Requirement)
PatternShown.__index = PatternShown

---@param platform Zone
---@param blank integer
---@param faces integer[]
---@return PatternShown
function PatternShown:new(platform, blank, faces)
  local r = Requirement.new(self, "Lever pulled")
  r.platform, r.blank, r.faces = platform, blank, faces
  return r
end

---@param locId integer
---@param hidden boolean
---@return boolean
function PatternShown:_anyOnPlatform(locId, hidden)
  for _, loc in ipairs(LocList.ByConfigID(locId) or {}) do
    if loc.isHidden == hidden and self.platform:contains(RegionMap.toSource(loc.coordGrid)) then return true end
  end
  return false
end

function PatternShown:_check()
  if self:_anyOnPlatform(self.blank, true) then return true end
  for _, face in ipairs(self.faces) do
    if self:_anyOnPlatform(face, false) then return true end
  end
  return false
end

return PatternShown
