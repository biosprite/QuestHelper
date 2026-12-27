local WidgetStep = require("src/steps/widget")

local GRID_SIZE = 5
local TILE_COUNT = GRID_SIZE * GRID_SIZE
local INSTRUCTION = "Click the highlighted tiles to turn all squares gold and unlock the door."

local TILE_COMPONENTS = {} ---@type integer[]
for i = 1, TILE_COUNT do
  TILE_COMPONENTS[i] = id.Component["ICTHALARINS_TILE_GAME__ICS_" .. i]
end

local TILE_VARS = {} ---@type string[]
for i = 1, TILE_COUNT do
  TILE_VARS[i] = "ICS_TILE" .. i
end

---3x3 flip bitmask for clicking tile at (row, col), 0-indexed
---@param row integer
---@param col integer
---@return integer
local function toggleMask(row, col)
  local mask = 0
  for dr = -1, 1 do
    local nr = row + dr
    if nr >= 0 and nr < GRID_SIZE then
      for dc = -1, 1 do
        local nc = col + dc
        if nc >= 0 and nc < GRID_SIZE then mask = mask | (1 << (nr * GRID_SIZE + nc)) end
      end
    end
  end
  return mask
end

---Highest set bit index (0-based) for a positive integer
---@param n integer
---@return integer
local function highestBit(n)
  local b = 0
  while n >= 2 do
    n = n >> 1
    b = b + 1
  end
  return b
end

---Number of set bits in a 25-bit mask
---@param n integer
---@return integer
local function popcount(n)
  local c = 0
  while n ~= 0 do
    n = n & (n - 1)
    c = c + 1
  end
  return c
end

---Precompute GF(2) pivot basis and 512-entry nullspace for minimum-click solutions
---@return table<integer, { eff: integer, clk: integer }>
---@return integer[]
local function buildSolver()
  local pivots = {} ---@type table<integer, { eff: integer, clk: integer }>
  local nullBasis = {} ---@type integer[]

  for r = 0, GRID_SIZE - 1 do
    for c = 0, GRID_SIZE - 1 do
      local i = r * GRID_SIZE + c
      local eff, clk = toggleMask(r, c), 1 << i
      while eff ~= 0 do
        local b = highestBit(eff)
        local p = pivots[b]
        if p then
          eff = eff ~ p.eff
          clk = clk ~ p.clk
        else
          pivots[b] = { eff = eff, clk = clk }
          break
        end
      end
      if eff == 0 then nullBasis[#nullBasis + 1] = clk end
    end
  end

  local nullspace = { 0 } ---@type integer[]
  for _, basis in ipairs(nullBasis) do
    local len = #nullspace
    for i = 1, len do
      nullspace[len + i] = nullspace[i] ~ basis
    end
  end

  return pivots, nullspace
end

local PIVOTS, NULLSPACE = buildSolver()

---Find minimum-click bitmask to clear all dark tiles (bit = 1 -> needs flip)
---@param board integer
---@return integer?
local function solveBoard(board)
  local eff, clk = board, 0
  while eff ~= 0 do
    local p = PIVOTS[highestBit(eff)]
    if not p then return nil end
    eff = eff ~ p.eff
    clk = clk ~ p.clk
  end

  local best, bestCount = clk, popcount(clk)
  for i = 2, #NULLSPACE do
    local candidate = clk ~ NULLSPACE[i]
    local count = popcount(candidate)
    if count < bestCount then
      best, bestCount = candidate, count
    end
  end
  return best
end

---Read current 25-tile bitmask (bit i = 1 means tile i+1 is dark/unsolved)
---@return integer
local function readBoard()
  local checker = var.VarPlayer.ICS_TILECHECKER
  if checker and type(checker.value) == "number" then return checker.value end

  local board = 0
  for i = 1, TILE_COUNT do
    local v = var.VarPlayer[TILE_VARS[i]]
    if v and v.value == 1 then board = board | (1 << (i - 1)) end
  end
  return board
end

---@class DoorPuzzleStep: WidgetStep
---@field private _lastBoard integer?
local DoorPuzzleStep = setmetatable({}, WidgetStep)
DoorPuzzleStep.__index = DoorPuzzleStep

---@param helper Helper
---@return DoorPuzzleStep
function DoorPuzzleStep:new(helper)
  local s = WidgetStep.new(self, helper, INSTRUCTION, {}, "static")
  s.staticIds = {}
  s:setBoxLayer(id.Component.ICTHALARINS_TILE_GAME__CONTENT_LAYER)
  return s
end

---@return nil
function DoorPuzzleStep:updateDetection()
  WidgetStep.updateDetection(self)
  local board = readBoard()
  if board == self._lastBoard then return end
  self._lastBoard = board

  local wanted = {}
  local solution = solveBoard(board)
  if solution then
    for i = 1, TILE_COUNT do
      if (solution & (1 << (i - 1))) ~= 0 then wanted[#wanted + 1] = TILE_COMPONENTS[i] end
    end
  end

  self:clear()
  self.staticIds = wanted
end

---@return nil
function DoorPuzzleStep:startUp()
  self._lastBoard = nil
  WidgetStep.startUp(self)
  self:updateDetection()
end

return DoorPuzzleStep
