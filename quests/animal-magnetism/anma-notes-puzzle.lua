local WidgetStep = require("src/steps/widget")

---@class AnimalMagnetismPuzzleStep: WidgetStep
local AnimalMagnetismPuzzleStep = setmetatable({}, WidgetStep)
AnimalMagnetismPuzzleStep.__index = AnimalMagnetismPuzzleStep

---@private
local _anmaButtons = {
  shouldBeHidden = {
    id.Component.ANMA_RGB__ANMA_BUTTON_1_LAYER,
    id.Component.ANMA_RGB__ANMA_BUTTON_3_LAYER,
    id.Component.ANMA_RGB__ANMA_BUTTON_4_LAYER,
    id.Component.ANMA_RGB__ANMA_BUTTON_6_LAYER,
    id.Component.ANMA_RGB__ANMA_BUTTON_7_LAYER,
    id.Component.ANMA_RGB__ANMA_BUTTON_8_LAYER,
  },
  shouldBeVisible = {
    id.Component.ANMA_RGB__ANMA_BUTTON_2_LAYER,
    id.Component.ANMA_RGB__ANMA_BUTTON_5_LAYER,
    id.Component.ANMA_RGB__ANMA_BUTTON_9_LAYER,
  },
}

local hintText = "Click each highlighted button to translate the research notes."

---@param helper Helper
---@return AnimalMagnetismPuzzleStep
function AnimalMagnetismPuzzleStep:new(helper)
  local s = WidgetStep.new(self, helper, hintText, {}, "static")
  s.staticIds = {}
  return s
end

---@return nil
function AnimalMagnetismPuzzleStep:updateDetection()
  WidgetStep.updateDetection(self)
  local toClick = {}
  -- Check for components which are currently visible and should be hidden
  for _, componentId in ipairs(_anmaButtons.shouldBeHidden) do
    local component = ui.Interfaces:GetComponent(componentId)
    if component and component.visible and not component.hidden and component.alpha ~= 0 then toClick[#toClick + 1] = componentId end
  end
  -- Check for components which are currently hidden and should be visible
  for _, componentId in ipairs(_anmaButtons.shouldBeVisible) do
    local component = ui.Interfaces:GetComponent(componentId)
    if component and not component.visible and not component.hidden and component.alpha ~= 0 then toClick[#toClick + 1] = componentId end
  end

  local newHintText = hintText
  if #toClick == 0 then
    newHintText = "The notes have been translated. Click the close button to continue."
    toClick = { id.Component.ANMA_RGB__BESPOKE_WINDOW_CLOSE_BUTTON }
  else
    newHintText = "Click each highlighted button to translate the research notes."
  end

  local isChanged = #toClick ~= #self.staticIds
  for i, componentId in ipairs(toClick) do
    if self.staticIds[i] ~= componentId then isChanged = true end
  end
  if isChanged then self:clear() end
  self.staticIds = toClick
  if newHintText ~= hintText then self:setText(newHintText) end
end

---@return nil
function AnimalMagnetismPuzzleStep:startUp()
  WidgetStep.startUp(self)
  self:updateDetection()
end

return AnimalMagnetismPuzzleStep
