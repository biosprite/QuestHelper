local Container = require("src/ui/overview/core/container")
local StepRow = require("src/ui/overview/nodes/step_row")

---A wrapper around the a collection of steps
---@class StepList: ContainerUI
local StepList = setmetatable({}, Container)
StepList.__index = StepList

---@param data StepRowData[]
---@param changedOnly boolean? keeps the rows that read the same
function StepList:build(data, changedOnly)
  if not changedOnly then self:clearChildren() end

  self:beginBatch()
  for i, stepData in ipairs(data) do
    local row = self._children[i]
    if not row then
      row = StepRow:new(self.layer)
      self:addChild(row)
    end
    row:rebuild(stepData, changedOnly)
  end
  for i = #self._children, #data + 1, -1 do
    self:removeChild(self._children[i])
  end
  self:endBatch()
end

---@param scroll table
---@param i integer
---@param y integer
function StepList:scrollToActive(scroll, i, y, height)
  local r = self._children[i]
  if r then r:scrollToActive(scroll, y + self.layer.y, height) end
end

return StepList
