local NativeHints = require("src/render/native_hints")
local RegionMap = require("src/game/regionmap")
local Settings = require("src/core/settings")

local FINE = 512
local HALF = FINE / 2

---Overlay takes care of all highlights and draws that are happening on the UI level, using sprites and canvasses.
---Additionally, it keeps track of things such as the bouncing of opacities, which can be utilize by other highlights.
---
---We maintain a preloaded sprite pool (POOL_SIZE) per type set to hidden. Creating, managing, and destroying
---sprites each frame would be costly, and the overlay lacks direct references to its callers to keep a list of 'active' sprites.
---@class Overlay
---@field layer ui.Layer?
---@field canvas ui.Canvas?
---@field arrows ui.Sprite[]
---@field labels ui.Text[]
---@field itemIcons ui.Sprite[]
---@field index integer
---@field arrowIndex integer
---@field labelIndex integer
---@field itemIconIndex integer
---@field disabled boolean
---@field hints NativeHints
---@field showTiles boolean Whether tile markers are drawn
---@field showGroundItems boolean Whether dropped items are highlighted
---@field inWorldmap boolean
---@field private _hintArrowIndex integer
---
---@field CYAN number[]
---@field WARN number[]
---
---@field origin CoordGrid?
---@field originFine CoordFine?
---@field iconItem any?
---@field time integer?
---@field boxAlpha number?
---@field arrowAlpha number?
---@field bobY number?
---@field gameAreaW integer?
---@field gameAreaH integer?
---@field private _diag boolean?
---@field private _probeKey any?
---@field private _warned boolean
local Overlay = {}
Overlay.__index = Overlay

Overlay.CYAN = { 0.0, 1.0, 1.0 }
Overlay.WARN = { 1.0, 0.55, 0.0 }
local ICON_BG = Vector4.new(0.78, 0.78, 0.78, 0.85)

--TODO: make configurable
local POOL_SIZE = 16
local MARKER_PX = 28
local ARROW_EDGE_MARGIN = 56
local ARROW_W, ARROW_H = 40, 52
local ARROW_HEIGHT_FINE = 900
local ICON_HEIGHT_FINE = 300
local ITEM_ICON_PX = 30
local WORLD_ITEM_PX = 42
local CROSS_PX = 14
local WORLD_ITEM_PAD = 5
local MAX_ARROW_DISTANCE = 50
local ROUTE_PROBE_FINE = 512
local ROUTE_PX = 3
local ROUTE_ROUND_PX = 14
local ROUTE_ARC_STEPS = 5

---@generic T
---@param self T
---@return T
function Overlay:new()
  local o = setmetatable({}, self)

  o.layer = nil
  o.arrows = {}
  o.labels = {}
  o.itemIcons = {}
  o.icons = {}
  o.index = 0
  o.arrowIndex = 0
  o.labelIndex = 0
  o.itemIconIndex = 0
  o.iconIndex = 0
  o.disabled = false
  o.hints = NativeHints.new()
  o._hintArrowIndex = 0
  -- Highlight kinds, on unless something turns them off. They live here rather than on the step so
  -- one place answers for the whole overlay, and so a settings panel has somewhere to write to.
  o.showTiles = true
  o.showGroundItems = true
  o._warned = false
  o.origin = nil

  return o
end

---Set the origin of the overlay, usually the player position
---@param coord CoordGrid
function Overlay:setOrigin(coord) self.origin = coord end

---@param coord CoordFine
function Overlay:setOriginFine(coord) self.originFine = coord end

---@param inWorldMap boolean
function Overlay:setInWorldmap(inWorldMap) self.inWorldmap = inWorldMap end

---Find the intersection point where a ray from the origin towards target
---exits the viewport
---@param ox integer origin X
---@param oy integer origin Y
---@param tx integer target X
---@param ty integer target Y
---@param w integer viewport width
---@param h integer viewport height
---@param m integer margin
function Overlay.edgePoint(ox, oy, tx, ty, w, h, m)
  local dx, dy = tx - ox, ty - oy
  if (dx == 0 and dy == 0) or w <= 2 * m or h <= 2 * m then return nil end
  local best = math.huge

  if dx > 0 then
    best = math.min(best, ((w - m) - ox) / dx)
  elseif dx < 0 then
    best = math.min(best, (m - ox) / dx)
  end

  if dy > 0 then
    best = math.min(best, ((h - m) - oy) / dy)
  elseif dy < 0 then
    best = math.min(best, (m - oy) / dy)
  end

  if best == math.huge or best < 0 then return nil end
  return ox + dx * best, oy + dy * best
end

---Chebychev distance
---@param a CoordGrid
---@param b CoordGrid
function Overlay.tileDistance(a, b) return math.max(math.abs((a.x or 0) - (b.x or 0)), math.abs((a.z or 0) - (b.z or 0))) end

function Overlay.angleTo(ax, ay, bx, by)
  local a = math.atan(bx - ax, -(by - ay))
  local engineAngle = math.pi - a
  if engineAngle < 0 then engineAngle = engineAngle + 2 * math.pi end
  if engineAngle >= 2 * math.pi then engineAngle = engineAngle - 2 * math.pi end
  return engineAngle
end

---@private
function Overlay:_warnOnce(msg)
  if not self._warned then
    self._warned = true
    log("[overlay]: " .. tostring(msg))
  end
end

---Ensure the layer is built, returning false if not
---@return boolean
function Overlay:ensureLayer()
  if self.disabled then return false end

  -- GAME_AREA since we want the overlay to be actually in game
  local parent = ui.Interfaces:GetComponent(id.Component.TOPLEVEL_V2__GAME_AREA)
  if not parent then
    self:_warnOnce("game area component not loaded")
    return false
  end
  self.gameAreaW, self.gameAreaH = parent.width, parent.height
  if self.layer then return true end
  self.layer = ui.Layer.new(parent --[[@as ui.ComponentCollection]])

  self.layer:SetPos(0, 0)
  self.layer:SetSize(0, 0, 1.0, 1.0)
  local m = ui.Canvas.new(self.layer)
  m:SetSize(0, 0, 1, 1)
  self.canvas = m
  m:Clear()

  local arrowRes = Plugin.resources.questarrow
  for i = 1, POOL_SIZE do
    local a = ui.Sprite.new(self.layer)
    a:SetSize(ARROW_W, ARROW_H)
    a.sprite = arrowRes
    a.hidden = true
    self.arrows[i] = a
  end

  for i = 1, POOL_SIZE do
    local t = ui.Text.new(self.layer)
    t:SetSize(90, 14)
    t.font = id.Font.MUSEO_SANS_15PT_REGULAR
    t.clickthrough = true
    t.hidden = true
    self.labels[i] = t
  end

  for i = 1, POOL_SIZE do
    local s = ui.Sprite.new(self.layer)
    s:SetSize(WORLD_ITEM_PX, WORLD_ITEM_PX)
    s.clickthrough = true
    s.hidden = true
    self.itemIcons[i] = s
  end

  for i = 1, POOL_SIZE do
    local s = ui.Sprite.new(self.layer)
    s:SetSize(ITEM_ICON_PX, ITEM_ICON_PX)
    s.clickthrough = true
    s.hidden = true
    self.icons[i] = s
  end
  self.layer:MoveToFront()

  return true
end

---Tear down the layer (and with it every pooled child component).
function Overlay:destroy()
  if self.layer then pcall(function() self.layer:Destroy() end) end
  self:reset()
end

---Drop all component references so the next frame rebuilds them; the old ones
---are dead after the client rebuilds the game-area interface (cutscenes do this).
function Overlay:reset()
  self.hints:clear()
  self.layer = nil
  self.canvas = nil
  self.arrows = {}
  self.labels = {}
  self.itemIcons = {}
  self.icons = {}
end

function Overlay:beginFrame(dt)
  self.hints:beginFrame(dt)
  self._hintArrowIndex = 0
  self.index = 0
  self.arrowIndex = 0
  self.labelIndex = 0
  self.itemIconIndex = 0
  self.iconIndex = 0
  self.iconItem = nil

  self.time = (self.time or 0) + dt
  local p = Settings.get("pulse") and (0.5 + 0.5 * math.sin(self.time * 5)) or 0.5
  self.boxAlpha = 0.28 + 0.42 * p
  self.arrowAlpha = 0.40 + 0.60 * p
  self.bobY = math.sin(self.time * 3) * 6

  if self.canvas then self.canvas:Clear() end
end

---@return ui.Sprite?
function Overlay:nextArrow()
  if not self:ensureLayer() then return nil end
  self.arrowIndex = self.arrowIndex + 1

  if self.arrowIndex > #self.arrows then
    self:_warnOnce("arrowIndex was overflown, not all arrows could be shown")
    return nil
  end

  return self.arrows[self.arrowIndex]
end

function Overlay:nextLabel()
  if not self:ensureLayer() then return nil end
  self.labelIndex = self.labelIndex + 1

  if self.labelIndex > #self.labels then
    self:_warnOnce("labelIndex was overflown, not all labels could be shown")
    return nil
  end
  return self.labels[self.labelIndex]
end

function Overlay:nextItemIcon()
  if not self:ensureLayer() then return nil end
  self.itemIconIndex = self.itemIconIndex + 1

  if self.itemIconIndex > #self.itemIcons then
    self:_warnOnce("itemIconIndex was overflown, not all itemIcons could be shown")
    return nil
  end
  return self.itemIcons[self.itemIconIndex]
end

function Overlay:setIconItem(itemId) self.iconItem = itemId end

function Overlay:nextIcon()
  if not self:ensureLayer() then return nil end
  self.iconIndex = self.iconIndex + 1
  return self.icons[self.iconIndex]
end

---A tile marked with an arbitrary sprite floating above it.
---@param coord CoordGrid?
---@param spriteId integer
function Overlay:drawIconMarker(coord, spriteId)
  if not coord or self.inWorldmap then return end
  if not self:ensureLayer() then return end

  local screen = ScreenConvert.CoordGridToScreen(coord, 100)
  if not screen then return end

  local s = self:nextIcon()
  if not s then return end

  s.spriteID = spriteId
  s:SetPos(screen.x - ITEM_ICON_PX / 2, screen.y - ITEM_ICON_PX)
  s.hidden = false
end

---A tile marked with an arbitrary sprite floating above it.
---@param coord CoordGrid?
---@param objId integer
function Overlay:drawObjIconMarker(coord, objId)
  if not coord or self.inWorldmap then return end
  if not self:ensureLayer() then return end

  local screen = ScreenConvert.CoordGridToScreen(coord, 100)
  if not screen then return end

  local s = self:nextIcon()
  if not s then return end

  s:SetAssociatedObject(objId)
  s:SetPos(screen.x - ITEM_ICON_PX / 2, screen.y - ITEM_ICON_PX)
  s.hidden = false
end

---@param screen {x: number, y: number}
---@param itemIds integer|integer[]?
---@return nil
function Overlay:drawItemIcon(screen, itemIds)
  if not Settings.get("itemIcons") or self.inWorldmap then return end
  itemIds = itemIds or self.iconItem
  if not itemIds or not screen then return end
  itemIds = type(itemIds) == "table" and itemIds or { itemIds }
  for i, itemId in ipairs(itemIds) do
    local s = self:nextItemIcon()
    if not s then return end
    local x = screen.x + (i - (#itemIds + 1) / 2) * (WORLD_ITEM_PX + WORLD_ITEM_PAD * 2)
    s:SetAssociatedObject(itemId)
    self:drawDisc(x, screen.y, WORLD_ITEM_PX / 2 + WORLD_ITEM_PAD, ICON_BG)
    s:SetPos(x - WORLD_ITEM_PX / 2, screen.y - WORLD_ITEM_PX / 2)
    s.hidden = false
  end
end

---@param x integer Screen X
---@param y integer Screen Y
---@param targetCoord CoordGrid
function Overlay:drawDistanceLabel(x, y, targetCoord)
  if not Settings.get("distance") or self.inWorldmap then return end
  x = x or 0
  y = y or 0

  if not self.origin then return end
  local d = Overlay.tileDistance(self.origin, targetCoord)
  if d < 2 then return end

  local t = self:nextLabel()
  if not t then return end
  local w = self.gameAreaW or 0
  local lx = x + MARKER_PX / 2 + 4
  if w > 0 and lx > w - 96 then lx = x - MARKER_PX / 2 - 94 end
  t:SetPos(lx, y - 7)
  t.content = "<col=00FFFF>" .. d .. " tiles</col>"
  t.hidden = false
end

---@param cx number screen x to center the arrow on
---@param cy number screen y to center the arrow on
---@param angle number rotation in radians
function Overlay:drawEdgeArrow(cx, cy, angle)
  if not Settings.get("arrows") or self.inWorldmap then return false end
  local arrow = self:nextArrow()
  if not arrow then return false end

  arrow:SetPos(cx - ARROW_W / 2, cy - ARROW_H / 2)
  arrow.rotationRadians = angle
  arrow.colour = Vector4.new(1.0, 1.0, 1.0, self.arrowAlpha or 1.0)
  arrow.hidden = false
  return true
end

---@param screen {x: number, y: number}
---@return boolean
function Overlay:drawArrow(screen)
  if not Settings.get("arrows") or self.inWorldmap then return false end
  local arrow = self:nextArrow()
  if not arrow then return false end

  arrow:SetPos(screen.x - ARROW_W / 2, screen.y - ARROW_H - (self.bobY or 0))
  arrow.rotationRadians = 0
  arrow.colour = Vector4.new(1.0, 1.0, 1.0, self.arrowAlpha or 1.0)
  arrow.hidden = false
  return true
end

local function rgb(c)
  c = c or { 0.0, 1.0, 1.0 }
  return c[1], c[2], c[3]
end

---Replace each corner with a short arc, so a right-angled route reads as a drawn line rather than
---a chart. The cut is capped against both neighbours, so a corner between two short legs rounds by
---less rather than swallowing them.
---@param pts { x: number, y: number }[] screen points
---@return { x: number, y: number }[]
local function roundCorners(pts)
  if #pts < 3 then return pts end

  local out = { pts[1] }
  for i = 2, #pts - 1 do
    local a, b, c = pts[i - 1], pts[i], pts[i + 1]
    local back = math.sqrt((b.x - a.x) ^ 2 + (b.y - a.y) ^ 2)
    local fwd = math.sqrt((c.x - b.x) ^ 2 + (c.y - b.y) ^ 2)
    local r = math.min(ROUTE_ROUND_PX, back * 0.4, fwd * 0.4)
    -- a point the line runs straight through has no corner to round, and arcing it anyway spends
    -- five segments drawing a straight line
    local turn = math.abs((b.x - a.x) * (c.y - b.y) - (b.y - a.y) * (c.x - b.x))

    if r < 1 or back == 0 or fwd == 0 or turn < 1 then
      out[#out + 1] = b
    else
      -- quadratic through the corner: leave the incoming leg at p0, arrive on the outgoing at p2,
      -- with the corner itself as the control point
      local p0 = { x = b.x + (a.x - b.x) / back * r, y = b.y + (a.y - b.y) / back * r }
      local p2 = { x = b.x + (c.x - b.x) / fwd * r, y = b.y + (c.y - b.y) / fwd * r }
      for s = 0, ROUTE_ARC_STEPS do
        local t = s / ROUTE_ARC_STEPS
        local u = 1 - t
        out[#out + 1] = {
          x = u * u * p0.x + 2 * u * t * b.x + t * t * p2.x,
          y = u * u * p0.y + 2 * u * t * b.y + t * t * p2.y,
        }
      end
    end
  end
  out[#out + 1] = pts[#pts]

  return out
end

---Polyline through world coords; unprojectable vertices break the line.
---@param coords (CoordGrid|false)[]?
---@param colour number[]? {r,g,b}
function Overlay:drawRoute(coords, colour)
  if not Settings.get("routes") or self.inWorldmap then return end
  if coords == nil or #coords < 2 then return end
  if not self:ensureLayer() then return end
  local run = {}
  ---@return nil
  local function flush()
    if #run >= 2 then self:_drawCanvasRoute(run, colour) end
    run = {}
  end
  for _, coord in ipairs(coords) do
    if not coord then
      flush()
    else
      local prev = run[#run]
      if prev and prev.level ~= coord.level then
        flush()
        prev = nil
      end
      if not prev or prev.x ~= coord.x or prev.z ~= coord.z then run[#run + 1] = coord end
    end
  end
  flush()
end

---@param coords CoordGrid[]
---@param colour number[]?
---@return nil
function Overlay:_drawCanvasRoute(coords, colour)
  local cr, cg, cb = rgb(colour)
  local col = Vector4.new(cr, cg, cb, 0.9)
  local edge = Vector4.new(0, 0, 0, 0.55)

  -- Corners are rounded per unbroken run: a point that will not project breaks the line, and
  -- smoothing across the gap would bend the two halves towards each other.
  -- Lines are butt-capped, so two of them meeting at an angle leave a notch on the outside of the
  -- joint. Running each segment half a width past both of its inner ends fills them in.
  local function polyline(pts, px, tint)
    local half = px * 0.5
    for i = 1, #pts - 1 do
      local p, q = pts[i], pts[i + 1]
      local dx, dy = q.x - p.x, q.y - p.y
      local len = math.sqrt(dx * dx + dy * dy)
      if len > 0 then
        local ex, ey = dx / len * half, dy / len * half
        local sx, sy = p.x, p.y
        local tx, ty = q.x, q.y
        if i > 1 then
          sx, sy = sx - ex, sy - ey
        end
        if i < #pts - 1 then
          tx, ty = tx + ex, ty + ey
        end
        self.canvas:AddLine(sx, sy, tx, ty, px, tint)
      end
    end
  end

  local run = {}
  local function flush()
    if #run > 1 then
      local pts = roundCorners(run)
      polyline(pts, ROUTE_PX + 2, edge)
      polyline(pts, ROUTE_PX, col)
    end
    run = {}
  end

  for i = 1, #coords do
    local c = coords[i]
    local pt = ScreenConvert.CoordGridToScreen(c, 0)
    if pt then
      local up = ScreenConvert.CoordGridToScreen(c, ROUTE_PROBE_FINE)
      if up == nil or up.y >= pt.y then pt = nil end
    end
    if pt == nil then
      flush()
    else
      run[#run + 1] = { x = pt.x, y = pt.y }
    end
  end
  flush()
end

---A cross on the canvas at a world tile. Canvas draws in screen space, so it stays visible
---through terrain.
---@param coord CoordGrid
---@param size number? Half-width in pixels
---@param colour Vector4?
function Overlay:drawCross(coord, size, colour)
  if not coord or not self.canvas then return end
  if not self:ensureLayer() then return end

  local at = ScreenConvert.CoordGridToScreen(coord, 0)
  if not at then return end
  if at.x ~= at.x or at.y ~= at.y then return end

  local h = size or CROSS_PX
  local col = colour or Vector4.new(1.0, 0.1, 0.1, 0.95)
  self.canvas:AddLine(at.x - h, at.y - h, at.x + h, at.y + h, 4, col)
  self.canvas:AddLine(at.x - h, at.y + h, at.x + h, at.y - h, 4, col)
end

---A filled disc on the canvas, which sits behind every pooled sprite.
---@param cx number
---@param cy number
---@param r number
---@param colour Vector4
function Overlay:drawDisc(cx, cy, r, colour)
  if not self.canvas then return end
  -- a projection can hand back values the native call will not accept
  if cx ~= cx or cy ~= cy or r ~= r then return end
  if math.abs(cx) > 1e5 or math.abs(cy) > 1e5 or r <= 0 then return end
  local segments = 20
  local step = (2 * math.pi) / segments
  for i = 0, segments - 1 do
    local a0, a1 = i * step, (i + 1) * step
    self.canvas:AddTriangle(cx, cy, cx + math.cos(a0) * r, cy + math.sin(a0) * r, cx + math.cos(a1) * r, cy + math.sin(a1) * r, colour)
  end
end

---Draws an arrow at the given coord, drawing it at the edge of the screen if outside of game view
---@param coord CoordFine
---@param opts { onlyShowEdge: boolean?, maxDistance: integer?, iconHeight: number?, iconItem: integer|integer[]?, npcUID: integer?, arrowHeight: number?}?
function Overlay:markTarget(coord, opts)
  if not Settings.showsTargetMarkers() or self.inWorldmap then return end
  if not coord or not self.origin then return end
  if not self:ensureLayer() then return end
  opts = opts or {}

  local grid = coord:ToCoordGrid()
  self._hintArrowIndex = self._hintArrowIndex + 1
  local native = Settings.get("arrows")
    and not opts.onlyShowEdge
    and self.hints:arrow("target:" .. self._hintArrowIndex, coord, opts.npcUID, false, opts.arrowHeight)

  --because screenconvert returns coords on screen even if they're super far away (e.g camera is anbled very flat)
  --we do an additional check for distance
  --if this is true, the arrow will be rendered at the edge regardless
  local tooFar = self.tileDistance(grid, self.origin) > (opts.maxDistance or MAX_ARROW_DISTANCE)
  local screen = ScreenConvert.CoordFineToScreen(coord, opts.arrowHeight or ARROW_HEIGHT_FINE)

  local w, h = self.gameAreaW or 0, self.gameAreaH or 0

  if not screen or tooFar then
    if not Camera.IsAvailable() then return end
    local cam, foc = Camera.GetPosition(), Camera.GetFocusPosition()
    local ex, ey, angle = self:farTargetEdge(coord, w, h, ARROW_EDGE_MARGIN, cam, foc)
    if ex and ey and angle then
      self:drawEdgeArrow(ex, ey, angle)
      self:drawDistanceLabel(ex, ey, grid)
    end
    return
  end

  local onScreen = (w == 0 or h == 0) or (screen.x >= 0 and screen.y >= 0 and screen.x <= w and screen.y <= h)
  if onScreen and not tooFar and not opts.onlyShowEdge then
    if not native then self:drawArrow(screen) end
    if opts.iconItem or self.iconItem then
      local iconAt = ScreenConvert.CoordFineToScreen(coord, opts.iconHeight or ICON_HEIGHT_FINE) or screen
      self:drawItemIcon(iconAt, opts.iconItem)
    end
  else
    local ex, ey = Overlay.edgePoint(w / 2, h / 2, screen.x, screen.y, w, h, ARROW_EDGE_MARGIN)
    local angle = Overlay.angleTo(w / 2, h / 2, screen.x, screen.y)
    if ex and ey and angle then
      self:drawEdgeArrow(ex, ey, angle)
      self:drawDistanceLabel(ex, ey + ARROW_H / 2 + 2, grid)
    end
  end
end

---@class GuidanceTarget
---@field coord CoordGrid
---@field fine CoordFine?
---@field npcUID integer?
---@field arrowHeight number?
---@field sceneLoaded boolean? True for a resolved entity, false for an unresolved entity, nil for a tile

---@param target GuidanceTarget
function Overlay:drawNavigationPointer(target)
  if not Settings.get("pointer") or self.inWorldmap then return end

  local originFine = self.originFine
  if not originFine then return end

  local dx = target.coord.x * FINE - originFine.x + HALF
  local dz = target.coord.z * FINE - originFine.z + HALF
  local length = math.sqrt(dx * dx + dz * dz)
  if length <= 5 * FINE then return end -- don't show it when we get too close

  local ux, uz = dx / length, dz / length
  local r = math.min(FINE, length)

  local edge = CoordFine.new(originFine.level, originFine.x + ux * r, originFine.z + uz * r)
  local ahead = CoordFine.new(originFine.level, originFine.x + ux * (r + 2 * FINE), originFine.z + uz * (r + 2 * FINE))

  local edgeScreen = ScreenConvert.CoordFineToScreen(edge, 0)
  local aheadScreen = ScreenConvert.CoordFineToScreen(ahead, 0)
  if not edgeScreen or not aheadScreen then return end

  local angle = Overlay.angleTo(edgeScreen.x, edgeScreen.y, aheadScreen.x, aheadScreen.y)

  local arrow = self:nextArrow()
  if not arrow then return end
  arrow:SetPos(edgeScreen.x - ARROW_W / 2, edgeScreen.y - ARROW_H / 2)
  arrow.rotationRadians = angle
  arrow.colour = Vector4.new(1.0, 1.0, 1.0, self.arrowAlpha or 1.0)
  arrow.hidden = false
end

---@param target GuidanceTarget?
---@return nil
function Overlay:guideTo(target)
  if not Settings.showsNavigation() then return end
  if not target or not self.origin or not self:ensureLayer() then return end
  local mapCoord = RegionMap.toSource(target.coord)
  if mapCoord and Settings.get("worldMap") then self.hints:worldMapTarget("map-target", mapCoord) end
  self:drawNavigationPointer(target)
end

---@return nil
function Overlay:clearHints() self.hints:clear() end

---Try to find an appropriate nearby coordinate for a very far coordinate,
---such that we can utilize ScreenConvert and render items near the edge of the screen in the same direction.
---@param coord CoordFine
---@param w integer
---@param h integer
---@param m integer Margin
---@param cam Vector3 Camera position
---@param foc Vector3 Camera focus position
---@return integer? x
---@return integer? y
---@return integer? angle Radians
function Overlay:farTargetEdge(coord, w, h, m, cam, foc)
  local o = self.origin
  if not o or w <= 0 or h <= 0 then return nil end

  local grid = coord:ToCoordGrid()
  local dx, dz = grid.x - o.x, grid.z - o.z
  if dx * dx + dz * dz < 1 then return nil end

  local fx, fz = foc.x - cam.x, foc.z - cam.z
  local horiz = math.sqrt(fx * fx + fz * fz)
  if horiz < 1e-6 then return nil end
  fx, fz = fx / horiz, fz / horiz -- camera forward on the ground

  -- right vector (assumes z increases "north"; flip the sign if mirrored)
  local rx, rz = fz, -fx

  local right = dx * rx + dz * rz
  local fwd = dx * fx + dz * fz

  -- foreshortening: top-down camera -> 1, near-horizontal camera -> small
  local drop = math.abs(cam.y - foc.y) -- vertical axis; adjust if yours differs
  local sinPitch = drop / math.sqrt(drop * drop + horiz * horiz)
  sinPitch = math.max(sinPitch, 0.2) -- keep the arrow from collapsing flat

  local sx, sy = right, -fwd * sinPitch -- screen y grows downward

  local cx, cy = w / 2, h / 2
  local ex, ey = Overlay.edgePoint(cx, cy, cx + sx, cy + sy, w, h, m)
  if not ex then return nil end
  return ex, ey, Overlay.angleTo(cx, cy, cx + sx, cy + sy)
end

function Overlay:endFrame()
  self.hints:endFrame()
  -- Canvas is cleared at beginFrame; do NOT clear here or we'd erase this frame's tile markers.
  -- endFrame only hides pooled sprites (arrows/labels/icons) that weren't used this frame.
  for i = self.arrowIndex + 1, POOL_SIZE do
    local a = self.arrows[i]
    if a then a.hidden = true end
  end
  for i = self.labelIndex + 1, POOL_SIZE do
    local t = self.labels[i]
    if t then t.hidden = true end
  end
  for i = self.itemIconIndex + 1, POOL_SIZE do
    local s = self.itemIcons[i]
    if s then s.hidden = true end
  end
  for i = self.iconIndex + 1, POOL_SIZE do
    local s = self.icons[i]
    if s then s.hidden = true end
  end
end

return Overlay
