local Settings = require("src/core/settings")

---@class NativeHints
---@field private _prefix string
---@field private _active table<string, table>
---@field private _used table<string, boolean>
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
  self._used = {}
  self._mapPulseTime = (self._mapPulseTime + (dt or 0)) % 3
end

---@param key string
---@return nil
function NativeHints:_remove(key)
  local entry = self._active[key]
  if entry then
    if entry.accepted then HintList["Remove" .. entry.kind](self._prefix .. key) end
    self._active[key] = nil
  end
end

---@param kind "Arrow"|"Trail"|"Polygon"
---@param key string
---@param signature string
---@param args table
---@return boolean
function NativeHints:_update(kind, key, signature, args)
  if not HintList["Add" .. kind] or not HintList["Remove" .. kind] then return false end
  self._used[key] = true
  local entry = self._active[key]
  if entry and entry.signature == signature then return entry.accepted end
  self:_remove(key)
  args.name = self._prefix .. key
  local accepted = HintList["Add" .. kind](args) == true
  self._active[key] = { kind = kind, signature = signature, accepted = accepted }
  return accepted
end

---@param coord CoordFine
---@return string
local function coordKey(coord) return table.concat({ coord.level, coord.x, coord.y, coord.z }, ":") end

---@param key string
---@param coord CoordFine
---@param npcUID integer?
---@param pointer boolean?
---@param height number? Target arrow height above terrain, in fine units. I'd say let's only do this if you have the full ingredients
---@return boolean
function NativeHints:arrow(key, coord, npcUID, pointer, height)
  if not HintList.AddArrow or not HintList.RemoveArrow then return false end

  local trackNPC = npcUID and (pointer or height == nil)
  local at = not trackNPC and CoordFine.new(coord.level, coord.x, pointer and 0 or (height or 900), coord.z)
  local args = trackNPC and { npcUID = npcUID } or { coordFine = at }

  local signature
  if not trackNPC then
    ---@cast at CoordFine
    signature = coordKey(at)
  else
    signature = "npc:" .. npcUID
  end

  if pointer then
    local model = id.Model and id.Model.YELLOW_HINT_ARROW_SMALL
    if type(model) ~= "number" or model < 0 then return false end
    args.pointerModelID = model
    signature = signature .. ":pointer:" .. model
  else
    args.arrowID = ARROW_ID
  end
  return self:_update("Arrow", key, signature, args)
end

---@param key string
---@param coords CoordGrid[]
---@return boolean
function NativeHints:trail(key, coords)
  local model = id.Model and id.Model.YELLOW_HINT_PATH
  if type(model) ~= "number" or model < 0 or #coords < 2 then return false end
  local signature = { tostring(model) }
  for _, coord in ipairs(coords) do
    signature[#signature + 1] = table.concat({ coord.level, coord.x, coord.z }, ":")
  end
  return self:_update("Trail", key, table.concat(signature, ";"), {
    level = coords[1].level,
    route = coords,
    modelID = model,
  })
end

---@param key string
---@param coord CoordGrid
---@return boolean
function NativeHints:worldMapTarget(key, coord)
  local zoomVar = var and var.VarClient and var.VarClient.WORLDMAP_ZOOM
  local zoom = zoomVar and zoomVar.value
  if type(zoom) ~= "number" or zoom <= 0 then return false end
  -- The 37% label represents 37.5%; polygons use whole tile offsets.
  local pixelsPerTile = zoom == 37 and 1.5 or zoom / 25
  local outer = math.max(1, math.floor(MAP_MARKER_SIZE / 2 / pixelsPerTile + 0.5))
  local inner = math.max(1, math.floor(8 / pixelsPerTile + 0.5))
  local polygon = { -outer, outer, 0, inner, outer, outer, inner, 0, outer, -outer, 0, -inner, -outer, -outer, -inner, 0 }
  local signature = table.concat({ coord.level, coord.x, coord.z, outer, inner }, ":")
  ---@param suffix string
  ---@param points integer[]
  ---@param fill integer
  ---@param outline integer?
  ---@return boolean
  local function drawPolygon(suffix, points, fill, outline)
    return self:_update("Polygon", key .. suffix, signature .. ":" .. fill, {
      coordGrid = coord,
      polygon = points,
      drawOnWorldMap = true,
      drawOnMiniMap = false,
      fillRGBA = fill,
      outlineRGBA = outline,
    })
  end

  if not drawPolygon("", polygon, 0x00000000, 0x00343FFF) then return false end
  local phase = math.floor(self._mapPulseTime * 20) / 60
  local brightness = Settings.get("pulse") and math.floor(204 + 51 * math.cos(phase * math.pi * 2) + 0.5) or 255
  for i, colour in ipairs(MAP_FACETS) do
    local j = i % #MAP_FACETS + 1
    local triangle = { 0, 0, polygon[i * 2 - 1], polygon[i * 2], polygon[j * 2 - 1], polygon[j * 2] }
    drawPolygon(":facet:" .. i, triangle, pulseColour(colour, brightness))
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
