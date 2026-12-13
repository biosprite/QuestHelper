-- NOTE: Huge thanks to Zoinkwiz the Tribal Totem Puzzle solver was the entire outline of this solver. Couldn't have done it without the example.

local WidgetStep = require("src/steps/widget")

---@class SchematicStep: WidgetStep
local SchematicStep = setmetatable({}, WidgetStep)
SchematicStep.__index = SchematicStep

local SELECT = {
  id.Component.DWARF_ROCK_SCHEMATICS_CONTROL__SELECT_1,
  id.Component.DWARF_ROCK_SCHEMATICS_CONTROL__SELECT_2,
  id.Component.DWARF_ROCK_SCHEMATICS_CONTROL__SELECT_3,
}

--[[ NOTE: Unused because only the Border needs to be on to move the schematic so its up to the player what they want to see.
local SHOW = {
  id.Component.DWARF_ROCK_SCHEMATICS_CONTROL__SHOW_1,
  id.Component.DWARF_ROCK_SCHEMATICS_CONTROL__SHOW_2,
  id.Component.DWARF_ROCK_SCHEMATICS_CONTROL__SHOW_3,
}
]]
--

local CONTROL = {
  up = id.Component.DWARF_ROCK_SCHEMATICS_CONTROL__DR_MOVE_UP,
  down = id.Component.DWARF_ROCK_SCHEMATICS_CONTROL__DR_MOVE_DOWN,
  left = id.Component.DWARF_ROCK_SCHEMATICS_CONTROL__DR_MOVE_LEFT,
  right = id.Component.DWARF_ROCK_SCHEMATICS_CONTROL__DR_MOVE_RIGHT,

  rotate = id.Component.DWARF_ROCK_SCHEMATICS_CONTROL__DR_ROTATE_BUTTON,
  back = id.Component.DWARF_ROCK_SCHEMATICS_CONTROL__BACK, -- not sure what "back" is, maybe the exit button?
}

local PIECES = {
  id.Component.DWARF_ROCK_SCHEMATICS__DWARF_ROCK_SCHEMATIC_1,
  id.Component.DWARF_ROCK_SCHEMATICS__DWARF_ROCK_SCHEMATIC_2,
  id.Component.DWARF_ROCK_SCHEMATICS__DWARF_ROCK_SCHEMATIC_3,
}

local BORDERS = {
  id.Component.DWARF_ROCK_SCHEMATICS__DWARF_ROCK_BORDER_1,
  id.Component.DWARF_ROCK_SCHEMATICS__DWARF_ROCK_BORDER_2,
  id.Component.DWARF_ROCK_SCHEMATICS__DWARF_ROCK_BORDER_3,
}

local instruction = "Align the schematics using the person as a reference."

local STEP = 5

local TARGET = {
  { x = 90, y = 20, rot = 1856 }, -- rot = which way the border is rotated.
  { x = 85, y = 22, rot = 1860 },
  { x = 97, y = 23, rot = 1864 },
}

---Whether piece i { 1, 2, 3 } is selected right now (its border is showing).
---@param i integer
---@return boolean
local function isSelected(i)
  -- ui (global from game) -- line is a question to the game for part of an interface from the ui provided by the game.
  local border = ui.Interfaces:GetComponent(BORDERS[i])
  return border ~= nil and border.visibleGlobal == true
end

---@param helper Helper
---@return SchematicStep
function SchematicStep:new(helper)
  local s = WidgetStep.new(self, helper, instruction, { CONTROL.rotate }, "static")
  return s
end

---@return nil
function SchematicStep:updateDetection()
  WidgetStep.updateDetection(self)

  local wanted, text = {}, "All pieces are in place."

  for i, pieceId in ipairs(PIECES) do
    local piece = ui.Interfaces:GetComponent(pieceId)
    if not piece then return end -- window is closed
    ---@cast piece ui.Model

    local want = TARGET[i]

    --[[
    log(
      formatStr(
        "piece {}: x={} y={} rot={} selected={} | target x={} y={} rot={}",
        i,
        piece.x,
        piece.y,
        piece.animID,
        isSelected(i),
        want.x,
        want.y,
        want.rot
      )
    )
]]
    --

    local dx, dy = want.x - piece.x, want.y - piece.y
    local needsRotate = piece.animID ~= want.rot
    local needsMove = math.abs(dx) >= STEP or math.abs(dy) >= STEP

    if needsRotate or needsMove then
      -- is another piece still selected? unselect it first, or it moves too
      local other = nil
      for j = 1, #PIECES do
        if j ~= i and isSelected(j) then
          other = j
          break
        end
      end

      if other then
        wanted, text = { SELECT[other] }, formatStr("Unselect schematic {}.", other)
      elseif not isSelected(i) then
        wanted, text = { SELECT[i] }, formatStr("Select schematic {}.", i)
      elseif needsRotate then
        wanted, text = { CONTROL.rotate }, formatStr("Rotate schematic {}.", i)
      elseif dx <= -STEP then
        wanted, text = { CONTROL.left }, formatStr("Move schematic {} left ({} more).", i, -dx // STEP)
      elseif dx >= STEP then
        wanted, text = { CONTROL.right }, formatStr("Move schematic {} right ({} more).", i, dx // STEP)
      elseif dy <= -STEP then
        wanted, text = { CONTROL.up }, formatStr("Move schematic {} up ({} more).", i, -dy // STEP)
      else
        wanted, text = { CONTROL.down }, formatStr("Move schematic {} down ({} more).", i, dy // STEP)
      end
      break -- one piece at a time
    end
  end
  -- log("decision: " .. text)

  -- only redraw the highlight when it actually changes
  if wanted[1] ~= self.staticIds[1] then self:clear() end
  self.staticIds = wanted
  self:setText(text)
end

function SchematicStep:startUp()
  WidgetStep.startUp(self)
  self:updateDetection()
end

return SchematicStep
