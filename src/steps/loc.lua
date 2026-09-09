-- LocStep: highlight a scenery object to interact with.
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local RegionMap = require("src/game/regionmap")
local Shapes = require("src/render/shapes")

---@class LocStep: DetailedStep
---@field locIdMap integer[]
---@field coords CoordGrid[]?
---@field private _allowMultipleHighlights boolean
---@field private _maxDistance integer
---@field private _maxRange integer?
---@field private _aabb AABB?
---@field private _heightOffset integer?
---@field private _hideArrow boolean?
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
  locIds = type(locIds) == "table" and locIds or { locIds }
  s._allowMultipleHighlights = true
  s._maxDistance = 35
  s.locIdMap = {}

  for _, loc in ipairs(locIds) do
    s.locIdMap[loc] = true
  end

  return s
end

---Whether multiple locs can be highlighted. Defaults to true.
---@param v boolean?
function LocStep:allowMultipleHighlights(v)
  self._allowMultipleHighlights = not (v == false)
  return self
end

function LocStep:hideArrow(v)
  self._hideArrow = v ~= false
  return self
end

---@param i integer
---@return LocStep self
function LocStep:setHeightOffset(i)
  self._heightOffset = i
  return self
end

---Set the distance from your current player
---@param d integer
function LocStep:setMaxDistance(d)
  self._maxDistance = d
  return self
end

---Set the distance from the coord
---@param r integer
---@return LocStep self
function LocStep:setMaxRange(r)
  self._maxRange = r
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

---TODO: ultimately we always want to filter by distance but atm this doesn't work with regions
---@protected
function LocStep:resolve()
  if not Player.IsAvailable() then return {} end
  local filter = {
    func = function(locEntity)
      if locEntity.isHidden then return false end
      if not self.locIdMap[locEntity.configID] then return false end
      if self.coords then return self:_onCoords(locEntity.coordGrid) end
      return true
    end,
  }

  -- if not RegionMap.isRegion() then
  if self.coord and self._maxRange then
    filter.range = self._maxRange
    filter.coordGrid = Coords.resolve(self.coord)
  else
    filter.range = self._maxDistance
    filter.coordGrid = Player.GetEntity().coordGrid
  end
  -- end

  return LocList.Filter(filter)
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

---@param overlay Overlay
---@protected
function LocStep:_renderLocs(overlay)
  local locs = self:resolve()

  if not self._hideArrow then
    local lvl, minX, minY, minZ, maxX, maxY, maxZ
    for _, l in ipairs(locs) do
      if l.isValid and l.aabb then
        lvl = lvl or l.coordGrid.level
        local aX, aY, aZ = l.aabb.minX, l.aabb.minY, l.aabb.minZ
        local bX, bY, bZ = aX + l.aabb.width, aY + l.aabb.height, aZ + l.aabb.length
        minX = minX and math.min(minX, aX) or aX
        minY = minY and math.min(minY, aY) or aY
        minZ = minZ and math.min(minZ, aZ) or aZ
        maxX = maxX and math.max(maxX, bX) or bX
        maxY = maxY and math.max(maxY, bY) or bY
        maxZ = maxZ and math.max(maxZ, bZ) or bZ
      end
    end

    if minX then
      self._entityMarked = true
      local groundY = World.GetGroundHeight(lvl, (minX + maxX) / 2, (minZ + maxZ) / 2, HeightOffsetType.GROUND_DECOR) or minY
      overlay:markTarget(
        CoordFine.new(lvl, (minX + maxX) / 2, (minY + maxY) / 2, (minZ + maxZ) / 2),
        -- match how the box is placed: minY - 2, the instance's 78 lift, then half of height + 4
        { iconHeight = (minY - groundY) - 2 + 78 + (maxY - minY + 4) / 2 }
      )
    end
  end

  for i, l in ipairs(locs) do
    if not l.isValid then goto continue end
    if i > 1 and not self._allowMultipleHighlights then return end

    if not self._entityMarked then
      self._entityMarked = true
      if not self._hideArrow then overlay:markTarget(CoordFine.new(l.coordGrid.level, l.position.x, l.position.y, l.position.z)) end
    end

    local key = locKey(l) -- unfortunately LocEntities don't have a uid
    local col = 0x00FFFF00 | math.floor(overlay.boxAlpha * 120) -- not 255 as we want a bit lower opacity

    if l.aabb then
      local p = CoordFine.new(l.coordGrid.level, l.aabb.minX - 2, l.aabb.minY - 2, l.aabb.minZ - 2)
      local w, h, d = l.aabb.width + 4, l.aabb.height + 4, l.aabb.length + 4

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
