local WidgetStep = require("src/steps/widget")

local CAGE_INTERFACE = id.Interface.TOL_CAGE_PUZZLE

-- Cage puzzle control component IDs.
local CAGE_HORIZONTAL = id.Component.TOL_CAGE_PUZZLE__TOL_HORIZONTAL_SELECT
local CAGE_VERTICAL = id.Component.TOL_CAGE_PUZZLE__TOL_VERTICAL_SELECT
local CAGE_PLUS = id.Component.TOL_CAGE_PUZZLE__TOL_PLUS
local CAGE_MINUS = id.Component.TOL_CAGE_PUZZLE__TOL_MINUS
local CAGE_SIZE = id.Component.TOL_CAGE_PUZZLE__TOL_CAGE_SIZE
local CAGE_CONFIRM = id.Component.TOL_CAGE_PUZZLE__TOL_CONFIRM_BUTTON
local CAGE_TURN_RIGHT = id.Component.TOL_CAGE_PUZZLE__TURN_RIGHT_BUTTON
local CAGE_TURN_LEFT = id.Component.TOL_CAGE_PUZZLE__TURN_LEFT_BUTTON

-- Run 4 cage solution, side by side.
local CAGE_STEPS = {
  { orientation = "vertical", size = 2 },
  { orientation = "horizontal", size = 3 },
  { orientation = "horizontal", size = 2 },
  { rotate = true },
  { orientation = "horizontal", size = 2 },
  { orientation = "vertical", size = 4 },
  { orientation = "vertical", size = 2 },
  { rotate = true },
  { orientation = "horizontal", size = 4 },
  { orientation = "vertical", size = 2 },
  { orientation = "vertical", size = 3 },
  { rotate = true },
  { orientation = "horizontal", size = 2 },
  { orientation = "horizontal", size = 2 },
  { orientation = "vertical", size = 2 },
}

-- Cage puzzle step highlights each bar control in order.
---@class CagePuzzleStep: WidgetStep
---@field private _step integer
---@field private _phase "select" | "size"
---@field private _plus integer
---@field private _turnBack integer
---@field private _shownComponent integer?
---@field private _shownText string?
---@field private _ref string
local CagePuzzleStep = setmetatable({}, { __index = WidgetStep })
CagePuzzleStep.__index = CagePuzzleStep

---@param helper Helper
---@return CagePuzzleStep
function CagePuzzleStep:new(helper)
  local s = WidgetStep.new(self, helper, "", {})
  s._step = 1
  s._phase = "select"
  s._plus = 0
  s._turnBack = 0
  s._ref = "tol-cage-puzzle:" .. tostring(s)
  return s
end

---@return integer?
local function cageSize()
  local comp = ui.Interfaces:GetComponent(CAGE_SIZE)
  if not comp then return nil end
  local raw = comp --[[@as any]]
  local text = raw.content or (raw.text and raw.text.content)
  if type(text) ~= "string" then return nil end
  return tonumber(text) or tonumber(text:match("%d+"))
end

---@param comp ui.Component
---@return integer?
local function componentY(comp)
  local global = comp.xyGlobal
  return global and global.y or comp.y
end

---@param entry MiniMenuEntry
---@return string?
local function clickedOrientation(entry)
  local clicked = entry and entry.componentData and entry.componentData.component
  local horizontal = ui.Interfaces:GetComponent(CAGE_HORIZONTAL)
  local vertical = ui.Interfaces:GetComponent(CAGE_VERTICAL)
  if not (clicked and horizontal and vertical) then return nil end
  local cy = componentY(clicked)
  local hy = componentY(horizontal)
  local vy = componentY(vertical)
  if not (cy and hy and vy) then return nil end
  return math.abs(cy - hy) <= math.abs(cy - vy) and "horizontal" or "vertical"
end

---@param text string
---@param component integer?
function CagePuzzleStep:_setHint(text, component)
  if self._shownText ~= text then
    self.text = { text }
    self._shownText = text
  end
  if self._shownComponent ~= component then
    self._shownComponent = component
    local ids = {}
    if component then
      local comp = ui.Interfaces:GetComponent(component)
      if comp and comp.parent then ids[#ids + 1] = component end
    end
    self.staticIds = ids
    self:clear()
  end
end

function CagePuzzleStep:_advanceStep()
  self._step = self._step + 1
  self._phase = "select"
  self._plus = 0
  self:_refresh()
end

function CagePuzzleStep:_refresh()
  local step = CAGE_STEPS[self._step]
  if not step then
    self:_setHint("The cage is complete.", nil)
    return
  end

  if self._turnBack > 0 then
    self:_setHint("Rotate the cage back left.", CAGE_TURN_LEFT)
    return
  end

  if step.rotate then
    self:_setHint("Turn the cage right.", CAGE_TURN_RIGHT)
    return
  end

  if self._phase == "select" then
    local text = "Select the " .. step.orientation .. " bar."
    self:_setHint(text, step.orientation == "horizontal" and CAGE_HORIZONTAL or CAGE_VERTICAL)
    return
  end

  if self._phase == "size" then
    local current = cageSize()
    if current then
      if current < step.size then
        self:_setHint("Increase the bar length to " .. step.size .. ".", CAGE_PLUS)
      elseif current > step.size then
        self:_setHint("Decrease the bar length to " .. step.size .. ".", CAGE_MINUS)
      else
        self:_setHint("Place the bar.", CAGE_CONFIRM)
      end
      return
    end
    if self._plus < step.size - 1 then
      self:_setHint("Increase the bar length to " .. step.size .. ".", CAGE_PLUS)
    else
      self:_setHint("Place the bar.", CAGE_CONFIRM)
    end
    return
  end

  self:_setHint("Place the bar.", CAGE_CONFIRM)
end

function CagePuzzleStep:_onMenu(event)
  if not ui.Interfaces:GetInterface(CAGE_INTERFACE) then return end
  local entry = event and event.entry
  if not entry then return end

  local step = CAGE_STEPS[self._step]
  if not step then return end

  local text = entry.fullText or ""
  if self._turnBack > 0 then
    if text == "Rotate Left" or text == "Turn Left" then
      self._turnBack = self._turnBack - 1
      self:_refresh()
    end
    return
  end
  if text == "Rotate Right" and not step.rotate then
    self._turnBack = self._turnBack + 1
    self:_refresh()
    return
  end

  if step.rotate then
    if entry.fullText == "Rotate Right" then self:_advanceStep() end
    return
  end

  if self._phase == "select" then
    if entry.fullText == "Select" then
      local orientation = clickedOrientation(entry)
      if orientation == nil or orientation == step.orientation then
        self._phase = "size"
        self._plus = 0
        self:_refresh()
      end
    end
    return
  end

  if entry.fullText == "Increase length" then
    self._plus = self._plus + 1
    self:_refresh()
    return
  end
  if entry.fullText == "Decrease length" then
    self._plus = math.max(0, self._plus - 1)
    self:_refresh()
    return
  end
  if entry.fullText == "Confirm" then
    local current = cageSize()
    if current == nil or current == step.size then
      self:_advanceStep()
    else
      self._phase = "select"
      self._plus = 0
      self:_refresh()
    end
  end
end

function CagePuzzleStep:_renderContent()
  self:_refresh()
  WidgetStep._renderContent(self)
end

function CagePuzzleStep:startUp()
  WidgetStep.startUp(self)
  self._step = 1
  self._phase = "select"
  self._plus = 0
  self._turnBack = 0
  self._shownComponent = nil
  self._shownText = nil
  Event.MiniMenuEntrySelected.Subscribe(self._ref, function(event) self:_onMenu(event) end)
  self:_refresh()
end

function CagePuzzleStep:shutDown()
  Event.MiniMenuEntrySelected.Unsubscribe(self._ref)
  WidgetStep.shutDown(self)
end

return CagePuzzleStep
