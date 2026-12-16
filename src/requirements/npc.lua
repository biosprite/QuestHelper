-- NPC presence requirement.
local Nearby = require("src/game/nearby")
local Requirement = require("src/requirements/requirement")

---@class NpcRequirement: Requirement
---@field ids integer[]
---@field zone Zone?
---@field private _exact boolean?
local NpcRequirement = setmetatable({}, Requirement)
local EXACT = { exact = true }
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
  local npcs = Nearby.npcs(self.ids, self._exact and EXACT or nil)
  if not self.zone then return #npcs > 0 end

  for _, npc in ipairs(npcs) do
    if self.zone:contains(Nearby.written(npc)) then return true end
  end
  return false
end

return NpcRequirement
