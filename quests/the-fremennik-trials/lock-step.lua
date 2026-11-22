local WidgetStep = require("src/steps/widget")

---Highlights the arrows that turn the letters of Peer's door lock to the riddle's answer, then Enter.
---@class FremennikTrialsLockStep: WidgetStep
---@field private _word string
local LockStep = setmetatable({}, WidgetStep)
LockStep.__index = LockStep

local letters = {
  id.Component.SEER_COMBOLOCK__SEERA,
  id.Component.SEER_COMBOLOCK__SEERB,
  id.Component.SEER_COMBOLOCK__SEERC,
  id.Component.SEER_COMBOLOCK__SEERD,
}
local left = {
  id.Component.SEER_COMBOLOCK__SEERA_LEFT,
  id.Component.SEER_COMBOLOCK__SEERB_LEFT,
  id.Component.SEER_COMBOLOCK__SEERC_LEFT,
  id.Component.SEER_COMBOLOCK__SEERD_LEFT,
}
local right = {
  id.Component.SEER_COMBOLOCK__SEERA_RIGHT,
  id.Component.SEER_COMBOLOCK__SEERB_RIGHT,
  id.Component.SEER_COMBOLOCK__SEERC_RIGHT,
  id.Component.SEER_COMBOLOCK__SEERD_RIGHT,
}

---@param helper Helper
---@param word string the riddle's four-letter answer
---@return FremennikTrialsLockStep
function LockStep:new(helper, word)
  local s = WidgetStep.new(self, helper, "", {}, "static")
  s.staticIds = {}
  s:setBoxLayer(id.Component.SEER_COMBOLOCK__MODAL_DIALOG_WINDOW)
  s._word = word
  s:setText(s:_instruction())
  return s
end

---@private
---@return string
function LockStep:_instruction()
  return formatStr("Set the lock's four letters to {} using the highlighted arrows, then press Enter.", self._word)
end

---@return nil
function LockStep:updateDetection()
  WidgetStep.updateDetection(self)
  local wanted, moves, count = {}, {}, 0
  for i, componentId in ipairs(letters) do
    local component = ui.Interfaces:GetComponent(componentId)
    if component and component.visible and not component.hidden and component.alpha ~= 0 then
      local text = (component --[[@as ui.Text]]).content
      local letter = type(text) == "string" and text:gsub("<[^>]*>", ""):match("^%s*([A-Z])%s*$")
      if letter then
        count = count + 1
        local target = self._word:sub(i, i)
        local forward = (target:byte() - letter:byte()) % 26
        local backward = (letter:byte() - target:byte()) % 26
        if forward ~= 0 then
          local goRight = forward <= backward
          wanted[#wanted + 1] = goRight and right[i] or left[i]
          moves[#moves + 1] = formatStr("{}: {} {}", target, goRight and forward or backward, goRight and "right" or "left")
        end
      end
    end
  end

  local text = self:_instruction()
  if count ~= #letters then
    wanted = {}
  elseif #wanted == 0 then
    wanted = { id.Component.SEER_COMBOLOCK__POSITIVE_CLICK }
    text = formatStr("The lock reads {}. Press the highlighted Enter button.", self._word)
  else
    text = formatStr("Set {} using the highlighted arrows. {}.", self._word, table.concat(moves, "; "))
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
function LockStep:startUp()
  WidgetStep.startUp(self)
  self:updateDetection()
end

return LockStep
