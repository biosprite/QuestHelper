local Shapes = require("src/render/shapes")

---@class EntitySet
---@field private _lastName string?
---@field private _prefix string
---@field private _active table<string, { instance: ShapeEntity, lastName: string?}>
---@field private _used table<string, boolean>
local EntitySet = {}
EntitySet.__index = EntitySet

---@param prefix string unique so instance names can't collide with other Sets
function EntitySet.new(prefix) return setmetatable({ _prefix = prefix, _active = {}, _used = {} }, EntitySet) end

function EntitySet:beginFrame() self._used = {} end

---@param key string Should be unique accross the entire plugin
---@param shapeData ShapeData|string If a string, it's a registered name and we should set it by name instead
---@param coord CoordFine
---@param colour integer
---@param opts {ignoreDepth: boolean?, lineWidth: integer?, drawDistNear: integer?, drawDistFar: integer?}?
function EntitySet:update(key, shapeData, coord, colour, opts)
  opts = opts or {}
  local entry = self._active[key]
  if not entry or not entry.instance.isValid then
    local instance = ShapeList.CreateEntity(self._prefix .. ":" .. key)
    if not instance then
      log("[EntitySet] creating a shape instance returned nil")
      return
    end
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
  entry.instance.heightOffset = 100 --TODO: make adjustable?
  entry.instance.alignType = ShapeEntityAlignType.MODEL
  entry.instance.lineWidth = opts.lineWidth or 1
  entry.instance.ignoreDepth = opts.ignoreDepth or false
  self._used[key] = true
end

-- remove all those instances that were not called this frame
function EntitySet:endFrame()
  for key, entry in pairs(self._active) do
    if not self._used[key] then
      entry.instance:Destroy()
      self._active[key] = nil
    end
  end
end

---Full teardown, should only be called when step becomes inactive
function EntitySet:clear()
  for _, entry in pairs(self._active) do
    entry.instance:Destroy()
  end
  self._active, self._used = {}, {}
end

return EntitySet
