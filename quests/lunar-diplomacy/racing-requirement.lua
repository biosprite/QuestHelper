local RegionMap = require("src/game/regionmap")
local Requirement = require("src/requirements/requirement")

---Met while Ethereal Expert runs his lane of the hurdles track: nothing else changes during the
---race. Dreamland is an instance, so his position is translated back before the check.
---@class LunarRacingRequirement: Requirement
---@field npc integer
---@field lane Zone
local RacingRequirement = setmetatable({}, Requirement)
RacingRequirement.__index = RacingRequirement

---@generic T
---@param self T
---@param npc integer the parent id
---@param lane Zone source-space
---@return T
function RacingRequirement:new(npc, lane)
  local r = Requirement.new(self, "Racing Ethereal Expert")
  r.npc = npc
  r.lane = lane
  return r
end

---@return boolean
function RacingRequirement:_check()
  for _, npc in ipairs(NPCList.ByParentConfigID(self.npc) or {}) do
    local at = RegionMap.toSource(npc.coordGrid)
    if at and self.lane:contains(at) then return true end
  end
  return false
end

return RacingRequirement
