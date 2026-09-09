-- Passes while the loaded world is an instance ("region").
local RegionMap = require("src/game/regionmap")
local Requirement = require("src/requirements/requirement")

---@class RegionRequirement: Requirement
local RegionRequirement = setmetatable({}, { __index = Requirement })
RegionRequirement.__index = RegionRequirement

---@generic T
---@param self T
---@param text string?
---@return T
function RegionRequirement:new(text) return Requirement.new(self, text or "") end

function RegionRequirement:_check() return RegionMap.isRegion() end

return RegionRequirement
