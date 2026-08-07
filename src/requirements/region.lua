-- Passes while the loaded world is an instance ("region").
local Requirement = require("src/requirements/requirement")
local RegionMap = require("src/game/regionmap")

---@class RegionRequirement: Requirement
local RegionRequirement = setmetatable({}, { __index = Requirement })
RegionRequirement.__index = RegionRequirement

---@generic T
---@param self T
---@param text string?
---@return T
function RegionRequirement:new(text)
  return Requirement.new(self, text or "")
end

function RegionRequirement:check() return RegionMap.isRegion() end

return RegionRequirement
