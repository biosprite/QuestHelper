---@class InstanceSet
---@field private _prefix string
---@field private _active table<any, {instance: ShapeInstance, sig: any}>
---@field private _used table<any, boolean>
local InstanceSet = {}
InstanceSet.__index = InstanceSet

---@param prefix string unique so instance names can't collide with other Sets
function InstanceSet.new(prefix) return setmetatable({ _prefix = prefix, _active = {}, _used = {} }, InstanceSet) end

function InstanceSet:beginFrame() self._used = {} end

---@param key string
---@param sig any SetShapeData only runs again when this changes
---@param shapeData ShapeData|string
---@param coord CoordFine
---@param colour integer
---@param opts { ignoreDepth: boolean?, lineWidth: integer?, heightOffset: integer?  }?
function InstanceSet:update(key, sig, shapeData, coord, colour, opts)
  opts = opts or {}
  local entry = self._active[key]
  if not entry then
    local inst = ShapeList.CreateInstance(self._prefix .. ":" .. key)
    if not inst then
      log("[InstanceSet] creating a shape instance returned nil")
      return
    end
    entry = { instance = inst, sig = nil }
    self._active[key] = entry
  end

  --TODO: remove the hasData check once bug report is cleared out
  --setting shape data in draw frames causes it not to draw

  self._used[key] = true

  if entry.sig ~= sig then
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
  entry.instance.translation = coord.position + Vector3.new(0, opts.heightOffset or 78, 0)
  entry.instance.colour = colour
  entry.instance.lineWidth = opts.lineWidth or 1
  entry.instance.ignoreDepth = opts.ignoreDepth or false
end

-- remove all those instances that were not called this frame
function InstanceSet:endFrame()
  for key, entry in pairs(self._active) do
    if not self._used[key] then
      entry.instance:Destroy()
      self._active[key] = nil
    end
  end
end

---Full teardown, should only be called when step becomes inactive
function InstanceSet:clear()
  for _, entry in pairs(self._active) do
    entry.instance:Destroy()
  end
  self._active, self._used = {}, {}
end

return InstanceSet
