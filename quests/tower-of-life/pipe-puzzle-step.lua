local WidgetStep = require("src/steps/widget")

-- Pipe puzzle control component IDs.
local PIPE_ROTATE = id.Component.TOL_PIPE_MACHINE__TOL_PIPE_ROTATE_BUTTON01
local PIPE_ARROWS = {
  left = id.Component.TOL_PIPE_MACHINE__TOL_MOVE_LEFT01,
  right = id.Component.TOL_PIPE_MACHINE__TOL_MOVE_RIGHT01,
  up = id.Component.TOL_PIPE_MACHINE__TOL_MOVE_UP01,
  down = id.Component.TOL_PIPE_MACHINE__TOL_MOVE_DOWN01,
}

-- the large pipe the right way up
local LARGE_PIPE_SOLVED = { [22538] = true, [22547] = true }

-- where each pipe locks in
local PIPES = {
  {
    component = id.Component.TOL_PIPE_MACHINE__TOL_PIPE_PIECE03,
    activeVar = "TOL_PIPE_PIECE3_ACTIVE",
    label = "large central",
    x = 129,
    y = 63,
    solvedModels = LARGE_PIPE_SOLVED,
  },
  {
    component = id.Component.TOL_PIPE_MACHINE__TOL_PIPE_PIECE01,
    activeVar = "TOL_PIPE_PIECE1_ACTIVE",
    label = "left vertical",
    x = 83,
    y = 62,
  },
  {
    component = id.Component.TOL_PIPE_MACHINE__TOL_PIPE_PIECE02,
    activeVar = "TOL_PIPE_PIECE2_ACTIVE",
    label = "left elbow",
    x = 126,
    y = 62,
  },
  {
    component = id.Component.TOL_PIPE_MACHINE__TOL_PIPE_PIECE05,
    activeVar = "TOL_PIPE_PIECE5_ACTIVE",
    label = "right elbow",
    x = 233,
    y = 153,
  },
  {
    component = id.Component.TOL_PIPE_MACHINE__TOL_PIPE_PIECE04,
    activeVar = "TOL_PIPE_PIECE4_ACTIVE",
    label = "right vertical",
    x = 251,
    y = 61,
  },
}

-- half an arrow click in pixels
local HALF_CLICK = 4

-- Pipe puzzle step highlights each move.
---@class PipePuzzleStep: WidgetStep
---@field private _shownComponent integer?
---@field private _shownText string?
local PipePuzzleStep = setmetatable({}, { __index = WidgetStep })
PipePuzzleStep.__index = PipePuzzleStep

---@param helper Helper
---@return PipePuzzleStep
function PipePuzzleStep:new(helper) return WidgetStep.new(self, helper, "", {}) end

---@param pipe table
---@return boolean
local function isSelected(pipe)
  local v = var.VarPlayer[pipe.activeVar]
  return v ~= nil and v.value == 1
end

---The selected pipe, or the next one to place
---@return table? pipe
---@return ui.Component? comp
local function nextPipe()
  local pipe, comp
  for _, p in ipairs(PIPES) do
    local c = ui.Interfaces:GetComponent(p.component)
    -- placed pipes snap to their exact spot
    if c and (c.x ~= p.x or c.y ~= p.y) then
      if isSelected(p) then return p, c end
      if not pipe then
        pipe, comp = p, c
      end
    end
  end
  return pipe, comp
end

---@param pipe table
---@param comp ui.Component
---@return string
local function directionFor(pipe, comp)
  local dx, dy = pipe.x - comp.x, pipe.y - comp.y
  if math.abs(dx) > HALF_CLICK then return dx > 0 and "right" or "left" end
  return dy > 0 and "down" or "up"
end

---@param text string
---@param component integer?
function PipePuzzleStep:_setHint(text, component)
  if self._shownText ~= text then
    self.text = { text }
    self._shownText = text
  end
  if self._shownComponent ~= component then
    self._shownComponent = component
    self.staticIds = { component }
    self:clear()
  end
end

function PipePuzzleStep:_refresh()
  local pipe, comp = nextPipe()
  if not pipe or not comp then
    self:_setHint("The pipes are in place.")
    return
  end
  if not isSelected(pipe) then
    self:_setHint("Select the " .. pipe.label .. " pipe.", pipe.component)
    return
  end
  local model = comp --[[@as ui.Model]]
  if pipe.solvedModels and not pipe.solvedModels[model.modelID1] then
    self:_setHint("Rotate the large central pipe until it's upside down.", PIPE_ROTATE)
    return
  end
  local direction = directionFor(pipe, comp)
  self:_setHint("Move the " .. pipe.label .. " pipe " .. direction .. ".", PIPE_ARROWS[direction])
end

function PipePuzzleStep:_renderContent()
  self:_refresh()
  WidgetStep._renderContent(self)
end

function PipePuzzleStep:startUp()
  WidgetStep.startUp(self)
  self._shownComponent = nil
  self._shownText = nil
  self:_refresh()
end

return PipePuzzleStep
