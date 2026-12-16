-- Shapes handed out a few a frame, and reused once let go

---@class ShapePool
---@field private _create fun(name: string): ShapeInstance|ShapeEntity|nil
---@field private _idle (ShapeInstance|ShapeEntity)[] hidden, ready for reuse
---@field private _made integer
local ShapePool = {}
ShapePool.__index = ShapePool

-- making one takes the client about 0.4 ms
local TAKEN_PER_FRAME, DESTROYED_PER_FRAME = 4, 2
local left = TAKEN_PER_FRAME

---@param create fun(name: string): ShapeInstance|ShapeEntity|nil
---@return ShapePool
local function newPool(create) return setmetatable({ _create = create, _idle = {}, _made = 0 }, ShapePool) end

local instances = newPool(function(name) return ShapeList.CreateInstance(name) end)
local entities = newPool(function(name) return ShapeList.CreateEntity(name) end)

---@return ShapeInstance|ShapeEntity|nil # nil once this frame has had its share
function ShapePool:take()
  if left <= 0 then return nil end
  left = left - 1

  local idle = self._idle
  while #idle > 0 do
    local shape = table.remove(idle)
    if shape.isValid then return shape end
  end

  self._made = self._made + 1
  local shape = self._create(formatStr("quest-helper:{}:{}", tostring(self), self._made))
  if not shape then log("[ShapePool] creating a shape returned nil") end
  return shape
end

---@param shape ShapeInstance|ShapeEntity
function ShapePool:release(shape)
  if not shape.isValid then return end
  shape.visible = false
  self._idle[#self._idle + 1] = shape
end

---Starts a new share, and destroys some idle shapes
function ShapePool.beginFrame()
  left = TAKEN_PER_FRAME
  for _ = 1, DESTROYED_PER_FRAME do
    local shape = table.remove(instances._idle) or table.remove(entities._idle)
    if not shape then return end
    shape:Destroy()
  end
end

---Destroys every idle shape
function ShapePool.clear()
  for _, pool in ipairs({ instances, entities }) do
    for _, shape in ipairs(pool._idle) do
      shape:Destroy()
    end
    pool._idle = {}
  end
end

return { instances = instances, entities = entities, beginFrame = ShapePool.beginFrame, clear = ShapePool.clear }
