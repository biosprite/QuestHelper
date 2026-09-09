local Requirement = require("src/requirements/requirement")

---@class NpcNearby: Requirement
---@field ids integer[]
---@field range integer
---@field names string[]?
local NpcNearby = setmetatable({}, { __index = Requirement })
NpcNearby.__index = NpcNearby

---@param text string?
---@param ids integer[]
---@param range integer?
---@return NpcNearby
function NpcNearby:new(text, ids, range)
  local m = Requirement.new(self, text or "The npc is nearby")
  m.ids = ids or {}
  m.range = range or 20
  return m
end

---Display names for the configs, resolved on the first ask and kept.
---@return string[]
---@private
function NpcNearby:resolveNames()
  if self.names ~= nil then return self.names end
  local out = {}
  for _, id in ipairs(self.ids) do
    local name = nil
    pcall(function()
      local cfg = config.NPC.FromID(id)
      if cfg and cfg.name and cfg.name ~= "" then name = cfg.name end
    end)
    if name and not out[name] then out[name] = true end
  end
  local names = {}
  for name in pairs(out) do
    names[#names + 1] = name
  end
  -- only cache a real answer, or a miss taken before configs were ready sticks forever
  if #names > 0 then self.names = names end
  return names
end

function NpcNearby:_check()
  local origin = nil
  pcall(function() origin = Player.GetEntity().coordGrid end)
  if origin == nil then return false end

  for _, name in ipairs(self:resolveNames()) do
    local found = nil
    pcall(function() found = NPCList.ByName(name) end)
    for _, npc in ipairs(found or {}) do
      local c = npc.coordGrid
      if c and math.max(math.abs(c.x - origin.x), math.abs(c.z - origin.z)) <= self.range then return true end
    end
  end

  return false
end

return NpcNearby
