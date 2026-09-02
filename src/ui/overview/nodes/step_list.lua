local Container = require("src/ui/overview/core/container")
local StepRow = require("src/ui/overview/nodes/step_row")

---A wrapper around the a collection of steps
---@class StepList: ContainerUI
---@field private _stepToComp table<integer, StepRow>
local StepList = setmetatable({}, Container)
StepList.__index = StepList

---@param parent ui.ComponentCollection
---@return StepList
function StepList:new(parent)
  local c = Container.new(self, parent)
  c._stepToComp = {}
  return c
end

---@param data StepRowData[]
function StepList:build(data)
  self._stepToComp = {}
  self:clearChildren()

  self:beginBatch()
  for i, stepData in ipairs(data) do
    local row = StepRow:new(self.layer)
    self:addChild(row)
    row:rebuild(stepData)
    self._stepToComp[i] = row
  end
  self:endBatch()
end

---@param scroll table
---@param i integer
---@param y integer
function StepList:scrollToActive(scroll, i, y, height)
  local r = self._stepToComp[i]
  if r then r:scrollToActive(scroll, y + self.layer.y, height) end
end

return StepList
