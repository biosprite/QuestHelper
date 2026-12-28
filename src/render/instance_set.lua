local ShapePool = require("src/render/shape_pool")
local Util = require("src/util")

local NONE = {}

---@class InstanceSet
---@field private _active table<any, {instance: ShapeInstance, sig: any, x: number?, y: number?, z: number?}>
---@field private _used table<any, boolean>
local InstanceSet = {}
InstanceSet.__index = InstanceSet

---@return InstanceSet
function InstanceSet.new() return setmetatable({ _active = {}, _used = {} }, InstanceSet) end

function InstanceSet:beginFrame() Util.clear(self._used) end

---Draws a shape, a new one on a later frame when many are wanted
---@param key string
---@param sig any SetShapeData only runs again when this changes
---@param shapeData ShapeData|string|fun(coord: FinePoint, width: integer?, length: integer?): ShapeData
---@param coord FinePoint|{ x: number, y: number, z: number }
---@param colour integer
---@param opts { ignoreDepth: boolean?, lineWidth: integer?, heightOffset: integer?  }?
---@param width integer? handed to a shapeData function
---@param length integer?
function InstanceSet:update(key, sig, shapeData, coord, colour, opts, width, length)
  opts = opts or NONE
  local entry = self._active[key]
  local new = not entry
  if not entry then
    local inst = ShapePool.instances:take() --[[@as ShapeInstance?]]
    if not inst then return end
    entry = { instance = inst, sig = nil }
    self._active[key] = entry
  end

  self._used[key] = true

  if entry.sig ~= sig then
    if type(shapeData) == "function" then shapeData = shapeData(coord, width, length) end
    local ok
    if type(shapeData) == "string" then
      ok = entry.instance:SetShapeDataName(shapeData)
    else
      ok = entry.instance:SetShapeData(shapeData)
    end
    if not ok then
      log("[InstanceSet] setting shape data was unsuccessful")
      entry.instance:Destroy()
      self._active[key] = nil
      return
    end
    entry.sig = sig
  end

  -- 78 is approx the height of the native click display
  local x, y, z = coord.x, coord.y + (opts.heightOffset or 78), coord.z
  if entry.x ~= x or entry.y ~= y or entry.z ~= z then
    entry.instance.translation = Vector3.new(x, y, z)
    entry.x, entry.y, entry.z = x, y, z
  end
  entry.instance.colour = colour
  entry.instance.lineWidth = opts.lineWidth or 1
  entry.instance.ignoreDepth = opts.ignoreDepth or false
  if new then entry.instance.visible = true end
end

---Move an active instance without rebuilding its shape data (safe on Event.Draw).
---@param key string
---@param x number
---@param y number
---@param z number
function InstanceSet:setTranslation(key, x, y, z)
  local entry = self._active[key]
  if not entry then return end
  if entry.x ~= x or entry.y ~= y or entry.z ~= z then
    entry.instance.translation = Vector3.new(x, y, z)
    entry.x, entry.y, entry.z = x, y, z
  end
end

-- remove all those instances that were not called this frame
function InstanceSet:endFrame()
  for key, entry in pairs(self._active) do
    if not self._used[key] then
      ShapePool.instances:release(entry.instance)
      self._active[key] = nil
    end
  end
end

---Full teardown, should only be called when step becomes inactive
function InstanceSet:clear()
  for _, entry in pairs(self._active) do
    ShapePool.instances:release(entry.instance)
  end
  self._active, self._used = {}, {}
end

return InstanceSet
