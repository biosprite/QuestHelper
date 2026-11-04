local NpcStep = require("src/steps/npc")
local WithCount = require("quests/violet-is-blue/with-count")

---An npc step that shows how far along a counted job is.
---@class CountedStep: NpcStep
---@field countVar string
---@field countTarget integer
local CountedStep = setmetatable({}, { __index = NpcStep })
CountedStep.__index = CountedStep

---@param varName string
---@param target integer
---@return self
function CountedStep:counting(varName, target)
  self.countVar = varName
  self.countTarget = target
  return self
end

function CountedStep:getActiveText() return WithCount.append(NpcStep.getActiveText(self), self.countVar, self.countTarget) end

return CountedStep
