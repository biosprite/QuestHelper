-- DetailedQuestStep: a step with a world location to highlight.
local Coords = require("src/coords")
local Distance = require("src/game/distance")
local EntitySet = require("src/render/entity_set")
local Ground = require("src/game/ground")
local InstanceSet = require("src/render/instance_set")
local ItemRequirement = require("src/requirements/item")
local RegionMap = require("src/game/regionmap")
local RouteGuide = require("src/render/route_guide")
local Settings = require("src/core/settings")
local Shapes = require("src/render/shapes")
local Step = require("src/steps/step")
local Util = require("src/util")

local REMOVE_ROOF_MARGIN = 4
local TILE_FILL = 0x000000
local TILE_FILL_ALPHA = 0x60
local NO_OPTS = {}
local BORDER_OPTS = { lineWidth = 2 }
-- ticks between lookups of what stands still
local LOOK_TICKS = 5

---A pile as last seen, never the entity
---@class SeenPile
---@field grid CoordGrid
---@field key string? nil without a box, and so are the rest
---@field at CoordFine? middle of its base
---@field top CoordFine? middle of its top
---@field height number? the arrow's, over top
---@field sig string?
---@field shape (ShapeData|string)?
---@field tiles table[]? its ground tile, made when first drawn

---@class StepRoute
---@field [integer] CoordGrid
---@field pathArrows boolean?
---@field pathGuides CoordGrid[][]?
---@field drawn StepRouteDrawn?

---@class StepRouteDrawn
---@field epoch integer the region map's, when resolved
---@field blocked table? the walls walked around
---@field pts (CoordGrid|false)[]
---@field guides RouteGuides?

---@class DetailedStep: Step
---@field coord (CoordGrid | RegionRelativePoint)? This specific-given coord is a destination coord. Usually, when no other entities are marked (such as NPCs)
---@field tileMarkers (CoordGrid | RegionRelativePoint)[]
---@field routes StepRoute[]
---@field iconMarkers { coord: CoordGrid | RegionRelativePoint, sprite: integer, height: integer? }[]?
---@field markedTiles { coord: CoordGrid | RegionRelativePoint, opts: TileMarkOpts }[]
---@field groundItemIds integer[]? Explicit ground items to find when no entity is marked
---@field tele (Lodestone | true)? Teleport to suggest, true for the closest unlocked one
---@field arrowRange integer? Tiles past which the target gets no arrow, nil for the default 375
---@field protected _highlightZones Zone[] Zones to highlight
---@field protected _zoneIcons table<Zone, MarkerIcon> Icons over a zone's centre
---@field protected _tileBorderInstances InstanceSet? Tile borders for markers and live entities
---@field protected _tileFillInstances InstanceSet? Tile fills for markers and live entities
---@field protected _boxInstances InstanceSet? Shape Instances for 3d objects such as Locs that are coloured using 'boxes'. This cannot
---be an EntitySet cause (atm) it always auto-aligns with ground height, not what we want
---@field private _marks SeenMark[]
---@field protected _zoneEntities EntitySet? Shape Entity for static elements such as zones
---@field protected _entityMarked boolean? A subclass marked a live entity this frame, so the coord arrow is skipped
---@field protected _groundItem SeenPile? the pile drawn this frame
---@field private _pile SeenPile? the pile last found
---@field protected _looking boolean? whether this frame looks for entities again
---@field protected _lookEvery integer? frames between two looks, nil to look at once
---@field private _sinceLook integer? ticks, nil to look at once
---@field private _lookEpoch integer? the region map's at the last look
---@field protected _groundItemRange integer? Overrides GROUND_ITEM_RADIUS for this step
---@field protected _hideArrow boolean?
---@field protected _guidanceTarget GuidanceTarget?
---@field private _target GuidanceTarget the table _guidanceTarget points at, refilled each frame
---@field private _here CoordGrid? the player's tile while drawing
---@field protected _arrowHeight number?
---@field protected _entityDestination boolean?
---@field protected _forceArrow boolean?
---@field private _roofKeys table<string, boolean> Owned requests; true when used this frame.
---@field private _roofEpoch integer?
local DetailedStep = setmetatable({}, { __index = Step })
DetailedStep.__index = DetailedStep

---@generic T
---@param self T
---@param helper Helper
---@param text string
---@param coord StepCoord?
---@param ... Requirement[]?
---@return T
function DetailedStep:new(helper, text, coord, ...)
  local s = Step.new(self, helper, text, ...)
  s.iconMarkers = {}
  s.coord = coord
  s.tileMarkers = {}
  s._routeEndsOnMinimap = false
  s.markedTiles = {}
  s.routes = {}
  s._roofKeys = {}
  s._target = {}

  s._highlightZones = {}
  s._zoneIcons = {}

  s._tileBorderInstances = InstanceSet.new()
  s._tileFillInstances = InstanceSet.new()
  s._boxInstances = InstanceSet.new()
  s._zoneEntities = EntitySet.new()
  s._marks = {}

  return s
end

---@param v boolean?
---@return self
function DetailedStep:hideArrow(v)
  self._hideArrow = v ~= false
  return self
end

---@param tiles integer? how far off the target can be and still get an arrow, nil for the default 375
---@return self
function DetailedStep:setArrowRange(tiles)
  self.arrowRange = tiles
  return self
end

---@param height number? Height above terrain, in fine units; nil restores automatic placement
---@return self
function DetailedStep:setArrowHeight(height)
  self._arrowHeight = height and math.max(0, height)
  return self
end

---@param coord CoordFine
---@param worldY number?
---@param clearance number?
---@return number
function DetailedStep:arrowHeight(coord, worldY, clearance)
  if self._arrowHeight then return self._arrowHeight end
  if not worldY then return 900 end
  local ground, available = World.GetGroundHeight(coord.level, coord.x, coord.z, HeightOffsetType.GROUND_DECOR)
  if not available then return 900 end
  return math.max(0, math.floor(worldY - ground + (clearance or 192) + 0.5))
end

---Zones to highlight, with an optional icon over each centre
---@param zones Zone|Zone[]
---@param icon MarkerIcon? { item = id.Obj.* } or { sprite = id.Sprite.* }
---@return Step
function DetailedStep:addHighlightZones(zones, icon)
  zones = zones[1] and zones or { zones }
  for _, zone in ipairs(zones) do
    self._highlightZones[#self._highlightZones + 1] = zone
    self._zoneIcons[zone] = icon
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

---Routing lines drawn through the given tiles, in authoring order.
---Each coordinate table is a separate route. A trailing pathArrows flag applies to all tables.
---@generic T: DetailedStep
---@param self T
---@param ... CoordGrid|CoordGrid[]|boolean|nil Route tables and optional trailing pathArrows flag, or legacy coordinate arguments
---@return T
function DetailedStep:addRoute(...)
  local args = { ... }
  ---@type StepRoute
  local route = {}
  if type(args[1]) == "table" and args[1].x == nil then
    local count = #args
    local pathArrows = args[count] == true
    if type(args[count]) == "boolean" then count = count - 1 end
    -- Validate before appending so a malformed call cannot add a partial set.
    for i = 1, count do
      assert(type(args[i]) == "table" and args[i].x == nil, "addRoute(): use route tables with an optional trailing boolean")
    end
    for i = 1, count do
      local copy = { pathArrows = pathArrows }
      for j, coord in ipairs(args[i]) do copy[j] = coord end
      self.routes[#self.routes + 1] = copy
    end
    return self
  else
    for _, coord in ipairs(args) do
      if type(coord) == "boolean" then
        route.pathArrows = coord
      else
        ---@cast coord CoordGrid
        route[#route + 1] = coord
      end
    end
  end
  ---@diagnostic disable-next-line:undefined-field
  self.routes[#self.routes + 1] = route
  return self
end

---Mark the endpoints of this step's authored routes on the minimap.
---@return DetailedStep self
function DetailedStep:showRouteEndsOnMinimap()
  self._routeEndsOnMinimap = true
  return self
end

---Guide a section of the most recently added route, in travel order.
---Endpoints may be route vertices or tiles on a straight route leg.
---Omit both endpoints to guide the whole route.
---@generic T: DetailedStep
---@param self T
---@param startCoord CoordGrid?
---@param endCoord CoordGrid?
---@return T
function DetailedStep:addPathGuide(startCoord, endCoord)
  ---@diagnostic disable-next-line:undefined-field
  local route = self.routes[#self.routes]
  assert(route, "addPathGuide() requires addRoute() first")
  assert((startCoord == nil) == (endCoord == nil), "addPathGuide(): provide both coordinates or neither")
  if startCoord == nil and #route < 2 then return self end
  route.pathGuides = route.pathGuides or {}
  local points = RouteGuide.section(route, startCoord or route[1], endCoord or route[#route])
  route.pathGuides[#route.pathGuides + 1] = points
  route.pathArrows = false
  return self
end

---A tile marked with a sprite floating above it (e.g. id.Sprite.* icons).
---@generic T: DetailedStep
---@param self T
---@param coord CoordGrid
---@param spriteId integer
---@param height integer? above the ground in fine units (512 a tile); 100 when unset
---@return T
function DetailedStep:addIconMarker(coord, spriteId, height)
  ---@diagnostic disable-next-line:undefined-field
  self.iconMarkers[#self.iconMarkers + 1] = { coord = coord, sprite = spriteId, height = height }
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

---@class TileMarkOpts: MarkerIcon item or sprite drawn floating above the tile
---@field colour integer? Tile colour as RRGGBB; defaults to the cyan used by tile markers
---@field label string? Text written on the tile, in its colour
---@field cross boolean? Draw a cross on the canvas, which stays visible through terrain
---@field blocksRoute boolean? Routes drawn by this step break across these tiles
---@field lineWidth integer?
---@field fill integer? Fill colour as RRGGBB; defaults to black

---Tiles marked with a colour, and optionally an icon, a cross, or a break in the step's route.
---@param coords CoordGrid[]
---@param opts TileMarkOpts?
---@return DetailedStep
function DetailedStep:addTiles(coords, opts)
  opts = opts or {}
  for _, c in ipairs(coords) do
    self.markedTiles[#self.markedTiles + 1] = { coord = c, opts = opts }
  end
  return self
end

function DetailedStep:setWorldPoint(coord)
  self.coord = coord
  return self
end

---Suggests a teleport.
---@param teleport Lodestone? defaults to the closest unlocked one, which needs a coord
---@return DetailedStep
function DetailedStep:addTele(teleport)
  self.tele = teleport or true
  return self
end

---Resolve the authored coord into the current world (identity outside regions).
---@return CoordGrid?
function DetailedStep:resolvedCoord() return Coords.resolve(self.coord) end

---Where the minimap arrow should point; live entity positions override the authored coord.
---@return CoordGrid?
function DetailedStep:minimapTarget() return self:resolvedCoord() end

---@param coord CoordGrid
---@param fine CoordFine?
---@param npcUID integer?
---@param arrowHeight number?
---@param sceneLoaded boolean?
---@return GuidanceTarget
---@private
function DetailedStep:_fillTarget(coord, fine, npcUID, arrowHeight, sceneLoaded)
  local t = self._target
  t.coord, t.fine, t.npcUID, t.arrowHeight, t.sceneLoaded = coord, fine, npcUID, arrowHeight, sceneLoaded
  return t
end

local markOpts = {}

---Puts the target arrow at a point
---@param overlay Overlay
---@param at CoordFine
---@param height number?
---@param npcUID integer?
---@param iconItem integer|MarkerIcon|(integer|MarkerIcon)[]?
---@protected
function DetailedStep:_markTarget(overlay, at, height, npcUID, iconItem)
  markOpts.arrowHeight, markOpts.npcUID, markOpts.iconItem = height, npcUID, iconItem
  overlay:markTarget(at, markOpts)
end

---@return CoordGrid?
local function playerTile() return Player.IsAvailable() and Player.GetEntity().coordGrid or nil end

---The player's tile, read once a frame
---@return CoordGrid?
---@protected
function DetailedStep:_playerTile() return self._here or playerTile() end

---@param coord CoordGrid
---@param fine CoordFine?
---@param npcUID integer?
---@param arrowHeight number?
---@return nil
function DetailedStep:_offerGuidanceTarget(coord, fine, npcUID, arrowHeight)
  local previous = self._guidanceTarget
  if previous then
    local origin = self:_playerTile()
    if not origin then return end
    local oldDistance = Distance.squared(previous.coord, origin)
    local distance = Distance.squared(coord, origin)
    if distance >= oldDistance then return end
  end
  self._guidanceTarget = self:_fillTarget(coord, fine, npcUID, arrowHeight, true)
end

---@return GuidanceTarget?
function DetailedStep:guidanceTarget()
  if self._guidanceTarget then return self._guidanceTarget end
  if not self._forceArrow and self._groundItem then return self:_fillTarget(self._groundItem.grid, nil, nil, self._arrowHeight, true) end
  local coord = self:resolvedCoord()
  if coord then
    local loaded = nil
    if self._entityDestination and not self._forceArrow then loaded = false end
    return self:_fillTarget(coord, nil, nil, self._arrowHeight, loaded)
  end
  return nil
end

local GROUND_ITEM_RADIUS = 30

local GROUND_ITEM_OPTS = { heightOffset = 0 }
local FILL_ALPHA = 0x40

---How far a dropped item is looked for, in tiles. The default suits a kill that drops where you are
---standing; widen it when the drop lands somewhere you have to walk to.
---@param v integer
---@return DetailedStep
function DetailedStep:setGroundItemRange(v)
  self._groundItemRange = v
  return self
end

---Whether a marker at coord is within setMaxRenderDistance
---@param coord {x: integer, z: integer}
---@return boolean
---@protected
function DetailedStep:_inRenderDistance(coord)
  local max = self._maxRenderDistance
  local here = max and self:_playerTile()
  return not here or Distance.chebyshev(coord, here) <= max
end

---@param ... integer
---@return DetailedStep
function DetailedStep:addGroundItems(...)
  self.groundItemIds = self.groundItemIds or {}
  for _, itemId in ipairs({ ... }) do
    self.groundItemIds[#self.groundItemIds + 1] = itemId
  end
  return self
end

local wanted = {} ---@type integer[]

---Find explicit targets and missing required items near the player.
---@param coord CoordGrid? the step's resolved coord, in the current world's space
---@return ObjStackEntity?
function DetailedStep:groundItemTile(coord)
  local n = 0
  for _, itemId in ipairs(self.groundItemIds or NO_OPTS) do
    n = n + 1
    wanted[n] = itemId
  end
  for _, req in ipairs(self.requirements) do
    if
      getmetatable(req) == ItemRequirement
      and req:shouldDisplay()
      and (
        req--[[@as ItemRequirement]]:totalCount(true) or 0
      ) < req--[[@as ItemRequirement]].qty
    then
      for _, itemId in
        ipairs(req--[[@as ItemRequirement]].ids)
      do
        n = n + 1
        wanted[n] = itemId
      end
    end
  end
  if n == 0 then return nil end
  Util.trim(wanted, n)

  local origin = self:_playerTile() or coord
  if not origin then return nil end

  local range = self._groundItemRange or GROUND_ITEM_RADIUS
  local found = ObjStackList.ByDistance(origin, range)
  if not found then return nil end

  local lvl = origin.level or 0
  local best, bestD
  for _, e in ipairs(found) do
    for _, id in ipairs(wanted) do
      if e.isValid and e:HasObjID(id) then
        local c = e.coordGrid
        local d = c and (c.level or 0) == lvl and Distance.chebyshev(c, origin)
        if d and (not bestD or d < bestD) then
          best, bestD = e, d
        end
        break
      end
    end
  end

  return best
end

---@param coord CoordGrid
local function tileKey(coord) return formatStr("{}:{}:{}", coord.level, coord.x, coord.z) end

---@param rgb integer 0xRRGGBB
---@return Vector4
local function rgbVector(rgb) return Vector4.new(((rgb >> 16) & 0xFF) / 255, ((rgb >> 8) & 0xFF) / 255, (rgb & 0xFF) / 255, 0.95) end

---@return integer key for a tile, cheaper than formatting a string every frame
local function tileNum(level, x, z) return ((level or 0) << 28) | (x << 14) | z end

---A leg is straight, so only the ends of each unblocked run are drawn: the line breaks where a
---hazard sits and picks up after it, instead of one segment per tile.
---@param out (CoordGrid|false)[]
---@param a CoordGrid
---@param b CoordGrid
---@param blocked table<integer, boolean>
local function appendLeg(out, a, b, blocked)
  local dx, dz = b.x - a.x, b.z - a.z
  local steps = math.max(math.abs(dx), math.abs(dz))
  if steps == 0 then return end

  local first, last = nil, nil
  local function flush()
    if not first then return end
    out[#out + 1] = Coords.resolve(first) or false
    if last ~= first then out[#out + 1] = Coords.resolve(last) or false end
    first, last = nil, nil
  end

  for i = 0, steps - 1 do
    local x, z = a.x + dx * i // steps, a.z + dz * i // steps
    if blocked[tileNum(a.level, x, z)] then
      flush()
      out[#out + 1] = false
    else
      local c = Coords.worldPoint(x, z, a.level)
      first = first or c
      last = c
    end
  end
  flush()
end

---Tile markers, routes, icon markers and highlight zones — everything but the
---primary target. Subclasses that replace render() should still call this.
---@param overlay Overlay
---@private
function DetailedStep:_renderExtras(overlay)
  for i, r in ipairs(self.routes) do
    local drawn = self:_drawnRoute(r)
    overlay:drawRoute(drawn.pts, nil, drawn.guides)
    if self._routeEndsOnMinimap == true then overlay:drawMinimapTile("route-end:" .. i, drawn.pts[#drawn.pts] or nil) end
  end
end

---A route's points and guide ends, cached
---@param r StepRoute
---@return StepRouteDrawn
---@private
function DetailedStep:_drawnRoute(r)
  local drawn = r.drawn
  if drawn and drawn.epoch == RegionMap.epoch and drawn.blocked == self._blockedTiles then return drawn end
  ---@type RouteGuides?
  local guides = r.pathArrows or nil
  if r.pathGuides then
    guides = {}
    for i, guide in ipairs(r.pathGuides) do
      guides[i] = { first = Coords.resolve(guide[1]), last = Coords.resolve(guide[#guide]) }
    end
  end
  drawn = { epoch = RegionMap.epoch, blocked = self._blockedTiles, pts = self:_routePoints(r), guides = guides }
  r.drawn = drawn
  return drawn
end

---World points to draw a route through
---@param coords CoordGrid[]
---@return (CoordGrid|false)[]
---@private
function DetailedStep:_routePoints(coords)
  local pts = {}
  if not self._blockedTiles then
    for i, c in ipairs(coords) do
      pts[i] = Coords.resolve(c) or false
    end
    return pts
  end
  for i = 1, #coords - 1 do
    appendLeg(pts, coords[i], coords[i + 1], self._blockedTiles)
  end
  pts[#pts + 1] = Coords.resolve(coords[#coords]) or false
  return pts
end

---@param overlay Overlay
---@param coord CoordGrid
---@param icon MarkerIcon
local function drawIcon(overlay, coord, icon)
  if icon.sprite then overlay:drawIconMarker(coord, icon.sprite, icon.height) end
  if icon.item then overlay:drawObjIconMarker(coord, icon.item, icon.height) end
end

---The tile of a w by l area that is nearest the player
---@param p CoordGrid? the player's
---@param sw CoordGrid
---@param w integer
---@param l integer
---@return {x: integer, z: integer}
local function nearestTile(p, sw, w, l)
  if not p then return sw end
  return { x = math.max(sw.x, math.min(p.x, sw.x + w - 1)), z = math.max(sw.z, math.min(p.z, sw.z + l - 1)) }
end

---Whether the player stands in the w by l area from sw
---@param p CoordGrid? the player's
---@param sw CoordGrid
---@param w integer
---@param l integer
---@return boolean
local function playerIn(p, sw, w, l)
  if not p then return false end
  return p.level == sw.level and p.x >= sw.x and p.x < sw.x + w and p.z >= sw.z and p.z < sw.z + l
end

---@param zone Zone
local function zoneKey(zone) return formatStr("{}:{}:{}:{}:{}", zone.level, zone.maxX, zone.maxZ, zone.minX, zone.minZ) end

---Should only be called by Steps that actually have zones implemented
---Assumes the begin and endFrame functions are called by the caller
---@param overlay Overlay
---@protected
function DetailedStep:_renderZones(overlay)
  if not Settings.get("tiles") then return end
  local col = Settings.rgba("tileColour", overlay.boxAlpha * 120 / 255)
  for _, zone in ipairs(self._highlightZones or {}) do
    local res = Coords.resolve(zone:SW())
    if not res then goto nextZone end
    local fine = res:ToCoordFine(true)
    local w, l = zone:dimensions()
    local shown = self:_inRenderDistance(nearestTile(self:_playerTile(), res, w, l))

    if shown then self._zoneEntities:update(zoneKey(zone), Shapes.buildTileEntityShape(w, l), fine, col) end

    local icon = shown and self._zoneIcons[zone] or nil
    local centre = (zone.drawArrow or icon) and Coords.resolve(zone:centre())
    if centre and zone.drawArrow then overlay:markTarget(centre:ToCoordFine(true)) end
    if centre and icon and not (icon.hideWhenInside and playerIn(self:_playerTile(), res, w, l)) then drawIcon(overlay, centre, icon) end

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
---@param tiles {c: FinePoint, id: string, w: integer, l: integer, sig: string?}[]
---@param hideMarkers boolean?
---@param style string?
---@param colourKey string?
---@protected
function DetailedStep:_renderDynamicTiles(overlay, tiles, hideMarkers, style, colourKey)
  if style == "none" then return end
  local col = Settings.rgba(colourKey or "targetColour", overlay.boxAlpha)

  for _, t in ipairs(tiles or NO_OPTS) do
    local c = t.c
    local sig = t.sig or Shapes.tileSignature(c, t.w, t.l)

    self._tileBorderInstances:update(t.id, sig, Shapes.buildTileInstanceBorder, c, col, BORDER_OPTS, t.w, t.l)
    if style ~= "outline" then self._tileFillInstances:update(t.id, sig, Shapes.buildTileInstanceShape, c, 0x00000060, nil, t.w, t.l) end

    if not hideMarkers then
      overlay:markTarget(c --[[@as CoordFine]])
    end
  end
end

---@class SeenMark
---@field tile integer
---@field height number
---@field at CoordFine
---@field key string
---@field sig string

---A marked tile's shape, kept while it stays put
---@param n integer the mark's place on the step
---@param tile CoordGrid
---@param height number
---@return SeenMark
---@private
function DetailedStep:_mark(n, tile, height)
  local num, mark = tileNum(tile.level, tile.x, tile.z), self._marks[n]
  if mark and mark.tile == num and mark.height == height then return mark end

  local key = formatStr("mark{}:{}", n, tileKey(tile))
  local at = CoordFine.new(tile.level, tile.x * Shapes.TILE_SIZE, height, tile.z * Shapes.TILE_SIZE)
  mark = { tile = num, height = height, at = at, key = key, sig = formatStr("{}:{}", key, height) }
  self._marks[n] = mark
  return mark
end

---@param overlay Overlay
---@param n integer the mark's place on the step
---@param coord StepCoord
---@param opts TileMarkOpts
---@protected
function DetailedStep:_drawMark(overlay, n, coord, opts)
  local res = Coords.resolve(coord)
  if not res or not self:_inRenderDistance(res) then return end

  local rgb = opts.colour or (Settings.get("tileColour") >> 8)
  local height = Ground.height(res.level, res.x * Shapes.TILE_SIZE, res.z * Shapes.TILE_SIZE)
  if not height then return end
  local mark = self:_mark(n, res, height)
  local border = (rgb << 8) | math.floor(overlay.boxAlpha * 255)
  local borderOpts = opts.lineWidth and { lineWidth = opts.lineWidth } or BORDER_OPTS
  self._tileBorderInstances:update(mark.key, mark.sig, Shapes.buildTileInstanceBorder, mark.at, border, borderOpts)
  self._tileFillInstances:update(
    mark.key,
    mark.sig,
    Shapes.buildTileInstanceShape,
    mark.at,
    ((opts.fill or TILE_FILL) << 8) | TILE_FILL_ALPHA
  )

  if opts.cross then overlay:drawCross(res, nil, opts.colour and rgbVector(rgb) or nil) end
  if not (opts.hideWhenInside and playerIn(self:_playerTile(), res, 1, 1)) then drawIcon(overlay, res, opts) end
  if opts.label then overlay:drawTileLabel(res, opts.label, rgb) end
end

---Draws every marked tile: the plain markers, icon markers, and anything from addTiles.
---@param overlay Overlay
---@protected
function DetailedStep:_renderMarkedTiles(overlay)
  self._blockedTiles = nil
  if overlay.showTiles == false or not Settings.get("tiles") then return end

  local n = 0
  for _, c in ipairs(self.tileMarkers or NO_OPTS) do
    n = n + 1
    self:_drawMark(overlay, n, c, NO_OPTS)
  end
  for _, im in ipairs(self.iconMarkers or NO_OPTS) do
    n = n + 1
    self:_drawMark(overlay, n, im.coord, im --[[@as TileMarkOpts]])
  end

  local blocked = nil
  for _, m in ipairs(self.markedTiles) do
    if m.opts.blocksRoute then
      blocked = blocked or {}
      blocked[tileNum(m.coord.level, m.coord.x, m.coord.z)] = true
    end
    n = n + 1
    self:_drawMark(overlay, n, m.coord, m.opts)
  end
  self._blockedTiles = blocked
end

---@param item ObjStackEntity
---@return SeenPile
---@private
function DetailedStep:_seePile(item)
  local grid, bb = item.coordGrid, item.aabb
  local level = grid.level
  local pile = { grid = Coords.worldPoint(grid.x, grid.z, level) } ---@type SeenPile
  if not bb or not (bb.minX <= bb.maxX and bb.minY <= bb.maxY and bb.minZ <= bb.maxZ) then return pile end

  local pos = item.position
  local cx, cz = (bb.minX + bb.maxX) / 2, (bb.minZ + bb.maxZ) / 2
  local w, h, l = bb.maxX - bb.minX, bb.maxY - bb.minY, bb.maxZ - bb.minZ
  pile.key = formatStr("{}:{}:{}", pos.x, pos.y, pos.z)
  pile.at, pile.top = CoordFine.new(level, cx, bb.minY, cz), CoordFine.new(level, cx, bb.maxY, cz)
  pile.height = self:arrowHeight(pile.top, bb.maxY)
  pile.sig, pile.shape = formatStr("{}:{}:{}", w, h, l), Shapes.buildCentredBox(w, h, l)
  return pile
end

---A pile's ground tile
---@param pile SeenPile
---@return table[]
local function pileTiles(pile)
  local x, z = pile.grid.x * Shapes.TILE_SIZE, pile.grid.z * Shapes.TILE_SIZE
  local height = World.GetGroundHeight(pile.grid.level, x, z, HeightOffsetType.GROUND_DECOR)
  if not height then return NO_OPTS end
  return {
    { c = { level = pile.grid.level, x = x, y = height, z = z }, id = pile.key .. ":tile", w = Shapes.TILE_SIZE, l = Shapes.TILE_SIZE },
  }
end

---@param overlay Overlay
---@param coord CoordGrid?
---@return boolean # Whether the item was drawn
---@protected
function DetailedStep:_renderGroundItem(overlay, coord)
  if overlay.showGroundItems == false or self._groundItem then
    self._pile = nil
    return false
  end

  if self._looking then
    local item = self:groundItemTile(coord)
    self._pile = item and item.isValid and self:_seePile(item) or nil
  end
  local pile = self._pile
  self._groundItem = pile
  if not pile or not pile.key then return false end

  local style = self:_inRenderDistance(pile.grid) and Settings.get("groundStyle") or "none"
  if style == "box" then
    local colour = Settings.rgba("groundColour", overlay.boxAlpha * FILL_ALPHA / 255)
    self._boxInstances:update(pile.key .. ":fill", pile.sig, pile.shape, pile.at, colour, GROUND_ITEM_OPTS)
  elseif style == "tile" then
    pile.tiles = pile.tiles or pileTiles(pile)
    self:_renderDynamicTiles(overlay, pile.tiles, true, "outline", "groundColour")
  end

  if not self._entityMarked and not self._hideArrow then
    self:_markTarget(overlay, pile.top, pile.height)
    if not self._forceArrow then self:_offerGuidanceTarget(pile.grid, pile.top, nil, pile.height) end
  end

  return true
end

---@param overlay Overlay
---@protected
function DetailedStep:_renderContent(overlay)
  Step._renderContent(self, overlay)
  self:_updateRoofRemovals()
  self:_renderZones(overlay)
  self:_renderMarkedTiles(overlay)
  self:_renderExtras(overlay)

  local coord = self:resolvedCoord()
  local ok = self:_renderGroundItem(overlay, coord)
  if self._entityMarked or ok or not coord then return end

  if not self._hideArrow then self:_markTarget(overlay, coord:ToCoordFine(true), self._arrowHeight) end
end

---Every few frames, and when the world changed
---@return boolean
---@private
function DetailedStep:_lookDue()
  local every = math.max(1, LOOK_TICKS // Settings.get("tickRate"))
  local since = (self._sinceLook or every) + 1
  self._lookEvery = self._lookEpoch == RegionMap.epoch and every or nil
  if since < every and self._lookEvery then
    self._sinceLook = since
    return false
  end
  self._sinceLook, self._lookEpoch = 0, RegionMap.epoch
  return true
end

---The single primary arrow: a live entity marked by a subclass wins, then a
---tracked ground item, then the authored coord.
function DetailedStep:render(overlay)
  self:_beginFrames()
  self._entityMarked = false
  self._groundItem = nil
  self._guidanceTarget = nil
  self._here = overlay.origin or playerTile()
  self._looking = self:_lookDue()
  Step.render(self, overlay)

  if not self._hideArrow then overlay:guideTo(self:guidanceTarget()) end

  self:_endFrames()
  self._here, self._looking, self._lookEvery = nil, nil, nil
end

---Begin and end a frame without drawing, so every shape from the last frame is destroyed.
function DetailedStep:clearRender()
  self._sinceLook = nil
  self:_beginFrames()
  self:_endFrames()
  self:_clearTileRoofs()
end

---@param t CoordGrid
function DetailedStep:getTileKey(t) return formatStr("{}:{}:{}:{}", tostring(self), t.level, t.x, t.z) end
---@param min CoordGrid
---@param max CoordGrid
---@return string
function DetailedStep:getZoneKey(min, max)
  return formatStr("{}:zone:{}:{}:{}:{}:{}:{}", tostring(self), min.level, min.x, min.z, max.level, max.x, max.z)
end

---@return nil
function DetailedStep:_clearTileRoofs()
  for key in pairs(self._roofKeys) do
    World.RemoveRoof.Remove(key)
  end
  self._roofKeys = {}
  self._roofEpoch = nil
end

---Keeps the roof off a tile on the player's floor or above.
---@param t StepCoord
---@param level integer the player's
---@private
function DetailedStep:_removeRoofOver(t, level)
  local c = Coords.resolve(t)
  if not c or c.level < level then return end

  local key = self:getTileKey(c)
  if self._roofKeys[key] == nil then
    local min = CoordGrid.new(c)
    local max = CoordGrid.new(c)
    min.x = min.x - REMOVE_ROOF_MARGIN / 2
    min.z = min.z - REMOVE_ROOF_MARGIN / 2
    max.x = max.x + REMOVE_ROOF_MARGIN / 2
    max.z = max.z + REMOVE_ROOF_MARGIN / 2
    World.RemoveRoof.Add(key, min, max)
  end
  self._roofKeys[key] = true
end

---@return nil
function DetailedStep:_updateRoofRemovals()
  local enabled = Settings.get("removeRoof") == true
  local here = enabled and self:_playerTile()
  if not here then
    self:_clearTileRoofs()
    return
  end
  local level = here.level
  if self._roofEpoch ~= RegionMap.epoch then
    self:_clearTileRoofs()
    self._roofEpoch = RegionMap.epoch
  end

  if self.coord then self:_removeRoofOver(self.coord, level) end
  for _, t in ipairs(self.tileMarkers) do
    self:_removeRoofOver(t, level)
  end
  for _, t in ipairs(self.iconMarkers) do
    self:_removeRoofOver(t.coord, level)
  end
  for _, m in ipairs(self.markedTiles) do
    self:_removeRoofOver(m.coord, level)
  end

  for _, t in ipairs(self._highlightZones or {}) do
    local c1 = Coords.resolve(Coords.worldPoint(t.minX, t.minZ, t.level))
    if not c1 or c1.level < level then goto continue end

    local c2 = Coords.resolve(Coords.worldPoint(t.maxX, t.maxZ, t.level))
    if not c2 then goto continue end

    local key = self:getZoneKey(c1, c2)
    if self._roofKeys[key] == nil then World.RemoveRoof.Add(key, c1, c2) end
    self._roofKeys[key] = true

    ::continue::
  end

  for key, used in pairs(self._roofKeys) do
    if used then
      self._roofKeys[key] = false
    else
      World.RemoveRoof.Remove(key)
      self._roofKeys[key] = nil
    end
  end
end

function DetailedStep:startUp()
  Step.startUp(self)
  self:_updateRoofRemovals()
end

---Separated such that overriding steps can call it
---@protected
function DetailedStep:shutDown()
  Step.shutDown(self)
  self._sinceLook, self._pile, self._groundItem = nil, nil, nil

  self._tileBorderInstances:clear()
  self._tileFillInstances:clear()
  self._boxInstances:clear()
  self._zoneEntities:clear()

  self:_clearTileRoofs()
end

return DetailedStep
