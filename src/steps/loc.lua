-- LocStep: highlight a scenery object to interact with.
local DetailedStep = require("src/steps/detailed")
local Shapes = require("src/render/shapes")

---@class LocStep: DetailedStep
---@field locIdMap integer[]
---@field private _allowMultipleHighlights boolean
---@field private _maxDistance integer
---@field private _aabb AABB?
local LocStep = setmetatable({}, DetailedStep)
LocStep.__index = LocStep

---@generic T
---@param self T
---@param helper Helper
---@param locIds integer | integer[]
---@param coord CoordGrid?
---@param text string?
---@return T
function LocStep:new(helper, text, locIds, coord, ...)
  local s = DetailedStep.new(self, helper, text or "", coord, ...)
  locIds = type(locIds) == "table" and locIds or { locIds }
  s._allowMultipleHighlights = true
  s._maxDistance = 100
  s.locIdMap = {}

  for _, loc in ipairs(locIds) do
    s.locIdMap[loc] = true
  end

  return s
end

---Whether multiple locs can be highlighted. Defaults to true.
---@param v boolean?
function LocStep:allowMultipleHighlights(v) self._allowMultipleHighlights = not (v == false) end

---@param d integer
function LocStep:setMaxDistance(d) self._maxDistance = d end

---@private
function LocStep:resolve()
  if not Player.IsAvailable() then return {} end

  return LocList.Filter({
    range = self._maxDistance,
    coordGrid = Player.GetEntity().coordGrid,
    func = function(locEntity)
      if locEntity.isHidden then return false end
      if self.locIdMap[locEntity.configID] then return true end
      return false
    end,
  })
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
  for _, l in ipairs(locs) do
    if not l.isValid then goto continue end
    local key = locKey(l) -- unfortunately LocEntities don't have a uid
    local col = 0x00FFFF00 | math.floor(overlay.boxAlpha * 120) -- not 255 as we want a bit lower opacity

    if l.aabb then
      self._entityMarked = true

      local p = CoordFine.new(l.coordGrid.level, l.position.x - 1, l.position.y - 1, l.position.z - 1)
      p.position = p.position - Vector3.new(l.aabb.width / 2, 0, l.aabb.length / 2)
      local w, h, d = l.aabb.width + 2, l.aabb.height + 2, l.aabb.length + 2

      self._boxInstances:update(key, "constant", Shapes.buildBox(w, h, d), p, col)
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
  DetailedStep._renderContent(self, overlay)
  self:_renderLocs(overlay)
end

return LocStep
