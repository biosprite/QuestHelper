--solves the dial puzzles in a reasonable way. and by reasonable I mean it doesn't do it fully dynamically, as I don't think there's a point.
--it knows the solution and builds that out at the start - then adds in 1 click mistakes (ie forgot to right-click), as those are pretty common
--if the player messes it up more, it just tells them to leave and re-enter to reset the puzzle

local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local LocStep = require("src/steps/loc")
local PuzzleWrapperStep = require("src/steps/puzzle_wrapper")
local Requirement = require("src/requirements/requirement")

local wp = Coords.worldPoint

local puzzles = {
  shadow = {
    numbering = "Facing the vault door, controls are numbered left to right, far row first.", --wording for non-highlight peeps
    start = { 0, 2, 0, 3, 3, 1, 2, 0, 3, 0, 1, 2, 3, 1, 1, 2 }, --state leave and reenter returns to
    controls = { --each dial, it's coords and how it affects the dials/vars, ordered by the numbering
      { loc = id.Loc.ARCH_KHARIDET_VAULT_PUZZLE_CONTROL_01A, coord = wp(2465, 7392, 0), ring = { 1, 2, 6, 5 } },
      { loc = id.Loc.ARCH_KHARIDET_VAULT_PUZZLE_CONTROL_02A, coord = wp(2464, 7392, 0), ring = { 2, 3, 7, 6 } },
      { loc = id.Loc.ARCH_KHARIDET_VAULT_PUZZLE_CONTROL_03A, coord = wp(2463, 7392, 0), ring = { 3, 4, 8, 7 } },
      { loc = id.Loc.ARCH_KHARIDET_VAULT_PUZZLE_CONTROL_04A, coord = wp(2465, 7393, 0), ring = { 5, 6, 10, 9 } },
      { loc = id.Loc.ARCH_KHARIDET_VAULT_PUZZLE_CONTROL_05A, coord = wp(2464, 7393, 0), ring = { 6, 7, 11, 10 } },
      { loc = id.Loc.ARCH_KHARIDET_VAULT_PUZZLE_CONTROL_06A, coord = wp(2463, 7393, 0), ring = { 7, 8, 12, 11 } },
      { loc = id.Loc.ARCH_KHARIDET_VAULT_PUZZLE_CONTROL_07A, coord = wp(2465, 7394, 0), ring = { 9, 10, 14, 13 } },
      { loc = id.Loc.ARCH_KHARIDET_VAULT_PUZZLE_CONTROL_08A, coord = wp(2464, 7394, 0), ring = { 10, 11, 15, 14 } },
      { loc = id.Loc.ARCH_KHARIDET_VAULT_PUZZLE_CONTROL_09A, coord = wp(2463, 7394, 0), ring = { 11, 12, 16, 15 } },
    },
    solution = { 3, -9, 6, -5, 7, 3, -1, -5 }, --optimized solution
  },
  blood = {
    numbering = "Facing the vault door, controls are numbered left to right, far row first.",
    start = { 3, 0, 1, 3, 2, 3, 0, 1, 0, 1, 1, 0, 2, 2, 2, 3 },
    controls = {
      { loc = id.Loc.ARCH_KHARIDET_VAULT_PUZZLE_CONTROL_01B, coord = wp(2463, 7378, 0), ring = { 1, 2, 6, 5 } },
      { loc = id.Loc.ARCH_KHARIDET_VAULT_PUZZLE_CONTROL_02B, coord = wp(2465, 7378, 0), ring = { 3, 4, 8, 7 } },
      { loc = id.Loc.ARCH_KHARIDET_VAULT_PUZZLE_CONTROL_03B, coord = wp(2464, 7377, 0), ring = { 6, 7, 11, 10 } },
      { loc = id.Loc.ARCH_KHARIDET_VAULT_PUZZLE_CONTROL_04B, coord = wp(2463, 7376, 0), ring = { 9, 10, 14, 13 } },
      { loc = id.Loc.ARCH_KHARIDET_VAULT_PUZZLE_CONTROL_05B, coord = wp(2465, 7376, 0), ring = { 11, 12, 16, 15 } },
    },
    solution = { 2, -4, 3, -4, 5, 3, 2, 3, -4, 2, 1, 3, 5, 5, 1, -3 },
  },
  smoke = {
    numbering = "Facing the vault door: 1-2 on the left, 3-6 down the middle from far to near, 7-8 on the right.",
    start = { 3, 2, 1, 0, 1, 3, 0, 2, 0, 0, 3, 2, 1, 2, 1, 3 },
    controls = {
      { loc = id.Loc.ARCH_KHARIDET_VAULT_PUZZLE_CONTROL_01C, coord = wp(2472, 7382, 0), ring = { 1, 5, 9, 13 } },
      { loc = id.Loc.ARCH_KHARIDET_VAULT_PUZZLE_CONTROL_02C, coord = wp(2472, 7383, 0), ring = { 2, 6, 10, 14 } },
      { loc = id.Loc.ARCH_KHARIDET_VAULT_PUZZLE_CONTROL_06C, coord = wp(2474, 7385, 0), ring = { 13, 14, 15, 16 } },
      { loc = id.Loc.ARCH_KHARIDET_VAULT_PUZZLE_CONTROL_05C, coord = wp(2473, 7385, 0), ring = { 9, 10, 11, 12 } },
      { loc = id.Loc.ARCH_KHARIDET_VAULT_PUZZLE_CONTROL_04C, coord = wp(2472, 7385, 0), ring = { 5, 6, 7, 8 } },
      { loc = id.Loc.ARCH_KHARIDET_VAULT_PUZZLE_CONTROL_03C, coord = wp(2471, 7385, 0), ring = { 1, 2, 3, 4 } },
      { loc = id.Loc.ARCH_KHARIDET_VAULT_PUZZLE_CONTROL_07C, coord = wp(2472, 7387, 0), ring = { 3, 7, 11, 15 } },
      { loc = id.Loc.ARCH_KHARIDET_VAULT_PUZZLE_CONTROL_08C, coord = wp(2472, 7388, 0), ring = { 4, 8, 12, 16 } },
    },
    solution = { 2, 4, 1, 6, -2, 1, 4, 4, -8 },
  },
  ice = {
    numbering = "Facing the vault door, controls are numbered 1-5 left to right.",
    start = { 0, 2, 3, 3, 1, 3, 2, 2, 1, 0, 0, 1, 0, 2, 3, 1 },
    controls = {
      { loc = id.Loc.ARCH_KHARIDET_VAULT_PUZZLE_CONTROL_01D, coord = wp(2457, 7387, 0), ring = { 1, 6, 11, 16 } },
      { loc = id.Loc.ARCH_KHARIDET_VAULT_PUZZLE_CONTROL_03D, coord = wp(2456, 7386, 0), ring = { 5, 9, 14, 2 } },
      { loc = id.Loc.ARCH_KHARIDET_VAULT_PUZZLE_CONTROL_05D, coord = wp(2455, 7385, 0), ring = { 10, 11, 15, 14 } },
      { loc = id.Loc.ARCH_KHARIDET_VAULT_PUZZLE_CONTROL_04D, coord = wp(2456, 7384, 0), ring = { 8, 12, 15, 3 } },
      { loc = id.Loc.ARCH_KHARIDET_VAULT_PUZZLE_CONTROL_02D, coord = wp(2457, 7383, 0), ring = { 4, 7, 10, 13 } },
    },
    solution = { -2, 3, 4, 5, -3, -1, -3, 5, 4, -2, -3, -2, 1, 1 },
  },
}

local function currentLayout()
  local values = {}
  for i = 1, 16 do
    local dial = var.VarPlayer[string.format("ARCH_KHARIDET_MQ_VAULT_PUZZLE_%02d", i)]
    values[i] = dial and dial.value or 0
  end
  return table.concat(values)
end

--simulates a click on a control, used to recover single step mistakes
local function turn(layout, ring, back)
  local turned = { table.unpack(layout) }
  for i = 1, 4 do
    local from, to = ring[i], ring[i % 4 + 1]
    if back then
      from, to = to, from
    end
    turned[to] = layout[from]
  end
  return turned
end

local function buildNextPressFor(puzzle)
  local nextPressFor = {}
  local path = {}
  local layout = puzzle.start
  for _, signedControl in ipairs(puzzle.solution) do --builds the 'correct' solution path
    nextPressFor[table.concat(layout)] = signedControl
    path[#path + 1] = layout
    layout = turn(layout, puzzle.controls[math.abs(signedControl)].ring, signedControl < 0)
  end
  --adds in a bunch of potential mistakes - one click in either direction on all available controls
  --I think this is better than constantly checking if the player is on the path and seeing if it's 'fixable'
  for _, onPath in ipairs(path) do
    for number, control in ipairs(puzzle.controls) do
      local forwardSlip = table.concat(turn(onPath, control.ring, false))
      local backSlip = table.concat(turn(onPath, control.ring, true))
      if nextPressFor[forwardSlip] == nil then nextPressFor[forwardSlip] = -number end
      if nextPressFor[backSlip] == nil then nextPressFor[backSlip] = number end
    end
  end
  return nextPressFor
end

---@class DialPress: Requirement
---@field nextPressFor table<string, integer>
---@field control integer
local DialPress = setmetatable({}, { __index = Requirement })
DialPress.__index = DialPress

---@param nextPressFor table<string, integer>
---@param control integer
function DialPress:new(nextPressFor, control)
  local r = Requirement.new(self, "Next dial press")
  r.nextPressFor = nextPressFor
  r.control = control
  return r
end

function DialPress:_check() return self.nextPressFor[currentLayout()] == self.control end

local DialPuzzle = {}

function DialPuzzle.build(helper, quadrant, resetStep)
  local puzzle = puzzles[quadrant]
  local nextPressFor = buildNextPressFor(puzzle)
  local solver = ConditionalStep:new(helper, resetStep)
  for number, control in ipairs(puzzle.controls) do
    local forwardStep = LocStep
      :new(helper, formatStr("Left-click control {}.<br><br>{}", number, puzzle.numbering), control.loc, control.coord)
      :addIcon({ sprite = id.Sprite.ICON_TUTORIAL_DESKTOP_MOUSE_LEFT })
    local backStep = LocStep:new(
      helper,
      formatStr("Right-click control {} and select Dial back.<br><br>{}", number, puzzle.numbering),
      control.loc,
      control.coord
    ):addIcon({ sprite = id.Sprite.ICON_TUTORIAL_DESKTOP_MOUSE_RIGHT })
    solver:addStep(DialPress:new(nextPressFor, number), forwardStep):addStep(DialPress:new(nextPressFor, -number), backStep)
  end
  return PuzzleWrapperStep:new(helper, solver, "Solve the dial puzzle.")
end

return DialPuzzle
