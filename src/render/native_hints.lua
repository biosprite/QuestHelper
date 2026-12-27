local Settings = require("src/core/settings")
local Util = require("src/util")

---A hint on screen, and what it was added with
---@class NativeHint
---@field name string
---@field kind "Arrow"|"Polygon"
---@field accepted boolean
---@field npcUID integer?
---@field model integer?
---@field level integer?
---@field x number?
---@field y number?
---@field z number?
---@field marker MapMarker?
---@field fill integer?

---The map marker's polygons for one tile and zoom
---@class MapMarker
---@field coord CoordGrid
---@field level integer
---@field x integer
---@field z integer
---@field zoom number
---@field polygon integer[]
---@field facets { key: string, points: integer[] }[]

---@class NativeHints
---@field private _prefix string
---@field private _active table<string, NativeHint>
---@field private _used table<string, boolean>
---@field private _marker MapMarker?
---@field private _mapPulseTime number
local NativeHints = {}
NativeHints.__index = NativeHints

local nextID = 0
local ARROW_ID = 0 -- Yellow target chevron in the client's hint-arrow sprite set.
local MAP_MARKER_SIZE = 48
local MAP_FACETS = { 0xA6FFFFFF, 0x19C9DEFF, 0x78F4FFFF, 0x0597B5FF, 0x21BED7FF, 0x03627FFF, 0x48E8F4FF, 0x078EA7FF }

---@param colour integer
---@param brightness integer
---@return integer
local function pulseColour(colour, brightness)
  local r = math.floor(((colour >> 24) & 0xFF) * brightness / 255 + 0.5)
  local g = math.floor(((colour >> 16) & 0xFF) * brightness / 255 + 0.5)
  local b = math.floor(((colour >> 8) & 0xFF) * brightness / 255 + 0.5)
  return (r << 24) | (g << 16) | (b << 8) | 0xFF
end

---@return NativeHints
function NativeHints.new()
  nextID = nextID + 1
  return setmetatable({ _prefix = "questhelper:hints:" .. nextID .. ":", _active = {}, _used = {}, _mapPulseTime = 0 }, NativeHints)
end

---@param dt number?
---@return nil
function NativeHints:beginFrame(dt)
  Util.clear(self._used)
  self._mapPulseTime = (self._mapPulseTime + (dt or 0)) % 3
end

---@param key string
---@return nil
function NativeHints:_remove(key)
  local entry = self._active[key]
  if entry then
    ---@diagnostic disable-next-line: undefined-global
    if entry.accepted then HintList["Remove" .. entry.kind](entry.name) end
    self._active[key] = nil
  end
end

---@param kind "Arrow"|"Polygon"
---@param key string
---@param args table
---@return NativeHint
function NativeHints:_replace(kind, key, args)
  local entry = self._active[key] or { name = self._prefix .. key, kind = kind }
  self:_remove(key)
  self._used[key] = true
  args.name = entry.name
  ---@diagnostic disable-next-line: undefined-global
  entry.accepted = HintList["Add" .. kind](args) == true
  self._active[key] = entry
  return entry
end

-- reused for every hint
local arrowArgs, polygonArgs = {}, { drawOnWorldMap = true, drawOnMiniMap = false }

---Mark one route endpoint on the minimap without adding a world arrow.
---@param key string
---@param coord CoordGrid
---@return boolean
function NativeHints:minimapTile(key, coord)
  if not HintList.AddPolygon or not HintList.RemovePolygon then return false end
  local entry = self._active[key]
  if entry and entry.level == coord.level and entry.x == coord.x and entry.z == coord.z then
    self._used[key] = true
    return entry.accepted
  end
  entry = self:_replace("Polygon", key, {
    coordGrid = coord,
    polygon = { 0, 0, 1, 0, 1, 1, 0, 1 },
    fillRGBA = 0x19C9DEB0,
    outlineRGBA = 0xA6FFFFFF,
    drawOnMiniMap = true,
    drawOnWorldMap = false,
  })
  entry.level, entry.x, entry.z = coord.level, coord.x, coord.z
  return entry.accepted
end

---@param key string
---@param coord CoordFine
---@param npcUID integer?
---@param pointer boolean?
---@param height number? Target arrow height above terrain, in fine units. I'd say let's only do this if you have the full ingredients
---@return boolean
function NativeHints:arrow(key, coord, npcUID, pointer, height)
  if not HintList.AddArrow or not HintList.RemoveArrow then return false end

  local model = nil
  if pointer then
    model = id.Model and id.Model.YELLOW_HINT_ARROW_SMALL
    if type(model) ~= "number" or model < 0 then return false end
  end

  -- follows the npc, or stays on the spot
  local uid = (pointer or height == nil) and npcUID or nil
  local y = pointer and 0 or (height or 900)

  local entry = self._active[key]
  local same = entry ~= nil and entry.npcUID == uid and entry.model == model
  if same and not uid then same = entry.level == coord.level and entry.x == coord.x and entry.y == y and entry.z == coord.z end
  if same then
    self._used[key] = true
    return entry.accepted
  end

  arrowArgs.npcUID, arrowArgs.pointerModelID = uid, model
  arrowArgs.coordFine = not uid and CoordFine.new(coord.level, coord.x, y, coord.z) or nil
  arrowArgs.arrowID = not model and ARROW_ID or nil
  entry = self:_replace("Arrow", key, arrowArgs)
  entry.npcUID, entry.model = uid, model
  entry.level, entry.x, entry.y, entry.z = coord.level, coord.x, y, coord.z
  return entry.accepted
end

---@param key string
---@param coord CoordGrid
---@param zoom number
---@return MapMarker
local function newMarker(key, coord, zoom)
  -- The 37% label represents 37.5%; polygons use whole tile offsets.
  local pixelsPerTile = zoom == 37 and 1.5 or zoom / 25
  local outer = math.max(1, math.floor(MAP_MARKER_SIZE / 2 / pixelsPerTile + 0.5))
  local inner = math.max(1, math.floor(8 / pixelsPerTile + 0.5))
  local polygon = { -outer, outer, 0, inner, outer, outer, inner, 0, outer, -outer, 0, -inner, -outer, -outer, -inner, 0 }
  local facets = {}
  for i = 1, #MAP_FACETS do
    local j = i % #MAP_FACETS + 1
    facets[i] = {
      key = key .. ":facet:" .. i,
      points = { 0, 0, polygon[i * 2 - 1], polygon[i * 2], polygon[j * 2 - 1], polygon[j * 2] },
    }
  end
  return { coord = coord, level = coord.level, x = coord.x, z = coord.z, zoom = zoom, polygon = polygon, facets = facets }
end

---@param key string
---@param marker MapMarker
---@param points integer[]
---@param fill integer
---@param outline integer?
---@return boolean
---@private
function NativeHints:_polygon(key, marker, points, fill, outline)
  local entry = self._active[key]
  if entry and entry.marker == marker and entry.fill == fill then
    self._used[key] = true
    return entry.accepted
  end
  polygonArgs.coordGrid, polygonArgs.polygon = marker.coord, points
  polygonArgs.fillRGBA, polygonArgs.outlineRGBA = fill, outline
  entry = self:_replace("Polygon", key, polygonArgs)
  entry.marker, entry.fill = marker, fill
  return entry.accepted
end

local zoomVar ---@type VarType?

---@param key string
---@param coord CoordGrid
---@param mapOpen boolean? the marker pulses while it can be seen
---@return boolean
function NativeHints:worldMapTarget(key, coord, mapOpen)
  ---@diagnostic disable-next-line: undefined-global
  if not HintList.AddPolygon or not HintList.RemovePolygon then return false end
  zoomVar = zoomVar or (var and var.VarClient and var.VarClient.WORLDMAP_ZOOM)
  local zoom = zoomVar and zoomVar.value
  if type(zoom) ~= "number" or zoom <= 0 then return false end

  local marker = self._marker
  if not marker or marker.zoom ~= zoom or marker.level ~= coord.level or marker.x ~= coord.x or marker.z ~= coord.z then
    marker = newMarker(key, coord, zoom)
    self._marker = marker
  end

  if not self:_polygon(key, marker, marker.polygon, 0x00000000, 0x00343FFF) then return false end
  local brightness = 255
  if mapOpen and Settings.get("pulse") then
    local phase = math.floor(self._mapPulseTime * 20) / 60
    brightness = math.floor(204 + 51 * math.cos(phase * math.pi * 2) + 0.5)
  end
  for i, colour in ipairs(MAP_FACETS) do
    local facet = marker.facets[i]
    self:_polygon(facet.key, marker, facet.points, pulseColour(colour, brightness))
  end
  return true
end

---@return nil
function NativeHints:endFrame()
  for key in pairs(self._active) do
    if not self._used[key] then self:_remove(key) end
  end
end

---@return nil
function NativeHints:clear()
  for key in pairs(self._active) do
    self:_remove(key)
  end
  self._used = {}
end

return NativeHints
