local RegionMap = require("src/game/regionmap")
local Settings = require("src/core/settings")
local Shapes = require("src/render/shapes")

local FINE = 512

-- 3D ground compass ring around the player (distances in fine units; 512 = 1 tile)
local RING_INNER = 285
local RING_OUTER = 320
local RING_SEGMENTS = 24
local CHEVRON_BACK = 340
local CHEVRON_NOTCH = 430
local CHEVRON_TIP = 620
local CHEVRON_HALF_W = 190
-- Quantize chevron heading to 1/240 turn (1.5 deg) so tiny jitter does not rebuild the mesh.
local CHEVRON_ANGLE_STEPS = 240
-- Fade the ring in linearly between 5 and 10 tiles away; hidden within 5 tiles.
local FADE_MIN = 5 * FINE
local FADE_MAX = 10 * FINE
-- Negative offset places the tile count behind the ring, opposite the chevron.
local LABEL_OFFSET = -(RING_OUTER + 130)
local LABEL_W, LABEL_H = 110, 14
-- Flush with the ground (0 overrides InstanceSet's default 78); ignoreDepth prevents clipping on slopes.
local COMPASS_OPTS = { heightOffset = 0, ignoreDepth = true }

-- Reused across frames so 3D compass navigation allocates no tables or closures per frame.
local navSource = { x = 0, y = 0, z = 0 }
local navChevron = { { x = 0, y = 0, z = 0, fwdX = 0, fwdZ = 0 } }
local lastEpoch, lastLevel, lastX, lastZ, lastY

local function buildNavRing() return Shapes.buildCompassRing(RING_INNER, RING_OUTER, RING_SEGMENTS) end
local function buildNavChevron() return Shapes.buildChevrons(navChevron, nil, CHEVRON_BACK, CHEVRON_NOTCH, CHEVRON_TIP, CHEVRON_HALF_W) end

---@param level integer
---@param pos Vector3
---@return number
local function groundHeight(level, pos)
  local x, z = pos.x, pos.z
  if lastY and lastEpoch == RegionMap.epoch and lastLevel == level and lastX == x and lastZ == z then return lastY end
  local h, available = World.GetGroundHeight(level, x, z, HeightOffsetType.GROUND_DECOR)
  if h and available ~= false then
    lastEpoch, lastLevel, lastX, lastZ, lastY = RegionMap.epoch, level, x, z, h
    return h
  end
  return pos.y or 0
end

---@param label ui.Text
---@param level integer
---@param from Vector3
---@return boolean placed
local function placeNavLabel(label, level, from)
  local dir = navChevron[1]
  local anchor = CoordFine.new(level, from.x + dir.fwdX * LABEL_OFFSET, from.z + dir.fwdZ * LABEL_OFFSET)
  local screen = ScreenConvert.CoordFineToScreen(anchor, 0)
  if not screen then return false end
  label:SetPos(screen.x - LABEL_W / 2, screen.y - LABEL_H / 2)
  return true
end

---@class CompassNav
---@field private _shapes InstanceSet
---@field private _active boolean
---@field private _labelShown boolean
local CompassNav = {
  FADE_MIN = FADE_MIN,
  LABEL_W = LABEL_W,
  LABEL_H = LABEL_H,
}
CompassNav.__index = CompassNav

---@param shapes InstanceSet
---@return CompassNav
function CompassNav.new(shapes) return setmetatable({ _shapes = shapes, _active = false, _labelShown = false }, CompassNav) end

function CompassNav:beginFrame()
  self._active = false
  self._labelShown = false
end

---@param navLabel ui.Text?
function CompassNav:clear(navLabel)
  self:beginFrame()
  lastY = nil
  if navLabel then navLabel.hidden = true end
end

---@param navLabel ui.Text?
function CompassNav:endFrame(navLabel)
  if navLabel and not self._labelShown then navLabel.hidden = true end
end

---Draw the 3D ground compass ring, directional chevron, and distance label behind the ring.
---@param level integer
---@param from Vector3
---@param ux number unit X direction toward target
---@param uz number unit Z direction toward target
---@param length number fine-unit distance to target
---@param tileDist integer Chebyshev tile distance to target
---@param pulse number
---@param navLabel ui.Text?
function CompassNav:draw(level, from, ux, uz, length, tileDist, pulse, navLabel)
  -- Linearly fade from 0 at 5 tiles to 1 at 10+ tiles.
  local distFade = math.max(0, math.min(1, (length - FADE_MIN) / (FADE_MAX - FADE_MIN)))
  local angleBucket = math.floor(math.atan(uz, ux) * (CHEVRON_ANGLE_STEPS / (2 * math.pi)) + 0.5) % CHEVRON_ANGLE_STEPS
  navChevron[1].fwdX, navChevron[1].fwdZ = ux, uz

  -- Flat horizontal 3D ground compass ring + directional chevron (never warps on slopes).
  -- Ring stays subtle (20-32% opacity); chevron is brighter (up to 72% opacity).
  navSource.x, navSource.y, navSource.z = from.x, groundHeight(level, from), from.z
  local ringAlpha = (0.20 + 0.12 * pulse) * distFade
  local chevAlpha = 0.72 * pulse * distFade

  self._shapes:update("nav-ring", "ring", buildNavRing, navSource, Settings.rgba("pointerColour", ringAlpha), COMPASS_OPTS)
  self._shapes:update("nav-chevron", angleBucket, buildNavChevron, navSource, Settings.rgba("pointerColour", chevAlpha), COMPASS_OPTS)
  self._active = true

  if not Settings.get("distance") or not navLabel or tileDist < 2 then return end
  if not placeNavLabel(navLabel, level, from) then return end

  local content = string.format("<col=%06X>%d tiles</col>", Settings.get("pointerColour") >> 8, tileDist)
  if navLabel.content ~= content then navLabel.content = content end
  navLabel.hidden = false
  self._labelShown = true
end

---Keep 3D ground compass locked to the player's live position on every render frame (Event.Draw).
---@param origin CoordGrid?
---@param inWorldmap boolean?
---@param navLabel ui.Text?
function CompassNav:sync(origin, inWorldmap, navLabel)
  if not self._active or inWorldmap or not Player.IsAvailable() then return end
  local p = Player.GetEntity()
  if not p then return end
  local from = p.position
  local level = p.coordGrid and p.coordGrid.level or (origin and origin.level) or 0
  local groundY = groundHeight(level, from)

  self._shapes:setTranslation("nav-ring", from.x, groundY, from.z)
  self._shapes:setTranslation("nav-chevron", from.x, groundY, from.z)

  if self._labelShown and navLabel then placeNavLabel(navLabel, level, from) end
end

return CompassNav
