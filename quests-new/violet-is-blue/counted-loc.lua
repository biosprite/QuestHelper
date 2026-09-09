local LocStep = require("src/steps/loc")
local withCount = require("quests-new/violet-is-blue/with-count")

---A loc step that shows how far along a counted job is. The last one can read differently: the
---golem that gets a name, the tree that finishes the row.
---@class CountedLoc: LocStep
---@field countVar string
---@field countTarget integer
---@field private _finalText string?
local CountedLoc = setmetatable({}, { __index = LocStep })
CountedLoc.__index = CountedLoc

---@param varName string
---@param target integer
---@return self
function CountedLoc:counting(varName, target)
  self.countVar = varName
  self.countTarget = target
  return self
end

---@param text string
---@return self
function CountedLoc:finishing(text)
  self._finalText = text
  return self
end

function CountedLoc:getActiveText()
  local base = LocStep.getActiveText(self)
  local v = var.VarPlayer[self.countVar]
  local onTheLast = v ~= nil and type(v.value) == "number" and v.value == self.countTarget - 1
  if onTheLast and self._finalText ~= nil then base = self._finalText end
  return withCount(base, self.countVar, self.countTarget)
end

return CountedLoc
