local LocStep = require("src/steps/loc")

---A loc step gathering into the backpack, counted off the item itself rather than a var: snowballs
---and branches have no tally in the save, so the pack is the only place the number lives.
---@class GatherStep: LocStep
---@field private _gathering ItemRequirement?
local GatherStep = setmetatable({}, { __index = LocStep })
GatherStep.__index = GatherStep

---@param req ItemRequirement
---@return self
function GatherStep:gathering(req)
  self._gathering = req
  return self
end

function GatherStep:getActiveText()
  local base = LocStep.getActiveText(self)
  if base == nil or self._gathering == nil then return base end
  local n = self._gathering:totalCount()
  if type(n) ~= "number" then return base end
  return base .. " (" .. n .. "/" .. self._gathering.qty .. ")"
end

return GatherStep
