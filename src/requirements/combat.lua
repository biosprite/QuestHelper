local Requirement = require("src/requirements/requirement")

---@class CombatEncounter: Requirement
---@field name string
---@field level integer?
---@field npcIds integer[]?
local Combat = setmetatable({}, Requirement)
Combat.__index = Combat

---@param name string
---@param npcIds (integer | integer[])?
---@param level integer?
---@return CombatEncounter
function Combat:new(name, npcIds, level)
  local text = name
  if level then text = text .. " (level " .. level .. ")" end

  local r = Requirement.new(self, text)
  r.npcIds = type(npcIds) == "table" and npcIds or (npcIds ~= nil and { npcIds } or nil)
  r.level = level
  r.name = name

  return r
end

return Combat
