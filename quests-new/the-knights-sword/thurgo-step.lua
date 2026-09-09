local NpcStep = require("src/steps/npc")

---Thurgo's menu shifts by one once the smithing cape is worn, because the cape adds an option above
---the quest's. The step names the number to press, so it asks the cape whether it is there.
---@class ThurgoStep: NpcStep
---@field private _menu string
---@field private _cape Requirement
local ThurgoStep = setmetatable({}, { __index = NpcStep })
ThurgoStep.__index = ThurgoStep

---@param menu string
---@param cape Requirement
---@return self
function ThurgoStep:chat(menu, cape)
  self._menu = menu
  self._cape = cape
  return self
end

function ThurgoStep:getActiveText()
  local base = NpcStep.getActiveText(self)
  if base == nil or self._cape == nil then return base end
  local first = self._cape:check() and 3 or 2
  return base .. " (Chat " .. first .. self._menu .. ")"
end

return ThurgoStep
