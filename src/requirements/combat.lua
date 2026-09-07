local Requirement = require("src/requirements/requirement")

---@class CombatEncounter: Requirement
---@field name string
---@field level integer?
---@field npcIds integer[]?
local CombatEncounter = setmetatable({}, Requirement)
CombatEncounter.__index = CombatEncounter

---@param name string
---@param npcIds (integer | integer[])?
---@param level integer?
---@return CombatEncounter
function CombatEncounter:new(name, npcIds, level)
  local r = Requirement.new(self, name)
  r.npcIds = type(npcIds) == "table" and npcIds or (npcIds ~= nil and { npcIds } or nil)
  r.level = level
  r.name = name

  return r
end

function CombatEncounter:getLevel()
  if not self.level then return "" end
  return formatStr("(level {})", self.level)
end

return CombatEncounter
