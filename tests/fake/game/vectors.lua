local core = require("tests/fake/game/core")

local AXES = { Vector2 = { "x", "y" }, Vector3 = { "x", "y", "z" }, Vector4 = { "x", "y", "z", "w" } }

local M = {}
local metatables = {}

local function new(kind, ...)
  local v = setmetatable({}, metatables[kind])
  for i, axis in ipairs(AXES[kind]) do
    local value = select(i, ...) or 0
    v[axis], v[i] = value, value
  end
  core.kinds[v] = kind
  return v
end

---Applies op per axis; either side may be a number, as in v * 2 or 2 * v.
local function combine(kind, a, b, op)
  local values = {}
  for i, axis in ipairs(AXES[kind]) do
    local x = type(a) == "number" and a or a[axis]
    local y = type(b) == "number" and b or b[axis]
    values[i] = op(x, y)
  end
  return new(kind, table.unpack(values))
end

for kind, axes in pairs(AXES) do
  local mt = {
    __index = function(_, k)
      error(("the fake %s has no field %q; add it in tests/fake/game/vectors.lua if the game has it"):format(kind, tostring(k)), 2)
    end,
    __add = function(a, b)
      return combine(kind, a, b, function(x, y) return x + y end)
    end,
    __sub = function(a, b)
      return combine(kind, a, b, function(x, y) return x - y end)
    end,
    __mul = function(a, b)
      return combine(kind, a, b, function(x, y) return x * y end)
    end,
    __div = function(a, b)
      return combine(kind, a, b, function(x, y) return x / y end)
    end,
    __unm = function(a)
      return combine(kind, a, -1, function(x, y) return x * y end)
    end,
    __eq = function(a, b)
      for _, axis in ipairs(axes) do
        if a[axis] ~= b[axis] then return false end
      end
      return true
    end,
    __tostring = function(v)
      local parts = {}
      for _, axis in ipairs(axes) do
        parts[#parts + 1] = tostring(v[axis])
      end
      return kind .. "(" .. table.concat(parts, ", ") .. ")"
    end,
  }
  metatables[kind] = mt
end

function M.vector2(x, y) return new("Vector2", x, y) end
function M.vector3(x, y, z) return new("Vector3", x, y, z) end
function M.vector4(x, y, z, w) return new("Vector4", x, y, z, w) end

function M.install(game)
  game.expose("Vector2", core.object("Vector2 table", { new = M.vector2 }))
  game.expose("Vector3", core.object("Vector3 table", { new = M.vector3 }))
  game.expose("Vector4", core.object("Vector4 table", { new = M.vector4 }))
end

return M
