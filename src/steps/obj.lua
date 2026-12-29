local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local Distance = require("src/game/distance")
local Nearby = require("src/game/nearby")
local Settings = require("src/core/settings")
local Shapes = require("src/render/shapes")
local Util = require("src/util")

local NONE = {}
local LIVE = {} ---@type ObjStackEntity[]

---A pile as last seen, never the entity
---@class SeenObj
---@field grid CoordGrid
---@field key string
---@field at CoordFine where its arrow points
---@field height number the arrow's
---@field corner CoordFine? its box's, nil without one
---@field sig string? its box's size
---@field shape (ShapeData|string)?
---@field tiles table[]? its ground tile, made when first drawn

-- ObjStep: highlight an object on the ground
---@class ObjStep: DetailedStep
---@field private _objectProvider (fun(): ObjStackEntity[])?
---@field private _objIds integer[]
---@field private _maxDistance integer
---@field private _allowMultiple boolean
---@field private _seen SeenObj[]? the piles last found
---@field private _tiles table[] refilled each frame
local ObjStep = setmetatable({}, DetailedStep)
ObjStep.__index = ObjStep

---@generic T: ObjStep
---@param self T
---@param helper Helper
---@param text string
---@param objIds integer | integer[]
---@param coord CoordGrid?
---@param ... Requirement[]
---@return T
function ObjStep:new(helper, text, objIds, coord, ...)
  local s = DetailedStep.new(self, helper, text or "", coord, ...)
  s._entityDestination = true
  objIds = type(objIds) == "table" and objIds or { objIds }

  s._objIds = objIds
  s._maxDistance = 35
  s._allowMultiple = false
  s._tiles = {}

  return s
end

---Supply room-scoped live piles; entities are consumed only during the current lookup.
---@param provider fun(): ObjStackEntity[]
---@return ObjStep self
function ObjStep:setObjectProvider(provider)
  self._objectProvider = provider
  self._seen = nil
  return self
end

---Live piles for this step. Do not retain entities between frames.
---@return ObjStackEntity[]
function ObjStep:findObjects()
  if self._objectProvider then return self._objectProvider() end
  return Nearby.livePiles(self._objIds, LIVE)
end

---@param d integer
---@return ObjStep self
function ObjStep:setMaxDistance(d)
  self._maxDistance = d
  return self
end

---@param v boolean?
---@return ObjStep
function ObjStep:setForceArrow(v)
  self._forceArrow = v ~= false
  return self
end

---@param v boolean?
---@return ObjStep
function ObjStep:setAllowMultiple(v)
  self._allowMultiple = v ~= false
  return self
end

---@param grid CoordGrid
---@return string
local function objKey(grid) return formatStr("{}:{}:{}", grid.level, grid.x, grid.z) end

---@param o ObjStackEntity
---@param grid CoordGrid
---@param key string
---@return SeenObj
---@private
function ObjStep:_see(o, grid, key)
  local box, level = o.aabb, grid.level
  local at = grid:ToCoordFine(true)
  local seen = { ---@type SeenObj
    grid = Coords.worldPoint(grid.x, grid.z, level),
    key = key,
    at = at,
    height = self:arrowHeight(at, box and box.maxY),
  }
  if box then
    local w, h, d = box.width + 4, box.height + 4, box.length + 4
    seen.corner = CoordFine.new(level, box.minX - 2, box.minY - 2, box.minZ - 2)
    seen.sig, seen.shape = formatStr("{}:{}:{}", w, h, d), Shapes.buildBox(w, h, d)
  end
  return seen
end

---Finds the piles again, nearest first
---@return SeenObj[]
---@private
function ObjStep:_look()
  local here = Player.IsAvailable() and Player.GetEntity().coordGrid or nil
  local seen, onTile = {}, {}
  for _, o in ipairs(self:findObjects()) do
    local grid = o.coordGrid
    local key = objKey(grid)
    local near = not here or (grid.level == here.level and Distance.chebyshev(grid, here) <= self._maxDistance)
    if near and not onTile[key] then
      onTile[key] = true
      seen[#seen + 1] = self:_see(o, grid, key)
    end
  end
  if here then table.sort(seen, function(a, b) return Distance.chebyshev(a.grid, here) < Distance.chebyshev(b.grid, here) end) end
  return seen
end

---A pile's ground tile
---@param o SeenObj
---@return table[]
local function objTiles(o)
  local x, z = o.grid.x * Shapes.TILE_SIZE, o.grid.z * Shapes.TILE_SIZE
  local height = World.GetGroundHeight(o.grid.level, x, z, HeightOffsetType.GROUND_DECOR)
  if not height then return {} end
  return { { c = { level = o.grid.level, x = x, y = height, z = z }, id = "obj:" .. o.key, w = Shapes.TILE_SIZE, l = Shapes.TILE_SIZE } }
end

---@param overlay Overlay
---@return nil
function ObjStep:_renderContent(overlay)
  local seen = NONE ---@type SeenObj[]
  if overlay.showGroundItems ~= false then
    local last = self._seen
    if not last or self._looking ~= false then
      last = self:_look()
      self._seen = last
    end
    seen = last
  end
  self._groundItem = seen[1]
  local col = Settings.rgba("groundColour", overlay.boxAlpha * 100 / 255)
  local style = Settings.get("groundStyle")
  local tiles, n = self._tiles, 0

  for _, o in ipairs(seen) do
    local near = self:_inRenderDistance(o.grid)
    if near and style == "box" and o.shape then self._boxInstances:update(o.key, o.sig, o.shape, o.corner, col) end

    if near and (style == "tile" or (style == "box" and overlay.showTiles ~= false and Settings.get("tiles"))) then
      o.tiles = o.tiles or objTiles(o)
      for _, tile in ipairs(o.tiles) do
        n = n + 1
        tiles[n] = tile
      end
    end
    if not self._forceArrow then
      self:_offerGuidanceTarget(o.grid, o.at, nil, o.height)
      if not self._hideArrow then self:_markTarget(overlay, o.at, o.height) end
      self._entityMarked = true
    end
    if not self._allowMultiple then break end
  end

  Util.trim(tiles, n)
  self:_renderDynamicTiles(overlay, tiles, true, style == "tile" and "outline" or "filled", "groundColour")
  DetailedStep._renderContent(self, overlay)
end

---@return nil
function ObjStep:shutDown()
  DetailedStep.shutDown(self)
  self._seen = nil
end

return ObjStep
