-- DetailedQuestStep: a step with a world location to highlight.
local Coords = require("src/coords")
local EntitySet = require("src/render/entity_set")
local InstanceSet = require("src/render/instance_set")
local ItemRequirement = require("src/requirements/item")
local Shapes = require("src/render/shapes")
local Step = require("src/steps/step")

local REMOVE_ROOF_MARGIN = 4

---@class DetailedStep: Step
---@field coord (CoordGrid | RegionRelativePoint)? This specific-given coord is a destination coord. Usually, when no other entities are marked (such as NPCs)
---@field tileMarkers (CoordGrid | RegionRelativePoint)[]
---@field routes (CoordGrid | RegionRelativePoint)[][]?
---@field iconMarkers { coord: CoordGrid | RegionRelativePoint, sprite: integer }[]?
---@field protected _highlightZones Zone[] Zones to highlight
---@field protected _tileBorderInstances InstanceSet? Shape Instances of tile borders for dynamic elements such as moving NPCs
---@field protected _tileFillInstances InstanceSet? Shape Instances for tile fills for dynamic elements such as moving NPCs
---@field protected _boxInstances InstanceSet? Shape Instances for 3d objects such as Locs that are coloured using 'boxes'. This cannot
---be an EntitySet cause (atm) it always auto-aligns with ground height, not what we want
---@field protected _zoneEntities EntitySet? Shape Entity for static elements such as zones
---@field protected _entityMarked boolean? A subclass marked a live entity this frame, so the coord arrow is skipped
---@field protected _groundItem ObjStackEntity? Tracked ground item found this frame
local DetailedStep = setmetatable({}, { __index = Step })
DetailedStep.__index = DetailedStep

---@generic T
---@param self T
---@param helper Helper
---@param text string
---@param coord CoordGrid?
---@param ... Requirement[]?
---@return T
function DetailedStep:new(helper, text, coord, ...)
  local s = Step.new(self, helper, text)
  s.iconMarkers = {}
  s.requirements = { ... }
  s.coord = coord
  s.tileMarkers = {}
  s.routes = {}

  s._highlightZones = {}

  s._tileBorderInstances = InstanceSet.new("tileborders_" .. tostring(s)) -- tostring on a table gives something like "table: 0xsomeHexcode", TBD if this is proper
  s._tileFillInstances = InstanceSet.new("tilefills_" .. tostring(s))
  s._boxInstances = InstanceSet.new("box_" .. tostring(s))
  s._zoneEntities = EntitySet.new("zones_" .. tostring(s))

  return s
end

function DetailedStep:addItemRequirements(reqs)
  reqs = reqs[1] and reqs or { reqs }
  for _, req in ipairs(reqs) do
    self.requirements[#self.requirements + 1] = req
  end
  return self
end

---Set zones to  highlight
---@param zones Zone|Zone[]
---@return Step
function DetailedStep:addHighlightZones(zones)
  zones = zones[1] and zones or { zones }
  for _, zone in ipairs(zones) do
    self._highlightZones[#self._highlightZones + 1] = zone
  end

  return self
end

---@param ... CoordGrid
---@return DetailedStep
function DetailedStep:addTileMarkers(...)
  for _, c in ipairs({ ... }) do
    self.tileMarkers[#self.tileMarkers + 1] = c
  end
  return self
end

---A routing line drawn through the given tiles, in authoring order.
---@param ... CoordGrid
---@return DetailedStep
function DetailedStep:addRoute(...)
  self.routes[#self.routes + 1] = { ... }
  return self
end

---A tile marked with a sprite floating above it (e.g. id.Sprite.* icons).
---@param coord CoordGrid
---@param spriteId integer
---@return DetailedStep
function DetailedStep:addIconMarker(coord, spriteId)
  self.iconMarkers[#self.iconMarkers + 1] = { coord = coord, sprite = spriteId }
  return self
end

---Safe-to-stand tiles: outlined tile with a shield icon floating above, no arrow.
---@param ... CoordGrid
---@return DetailedStep
function DetailedStep:addSafeTiles(...)
  for _, c in ipairs({ ... }) do
    self.iconMarkers[#self.iconMarkers + 1] = { coord = c, sprite = id.Sprite.STATICONS_2 }
  end
  return self
end

function DetailedStep:setWorldPoint(coord)
  self.coord = coord
  return self
end

---Resolve the authored coord into the current world (identity outside regions).
---@return CoordGrid?
function DetailedStep:resolvedCoord() return Coords.resolve(self.coord) end

---Where the minimap arrow should point; live entity positions override the authored coord.
---@return CoordGrid?
function DetailedStep:minimapTarget() return self:resolvedCoord() end

--TODO: make configurable
local GROUND_ITEM_RADIUS = 30

---Check if the item we need is on the ground near the specified coord
---@param coord CoordGrid? the step's resolved coord, in the current world's space
---@return ObjStackEntity?
function DetailedStep:groundItemTile(coord)
  if not coord then return nil end

  local lvl = coord.level or 0
  local best, bestD
  for _, r in ipairs(self.requirements) do
    if getmetatable(r) ~= ItemRequirement then goto nextReq end

    for _, id in
      ipairs(r--[[@as ItemRequirement]].ids)
    do
      local found = ObjStackList.ByConfigID(id)
      if not found then goto continue end

      for _, e in ipairs(found) do
        local c = e.coordGrid
        if c and (c.level or 0) == lvl then
          local cz = c.z or 0
          local d = math.max(math.abs(c.x - coord.x), math.abs(cz - coord.z))
          if d <= GROUND_ITEM_RADIUS and (not bestD or d < bestD) then
            best, bestD = e, d
          end
        end
      end

      ::continue::
    end
    ::nextReq::
  end

  return best
end

---Tile markers, routes, icon markers and highlight zones — everything but the
---primary target. Subclasses that replace render() should still call this.
---@param overlay Overlay
---@private
function DetailedStep:_renderExtras(overlay)
  for _, r in ipairs(self.routes) do
    local pts = {}
    for i, c in ipairs(r) do
      pts[i] = Coords.resolve(c) or false
    end
    overlay:drawRoute(pts)
  end
  for _, im in ipairs(self.iconMarkers) do
    self:_renderStaticTiles(overlay, im.coord, true)
    overlay:drawIconMarker(Coords.resolve(im.coord), im.sprite)
  end
end

---@param coord CoordGrid
local function tileKey(coord) return formatStr("{}:{}:{}", coord.level, coord.x, coord.z) end

---@param zone Zone
local function zoneKey(zone) return formatStr("{}:{}:{}:{}:{}", zone.level, zone.maxX, zone.maxZ, zone.minX, zone.minZ) end

---Should only be called by Steps that actually have zones implemented
---Assumes the begin and endFrame functions are called by the caller
---@param overlay Overlay
---@protected
function DetailedStep:_renderZones(overlay)
  local col = 0x00FFFF00 | math.floor(overlay.boxAlpha * 120)
  for _, zone in ipairs(self._highlightZones or {}) do
    local res = Coords.resolve(zone:SW())
    if not res then goto nextZone end
    local fine = res:ToCoordFine(true)

    self._zoneEntities:update(zoneKey(zone), Shapes.buildTileEntityShape(zone.maxX - zone.minX + 1, zone.maxZ - zone.minZ + 1), fine, col)

    if zone.drawArrow then
      local centre = Coords.resolve(zone:centre())
      if centre then overlay:markTarget(centre:ToCoordFine(true), { r = 0, g = 1, b = 1 }) end
    end

    ::nextZone::
  end
end

---@protected
function DetailedStep:_beginFrames()
  self._boxInstances:beginFrame()
  self._tileFillInstances:beginFrame()
  self._tileBorderInstances:beginFrame()
  self._zoneEntities:beginFrame()
end

---@protected
function DetailedStep:_endFrames()
  self._boxInstances:endFrame()
  self._tileFillInstances:endFrame()
  self._tileBorderInstances:endFrame()
  self._zoneEntities:endFrame()
end

---Dynamic tiles are used when e.g. following dynamic NPCs or Locs.
---It's important that these require an ID, otherwise we cannot know if
---a previous tile still needs to be rendered or not
---@param overlay Overlay
---@param tiles {c: CoordFine, id: string, w: integer, l: integer, rot: integer}[]
---@protected
function DetailedStep:_renderDynamicTiles(overlay, tiles, hideMarkers)
  local col = 0x00FFFF00 | math.floor(overlay.boxAlpha * 255)

  tiles = tiles or {}

  for _, t in ipairs(tiles) do
    local c = t.c

    local borderShape = Shapes.buildTileInstanceBorder(c, t.w, t.l)
    local fillShape = Shapes.buildTileInstanceShape(c, t.w, t.l)

    local sig = formatStr("{}:{}:{}:{}:{}", c.level, c.x, c.z, t.w, t.l)

    self._tileBorderInstances:update(t.id, sig, borderShape, c, col, { lineWidth = 2 })
    self._tileFillInstances:update(t.id, sig, fillShape, c, 0x00000060)

    if not hideMarkers then overlay:markTarget(c) end
  end
end

---@param overlay Overlay
---@param tiles CoordGrid[]|nil
---@protected
function DetailedStep:_renderStaticTiles(overlay, tiles, hideMarkers)
  local col = 0x00FFFF00 | math.floor(overlay.boxAlpha * 255)

  -- default to self, the override is used by steps overriding DetailedStep
  local cs = tiles or self.tileMarkers or {}

  local borderShape = Shapes.buildTileEntityBorder(1, 1)
  local tileShape = Shapes.buildTileEntityShape(1, 1)

  for _, c in ipairs(cs) do
    local res = Coords.resolve(c)
    if not res then goto continue end

    local fine = res:ToCoordFine(true)

    local key = tileKey(res)
    self._zoneEntities:update(key .. ":b", borderShape, fine, col)
    self._zoneEntities:update(key .. ":f", tileShape, fine, 0x00000060)

    if not hideMarkers then overlay:markTarget(fine) end

    ::continue::
  end
end

---@param overlay Overlay
---@param coord CoordGrid
---@return boolean # Whether the item was drawn
---@protected
function DetailedStep:_renderGroundItem(overlay, coord)
  local col = 0x00FFFF00 | math.floor(overlay.boxAlpha * 255)
  local item = coord and self:groundItemTile(coord)
  self._groundItem = item

  if item and item.isValid then
    local key = formatStr("{}:{}:{}", item.position.x, item.position.y, item.position.z)
    if item.aabb then
      local p = CoordFine.new(item.coordGrid.level, item.aabb.minX - 2, item.aabb.minY - 2, item.aabb.minZ - 2)
      local w, h, d = item.aabb.width + 4, item.aabb.height + 4, item.aabb.length + 4

      self._boxInstances:update(key, "constant", Shapes.buildBox(w, h, d), p, col)
      return true
    end
  end

  return false
end

---@param overlay Overlay
---@protected
function DetailedStep:_renderContent(overlay)
  Step._renderContent(self, overlay)
  self:_renderStaticTiles(overlay, nil, true)
  self:_renderZones(overlay)
  self:_renderExtras(overlay)

  if self._entityMarked then return end

  local coord = self:resolvedCoord()
  if not coord then return end

  local ok = self:_renderGroundItem(overlay, coord)
  if ok then return end

  overlay:markTarget(coord:ToCoordFine(true))
end

---The single primary arrow: a live entity marked by a subclass wins, then a
---tracked ground item, then the authored coord.
function DetailedStep:render(overlay)
  self:_beginFrames()
  self._entityMarked = false
  self._groundItem = nil
  Step.render(self, overlay)

  self:_renderContent(overlay)

  self:_endFrames()
end

---@param t CoordGrid
function DetailedStep:getTileKey(t) return formatStr("{}:{}:{}:{}", tostring(self), t.level, t.x, t.z) end
---@param t Zone
function DetailedStep:getZoneKey(t) return formatStr("{}:{}:{}:{}:{}:{}", tostring(self), t.level, t.maxX, t.maxZ, t.minX, t.minZ) end

--TODO: add config for roof remove
function DetailedStep:startUp()
  Step.startUp(self)

  local tiles = self.tileMarkers
  for _, t in ipairs(self.iconMarkers) do
    tiles[#tiles + 1] = t.coord
  end

  for _, t in ipairs(tiles) do
    local c = Coords.resolve(t)
    if not c then goto continue end

    local min = CoordGrid.new(c)
    local max = CoordGrid.new(c)
    min.x = min.x - REMOVE_ROOF_MARGIN / 2
    min.z = min.z - REMOVE_ROOF_MARGIN / 2
    max.x = max.x + REMOVE_ROOF_MARGIN / 2
    max.z = max.z + REMOVE_ROOF_MARGIN / 2

    local key = self:getTileKey(c)
    World.RemoveRoof.Add(key, min, max)

    ::continue::
  end

  for _, t in ipairs(self._highlightZones or {}) do
    local c1 = Coords.resolve(Coords.worldPoint(t.minX, t.minZ))
    if not c1 then goto continue end

    local c2 = Coords.resolve(Coords.worldPoint(t.maxX, t.maxZ))
    if not c2 then goto continue end

    local key = self:getZoneKey(t)
    World.RemoveRoof.Add(key, c1, c2)

    ::continue::
  end
end

---Separated such that overriding steps can call it
---@protected
function DetailedStep:shutDown()
  Step.shutDown(self)

  self._tileBorderInstances:clear()
  self._tileFillInstances:clear()
  self._boxInstances:clear()
  self._zoneEntities:clear()

  for _, t in ipairs(self.tileMarkers or {}) do
    local c = Coords.resolve(t)
    if not c then goto continue end

    local key = self:getTileKey(c)
    World.RemoveRoof.Remove(key)

    ::continue::
  end

  for _, t in ipairs(self._highlightZones or {}) do
    local key = self:getZoneKey(t)
    World.RemoveRoof.Remove(key)
  end
end

return DetailedStep
