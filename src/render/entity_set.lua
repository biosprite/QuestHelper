local ShapePool = require("src/render/shape_pool")
local Shapes = require("src/render/shapes")
local Util = require("src/util")

local NONE = {}

---@class EntitySet
---@field private _lastName string?
---@field private _active table<string, { instance: ShapeEntity, lastName: string?}>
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
    entry = { instance = instance, lastName = nil }
    self._active[key] = entry
  end

  --we don't store sigs here as normally stored entities should always have registered names
  local ok = true
  if type(shapeData) == "string" then
    if entry.lastName ~= shapeData then
      entry.lastName = shapeData
      ok = entry.instance:SetShapeDataName(shapeData)
    end
  else
    ok = entry.instance:SetShapeData(shapeData)
  end
  if not ok then
    log("[EntitySet] setting shape data was unsuccessful (named: " .. tostring(type(shapeData) == "string") .. ")")
    entry.instance:Destroy()
    self._active[key] = nil
    return
  end

  entry.instance:SetDrawDistance((opts.drawDistNear or 16) * Shapes.TILE_SIZE, (opts.drawDistFar or 40) * Shapes.TILE_SIZE)
  entry.instance.coordFine = coord
  entry.instance.colour = colour
  entry.instance.heightOffset = 100
  entry.instance.alignType = ShapeEntityAlignType.MODEL
  entry.instance.lineWidth = opts.lineWidth or 1
  entry.instance.ignoreDepth = opts.ignoreDepth or false
  if new then entry.instance.visible = true end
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
