-- NPC presence requirement.
local Requirement = require("src/requirements/requirement")

---@class NpcRequirement: Requirement
---@field ids integer[]
---@field zone Zone?
local NpcRequirement = setmetatable({}, Requirement)
NpcRequirement.__index = NpcRequirement

local function isZone(v) return type(v) == "table" and type(v.contains) == "function" end

---@generic T
---@param self T
---@param a string | integer[] the display name, or the ids
---@param b string | integer[] | Zone | nil the ids when a was the name, otherwise the zone to look in
---@param c any
---@return T
function NpcRequirement:new(a, b, c)
  --TODO: fix up params and names, let's not make it so dynamic
  local name, ids, zone
  if type(a) == "string" then
    name, ids, zone = a, b, c
  else
    ids, zone = a, b
    if type(c) == "string" then name = c end
  end

  local n = Requirement.new(self, name or "")

  n.ids = type(ids) == "table" and ids or { ids }
  n.zone = isZone(zone) and zone or nil

  return n
end

function NpcRequirement:_check()
  for _, id in ipairs(self.ids) do
    local found = NPCList.ByConfigID(id) or {}
    -- TODO: Remove When Fix is in place
    if #found == 0 then
      local cfg = config.NPC.FromID(id)
      if cfg and cfg.name and cfg.name ~= "" then found = NPCList.ByName(cfg.name) or {} end
    end
    for _, npc in ipairs(found) do
      if not self.zone then return true end

      if self.zone:contains(npc.coordGrid) then return true end
    end
  end

  return false
end

return NpcRequirement
