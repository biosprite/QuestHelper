--ok so this basically solves the GE pipe puzzle.
--it looks at your state, compares it agains the solution enum
--draws labels of how many clicks each pipe still needs and then redraws each time it changes
--this is like the 4th iteration, the first one was one tile at a time and one click at a time. It loaded for like 3 ticks in-between each click and recheck.

local Settings = require("src/core/settings")
local WidgetStep = require("src/steps/widget")

-- GOWER_PIPE_PUZZLE_SOLUTION holds each pipe's wanted angle (16384 = one 90° click);
-- a straight pipe can face either way, stored as 99998 (0° or 180°) or 99999 (90° or 270°)
-- -1 means ignore (no pipe)
local quarterTurn = 16384
local anyEvenTurn = 99998
local anyOddTurn = 99999
local columns = 10

---@class PipeCell
---@field component integer
---@field varbit string
---@field turns integer the varbit value the pipe should end on
---@field period integer 4 for normal pipes, 2 for straight pipes (right at two values)

---Shows on every pipe how many clicks it still needs.
---@class PipeStep: WidgetStep
---@field cells PipeCell[]
---@field private _shown string
---@field private _labels table<integer, ui.Text>
local PipeStep = setmetatable({}, WidgetStep)
PipeStep.__index = PipeStep

---@return PipeCell[]
local function readCells()
  local solution = config.Enum.GOWER_PIPE_PUZZLE_SOLUTION --the game itself just... has the solved thing in here lol
  local cells = {}

  for _, pair in ipairs(solution.values) do
    local cell, wanted = pair[1], pair[2]
    if wanted ~= -1 then --skip empty
      local straight = wanted == anyEvenTurn or wanted == anyOddTurn
      cells[#cells + 1] = {
        component = id.Component["GOWER_PIPE_PUZZLE__PIPE_PIECE_" .. cell],
        varbit = formatStr("QUEST_GOWER_PIPE_PUZZLE_{}_{}", (cell - 1) // columns + 1, (cell - 1) % columns + 1), --the varbit is in xy coord, but the enum is in pure id, so conversion
        turns = straight and (wanted == anyOddTurn and 1 or 0) or wanted // quarterTurn,
        period = straight and 2 or 4, --lets me use one formula for straight and curved pipes
      }
    end
  end

  return cells
end

---@param helper Helper
---@param text string
---@return PipeStep
function PipeStep:new(helper, text)
  local s = WidgetStep.new(self, helper, text, {})
  s.staticIds = {}
  s._shown = ""
  s._labels = {}
  return s
end

function PipeStep:startUp()
  WidgetStep.startUp(self)
  if not self.cells then self.cells = readCells() end
end

---@protected
function PipeStep:clear()
  WidgetStep.clear(self)
  for _, label in pairs(self._labels) do
    label:Destroy()
  end
  self._labels = {}
end

---@protected
function PipeStep:_renderContent()
  local ids, clicks, signature = {}, {}, ""
  for _, cell in ipairs(self.cells) do
    local needed = (var.VarPlayer[cell.varbit].value - cell.turns) % cell.period
    if needed > 0 then --skip done
      ids[#ids + 1] = cell.component
      clicks[cell.component] = needed
      signature = signature .. cell.component .. ":" .. needed .. ","
    end
  end

  -- boxes and numbers are kept per component, so drop them all when anything changes
  if signature ~= self._shown then
    self:clear()
    self._shown = signature
  end
  self.staticIds = ids
  WidgetStep._renderContent(self)
  if not Settings.get("widgets") then return end
  for _, component in ipairs(ids) do
    local pipe = ui.Interfaces:GetComponent(component)
    if not self._labels[component] and pipe and pipe.parent then
      local parent = pipe.parent
      ---@cast parent ui.ComponentCollection
      local label = ui.Text.new(parent)
      label:SetPos(pipe.x, pipe.y)
      label:SetSize(pipe.width, pipe.height)
      label:AlignTo(ui.AlignMode.CENTRE)
      label.font = id.Font.MUSEO_SANS_21PT_BOLD
      label.colour = Settings.vector("inProgressColour", 1)
      label.content = tostring(clicks[component])
      label.clickthrough = true
      self._labels[component] = label
    end
  end
end

return PipeStep
