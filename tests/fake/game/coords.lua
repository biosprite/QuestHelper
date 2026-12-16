local core = require("tests/fake/game/core")
local vectors = require("tests/fake/game/vectors")

local kinds = core.kinds

local USAGE = "CoordGrid.new takes (packed), (level, msx, msz[, lx, lz]), (level, Vector3), (CoordFine) or (CoordGrid); got %d argument(s)"

local function check(v, lo, hi, what)
  local n = math.type(v) == "float" and math.tointeger(v) or v
  if math.type(n) ~= "integer" then error(("CoordGrid %s must be an integer, got %s"):format(what, tostring(v)), 0) end
  if n < lo or n > hi then error(("CoordGrid %s %d is not %d to %d"):format(what, n, lo, hi), 0) end
  return n
end

local methods = {}
local mt = {
  __index = function(_, k)
    if methods[k] then return methods[k] end
    error(("the fake CoordGrid has no field %q; add it in tests/fake/game/coords.lua if the game has it"):format(tostring(k)), 2)
  end,
  __eq = function(a, b) return a.level == b.level and a.x == b.x and a.z == b.z end,
  __tostring = function(c) return ("CoordGrid(%d, %d, %d)"):format(c.level, c.x, c.z) end,
}

local function newCoord(level, x, z)
  level, x, z = check(level, 0, 3, "level"), check(x, 0, 25600, "x"), check(z, 0, 25600, "z")
  local c = setmetatable({
    level = level,
    x = x,
    z = z,
    mapSquareX = x // 64,
    mapSquareZ = z // 64,
    localX = x % 64,
    localZ = z % 64,
    __regionPoint = false,
  }, mt)
  kinds[c] = "CoordGrid"
  -- a real CoordGrid is not a table; code that treats tables as lists of coords sees a list of this one
  c[1] = c
  return c
end

local function fromSquare(level, msx, msz, lx, lz)
  msx, msz = check(msx, 0, 400, "mapsquare X"), check(msz, 0, 400, "mapsquare Z")
  lx, lz = check(lx or 32, 0, 63, "local tile X"), check(lz or 32, 0, 63, "local tile Z")
  return newCoord(level, msx * 64 + lx, msz * 64 + lz)
end

local function fromFine(level, position) return newCoord(level, math.floor(position.x / 512), math.floor(position.z / 512)) end

local function fromPacked(packed)
  packed = check(packed, 0, math.maxinteger, "packed value")
  return newCoord(packed >> 28, (packed >> 14) & 0x3FFF, packed & 0x3FFF)
end

local function fromCoordFine(f)
  if kinds[f] ~= "CoordFine" then error("CoordGrid.FromCoordFine takes a CoordFine", 2) end
  return fromFine(f.level, f.position)
end

---Takes (level, Vector3), (level, x, z) or (level, x, y, z)
local function newFine(level, a, b, c)
  local position = a
  if kinds[a] ~= "Vector3" then position = vectors.vector3(a, c and b or 0, c or b) end
  return core.object("CoordFine", { level = level, position = position, x = position.x, y = position.y, z = position.z })
end

function methods:ToPacked() return (self.level << 28) | (self.x << 14) | self.z end

function methods:ToCoordFine(fromCentre)
  local offset = fromCentre and 256 or 0
  return newFine(self.level, vectors.vector3(self.x * 512 + offset, 0.0, self.z * 512 + offset))
end

local M = {}

function M.new(...)
  local n, a, b = select("#", ...), ...
  if n == 1 and kinds[a] == "CoordGrid" then return newCoord(a.level, a.x, a.z) end
  if n == 1 and kinds[a] == "CoordFine" then return fromCoordFine(a) end
  if n == 1 then return fromPacked(a) end
  if n == 2 and kinds[b] == "Vector3" then return fromFine(a, b) end
  if n == 3 or n == 5 then return fromSquare(...) end
  error(USAGE:format(n), 2)
end

function M.install(game)
  local api = { new = M.new, FromCoordFine = fromCoordFine }
  game.expose("CoordGrid", core.strict("CoordGrid", function(k) return api[k] end))
  game.expose("CoordFine", core.object("CoordFine table", { new = newFine }))
end

return M
