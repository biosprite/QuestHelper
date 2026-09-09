local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")

local ROOF_MARGIN = 4

---@alias BacktrackRoute { req: Requirement, when: Requirement?, step: DetailedStep?, coord: CoordGrid?, text: string? }

---@class BacktrackStep: DetailedStep
---@field private _routes BacktrackRoute[]
---@field private _fallback string
---@field private _roofKey string? the roof this step last had lifted, so it can be put back
local BacktrackStep = setmetatable({}, { __index = DetailedStep })
BacktrackStep.__index = BacktrackStep

---@param helper Helper
---@param fallback string # said when you are somewhere unmapped
---@param routes BacktrackRoute[]
---@return BacktrackStep
function BacktrackStep:new(helper, fallback, routes)
  local s = DetailedStep.new(self, helper, fallback)
  s._routes = routes or {}
  s._fallback = fallback
  s._roofKey = nil
  return s
end

---@return BacktrackRoute?
function BacktrackStep:current()
  for _, r in ipairs(self._routes) do
    local ok = false
    pcall(function() ok = r.req ~= nil and r.req:check() end)

    -- two exits from one room get an entry each; first match wins, so put the narrower one above
    if ok and r.when ~= nil then pcall(function() ok = r.when:check() end) end
    if ok then return r end
  end
  return nil
end

---Coord from the room's own step, text from here -- borrowing its line reads as a chapter jump.
---@return StepCoord?, string?
function BacktrackStep:_at()
  local r = self:current()
  if r == nil then return nil, nil end
  if r.step ~= nil then return r.step.coord, r.text end
  return r.coord, r.text
end

function BacktrackStep:getActiveText()
  local _, text = self:_at()
  return text or self._fallback
end

---The sidebar reads getActiveText and the step window reads getText, so both need overriding.
---@return string[]
function BacktrackStep:getText() return { self:getActiveText() } end

---@protected
function BacktrackStep:_dropRoof()
  local key = self._roofKey
  if key == nil then return end
  self._roofKey = nil
  pcall(function() World.RemoveRoof.Remove(key) end)
end

---@param coord StepCoord?
---@protected
function BacktrackStep:_takeRoof(coord)
  if coord == nil then return end
  local res = Coords.resolve(coord)
  if res == nil then return end

  local min, max = CoordGrid.new(res), CoordGrid.new(res)
  min.x, min.z = min.x - ROOF_MARGIN / 2, min.z - ROOF_MARGIN / 2
  max.x, max.z = max.x + ROOF_MARGIN / 2, max.z + ROOF_MARGIN / 2

  self._roofKey = self:getTileKey(res)
  pcall(function() World.RemoveRoof.Add(self._roofKey, min, max) end)
end

---@param coord StepCoord?
---@protected
function BacktrackStep:_setCoord(coord)
  self.coord = coord
  local n = coord ~= nil and 1 or 0
  if coord ~= nil then self.tileMarkers[1] = coord end
  for i = #self.tileMarkers, n + 1, -1 do
    self.tileMarkers[i] = nil
  end
end

function BacktrackStep:startUp()
  self:_dropRoof()
  self:_setCoord((self:_at()))
  DetailedStep.startUp(self)
  local res = self.coord ~= nil and Coords.resolve(self.coord) or nil
  self._roofKey = res ~= nil and self:getTileKey(res) or nil
end

function BacktrackStep:shutDown()
  self:_dropRoof()
  DetailedStep.shutDown(self)
end

function BacktrackStep:_renderContent(overlay)
  local coord = self:_at()
  if coord ~= self.coord then
    self:_dropRoof()
    self:_setCoord(coord)
    self:_takeRoof(coord)
  end
  DetailedStep._renderContent(self, overlay)
end

return BacktrackStep
