local WidgetStep = require("src/steps/widget")

---@class TribalTotemPuzzleStep: WidgetStep
local TribalTotemPuzzleStep = setmetatable({}, WidgetStep)
TribalTotemPuzzleStep.__index = TribalTotemPuzzleStep

local letters = {
  id.Component.TRIBAL_DOOR__TRIBALA,
  id.Component.TRIBAL_DOOR__TRIBALB,
  id.Component.TRIBAL_DOOR__TRIBALC,
  id.Component.TRIBAL_DOOR__TRIBALD,
}
local left = {
  id.Component.TRIBAL_DOOR__TRIBALA_LEFT,
  id.Component.TRIBAL_DOOR__TRIBALB_LEFT,
  id.Component.TRIBAL_DOOR__TRIBALC_LEFT,
  id.Component.TRIBAL_DOOR__TRIBALD_LEFT,
}
local right = {
  id.Component.TRIBAL_DOOR__TRIBALA_RIGHT,
  id.Component.TRIBAL_DOOR__TRIBALB_RIGHT,
  id.Component.TRIBAL_DOOR__TRIBALC_RIGHT,
  id.Component.TRIBAL_DOOR__TRIBALD_RIGHT,
}
local instruction = "Set the door's four letters to KURT using the highlighted arrows, then press Enter."

---@param helper Helper
---@return TribalTotemPuzzleStep
function TribalTotemPuzzleStep:new(helper)
  local s = WidgetStep.new(self, helper, instruction, {}, "static")
  s.staticIds = {}
  return s
end

---@return nil
function TribalTotemPuzzleStep:refresh()
  WidgetStep.refresh(self)
  local wanted, moves, count = {}, {}, 0
  for i, componentId in ipairs(letters) do
    local component = ui.Interfaces:GetComponent(componentId)
    if component and component.visible and not component.hidden and component.alpha ~= 0 then
      local text = component.content or component.label
      local letter = type(text) == "string" and text:gsub("<[^>]*>", ""):match("^%s*([A-Z])%s*$")
      if letter then
        count = count + 1
        local target = ("KURT"):sub(i, i)
        local forward = (target:byte() - letter:byte()) % 26
        local backward = (letter:byte() - target:byte()) % 26
        if forward ~= 0 then
          local goRight = forward <= backward
          wanted[#wanted + 1] = goRight and right[i] or left[i]
          moves[#moves + 1] = string.format("%s: %d %s", target, goRight and forward or backward, goRight and "right" or "left")
        end
      end
    end
  end

  local text = instruction
  if count ~= #letters then
    wanted = {}
  elseif #wanted == 0 then
    wanted = { id.Component.TRIBAL_DOOR__POSITIVE_CLICK }
    text = "The combination is KURT. Press the highlighted Enter button."
  else
    text = "Set KURT using the highlighted arrows. " .. table.concat(moves, "; ") .. "."
  end

  local changed = #wanted ~= #self.staticIds
  for i, componentId in ipairs(wanted) do
    if self.staticIds[i] ~= componentId then changed = true end
  end
  if changed then self:clear() end
  self.staticIds = wanted
  self:setText(text)
end

---@return nil
function TribalTotemPuzzleStep:startUp()
  WidgetStep.startUp(self)
  self:refresh()
end

---@return nil
function TribalTotemPuzzleStep:_renderContent()
  self:refresh()
  WidgetStep._renderContent(self)
end

return TribalTotemPuzzleStep
