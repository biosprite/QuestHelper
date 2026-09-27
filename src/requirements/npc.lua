-- NPC presence requirement.
local Requirement = require("src/requirements/requirement")

---@class NpcRequirement: Requirement
---@field ids integer[]
---@field zone Zone?
local NpcRequirement = setmetatable({}, Requirement)
NpcRequirement.__index = NpcRequirement

---@generic T
---@param self T
---@param text string
---@param ids integer | integer[]
---@param zone Zone?
---@return T
function NpcRequirement:new(text, ids, zone)
  local n = Requirement.new(self, text or "")

  n.ids = type(ids) == "table" and ids or { ids }
  n.zone = zone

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
