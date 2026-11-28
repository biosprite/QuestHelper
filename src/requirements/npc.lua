-- NPC presence requirement.
local RegionMap = require("src/game/regionmap")
local Requirement = require("src/requirements/requirement")

---@class NpcRequirement: Requirement
---@field ids integer[]
---@field zone Zone?
---@field private _exact boolean?
local NpcRequirement = setmetatable({}, Requirement)
NpcRequirement.__index = NpcRequirement

---An NPC requirement is met when the NPC is currently being drawn.
---The optional zone parameter checks if this NPC is inside the zone.
---This constructor requires the parent ID and will match any NPC with this as parent ID.
---@see NpcRequirement.exact to match by the specific ID only
---@generic T
---@param self T
---@param text string
---@param ids integer | integer[] The parent id or ids
---@param zone Zone?
---@return T
function NpcRequirement:new(text, ids, zone)
  local n = Requirement.new(self, text or "")

  n.ids = type(ids) == "table" and ids or { ids }
  n.zone = zone

  return n
end

---An NPC requirement is met when the NPC is currently being drawn.
---The optional zone parameter checks if this NPC is inside the zone.
---This constructor requires the exact ID and will only NPCs with this ID.
---@see NpcRequirement.new to match by parent ID
---@param text string
---@param ids integer | integer[] The parent id or ids
---@param zone Zone?
---@return NpcRequirement
function NpcRequirement:exact(text, ids, zone)
  local n = self:new(text, ids, zone)

  n._exact = true
  return n
end

---@return boolean
function NpcRequirement:_check()
  for _, id in ipairs(self.ids) do
    local found
    if self._exact then
      found = NPCList.ByConfigID(id)
    else
      found = NPCList.ByParentConfigID(id)
    end

    for _, npc in ipairs(found or {}) do
      if not self.zone then return true end

      -- instanced npcs map back to source coords
      ---@type CoordGrid?
      local coord = npc.coordGrid
      if RegionMap.isRegion() then coord = RegionMap.toSource(coord) end
      if self.zone:contains(coord) then return true end
    end
  end

  return false
end

return NpcRequirement
