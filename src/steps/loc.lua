-- LocStep: highlight a scenery object to interact with.
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local Distance = require("src/game/distance")
local Nearby = require("src/game/nearby")
local Settings = require("src/core/settings")
local Shapes = require("src/render/shapes")

local LIVE = {} ---@type LocEntity[]
local PARENT = { parent = true }

---A loc as last seen, never the entity
---@class SeenLoc
---@field id integer
---@field key string
---@field grid CoordGrid
---@field at CoordFine where its arrow points
---@field height number the arrow's
---@field corner CoordFine its box's, its own position without one
---@field sig string? its box's size, nil without one
---@field shape (ShapeData|string)?
---@field boxHeight number?
---@field width integer
---@field length integer
---@field tiles table[]? its ground tile, made when first drawn

---@class LocStep: DetailedStep
---@field locIdMap table<integer, boolean> the loc ids this step highlights
---@field coords CoordGrid[]?
---@field private _allowMultipleHighlights boolean
---@field private _singleArrow boolean?
---@field private _maxDistance integer
---@field private _maxRange integer?
---@field private _aabb AABB?
---@field private _isParent boolean?
---@field private _heightOffset integer?
---@field private _rightClick boolean?
---@field private _locIcons table<integer, integer|MarkerIcon|(integer|MarkerIcon)[]>?
---@field private _seen SeenLoc[]? the locs last found
---@field private _arrowElsewhere boolean? another matching loc is nearer the player than the one lit
---@field private _ids integer[]? locIdMap's keys
---@field private _idsOf table<integer, boolean>? the map _ids was made from
local LocStep = setmetatable({}, DetailedStep)
LocStep.__index = LocStep

---@generic T
---@param self T
---@param helper Helper
---@param locIds integer | integer[]
---@param coord StepCoord?
---@param text string?
---@return T
function LocStep:new(helper, text, locIds, coord, ...)
  local s = DetailedStep.new(self, helper, text or "", coord, ...)
  s._entityDestination = true
  locIds = type(locIds) == "table" and locIds or { locIds }
  s._allowMultipleHighlights = s.coord == nil
  s._singleArrow = true
  s._maxDistance = 35
  s.locIdMap = {}

  for _, loc in ipairs(locIds) do
    s.locIdMap[loc] = true
  end

  return s
end

function LocStep:parent(helper, text, locIds, coord, ...)
  local s = LocStep:new(helper, text, locIds, coord, ...)
  s._isParent = true
  return s
end

---Whether every matching loc is highlighted. Defaults to true for a step with no coord, and to
---false for one with a coord: only the loc nearest it is, unless addCoords lists several tiles.
---@param v boolean?
function LocStep:allowMultipleHighlights(v)
  self._allowMultipleHighlights = not (v == false)
  return self
end

---@param v boolean?
---@return LocStep self
function LocStep:singleArrow(v)
  self._singleArrow = v ~= false
  return self
end

---Objects highlighted along with the step's own
---@param ... integer
---@return LocStep
function LocStep:addAlternateObjects(...)
  DetailedStep.addAlternateObjects(self, ...)
  for _, loc in ipairs({ ... }) do
    self.locIdMap[loc] = true
  end
  self._idsOf = nil
  return self
end

---@param locIds integer|integer[]
---@param itemIds integer|MarkerIcon|(integer|MarkerIcon)[] item ids, or { sprite = id.Sprite.* }
---@return LocStep
function LocStep:addLocIcon(locIds, itemIds)
  self._locIcons = self._locIcons or {}
  for _, locId in ipairs(type(locIds) == "table" and locIds or { locIds }) do
    self._locIcons[locId] = itemIds
  end
  return self
end

---@generic T: LocStep
---@param self T
---@param i integer
---@return T
function LocStep:setHeightOffset(i)
  self._heightOffset = i
  return self
end

---Set the distance from your current player
---@generic T: LocStep
---@param self T
---@param d integer
---@return T
function LocStep:setMaxDistance(d)
  self._maxDistance = d
  return self
end

---Set the distance from the coord
---@generic T: LocStep
---@param self T
---@param r integer
---@return T
function LocStep:setMaxRange(r)
  self._maxRange = r
  return self
end

---@generic T: LocStep
---@param self T
---@param v boolean?
---@return T
function LocStep:setRightClick(v)
  self._rightClick = v ~= false
  return self
end

---Add coordinates on which the locs must be. This is an OR operation
---@param coords CoordGrid|CoordGrid[]
---@return LocStep self
function LocStep:addCoords(coords)
  self.coords = coords[1] and coords or { coords }
  return self
end

---Square tile range on one floor
---@param c CoordGrid
---@param at CoordGrid
---@param range integer
---@return boolean
local function inRange(c, at, range) return c.level == at.level and math.abs(c.x - at.x) <= range and math.abs(c.z - at.z) <= range end

---@param ec CoordGrid
---@return boolean
---@private
function LocStep:_onCoords(ec)
  for _, c in ipairs(self.coords) do
    local rc = Coords.resolve(c) or c
    if rc.level == ec.level and rc.x == ec.x and rc.z == ec.z then return true end
  end
  return false
end

---@protected
function LocStep:resolve()
  if not Player.IsAvailable() then return {} end
  -- coord's floor, otherwise the player's.
  local maxRange, at, range = self._maxRange, nil, self._maxDistance
  if self.coord and maxRange then
    at, range = Coords.resolve(self.coord), maxRange
  else
    at = Player.GetEntity().coordGrid
  end

  local found = {}
  for _, l in ipairs(Nearby.liveLocs(self:_locIds(), self._isParent and PARENT or nil, LIVE)) do
    local c = l.coordGrid
    if (not at or inRange(c, at, range)) and (not self.coords or self:_onCoords(c)) then found[#found + 1] = l end
  end
  return found
end

---locIdMap's ids as a list
---@return integer[]
---@private
function LocStep:_locIds()
  if self._idsOf ~= self.locIdMap then
    local ids = {}
    for locId in pairs(self.locIdMap) do
      ids[#ids + 1] = locId
    end
    table.sort(ids)
    self._ids, self._idsOf = ids, self.locIdMap
  end
  return self._ids
end

---Bit better than sorting
---@param list LocEntity[]
---@param coord CoordGrid
local function closestLoc(list, coord)
  local best, bestI = math.huge, nil
  for i = 1, #list do
    local v = list[i]
    if not v.isValid then goto continue end
    local dist = Distance.octile(v.coordGrid, coord)
    if dist < best then
      best = dist
      bestI = i
    end

    ::continue::
  end

  return list[bestI]
end

---@return CoordGrid?
function LocStep:minimapTarget()
  local locs = self:resolve()
  if locs[1] then return locs[1].coordGrid end
  return self:resolvedCoord()
end

---@param configId integer
---@param pos Vector3
---@param level integer
local function locKey(configId, pos, level)
  -- using string.format instead of formatStr for the float options etc
  return string.format("%d:%.0f:%.0f:%.0f:%d", configId, pos.x, pos.y, pos.z, level)
end

local boxOpts = {}

-- Possible fix for individual Loc Arrow placements
---@param lvl integer
---@param pos Vector3
---@param box AABB?
---@return CoordFine
local function arrowOver(lvl, pos, box)
  if not box then return CoordFine.new(lvl, pos.x, pos.y, pos.z) end

  local cx, cz = box.minX + box.width / 2, box.minZ + box.length / 2
  return CoordFine.new(lvl, cx, box.minY + box.height / 2, cz)
end

---@param l LocEntity
---@return SeenLoc
---@private
function LocStep:_see(l)
  ---@diagnostic disable-next-line: undefined-field
  local grid, pos, box = l.coordGrid, l.position, l.aabb
  local level = grid.level
  local at = arrowOver(level, pos, box)
  local seen = { ---@type SeenLoc
    id = l.configID,
    key = locKey(l.configID, pos, level), -- unfortunately LocEntities don't have a uid
    grid = Coords.worldPoint(grid.x, grid.z, level),
    at = at,
    height = self:arrowHeight(at, box and box.maxY),
    corner = CoordFine.new(level, pos.x, pos.y, pos.z),
    width = l.width,
    length = l.length,
  }
  if box then
    local w, h, d = box.width + 4, box.height + 4, box.length + 4
    seen.corner = CoordFine.new(level, box.minX - 2, box.minY - 2, box.minZ - 2)
    seen.sig, seen.shape, seen.boxHeight = formatStr("{}:{}:{}", w, h, d), Shapes.buildBox(w, h, d), h
  end
  return seen
end

---Whether another loc wins the single arrow
---@param best LocEntity
---@param locs LocEntity[]
---@return boolean
---@private
function LocStep:_nearerThan(best, locs)
  local here = self._singleArrow and self:_playerTile()
  if not here then return false end
  local nearest, winner
  for _, l in ipairs(locs) do
    local d = l.isValid and Distance.squared(l.coordGrid, here)
    if d and (not nearest or d < nearest) then
      nearest, winner = d, l
    end
  end
  return winner ~= best
end

---Finds the locs again
---@return SeenLoc[]
---@private
function LocStep:_look()
  local locs = self:resolve()
  self._arrowElsewhere = false

  --- sort so we always chose the closest one to the given coord
  if not self._allowMultipleHighlights and not (self.coords and #self.coords > 1) then
    local coord = self.coord
    if Coords.isRegionPoint(coord) then coord = Coords.resolve(coord) end

    coord = coord or self:_playerTile()
    if not coord then return {} end
    ---@cast coord CoordGrid
    local best = closestLoc(locs, coord)
    self._arrowElsewhere = best ~= nil and self:_nearerThan(best, locs)
    locs = { best }
  end

  local seen = {}
  for _, l in ipairs(locs) do
    if l.isValid then seen[#seen + 1] = self:_see(l) end
  end
  return seen
end

---The one the arrow goes to, nil for all
---@param seen SeenLoc[]
---@return SeenLoc?
---@private
function LocStep:_arrowLoc(seen)
  local here = self._singleArrow and self:_playerTile()
  if not here then return nil end
  local best, nearest
  for _, l in ipairs(seen) do
    local d = Distance.squared(l.grid, here)
    if not nearest or d < nearest then
      nearest, best = d, l
    end
  end
  return best
end

---A loc's ground tile
---@param l SeenLoc
---@return table[]
local function locTiles(l)
  local x, z = l.grid.x * Shapes.TILE_SIZE, l.grid.z * Shapes.TILE_SIZE
  local height = World.GetGroundHeight(l.grid.level, x, z, HeightOffsetType.GROUND_DECOR)
  if not height then return {} end
  local c = { level = l.grid.level, x = x, y = height, z = z }
  return { { c = c, id = l.key .. ":tile", w = l.width * Shapes.TILE_SIZE, l = l.length * Shapes.TILE_SIZE } }
end

---@param overlay Overlay
---@protected
function LocStep:_renderLocs(overlay)
  if Settings.get("objectStyle") == "none" and not Settings.anyGuidance() then return end
  local seen = self._seen
  if self._looking ~= false or not seen then
    seen = self:_look()
    self._seen = seen
  end
  local arrowLoc = self:_arrowLoc(seen)
  local col = Settings.rgba("targetColour", overlay.boxAlpha * 100 / 255)

  -- for each of the locs we
  -- 1. check distance and show guidance if applicable
  -- 2. draw tiles if in screen
  -- 3. draw arrow above if on screen
  -- 4. if _rightClick is set, draw the right click icon
  for _, l in ipairs(seen) do
    self._entityMarked = true
    local height = l.height
    self:_offerGuidanceTarget(l.grid, l.at, nil, height)

    if not self._hideArrow and not self._arrowElsewhere and (not arrowLoc or l == arrowLoc) then
      self:_markTarget(overlay, l.at, height, nil, self._locIcons and self._locIcons[l.id])
    end

    local style = self:_inRenderDistance(l.grid) and Settings.get("objectStyle") or "none"
    if style == "none" then goto continue end
    if style == "tile" then
      l.tiles = l.tiles or locTiles(l)
      self:_renderDynamicTiles(overlay, l.tiles, true, "outline")
      goto continue
    end

    if l.shape then
      height = l.boxHeight + 50
      boxOpts.heightOffset = self._heightOffset
      self._boxInstances:update(l.key, l.sig, l.shape, l.corner, col, boxOpts)
    else
      local tileW, tileH = math.ceil(l.width / Shapes.TILE_SIZE), math.ceil(l.length / Shapes.TILE_SIZE)

      self._zoneEntities:update(
        l.key .. ":b",
        Shapes.buildTileEntityBorder(tileW, tileH),
        l.corner,
        col,
        { drawDistFar = self._maxRenderDistance, lineWidth = 2 }
      )
      self._zoneEntities:update(
        l.key .. ":f",
        Shapes.buildTileEntityShape(tileW, tileH),
        l.corner,
        0x00000060,
        { drawDistFar = self._maxRenderDistance }
      )
    end

    if self._rightClick then overlay:drawIconMarker(l.grid, id.Sprite.ICON_TUTORIAL_DESKTOP_MOUSE_RIGHT, height) end
    ::continue::
  end
end

---@return nil
function LocStep:shutDown()
  DetailedStep.shutDown(self)
  self._seen = nil
end

---@param overlay Overlay
---@protected
function LocStep:_renderContent(overlay)
  self:_renderLocs(overlay) -- First do locs to ensure entity_marked is set
  DetailedStep._renderContent(self, overlay)
end

return LocStep
