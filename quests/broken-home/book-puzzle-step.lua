local Coords = require("src/coords")
local IfaceWalk = require("src/render/ifacewalk")
local LocStep = require("src/steps/loc")
local PuzzleWrapperStep = require("src/steps/puzzle_wrapper")
local Settings = require("src/core/settings")

local wp = Coords.worldPoint
local LIBRARY_BOOKS = { id.Loc.HOUSE_LIBRARY_PUZZLE, id.Loc.HOUSE_LIBRARY_PUZZLE_UNSORTED, id.Loc.HOUSE_LIBRARY_PUZZLE_SORTED }
local SLOTS = 7
local IFACE = id.Interface.HOUSE_LIBRARY_PUZZLE
local HOST_STATIC = 34
local FIELD = "HOUSE_MASTERMIND_"
local BASES = { "HOUSE_MAIN_VAR", "HOUSE_MASTERMIND_VAR_TEMP" }
local subCounter = 0

---@param suffix string
---@return integer[]
---@return boolean
local function readSet(suffix)
  local out, complete = {}, true
  for i = 1, SLOTS do
    local v = var.VarPlayer[FIELD .. i .. suffix]
    out[i] = v and v.value or 0
    if out[i] < 1 or out[i] > SLOTS then complete = false end
  end
  return out, complete
end

---@class BookPileStep: LocStep
local BookPileStep = setmetatable({}, { __index = LocStep })
BookPileStep.__index = BookPileStep

---@param helper Helper
---@param locIds integer[]
---@param coord CoordGrid
---@return BookPileStep
function BookPileStep:new(helper, locIds, coord)
  local s = LocStep.new(self, helper, "Sort the pile of books.", locIds, coord)
  s._live = false
  s._next = nil
  s:_refresh()
  return s
end

---@return nil
function BookPileStep:_refresh()
  local target, hasTarget = readSet("")
  local working = readSet("_TEMP")
  self._next = nil
  if not hasTarget then
    self:setText("Sort the pile of books.")
    self._lines = { "Sort the pile of books.", "The order appears once you open the puzzle." }
    return
  end

  local order, done = {}, 0
  for i = 1, SLOTS do
    local correct = working[i] == target[i]
    if correct then
      done = done + 1
    elseif self._next == nil then
      self._next = target[i]
    end
    order[#order + 1] = string.format("%d. Book %d%s", i, target[i], correct and " (done)" or "")
  end
  if done == SLOTS then self._next = 0 end
  local head = done == SLOTS and "Click Check to finish the book puzzle."
    or string.format("Sort the books into this order, from bottom to top (%d of %d placed):", done, SLOTS)
  self:setText(head)
  self._lines = { head, table.unpack(order) }
end

---@return string[]
function BookPileStep:getText() return self._lines end

---@return nil
function BookPileStep:_ensureLive()
  if self._live then return end
  self._live = true
  self:_refresh()
  subCounter = subCounter + 1
  self._ref = "bhbooks:var:" .. subCounter
  Event.VarTransmit.Subscribe(self._ref, function(e)
    for _, name in ipairs(BASES) do
      if e.var.configName == name then
        self:_refresh()
        return
      end
    end
  end)
end

---@return nil
function BookPileStep:_clearHighlight()
  if self._rect then self._rect:Destroy() end
  self._rect, self._component = nil, nil
end

---@param overlay Overlay
---@return nil
function BookPileStep:_renderContent(overlay)
  LocStep._renderContent(self, overlay)
  local iface = ui.Interfaces:GetInterface(IFACE)
  local host = iface and iface:GetComponent(HOST_STATIC)
  if host ~= self._host then
    self:_clearHighlight()
    self._host, self._checkButton = host, nil
  end
  if not host or not Settings.get("widgets") or self._next == nil then
    self:_clearHighlight()
    return
  end

  local component
  if self._next == 0 then
    if not self._checkButton then
      IfaceWalk.walk(IFACE, function(comp, _, visible)
        if visible ~= false and comp.content == "Check" then self._checkButton = comp end
      end)
    end
    component = self._checkButton
  else
    component = iface and iface:GetComponent(2 * self._next - 1)
  end
  if component ~= self._component then self:_clearHighlight() end
  if not component or not component.parent then return end
  if not self._rect then
    self._rect = ui.Rectangle.new(component.parent)
    self._rect.fill = false
    self._component = component
  end
  self._rect:SetPos(component.x, component.y)
  self._rect:SetSize(component.width, component.height)
  self._rect.colour = Settings.vector("widgetColour", 1)
  self._rect:MoveToFront()
end

---@return nil
function BookPileStep:startUp()
  LocStep.startUp(self)
  self:_ensureLive()
end

---@return nil
function BookPileStep:shutDown()
  LocStep.shutDown(self)
  self:_clearHighlight()
  self._host, self._checkButton = nil, nil
  if self._ref then Event.VarTransmit.Unsubscribe(self._ref) end
  self._ref, self._live = nil, false
end

---@class BrokenHomeBookPuzzleStep: PuzzleWrapperStep
local BrokenHomeBookPuzzleStep = setmetatable({}, PuzzleWrapperStep)
BrokenHomeBookPuzzleStep.__index = BrokenHomeBookPuzzleStep

---@param helper BrokenHome
---@return BrokenHomeBookPuzzleStep
function BrokenHomeBookPuzzleStep:new(helper)
  local coord = wp(2959, 6237, 0)
  local solver = BookPileStep:new(helper, LIBRARY_BOOKS, coord)
  local hint = LocStep:new(helper, "Sort the pile of books.", LIBRARY_BOOKS, coord)
  return PuzzleWrapperStep.new(self, helper, solver, hint)
end

return BrokenHomeBookPuzzleStep
