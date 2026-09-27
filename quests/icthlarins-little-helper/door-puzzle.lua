-- Icthlarin's Little Helper door tile puzzle solver (interface 147, ICTHALARINS_TILE_GAME).
-- 5x5 "Lights Out" variant: clicking a tile toggles the 3x3 block around it (clipped); solved =
-- all tiles OFF. Solves toggle*x = state XOR target over GF(2) and highlights the tiles to click.
-- Returned as a callable table for the quest spec's `ref` action.
local Step = require("src/steps/step")
local PuzzleWrapperStep = require("src/steps/puzzle_wrapper")
local Settings = require("src/core/settings")

local N = 25
local ALL = (1 << N) - 1
local TARGET = 0 -- solved = all tiles OFF
local IFACE = 147
local ICS1_STATIC = 3 -- tile t (0-based) -> component static id t + ICS1_STATIC
local HOST_STATIC = 0 -- CONTENT_LAYER: parentable, hosts the highlight rectangles
local VARP = "MAIN_ICS_VAR" -- varp 2357; tile bits 6..30
local TILE_BIT0 = 6

-- 3x3 Moore toggle mask per tile. Symmetric, so it also serves as the GF(2) coefficient rows.
local TOGGLE = {}
for t = 0, N - 1 do
  local r, c = t // 5, t % 5
  local m = 0
  for dr = -1, 1 do
    for dc = -1, 1 do
      local nr, nc = r + dr, c + dc
      if nr >= 0 and nr < 5 and nc >= 0 and nc < 5 then m = m | (1 << (nr * 5 + nc)) end
    end
  end
  TOGGLE[t] = m
end

local function safe(fn)
  local ok, v = pcall(fn)
  if ok then return v end
end

-- Solve toggle*x = (state XOR TARGET) over GF(2); returns a 25-bit click mask (0 if unsolvable).
local function solve(state)
  local b = state ~ TARGET
  local co, rhs = {}, {}
  for p = 0, N - 1 do
    co[p] = TOGGLE[p]
    rhs[p] = (b >> p) & 1
  end
  local pivRow, used = {}, {}
  for v = 0, N - 1 do
    local pr
    for i = 0, N - 1 do
      if not used[i] and ((co[i] >> v) & 1) == 1 then
        pr = i
        break
      end
    end
    if pr ~= nil then
      used[pr] = true
      pivRow[v] = pr
      for i = 0, N - 1 do
        if i ~= pr and ((co[i] >> v) & 1) == 1 then
          co[i] = co[i] ~ co[pr]
          rhs[i] = rhs[i] ~ rhs[pr]
        end
      end
    end
  end
  for i = 0, N - 1 do
    if co[i] == 0 and rhs[i] == 1 then return 0 end
  end
  local x = 0
  for v = 0, N - 1 do
    local pr = pivRow[v]
    if pr ~= nil and rhs[pr] == 1 then x = x | (1 << v) end
  end
  return x
end

local function decode(raw)
  if type(raw) ~= "number" then return 0 end
  local st = 0
  for i = 0, N - 1 do
    if ((raw >> (TILE_BIT0 + i)) & 1) == 1 then st = st | (1 << i) end
  end
  return st
end

local subCounter = 0

---@class ILHPuzzle: Step
local ILHPuzzle = setmetatable({}, { __index = Step })
ILHPuzzle.__index = ILHPuzzle

function ILHPuzzle.new(helper)
  local s = Step.new(ILHPuzzle, helper, "Click the highlighted tiles to solve the door puzzle.")
  s._rects = {}
  s._clickMask = 0
  s._state = 0
  s._live = false
  s._host = nil
  return s
end

function ILHPuzzle:_recompute() self._clickMask = solve(self._state) end

-- Idempotent; driven from render() too, since this quest's step lifecycle isn't reliably invoked.
function ILHPuzzle:_ensureLive()
  if self._live then return end
  self._live = true
  self._state = decode(safe(function()
    local v = var.VarPlayer[VARP]
    return v and v.value
  end))
  self:_recompute()
  subCounter = subCounter + 1
  self._ref = "icsdoor:var:" .. subCounter
  Event.VarTransmit.Subscribe(self._ref, function(e)
    if e.var.configName == VARP then
      self._state = decode(e.newValue)
      self:_recompute()
    end
  end)
end

function ILHPuzzle:_clearRects()
  for _, rect in pairs(self._rects) do
    pcall(function() rect:Destroy() end)
  end
  self._rects = {}
end

---@return nil
function ILHPuzzle:startUp()
  Step.startUp(self)
  self:_ensureLive()
end

---@return nil
function ILHPuzzle:shutDown()
  Step.shutDown(self)
  self:_clearRects()
  self._host = nil
  if self._ref then Event.VarTransmit.Unsubscribe(self._ref) end
  self._ref, self._live = nil, false
end

function ILHPuzzle:render()
  if not Settings.get("widgets") then self:_clearRects(); return end
  self:_ensureLive()
  local iface = safe(function() return ui.Interfaces:GetInterface(IFACE) end)
  local host = iface and safe(function() return iface:GetComponent(HOST_STATIC) end) or nil

  -- CONTENT_LAYER is a fresh object per opening; rebuild rectangles when it changes.
  if host ~= self._host then
    self:_clearRects()
    self._host = host
  end
  if host == nil then return end

  for i = 0, N - 1 do
    local want = ((self._clickMask >> i) & 1) == 1
    local rect = self._rects[i]
    if want and rect == nil then
      rect = safe(function() return ui.Rectangle.new(host) end)
      if rect then
        rect.fill = true
        self._rects[i] = rect
      end
    end
    if rect then
      if want then
        -- Re-read tile bounds each frame: a freshly opened interface reports 0x0 until it lays out.
        local tile = safe(function() return iface:GetComponent(ICS1_STATIC + i) end)
        if tile ~= nil then
          rect:SetPos(tile.x, tile.y)
          rect:SetSize(tile.width, tile.height, 0.0, 0.0)
        end
        rect.colour = Settings.vector("widgetColour")
        rect:MoveToFront()
        rect.hidden = false
      else
        rect.hidden = true
      end
    end
  end
end

---@param helper Helper
---@return PuzzleWrapperStep
local function build(helper)
  return PuzzleWrapperStep:new(helper, ILHPuzzle.new(helper), "Solve the door's tile puzzle.")
end

return setmetatable({ build = build }, { __call = function(_, helper) return build(helper) end })
