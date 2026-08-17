-- Combat encounter rows for the overview's "Enemies to Defeat" panel: display metadata,
-- with optional npc ids so tooling can link and highlight them.
---@class CombatEncounter
---@field name string
---@field level integer?
---@field npcIds integer[]?
---@field getDisplayText fun(self: CombatEncounter?): string
local Combat = {}

---@param name string
---@param npcIds (integer | integer[])?
---@param level integer?
---@return CombatEncounter
function Combat.encounter(name, npcIds, level)
  local text = name
  if level then text = text .. " (level " .. level .. ")" end
  return {
    name = name,
    level = level,
    npcIds = type(npcIds) == "table" and npcIds or (npcIds ~= nil and { npcIds } or nil),
    getDisplayText = function() return text end,
  }
end

return Combat
