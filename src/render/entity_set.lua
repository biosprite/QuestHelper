local ShapePool = require("src/render/shape_pool")
local Shapes = require("src/render/shapes")
local Util = require("src/util")

local NONE = {}

---@class EntitySetEntry
---@field instance ShapeEntity
---@field lastName string?
---@field level integer?
---@field x number?
---@field y number?
---@field z number?
---@field colour integer?
---@field drawNear number?
---@field drawFar number?
---@field lineWidth integer?
---@field ignoreDepth boolean?

---@class EntitySet
---@field private _active table<string, EntitySetEntry>
---@field private _used table<string, boolean>
local EntitySet = {}
EntitySet.__index = EntitySet

---@return EntitySet
function EntitySet.new() return setmetatable({ _active = {}, _used = {} }, EntitySet) end

function EntitySet:beginFrame() Util.clear(self._used) end

---Draws a shape, a new one on a later frame when many are wanted
---@param key string
---@param shapeData ShapeData|string If a string, it's a registered name and we should set it by name instead
---@param coord CoordFine
---@param colour integer
---@param opts {ignoreDepth: boolean?, lineWidth: integer?, drawDistNear: integer?, drawDistFar: integer?}?
function EntitySet:update(key, shapeData, coord, colour, opts)
  opts = opts or NONE
  local entry = self._active[key]
  local new = not entry or not entry.instance.isValid
  if new then
    local instance = ShapePool.entities:take() --[[@as ShapeEntity?]]
    if not instance then return end
    entry = { instance = instance }
    self._active[key] = entry
  end

  local instance = entry.instance

  --we don't store sigs here as normally stored entities should always have registered names
  local ok = true
  if type(shapeData) == "string" then
    if entry.lastName ~= shapeData then
      entry.lastName = shapeData
      ok = instance:SetShapeDataName(shapeData)
    end
  else
    -- Clear cached name in case this key switches back to a named shape
    entry.lastName = nil
    ok = instance:SetShapeData(shapeData)
  end
  if not ok then
    log("[EntitySet] setting shape data was unsuccessful (named: " .. tostring(type(shapeData) == "string") .. ")")
    instance:Destroy()
    self._active[key] = nil
    return
  end

  -- Set constant terrain-alignment properties once on acquire, before coordFine places the entity
  if new then
    instance.heightOffset = 100
    instance.alignType = ShapeEntityAlignType.MODEL
  end

  local drawNear = (opts.drawDistNear or 16) * Shapes.TILE_SIZE
  local drawFar = (opts.drawDistFar or 40) * Shapes.TILE_SIZE
  if entry.drawNear ~= drawNear or entry.drawFar ~= drawFar then
    instance:SetDrawDistance(drawNear, drawFar)
    entry.drawNear, entry.drawFar = drawNear, drawFar
  end

  -- Only write when changed; reassigning coordFine triggers a ShapeEntity visual rebuild
  local level, x, y, z = coord.level, coord.x, coord.y, coord.z
  if entry.level ~= level or entry.x ~= x or entry.y ~= y or entry.z ~= z then
    instance.coordFine = coord
    entry.level, entry.x, entry.y, entry.z = level, x, y, z
  end

  if entry.colour ~= colour then
    instance.colour = colour
    entry.colour = colour
  end

  local lineWidth = opts.lineWidth or 1
  if entry.lineWidth ~= lineWidth then
    instance.lineWidth = lineWidth
    entry.lineWidth = lineWidth
  end

  local ignoreDepth = opts.ignoreDepth or false
  if entry.ignoreDepth ~= ignoreDepth then
    instance.ignoreDepth = ignoreDepth
    entry.ignoreDepth = ignoreDepth
  end

  if new then instance.visible = true end
  self._used[key] = true
end

-- remove all those instances that were not called this frame
function EntitySet:endFrame()
  for key, entry in pairs(self._active) do
    if not self._used[key] then
      ShapePool.entities:release(entry.instance)
      self._active[key] = nil
    end
  end
end

---Full teardown, should only be called when step becomes inactive
function EntitySet:clear()
  for _, entry in pairs(self._active) do
    ShapePool.entities:release(entry.instance)
  end
  self._active, self._used = {}, {}
end

return EntitySet
