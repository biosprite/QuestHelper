-- Broken Home library book puzzle.
-- HOUSE_MASTERMIND_1..7 hold the order the books go in, _1_TEMP.._7_TEMP hold what the player has
-- placed. Solved when the two agree. The order is rolled per playthrough so it has to be read live.

local LocStep = require("src/steps/loc")

local SLOTS = 7
-- pile of books interface. left book n is static id 2n-1, pile slot n is 15+2n
local IFACE = 1548
local HOST_STATIC = 34
local function leftBook(n) return 2 * n - 1 end
local FIELD = "HOUSE_MASTERMIND_"
local BASES = { "HOUSE_MAIN_VAR", "HOUSE_MASTERMIND_VAR_TEMP" }

local function safe(fn)
  local ok, v = pcall(fn)
  if ok then return v end
end

local function readVar(name)
  return safe(function()
    local v = var.VarPlayer[name]
    return v and v.value
  end)
end

local function readSet(suffix)
  local out, any = {}, false
  for i = 1, SLOTS do
    local v = readVar(FIELD .. i .. suffix)
    out[i] = type(v) == "number" and v or 0
    if out[i] ~= 0 then any = true end
  end
  return out, any
end

local subCounter = 0

-- A LocStep, so the pile is outlined in the room as well as drawn on inside the interface. The
-- interface work below is the sorting; this is what tells you what to click to start it.
---@class BrokenHomeBooks: LocStep
local BrokenHomeBooks = setmetatable({}, { __index = LocStep })
BrokenHomeBooks.__index = BrokenHomeBooks

---@param helper Helper
---@param locIds integer[]
---@param coord CoordGrid
function BrokenHomeBooks:new(helper, locIds, coord)
  local s = LocStep.new(self, helper, "Sort the pile of books.", locIds, coord)
  s._live = false
  s._rects = {}
  s._host = nil
  s._next = 0
  s._lines = { "Sort the pile of books." }
  s:_refresh()
  return s
end

function BrokenHomeBooks:_refresh()
  local target, hasTarget = readSet("")
  local working = readSet("_TEMP")

  if not hasTarget then
    -- the order is generated when the room is entered, so before that there is nothing to show
    self:addText("Sort the pile of books.")
    self._lines = { "Sort the pile of books.", "The order appears once you are at the shelf." }
    return
  end

  local order, done = {}, 0
  for i = 1, SLOTS do
    local mark = working[i] == target[i] and "  (done)" or ""
    if working[i] == target[i] then done = done + 1 end
    order[#order + 1] = string.format("%d.  book %d%s", i, target[i], mark)
  end

  -- the next book to place is the first slot that does not agree yet
  self._next = 0
  for i = 1, SLOTS do
    if working[i] ~= target[i] then
      self._next = target[i]
      break
    end
  end

  local head = done >= SLOTS and "Books are in the right order."
    or string.format("Sort the books into this order (%d of %d placed):", done, SLOTS)

  -- getText may return a table, getActiveText must return a string or buildBody throws
  self:setText(head)
  self._lines = { head }
  for _, l in ipairs(order) do
    self._lines[#self._lines + 1] = l
  end
end

function BrokenHomeBooks:getText() return self._lines or { self.text } end

-- idempotent, called from startUp so the step is right as soon as it shows
function BrokenHomeBooks:_ensureLive()
  if self._live then return end
  self._live = true
  self:_refresh()
  subCounter = subCounter + 1
  self._ref = "bhbooks:var:" .. subCounter
  Event.VarTransmit.Subscribe(self._ref, function(e)
    for _, b in ipairs(BASES) do
      if e.var.configName == b then
        self:_refresh()
        return
      end
    end
  end)
end

function BrokenHomeBooks:_clearRects()
  for _, r in pairs(self._rects) do
    pcall(function() r:Destroy() end)
  end
  self._rects = {}
end

-- Outline the next book. From render(), not startUp: the interface only exists while the puzzle
-- is open and its content layer is a new object each time.
function BrokenHomeBooks:render(overlay)
  LocStep.render(self, overlay)
  self:_ensureLive()
  local iface = safe(function() return ui.Interfaces:GetInterface(IFACE) end)
  local host = iface and safe(function() return iface:GetComponent(HOST_STATIC) end) or nil
  if host ~= self._host then
    self:_clearRects()
    self._host = host
  end
  if host == nil then return end

  for n = 1, SLOTS do
    local want = self._next == n
    local rect = self._rects[n]
    if want and rect == nil then
      rect = safe(function() return ui.Rectangle.new(host) end)
      if rect then
        rect.fill = false
        self._rects[n] = rect
      end
    end
    if rect then
      if want then
        local book = safe(function() return iface:GetComponent(leftBook(n)) end)
        if book ~= nil then
          rect:SetPos(book.x, book.y)
          rect:SetSize(book.width, book.height, 0.0, 0.0)
        end
        rect.colour = Vector4.new(0.0, 1.0, 1.0, 1.0)
        rect:MoveToFront()
        rect.hidden = false
      else
        rect.hidden = true
      end
    end
  end
end

function BrokenHomeBooks:startUp()
  LocStep.startUp(self)
  self:_ensureLive()
end

function BrokenHomeBooks:shutDown()
  LocStep.shutDown(self)
  self:_clearRects()
  self._host = nil
  if self._ref then
    pcall(function() Event.VarTransmit.Unsubscribe(self._ref) end)
    self._ref = nil
  end
  self._live = false
end

return setmetatable({ build = BrokenHomeBooks.new }, {
  __call = function(_, helper, locIds, coord) return BrokenHomeBooks:new(helper, locIds, coord) end,
})
