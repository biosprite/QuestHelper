-- LocStep: highlight a scenery object to interact with.
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local Distance = require("src/game/distance")
local Settings = require("src/core/settings")
local Shapes = require("src/render/shapes")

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
  local filter = {
    ---@param locEntity LocEntity
    func = function(locEntity)
      if locEntity.isHidden then return false end
      local id = locEntity.configID
      if self._isParent then id = locEntity.parentConfigID end

      if not self.locIdMap[id] then return false end
      if self.coords then return self:_onCoords(locEntity.coordGrid) end
      return true
    end,
  }

  -- coord's floor, otherwise the player's.
  filter.sameLevel = true

  if self.coord and self._maxRange then
    filter.range = self._maxRange
    filter.coordGrid = Coords.resolve(self.coord)
  else
    filter.range = self._maxDistance
    filter.coordGrid = Player.GetEntity().coordGrid
  end

  return LocList.Filter(filter)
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

---@param l LocEntity
local function locKey(l)
  -- using string.format instead of formatStr for the float options etc
  return string.format("%d:%.0f:%.0f:%.0f:%d", l.configID, l.position.x, l.position.y, l.position.z, l.coordGrid.level)
end

-- Possible fix for individual Loc Arrow placements
---@param l LocEntity
---@return CoordFine
---@protected
function LocStep:_arrowOver(l)
  local lvl = l.coordGrid.level
  local box = l.aabb
  if not box then return CoordFine.new(lvl, l.position.x, l.position.y, l.position.z) end

  local cx, cz = box.minX + box.width / 2, box.minZ + box.length / 2
  return CoordFine.new(lvl, cx, box.minY + box.height / 2, cz)
end

---@param overlay Overlay
---@protected
function LocStep:_renderLocs(overlay)
  if Settings.get("objectStyle") == "none" and not Settings.anyGuidance() then return end
  local locs = self:resolve()

  local arrowLoc
  if self._singleArrow then
    local playerCoord = Player.GetEntity().coordGrid
    local nearest
    for _, l in ipairs(locs) do
      if l.isValid then
        local d = Distance.squared(l.coordGrid, playerCoord)
        if not nearest or d < nearest then
          nearest, arrowLoc = d, l
        end
      end
    end
  end

  --- sort so we always chose the closest one to the given coord
  if not self._allowMultipleHighlights and not (self.coords and #self.coords > 1) then
    local coord = self.coord
    if Coords.isRegionPoint(coord) then coord = Coords.resolve(coord) end

    if not coord then
      if not Player.IsAvailable() then return end
      coord = Player.GetEntity().coordGrid
    end
    ---@cast coord CoordGrid
    local best = closestLoc(locs, coord)

    locs = { best }
  end

  -- iterate all the locs, for each we
  -- 1. check distance and show guidance if applicable
  -- 2. draw tiles if in screen
  -- 3. draw arrow above if on screen
  -- 4. if _rightClick is set, draw the right click icon
  for _, l in ipairs(locs) do
    if not l.isValid then goto continue end

    self._entityMarked = true
    local at = self:_arrowOver(l)
    local height = self:arrowHeight(at, l.aabb and l.aabb.maxY)
    self:_offerGuidanceTarget(l.coordGrid, at, nil, height)

    if not self._hideArrow and (not arrowLoc or l == arrowLoc) then
      overlay:markTarget(at, { arrowHeight = height, iconItem = self._locIcons and self._locIcons[l.configID] })
    end

    local key = locKey(l) -- unfortunately LocEntities don't have a uid
    local col = Settings.rgba("targetColour", overlay.boxAlpha * 100 / 255)
    local style = self:_inRenderDistance(l.coordGrid) and Settings.get("objectStyle") or "none"
    if style == "none" then goto continue end
    if style == "tile" then
      local corner = l.coordGrid:ToCoordFine(false)
      local groundY = World.GetGroundHeight(corner.level, corner.x, corner.z, HeightOffsetType.GROUND_DECOR)
      if groundY then
        corner.position = Vector3.new(corner.x, groundY, corner.z)
        self:_renderDynamicTiles(overlay, {
          { c = corner, id = key .. ":tile", w = l.width * Shapes.TILE_SIZE, l = l.length * Shapes.TILE_SIZE },
        }, true, "outline")
      end
      goto continue
    end

    if l.aabb then
      local p = CoordFine.new(l.coordGrid.level, l.aabb.minX - 2, l.aabb.minY - 2, l.aabb.minZ - 2)
      local w, h, d = l.aabb.width + 4, l.aabb.height + 4, l.aabb.length + 4
      height = h + 50

      self._boxInstances:update(
        key,
        formatStr("{}:{}:{}", w, h, d),
        Shapes.buildBox(w, h, d),
        p,
        col,
        { heightOffset = self._heightOffset }
      )
    else
      local p = CoordFine.new(l.coordGrid.level, l.position.x, l.position.y, l.position.z)
      local tileW, tileH = math.ceil(l.width / Shapes.TILE_SIZE), math.ceil(l.length / Shapes.TILE_SIZE)

      self._zoneEntities:update(
        key .. ":b",
        Shapes.buildTileEntityBorder(tileW, tileH),
        p,
        col,
        { drawDistFar = self._maxRenderDistance, lineWidth = 2 }
      )
      self._zoneEntities:update(
        key .. ":f",
        Shapes.buildTileEntityShape(tileW, tileH),
        p,
        0x00000060,
        { drawDistFar = self._maxRenderDistance }
      )
    end

    if self._rightClick then overlay:drawIconMarker(l.coordGrid, id.Sprite.ICON_TUTORIAL_DESKTOP_MOUSE_RIGHT, height) end
    ::continue::
  end
end

---@param overlay Overlay
---@protected
function LocStep:_renderContent(overlay)
  self:_renderLocs(overlay) -- First do locs to ensure entity_marked is set
  DetailedStep._renderContent(self, overlay)
end

return LocStep
