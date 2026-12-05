local RegionMap = require("src/game/regionmap")
local Requirement = require("src/requirements/requirement")
local ZoneRequirement = require("src/requirements/zone")

---@class GoebieAt: Requirement
---@field npcId integer
---@field zones Zone[]
---@field party integer[]?
local GoebieAt = setmetatable({}, Requirement)
GoebieAt.__index = GoebieAt

local EMPTY = {}

---@generic T
---@param self T
---@param text string
---@param npcId integer
---@param zones Zone | Zone[]
---@param party integer[]?
---@return T
function GoebieAt:new(text, npcId, zones, party)
  local r = Requirement.new(self, text)

  r.npcId = npcId
  r.zones = zones[1] and zones or { zones }
  r.party = party

  return r
end

---@param coord CoordGrid?
---@return boolean
function GoebieAt:inZones(coord)
  for _, zone in ipairs(self.zones) do
    if zone:contains(coord) then return true end
  end
  return false
end

---@return boolean
function GoebieAt:here()
  local npcs = NPCList.ByParentConfigID(self.npcId) or EMPTY
  for _, npc in ipairs(npcs) do
    if self:inZones(RegionMap.toSource(npc.coordGrid)) then return true end
  end
  if #npcs > 0 or not self.party then return false end

  for _, other in ipairs(self.party) do
    if other ~= self.npcId and #(NPCList.ByParentConfigID(other) or EMPTY) == 0 then return false end
  end
  local coord, placed = ZoneRequirement:playerCoord()
  return placed and self:inZones(coord)
end

function GoebieAt:_check() return self:here() end

return GoebieAt
