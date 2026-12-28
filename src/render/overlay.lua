local InstanceSet = require("src/render/instance_set")
local NativeHints = require("src/render/native_hints")
local RegionMap = require("src/game/regionmap")
local RouteGuide = require("src/render/route_guide")
local Settings = require("src/core/settings")
local Shapes = require("src/render/shapes")
local Util = require("src/util")

---Overlay takes care of all highlights and draws that are happening on the UI level, using sprites and canvasses.
---Additionally, it keeps track of things such as the bouncing of opacities, which can be utilize by other highlights.
---
---We maintain a preloaded sprite pool (POOL_SIZE) per type set to hidden. Creating, managing, and destroying
---sprites each frame would be costly, and the overlay lacks direct references to its callers to keep a list of 'active' sprites.
---@class Overlay
---@field layer ui.Layer?
---@field topLayer ui.Layer?
---@field topBubbles ui.Canvas[]?
---@field topBubbleLooks table<integer, string>?
---@field canvas ui.Canvas?
---@field arrows ui.Sprite[]
---@field labels ui.Text[]
---@field itemIcons ui.Sprite[]
---@field icons ui.Sprite[]
---@field topIcons ui.Sprite[]
---@field note ui.Text? the step's note, from setOverlayText
---@field tileLabels ui.Text[]? text written on marked tiles, built with the layer
---@field tileLabelIndex integer?
---@field bubbles ui.Canvas[]? one per item bubble, built with the layer
---@field bubbleIndex integer?
---@field bubbleLooks table<integer, string>? what each bubble canvas has drawn on it
---@field index integer
---@field arrowIndex integer
---@field labelIndex integer
---@field iconIndex integer
---@field itemIconIndex integer
---@field topIconIndex integer
---@field disabled boolean
---@field hints NativeHints
---@field shapes InstanceSet
---@field showTiles boolean Whether tile markers are drawn
---@field showGroundItems boolean Whether dropped items are highlighted
---@field inWorldmap boolean
---@field private _hintArrowIndex integer
---
---@field CYAN number[]
---@field WARN number[]
---
---@field origin CoordGrid?
---@field iconItem any?
---@field time integer?
---@field boxAlpha number?
---@field arrowAlpha number?
---@field bobY number?
---@field gameAreaW integer?
---@field gameAreaH integer?
---@field private _noteText string?
---@field private _noteShown boolean?
---@field private _diag boolean?
---@field private _probeKey any?
---@field private _warned boolean
local Overlay = {}
Overlay.__index = Overlay

Overlay.CYAN = { 0.0, 1.0, 1.0 }
Overlay.WARN = { 1.0, 0.55, 0.0 }
-- the soft shadow under an item bubble
local BUBBLE_SHADOW = Vector4.new(0, 0, 0, 0.35)
local BUBBLE_SHADOW_DROP = 3
-- bubbles drawn once each, then moved
local BUBBLE_POOL = 4
local BUBBLE_MARGIN = 3

local FINE = 512
local HALF = FINE / 2

local POOL_SIZE = 16
local MARKER_PX = 28
local ARROW_EDGE_MARGIN = 56
local ARROW_W, ARROW_H = 40, 52
local ARROW_HEIGHT_FINE = 900
local ITEM_ICON_PX = 30
local ICON_HEIGHT_FINE = 100
-- an item sprite's own size
local WORLD_ITEM_W, WORLD_ITEM_H = 36, 32
local CROSS_PX = 14
local WORLD_ITEM_PAD = 4
local TAIL_HALF, TAIL_LEN, TAIL_TIP_R = 9, 11, 2.5
local BUBBLE_OUTLINE_PX = 3
-- the small bubble on a backpack slot
local SLOT_BUBBLE_SCALE, SLOT_BUBBLE_OUTLINE_PX = 0.57, 2
local SLOT_BUBBLE_PX, SLOT_ICON_PX = 34, 20
local MAX_ARROW_DISTANCE = 50
-- tiles past which a target gets no arrow
local ARROW_RANGE = 375
-- tiles past which an icon gives way to the arrow
local ICON_RANGE = 15
-- 3D ground compass ring around the player (distances in fine units; 512 = 1 tile)
local COMPASS_RING_INNER = 285
local COMPASS_RING_OUTER = 320
local COMPASS_RING_SEGMENTS = 24
local COMPASS_CHEVRON_BACK = 340
local COMPASS_CHEVRON_NOTCH = 430
local COMPASS_CHEVRON_TIP = 620
local COMPASS_CHEVRON_HALF_W = 190
-- Quantize chevron heading to 1/36 rad (~1.6 deg) so tiny jitter does not rebuild the mesh.
local CHEVRON_ANGLE_STEPS = 36
-- Fade the ring in linearly between 5 and 10 tiles away; hidden within 5 tiles.
local COMPASS_FADE_MIN = 5 * FINE
local COMPASS_FADE_MAX = 10 * FINE
-- Negative offset places the tile count behind the ring, opposite the chevron.
local COMPASS_LABEL_OFFSET = -(COMPASS_RING_OUTER + 130)
local NAV_LABEL_W, NAV_LABEL_H = 110, 14
-- Flush with the ground (0 overrides InstanceSet's default 78); ignoreDepth prevents clipping on slopes.
local COMPASS_OPTS = { heightOffset = 0, ignoreDepth = true }

-- Reused across frames so 3D navigation allocates no tables or closures per frame.
local navSource = { x = 0, y = 0, z = 0 }
local navDirX, navDirZ = 0, 0

local function buildNavRing() return Shapes.buildCompassRing(COMPASS_RING_INNER, COMPASS_RING_OUTER, COMPASS_RING_SEGMENTS) end
local function buildNavChevron()
  return Shapes.buildCompassChevron(
    navDirX,
    navDirZ,
    COMPASS_CHEVRON_BACK,
    COMPASS_CHEVRON_NOTCH,
    COMPASS_CHEVRON_TIP,
    COMPASS_CHEVRON_HALF_W
  )
end

---@param label ui.Text
---@param level integer
---@param from Vector3
---@return boolean placed
local function placeNavLabel(label, level, from)
  local anchor = CoordFine.new(level, from.x + navDirX * COMPASS_LABEL_OFFSET, from.z + navDirZ * COMPASS_LABEL_OFFSET)
  local screen = ScreenConvert.CoordFineToScreen(anchor, 0)
  if not screen then return false end
  label:SetPos(screen.x - NAV_LABEL_W / 2, screen.y - NAV_LABEL_H / 2)
  return true
end
local ROUTE_PROBE_FINE = 512
local ROUTE_PX = 3
local ROUTE_ROUND_PX = 14
local ROUTE_ARC_STEPS = 5
local ROUTE_MAX_WALK = 128
local ROUTE_CHEVRON_SPACING_TILES = 3
local ROUTE_CHEVRON_LENGTH_TILES = 0.35
local ROUTE_CHEVRON_HALF_WIDTH_TILES = 0.32
-- step notes, from setOverlayText
local NOTE_W, NOTE_H = 300, 60
local NOTE_CLEARANCE = 96
local NOTE_HEIGHT_FINE = 700
local NOTE_COLOUR = "FF8C00"
local ROUTE_COLOUR, ROUTE_EDGE = Vector4.new(0.0, 1.0, 1.0, 0.9), Vector4.new(0, 0, 0, 0.55)
local NONE = {}
local TILE_LABEL_W, TILE_LABEL_H = 160, 18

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
  o.topIcons = {}
  o.index = 0
  o.arrowIndex = 0
  o.labelIndex = 0
  o.itemIconIndex = 0
  o.iconIndex = 0
  o.topIconIndex = 0
  o.disabled = false
  o.hints = NativeHints.new()
  o.shapes = InstanceSet.new()
  o._hintArrowIndex = 0
  o.showTiles = true
  o.showGroundItems = true
  o._warned = false
  o.origin = nil

  return o
end

---Set the origin of the overlay, usually the player position
---@param coord CoordGrid
function Overlay:setOrigin(coord) self.origin = coord end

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
---@param a {x: integer, z: integer}
---@param b {x: integer, z: integer}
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
  if self.layer then return true end

  -- sized by the game view
  local area = ui.Interfaces:GetComponent(id.Component.TOPLEVEL_V2__GAME_AREA)
  if not area then
    self:_warnOnce("game area component not loaded")
    return false
  end
  self.gameAreaW, self.gameAreaH = area.width, area.height

  -- drawn under plugin windows
  local parent = ui.Interfaces:GetComponent(id.Component.TOPLEVEL_V2__PLUGIN_BUILD_LAYER_BOTTOM)
  if not parent then return false end
  self.layer = ui.Layer.new(parent --[[@as ui.ComponentCollection]])
  self.layer:SetPos(0, 0)
  self.layer:SetSize(0, 0, 1.0, 1.0)

  local m = ui.Canvas.new(self.layer)
  m:SetSize(0, 0, 1, 1)
  self.canvas = m
  m:Clear()

  -- under the item sprites
  self.bubbles, self.bubbleLooks = {}, {}
  for i = 1, BUBBLE_POOL do
    local b = ui.Canvas.new(self.layer)
    b.hidden = true
    self.bubbles[i] = b
  end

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
    s:SetSize(WORLD_ITEM_W, WORLD_ITEM_H)
    -- as the backpack draws them
    s.outlineWidth = 1
    s.shadowRGBA = 0x333333FF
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

  self.tileLabels = {}
  for i = 1, POOL_SIZE do
    local t = ui.Text.new(self.layer)
    t:SetSize(TILE_LABEL_W, TILE_LABEL_H)
    t.font = id.Font.MUSEO_SANS_15PT_REGULAR
    t.alignHorizontal, t.alignVertical = ui.AlignMode.CENTRE, ui.AlignMode.CENTRE
    t.isShadowed, t.clickthrough, t.hidden = true, true, true
    self.tileLabels[i] = t
  end

  local note = ui.Text.new(self.layer)
  note:SetSize(NOTE_W, NOTE_H)
  note.font = id.Font.MUSEO_SANS_15PT_REGULAR
  note.alignHorizontal, note.alignVertical = ui.AlignMode.CENTRE, ui.AlignMode.BOTTOMRIGHT
  note.maxLines, note.isShadowed, note.clickthrough, note.hidden = 0, true, true, true
  self.note = note

  local navLabel = ui.Text.new(self.layer)
  navLabel:SetSize(NAV_LABEL_W, NAV_LABEL_H)
  navLabel.font = id.Font.MUSEO_SANS_15PT_REGULAR
  navLabel.alignHorizontal, navLabel.alignVertical = ui.AlignMode.CENTRE, ui.AlignMode.CENTRE
  navLabel.clickthrough, navLabel.hidden = true, true
  self.navLabel = navLabel

  self.layer:MoveToBack()

  -- Some icon highlights we want ABOVE, such as an icon above an item in inv
  local topParent = ui.Interfaces:GetComponent(id.Component.TOPLEVEL_V2__PLUGIN_BUILD_LAYER_TOP)
  if not topParent then return false end
  self.topLayer = ui.Layer.new(topParent --[[@as ui.ComponentCollection]])
  self.topLayer:SetPos(0, 0)
  self.topLayer:SetSize(0, 0, 1.0, 1.0)

  self.topBubbles, self.topBubbleLooks = {}, {}
  for i = 1, BUBBLE_POOL do
    local b = ui.Canvas.new(self.topLayer)
    b:SetSize(SLOT_BUBBLE_PX, SLOT_BUBBLE_PX)
    b.hidden = true
    b.clickthrough = true
    self.topBubbles[i] = b
  end

  for i = 1, POOL_SIZE do
    local s = ui.Sprite.new(self.topLayer)
    s:SetSize(SLOT_ICON_PX, SLOT_ICON_PX)
    s.clickthrough = true
    s.hidden = true
    self.topIcons[i] = s
  end

  return true
end

---Tear down the layer (and with it every pooled child component).
function Overlay:destroy()
  if self.topLayer then pcall(function() self.topLayer:Destroy() end) end
  if self.layer then pcall(function() self.layer:Destroy() end) end
  self:reset()
end

---Drop all component references so the next frame rebuilds them; the old ones
---are dead after the client rebuilds the game-area interface (cutscenes do this).
function Overlay:reset()
  self.hints:clear()
  if self.shapes then self.shapes:clear() end
  self._navActive = false
  self._navLabelShown = false
  self.navLabel = nil
  self.layer = nil
  self.canvas = nil
  self.arrows = {}
  self.labels = {}
  self.itemIcons = {}
  self.icons = {}
  self.tileLabels = {}
  self.bubbles, self.bubbleLooks = {}, {}
  self.topLayer = nil
  self.topIcons = {}
  self.topBubbles, self.topBubbleLooks = {}, {}
  self.note, self._noteText = nil, nil
end

function Overlay:beginFrame(dt)
  self.hints:beginFrame(dt)
  if self.shapes then self.shapes:beginFrame() end
  self._navActive = false
  self._navLabelShown = false
  self._hintArrowIndex = 0
  self.index = 0
  self.arrowIndex = 0
  self.labelIndex = 0
  self.itemIconIndex = 0
  self.iconIndex = 0
  self.topIconIndex = 0
  self.tileLabelIndex = 0
  self.bubbleIndex = 0
  self.iconItem = nil
  self._noteShown = false

  self.time = (self.time or 0) + dt
  local p = Settings.get("pulse") and (0.5 + 0.5 * math.sin(self.time * 5)) or 0.75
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

---@param icon (integer|MarkerIcon)? an item id, or a { sprite = ... } table
function Overlay:setIconItem(icon) self.iconItem = icon end

---@param tiles integer? nil for the default range
function Overlay:setArrowRange(tiles) self.arrowRange = tiles end

---@return ui.Sprite?
function Overlay:nextIcon()
  if not self:ensureLayer() then return nil end
  self.iconIndex = self.iconIndex + 1
  return self.icons[self.iconIndex]
end

function Overlay:nextTopIcon()
  if not self:ensureLayer() then return nil end
  self.topIconIndex = self.topIconIndex + 1
  return self.topIcons[self.topIconIndex]
end

---A tile marked with an arbitrary sprite floating above it.
---@param coord CoordGrid?
---@param spriteId integer
---@param height integer? above the ground, in fine units
function Overlay:drawIconMarker(coord, spriteId, height)
  if not coord or self.inWorldmap then return end
  if not self:ensureLayer() then return end

  local screen = ScreenConvert.CoordGridToScreen(coord, height or ICON_HEIGHT_FINE)
  if not screen then return end

  local s = self:nextIcon()
  if not s then return end

  s.spriteID = spriteId
  s:SetPos(screen.x - ITEM_ICON_PX / 2, screen.y - ITEM_ICON_PX)
  s.hidden = false
end

---A tile marked with an item floating above it.
---@param coord CoordGrid?
---@param objId integer
---@param height integer? above the ground, in fine units
function Overlay:drawObjIconMarker(coord, objId, height)
  if not coord or self.inWorldmap then return end
  if not self:ensureLayer() then return end

  local screen = ScreenConvert.CoordGridToScreen(coord, height or ICON_HEIGHT_FINE)
  if not screen then return end

  local s, w, h = self:_iconSprite(objId)
  if not s then return end

  s:SetPos(screen.x - w / 2, screen.y - h)
  s.hidden = false
end

---@param icon integer|MarkerIcon a bare number is an item
---@return ui.Sprite?, number, number
---@private
function Overlay:_iconSprite(icon)
  local item, sprite = icon, nil
  if type(icon) == "table" then
    item, sprite = icon.item, icon.sprite
  end

  if sprite then
    local s = self:nextIcon()
    if s then s.spriteID = sprite end
    return s, ITEM_ICON_PX, ITEM_ICON_PX
  end

  local s = self:nextItemIcon()
  if s then
    s:SetAssociatedObject(item --[[@as integer]])
  end
  return s, WORLD_ITEM_W, WORLD_ITEM_H
end

---Points on a circle or arc
---@param cx number
---@param cy number
---@param r number
---@param from number? radians; a full circle when nil
---@param to number?
---@return number[] xs, number[] ys
local function arc(cx, cy, r, from, to)
  local full = from == nil
  from, to = from or 0, to or (2 * math.pi)
  local segments = math.max(6, math.min(64, math.ceil(r * 1.25 * (to - from) / (2 * math.pi))))
  local xs, ys = {}, {}
  for i = 0, full and segments - 1 or segments do
    local a = from + (to - from) * i / segments
    xs[#xs + 1], ys[#ys + 1] = cx + math.cos(a) * r, cy + math.sin(a) * r
  end
  return xs, ys
end

---Triangle-fan fill
---@param canvas ui.Canvas
---@param xs number[]
---@param ys number[]
---@param colour Vector4
---@param centre number[]? for a shape that is not convex
local function fan(canvas, xs, ys, colour, centre)
  local n = #xs
  if centre then
    for i = 1, n do
      local j = i % n + 1
      canvas:AddTriangle(centre[1], centre[2], xs[i], ys[i], xs[j], ys[j], colour)
    end
    return
  end
  for i = 2, n - 1 do
    canvas:AddTriangle(xs[1], ys[1], xs[i], ys[i], xs[i + 1], ys[i + 1], colour)
  end
end

---Tail size and tip, grown by grow
---@param tipY number
---@param top number
---@param grow number
---@return number half, number len, number round, number tipCentre, number side
local function tailShape(tipY, top, grow)
  local half, len = TAIL_HALF, tipY - top
  local slant = math.sqrt(half * half + len * len)
  half, len = half + grow * slant / len, len + grow * slant / half
  slant = math.sqrt(half * half + len * len)
  local round = TAIL_TIP_R + grow
  -- side: where the sides meet the tip
  return half, len, round, top + len - round * slant / half, math.atan(half, len)
end

---A one-icon pin as one outline; nil if the tail starts outside the circle
---@param cx number
---@param cy number
---@param r number
---@param tipY number
---@param top number
---@param grow number
---@return number[]?, number[]?
local function pinOutline(cx, cy, r, tipY, top, grow)
  local half, len, round, tipCentre, side = tailShape(tipY, top, grow)
  local R = r + grow
  -- right side, from the circle's centre
  local ax, ay, dx, dy = half, top - cy, -half, len
  local a, b, c = dx * dx + dy * dy, 2 * (ax * dx + ay * dy), ax * ax + ay * ay - R * R
  if c >= 0 then return nil end
  local u = (-b + math.sqrt(b * b - 4 * a * c)) / (2 * a)
  local leave = math.atan(ay + u * dy, ax + u * dx)

  local xs, ys = arc(cx, cy, R, math.pi - leave, leave + 2 * math.pi)
  local tx, ty = arc(cx, tipCentre, round, side, math.pi - side)
  for i = 1, #tx do
    xs[#xs + 1], ys[#ys + 1] = tx[i], ty[i]
  end
  return xs, ys
end

---Capsule outline round a row of icons
---@param left number centre of the first disc
---@param right number centre of the last disc
---@param cy number
---@param r number
---@param tipX number?
---@param tipY number?
---@param top number
---@param grow number
---@return number[], number[]
local function capsuleOutline(left, right, cy, r, tipX, tipY, top, grow)
  local R = r + grow
  local xs, ys = arc(right, cy, R, -math.pi / 2, math.pi / 2)
  if tipX and tipY then
    local half, len, round, tipCentre, side = tailShape(tipY, top, grow)
    -- tail half-width at the bottom edge
    local w = half * (1 - (cy + R - top) / len)
    local tx, ty = arc(tipX, tipCentre, round, side, math.pi - side)
    xs[#xs + 1], ys[#ys + 1] = tipX + w, cy + R
    for i = 1, #tx do
      xs[#xs + 1], ys[#ys + 1] = tx[i], ty[i]
    end
    xs[#xs + 1], ys[#ys + 1] = tipX - w, cy + R
  end
  local lx, ly = arc(left, cy, R, math.pi / 2, 3 * math.pi / 2)
  for i = 1, #lx do
    xs[#xs + 1], ys[#ys + 1] = lx[i], ly[i]
  end
  return xs, ys
end

---The item pin, small and turned 45 degrees
---@param canvas ui.Canvas
---@param grow number
---@param colour Vector4
local function slotPin(canvas, grow, colour)
  local r, c = WORLD_ITEM_W / 2 + WORLD_ITEM_PAD, SLOT_BUBBLE_PX / 2
  local xs, ys = pinOutline(0, 0, r, r + TAIL_LEN, r - 4, grow / SLOT_BUBBLE_SCALE)
  if not xs or not ys then return end
  local k = SLOT_BUBBLE_SCALE * math.sqrt(0.5)
  for i, x in ipairs(xs) do
    xs[i], ys[i] = c + (ys[i] + x) * k, c + (ys[i] - x) * k
  end
  fan(canvas, xs, ys, colour, { c, c })
end

---What decides how a bubble is drawn
---@param count integer icons
---@return string
local function bubbleLook(count)
  return table.concat({
    count,
    tostring(Settings.get("itemBubbleOutline")),
    Settings.rgba("itemBubbleColour"),
    Settings.rgba("itemBubbleFill"),
  }, ":")
end

---A small bobbing bubble on a backpack slot's corner
---@param corner {x: number, y: number} the slot's top left
---@param spriteId integer
function Overlay:drawTopIconBubble(corner, spriteId)
  local s = self:nextTopIcon()
  local index = self.topIconIndex
  local canvas = self.topBubbles and self.topBubbles[index]
  if not s or not canvas then return end

  local look = bubbleLook(1)
  if self.topBubbleLooks[index] ~= look then
    self.topBubbleLooks[index] = look
    canvas:Clear()
    local c, r = SLOT_BUBBLE_PX / 2, (WORLD_ITEM_W / 2 + WORLD_ITEM_PAD) * SLOT_BUBBLE_SCALE
    self:drawDisc(c, c + SLOT_BUBBLE_OUTLINE_PX, r + SLOT_BUBBLE_OUTLINE_PX, BUBBLE_SHADOW, canvas)
    if Settings.get("itemBubbleOutline") then slotPin(canvas, SLOT_BUBBLE_OUTLINE_PX, Settings.vector("itemBubbleColour")) end
    slotPin(canvas, 0, Settings.vector("itemBubbleFill"))
  end

  local x, y = math.floor(corner.x + 0.5), math.floor(corner.y - (self.bobY or 0) / 2 + 0.5)
  canvas:SetPos(x - SLOT_BUBBLE_PX // 2, y - SLOT_BUBBLE_PX // 2)
  canvas.hidden = false
  s.spriteID = spriteId
  s:SetPos(x - SLOT_ICON_PX // 2, y - SLOT_ICON_PX // 2)
  s.hidden = false
end

---The arrow with the items in its head.
---@param screen {x: number, y: number} the arrow's tip
---@param itemIds integer|MarkerIcon|(integer|MarkerIcon)[]
---@return nil
function Overlay:drawItemIcon(screen, itemIds)
  if type(itemIds) ~= "table" or itemIds.sprite or itemIds.item then itemIds = { itemIds } end
  local r = WORLD_ITEM_W / 2 + WORLD_ITEM_PAD
  local step = r * 2 + 2
  local tipX, tipY = screen.x, screen.y - (self.bobY or 0)
  if tipX ~= tipX or tipY ~= tipY or math.abs(tipX) > 1e5 or math.abs(tipY) > 1e5 then return end

  local placedX, placedY = self:_placeBubble(tipX, tipY, #itemIds, r, step)
  if placedX and placedY then
    tipX, tipY = placedX, placedY
  elseif self.canvas then
    self:_drawBubble(self.canvas, tipX, tipY, #itemIds, r, step)
  end

  local left, y = tipX - step * (#itemIds - 1) / 2, tipY - TAIL_LEN - r
  local x = left
  for _, icon in ipairs(itemIds) do
    local s, iw, ih = self:_iconSprite(icon)
    if not s then return end
    s:SetPos(x - iw / 2, y - ih / 2)
    s.hidden = false
    x = x + step
  end
end

---Draws a bubble with its tip at tipX, tipY
---@param canvas ui.Canvas
---@param tipX number
---@param tipY number
---@param count integer icons
---@param r number
---@param step number
---@private
function Overlay:_drawBubble(canvas, tipX, tipY, count, r, step)
  local left, y = tipX - step * (count - 1) / 2, tipY - TAIL_LEN - r
  self:_drawPin(canvas, nil, nil, left, y + BUBBLE_SHADOW_DROP, r, step, count, BUBBLE_OUTLINE_PX, BUBBLE_SHADOW)
  if Settings.get("itemBubbleOutline") then
    self:_drawPin(canvas, tipX, tipY, left, y, r, step, count, BUBBLE_OUTLINE_PX, Settings.vector("itemBubbleColour"))
  end
  self:_drawPin(canvas, tipX, tipY, left, y, r, step, count, 0, Settings.vector("itemBubbleFill"))
end

---Places a pooled bubble, redrawn only when its look changes; nil when none is free
---@param tipX number
---@param tipY number
---@param count integer
---@param r number
---@param step number
---@return number?, number?
---@private
function Overlay:_placeBubble(tipX, tipY, count, r, step)
  local index = (self.bubbleIndex or 0) + 1
  local canvas = self.bubbles and self.bubbles[index]
  if not canvas then return nil end
  self.bubbleIndex = index

  local reach = r + BUBBLE_OUTLINE_PX + BUBBLE_MARGIN
  local w = math.ceil(step * (count - 1) + 2 * reach)
  local localX, localY = w / 2, reach + r + TAIL_LEN
  local look = bubbleLook(count)

  self.bubbleLooks = self.bubbleLooks or {}
  if self.bubbleLooks[index] ~= look then
    self.bubbleLooks[index] = look
    canvas:Clear()
    canvas:SetSize(w, math.ceil(localY + BUBBLE_OUTLINE_PX + BUBBLE_MARGIN + BUBBLE_SHADOW_DROP))
    self:_drawBubble(canvas, localX, localY, count, r, step)
  end

  local x, y = math.floor(tipX - localX + 0.5), math.floor(tipY - localY + 0.5)
  canvas:SetPos(x, y)
  canvas.hidden = false
  return x + localX, y + localY
end

---Tail and discs, grown by grow
---@param canvas ui.Canvas
---@param tipX number? nil draws no tail
---@param tipY number?
---@param left number centre of the first disc
---@param y number centre line of the discs
---@param r number disc radius
---@param step number between disc centres
---@param count integer discs
---@param grow number
---@param colour Vector4
---@private
function Overlay:_drawPin(canvas, tipX, tipY, left, y, r, step, count, grow, colour)
  if tipX and tipY and count == 1 then
    local xs, ys = pinOutline(left, y, r, tipY, y + r - 4, grow)
    if xs and ys then
      fan(canvas, xs, ys, colour, { left, y })
      return
    end
  end

  if count > 1 then
    local right = left + step * (count - 1)
    local xs, ys = capsuleOutline(left, right, y, r, tipX, tipY, y + r - 4, grow)
    fan(canvas, xs, ys, colour, { (left + right) / 2, y })
    return
  end

  if tipX and tipY then self:_drawTail(canvas, tipX, tipY, y + r - 4, grow, colour) end
  for i = 0, count - 1 do
    self:drawDisc(left + step * i, y, r + grow, colour, canvas)
  end
end

---The tail alone
---@param canvas ui.Canvas
---@param tipX number
---@param tipY number
---@param top number
---@param grow number
---@param colour Vector4
---@private
function Overlay:_drawTail(canvas, tipX, tipY, top, grow, colour)
  local half, len, round, tipCentre, side = tailShape(tipY, top, grow)
  local xs, ys = arc(tipX, tipCentre, round, side, math.pi - side)
  table.insert(xs, 1, tipX + half)
  table.insert(ys, 1, top)
  table.insert(xs, 1, tipX - half)
  table.insert(ys, 1, top)

  fan(canvas, xs, ys, colour)
end

---A step's note, shown above the player's head or above a tile
---@param text string
---@param at CoordGrid? the tile; the player when nil
function Overlay:drawNote(text, at)
  if self.inWorldmap or not self:ensureLayer() or not self.note then return end

  local fine, height = self:_noteAnchor(at)
  local screen = fine and ScreenConvert.CoordFineToScreen(fine, height)
  if not screen then return end

  if text ~= self._noteText then
    self._noteText = text
    self.note.content = formatStr("<col={}>{}</col>", NOTE_COLOUR, text)
  end
  self.note:SetPos(screen.x - NOTE_W / 2, screen.y - NOTE_H)
  self.note.hidden = false
  self._noteShown = true
end

---@param at CoordGrid?
---@return CoordFine?, number height above the ground
---@private
function Overlay:_noteAnchor(at)
  if at then return at:ToCoordFine(true), NOTE_HEIGHT_FINE end
  if not Player.IsAvailable() then return nil, 0 end

  local p = Player.GetEntity()
  local fine = CoordFine.new(p.coordGrid.level, p.position)
  local ground = World.GetGroundHeight(fine.level, fine.x, fine.z, HeightOffsetType.GROUND_DECOR)
  local box = p.aabb
  if not (box and ground) then return fine, NOTE_HEIGHT_FINE end
  return fine, math.max(0, box.maxY - ground) + NOTE_CLEARANCE
end

---Text written on a marked tile
---@param coord CoordGrid
---@param text string
---@param rgb integer 0xRRGGBB
function Overlay:drawTileLabel(coord, text, rgb)
  if self.inWorldmap or not self:ensureLayer() then return end
  local screen = ScreenConvert.CoordGridToScreen(coord, 0)
  if not screen then return end

  local index = (self.tileLabelIndex or 0) + 1
  local t = self.tileLabels and self.tileLabels[index]
  if not t then
    self:_warnOnce("tileLabelIndex was overflown, not all tile labels could be shown")
    return
  end
  self.tileLabelIndex = index

  local content = formatStr("<col={}>{}</col>", string.format("%06X", rgb), text)
  if t.content ~= content then t.content = content end
  t:SetPos(screen.x - TILE_LABEL_W / 2, screen.y - TILE_LABEL_H / 2)
  t.hidden = false
end

---@param x integer Screen X
---@param y integer Screen Y
---@param targetCoord {x: integer, z: integer}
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

---White, as see-through as the pulse has it
---@return Vector4
---@private
function Overlay:_arrowColour() return Settings.vectorOf(0xFFFFFF00 | math.floor((self.arrowAlpha or 1.0) * 255 + 0.5)) end

---@param cx number screen x to center the arrow on
---@param cy number screen y to center the arrow on
---@param angle number rotation in radians
function Overlay:drawEdgeArrow(cx, cy, angle)
  if not Settings.get("arrows") or self.inWorldmap then return false end
  local arrow = self:nextArrow()
  if not arrow then return false end

  arrow:SetPos(cx - ARROW_W / 2, cy - ARROW_H / 2)
  arrow.rotationRadians = angle
  arrow.colour = self:_arrowColour()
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
  arrow.colour = self:_arrowColour()
  arrow.hidden = false
  return true
end

-- reused by the next route
local points, pointsUsed = {}, 0
local lists, listsUsed = {}, 0

---@param x number
---@param y number
---@return {x: number, y: number}
local function point(x, y)
  pointsUsed = pointsUsed + 1
  local p = points[pointsUsed]
  if not p then
    p = {}
    points[pointsUsed] = p
  end
  p.x, p.y = x, y
  return p
end

---@param first any?
---@return any[]
local function list(first)
  listsUsed = listsUsed + 1
  local l = lists[listsUsed]
  if not l then
    l = {}
    lists[listsUsed] = l
  end
  Util.trim(l, 0)
  l[1] = first
  return l
end

---Replace each corner with a short arc, so a right-angled route reads as a drawn line rather than
---a chart. The cut is capped against both neighbours, so a corner between two short legs rounds by
---less rather than swallowing them.
---@param pts { x: number, y: number }[] screen points
---@return { x: number, y: number }[]
local function roundCorners(pts)
  if #pts < 3 then return pts end

  local out = list(pts[1])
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
      local p0 = point(b.x + (a.x - b.x) / back * r, b.y + (a.y - b.y) / back * r)
      local p2 = point(b.x + (c.x - b.x) / fwd * r, b.y + (c.y - b.y) / fwd * r)
      for s = 0, ROUTE_ARC_STEPS do
        local t = s / ROUTE_ARC_STEPS
        local u = 1 - t
        out[#out + 1] = point(u * u * p0.x + 2 * u * t * b.x + t * t * p2.x, u * u * p0.y + 2 * u * t * b.y + t * t * p2.y)
      end
    end
  end
  out[#out + 1] = pts[#pts]

  return out
end

---A route vertex on screen, or nil when it will not place or sits behind the camera
---@param c CoordGrid
---@return {x: number, y: number}?
local function routePoint(c)
  local pt = ScreenConvert.CoordGridToScreen(c, 0)
  if not pt then return nil end
  -- a point behind the camera still projects, mirrored; its raised copy then lands below it
  local up = ScreenConvert.CoordGridToScreen(c, ROUTE_PROBE_FINE)
  if up == nil or up.y >= pt.y then return nil end
  return point(pt.x, pt.y)
end

---Last tile from a towards b that places
---@param a CoordGrid placed
---@param b CoordGrid not placed
---@return {x: number, y: number}?
local function farthestPlaced(a, b)
  local dx, dz = b.x - a.x, b.z - a.z
  local steps = math.min(math.max(math.abs(dx), math.abs(dz)), ROUTE_MAX_WALK)
  local placed, unplaced, best = 0, steps, nil
  while unplaced - placed > 1 do
    local k = (placed + unplaced) // 2
    local x, z = a.x + dx * k // steps, a.z + dz * k // steps
    local pt = routePoint(CoordGrid.new(a.level, x // 64, z // 64, x % 64, z % 64))
    if pt then
      placed, best = k, pt
    else
      unplaced = k
    end
  end
  return best
end

---A polyline, joints overlapped to fill notches
---@param canvas any
---@param pts {x: number, y: number}[]
---@param px number
---@param tint Vector4
local function polyline(canvas, pts, px, tint)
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
      canvas:AddLine(sx, sy, tx, ty, px, tint)
    end
  end
end

---@param canvas any
---@param strokes {x: number, y: number}[][]
---@param px number
---@param tint Vector4
local function strokeAll(canvas, strokes, px, tint)
  for _, pts in ipairs(strokes) do
    polyline(canvas, pts, px, tint)
  end
end

---Runs split at gaps and floor changes
---@param coords (CoordGrid|false)[]
---@return CoordGrid[][]
local function worldRuns(coords)
  local runs, run = {}, {}
  for _, coord in ipairs(coords) do
    local prev = run[#run]
    if not coord or (prev and prev.level ~= coord.level) then
      if #run >= 2 then runs[#runs + 1] = run end
      run, prev = {}, nil
    end
    if coord and (not prev or prev.x ~= coord.x or prev.z ~= coord.z) then run[#run + 1] = coord end
  end
  if #run >= 2 then runs[#runs + 1] = run end
  return runs
end

---Screen distance between two points, 0 without q
---@param p {x: number, y: number}
---@param q {x: number, y: number}?
---@return number
local function screenGap(p, q)
  if not q then return 0 end
  return math.sqrt((q.x - p.x) ^ 2 + (q.y - p.y) ^ 2)
end

---Length of a world leg, in tiles
---@param a CoordGrid
---@param b CoordGrid
---@return number
local function legTiles(a, b) return math.sqrt((b.x - a.x) ^ 2 + (b.z - a.z) ^ 2) end

---Tiles along run to p
---@param run CoordGrid[]
---@param starts number[] tiles to each leg's start
---@param p CoordGrid?
---@return number?
local function locate(run, starts, p)
  if not p then return nil end
  for i = 1, #run - 1 do
    local into = RouteGuide.onLeg(p, run[i], run[i + 1])
    if into then return starts[i] + into end
  end
end

---Chevron spots as leg -> fractions along it
---@param run CoordGrid[]
---@param guides RouteGuides?
---@return table<integer, number[]>
local function spotsFor(run, guides)
  local starts, total = {}, 0
  for i = 1, #run - 1 do
    starts[i] = total
    total = total + legTiles(run[i], run[i + 1])
  end
  local ranges = {}
  if guides == true then
    ranges[1] = { 0, total }
  else
    for _, g in ipairs(guides or {}) do
      local from, to = locate(run, starts, g.first), locate(run, starts, g.last)
      if from or to then ranges[#ranges + 1] = { from or 0, to or total } end
    end
  end

  local spots = {}
  for _, range in ipairs(ranges) do
    local leg = 1
    for d = range[1] + ROUTE_CHEVRON_SPACING_TILES / 2, range[2], ROUTE_CHEVRON_SPACING_TILES do
      while leg < #run - 1 and d >= starts[leg + 1] do
        leg = leg + 1
      end
      local len, into = legTiles(run[leg], run[leg + 1]), d - starts[leg]
      -- keep clear of the rounded corners
      if into >= ROUTE_CHEVRON_LENGTH_TILES and len - into >= ROUTE_CHEVRON_LENGTH_TILES then
        spots[leg] = spots[leg] or {}
        table.insert(spots[leg], into / len)
      end
    end
  end
  for _, ts in pairs(spots) do
    table.sort(ts)
  end
  return spots
end

-- route plans by points table
local routePlans = setmetatable({}, { __mode = "k" })

---Runs and chevron spots, cached
---@param coords (CoordGrid|false)[]
---@param guides RouteGuides?
---@return { coords: CoordGrid[], spots: table<integer, number[]> }[]
local function routePlan(coords, guides)
  local cached = routePlans[coords]
  if cached and cached.guides == guides then return cached.plan end
  local plan = {}
  for _, run in ipairs(worldRuns(coords)) do
    plan[#plan + 1] = { coords = run, spots = spotsFor(run, guides) }
  end
  routePlans[coords] = { guides = guides, plan = plan }
  return plan
end

---Cuts one leg's line for its chevrons
---@param a CoordGrid
---@param b CoordGrid
---@param p {x: number, y: number} a on screen
---@param q {x: number, y: number} b on screen
---@param ts number[] fractions along the leg
---@param piece {x: number, y: number}[] the line so far
---@param line {x: number, y: number}[][]
---@param chevrons {x: number, y: number}[][]
---@return {x: number, y: number}[] piece the line after the last chevron
local function cutLeg(a, b, p, q, ts, piece, line, chevrons)
  local seg, tiles = screenGap(p, q), legTiles(a, b)
  if seg == 0 or tiles == 0 then return piece end
  local ux, uy = (q.x - p.x) / seg, (q.y - p.y) / seg
  local fa, fb = a:ToCoordFine(true), b:ToCoordFine(true)
  local sx, sz = -(fb.z - fa.z) / tiles, (fb.x - fa.x) / tiles
  local done = 0
  for _, t in ipairs(ts) do
    local x, z = fa.x + (fb.x - fa.x) * t, fa.z + (fb.z - fa.z) * t
    local tip = ScreenConvert.CoordFineToScreen(CoordFine.new(a.level, math.floor(x), math.floor(z)), 0)
    local side = ScreenConvert.CoordFineToScreen(CoordFine.new(a.level, math.floor(x + sx), math.floor(z + sz)), 0)
    if tip and side then
      -- larger axis, never the foreshortened one
      local tile = math.max(screenGap(tip, side), seg / tiles)
      local length = ROUTE_CHEVRON_LENGTH_TILES * tile
      -- only where this leg is drawn
      local s = (tip.x - p.x) * ux + (tip.y - p.y) * uy
      if s <= seg and s - length > done then
        local front = point(p.x + ux * s, p.y + uy * s)
        local back = point(front.x - ux * length, front.y - uy * length)
        piece[#piece + 1] = back
        if #piece > 1 then line[#line + 1] = roundCorners(piece) end
        local wx, wy = -uy * ROUTE_CHEVRON_HALF_WIDTH_TILES * tile, ux * ROUTE_CHEVRON_HALF_WIDTH_TILES * tile
        local chevron = list(point(back.x + wx, back.y + wy))
        chevron[2], chevron[3] = front, point(back.x - wx, back.y - wy)
        chevrons[#chevrons + 1] = chevron
        piece, done = list(front), s
      end
    end
  end
  return piece
end

---One run's line pieces and chevrons on screen
---@param run CoordGrid[]
---@param spots table<integer, number[]>
---@param line {x: number, y: number}[][]
---@param chevrons {x: number, y: number}[][]
local function drawRun(run, spots, line, chevrons)
  -- corners round within a run, never across gaps
  local piece = list()
  local function flush()
    if #piece > 1 then line[#line + 1] = roundCorners(piece) end
    piece = list()
  end
  ---Extends the line along leg i - 1
  ---@param i integer
  ---@param to {x: number, y: number}?
  local function extend(i, to)
    if not to then return end
    if #piece > 0 and spots[i - 1] then piece = cutLeg(run[i - 1], run[i], piece[#piece], to, spots[i - 1], piece, line, chevrons) end
    piece[#piece + 1] = to
  end
  for i = 1, #run do
    local pt = routePoint(run[i])
    if pt then
      -- resume from the nearest placed tile
      if #piece == 0 and i > 1 then piece[1] = farthestPlaced(run[i], run[i - 1]) end
      extend(i, pt)
    else
      if #piece > 0 then extend(i, farthestPlaced(run[i - 1], run[i])) end
      flush()
    end
  end
  flush()
end

---@alias RouteGuides true|{ first: CoordGrid?, last: CoordGrid? }[]

---The route line, with chevrons woven in
---@param coords (CoordGrid|false)[]? keep the same table between frames
---@param colour number[]? {r,g,b}
---@param guides RouteGuides? chevrons along the whole route, or between each guide's ends
function Overlay:drawRoute(coords, colour, guides)
  if not Settings.get("routes") or self.inWorldmap then return end
  if coords == nil or #coords < 2 then return end
  if not self:ensureLayer() then return end
  pointsUsed, listsUsed = 0, 0
  local line, chevrons = list(), list()
  for _, run in ipairs(routePlan(coords, guides)) do
    drawRun(run.coords, run.spots, line, chevrons)
  end

  local col = colour and Vector4.new(colour[1], colour[2], colour[3], 0.9) or ROUTE_COLOUR
  -- every outline first
  strokeAll(self.canvas, line, ROUTE_PX + 2, ROUTE_EDGE)
  strokeAll(self.canvas, chevrons, ROUTE_PX + 2, ROUTE_EDGE)
  strokeAll(self.canvas, line, ROUTE_PX, col)
  strokeAll(self.canvas, chevrons, ROUTE_PX, col)
end

---A route endpoint on the minimap; unused markers expire with this frame.
---@param key string
---@param coord CoordGrid?
function Overlay:drawMinimapTile(key, coord)
  if coord and Settings.get("routes") then self.hints:minimapTile(key, coord) end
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
---@param canvas ui.Canvas? the shared canvas when nil
function Overlay:drawDisc(cx, cy, r, colour, canvas)
  canvas = canvas or self.canvas
  if not canvas then return end
  -- a projection can hand back values the native call will not accept
  if cx ~= cx or cy ~= cy or r ~= r then return end
  if math.abs(cx) > 1e5 or math.abs(cy) > 1e5 or r <= 0 then return end
  local xs, ys = arc(cx, cy, r)
  fan(canvas, xs, ys, colour)
end

---In range, and not on a nearby floor
---@param grid {level: integer, x: integer, z: integer}
---@param near integer
---@return boolean
---@private
function Overlay:_wantsArrow(grid, near)
  local distance = self.tileDistance(grid, self.origin)
  return distance <= (self.arrowRange or ARROW_RANGE) and (grid.level == self.origin.level or distance > near)
end

-- the marked target's tile, refilled for each
local targetTile = {}

---Draws an arrow at the given coord, drawing it at the edge of the screen if outside of game view
---@return boolean
---@private
function Overlay:_uses3DPointer() return Settings.get("pointer") == true and (Settings.get("pointerStyle") or "ring") ~= "2d" end

---@param coord CoordFine
---@param opts { onlyShowEdge: boolean?, maxDistance: integer?, iconItem: integer|MarkerIcon|(integer|MarkerIcon)[]?, npcUID: integer?, arrowHeight: number?}?
function Overlay:markTarget(coord, opts)
  if not Settings.showsTargetMarkers() or self.inWorldmap then return end
  if not coord or not self.origin then return end
  if not self:ensureLayer() then return end
  opts = opts or NONE

  local grid = targetTile
  grid.level, grid.x, grid.z = coord.level, math.floor(coord.x / FINE), math.floor(coord.z / FINE)
  self._hintArrowIndex = self._hintArrowIndex + 1
  if not self:_wantsArrow(grid, opts.maxDistance or MAX_ARROW_DISTANCE) then return end
  local distance = self.tileDistance(grid, self.origin)
  -- up close, items replace the arrow
  local items = Settings.get("itemIcons") and (opts.iconItem or self.iconItem) or nil
  if distance > ICON_RANGE and Settings.get("arrows") then items = nil end
  local native = not items
    and Settings.get("arrows")
    and not opts.onlyShowEdge
    and self.hints:arrow("target:" .. self._hintArrowIndex, coord, opts.npcUID, false, opts.arrowHeight)

  --because screenconvert returns coords on screen even if they're super far away (e.g camera is anbled very flat)
  --we do an additional check for distance
  --if this is true, the arrow will be rendered at the edge regardless
  local tooFar = distance > (opts.maxDistance or MAX_ARROW_DISTANCE)
  local screen = ScreenConvert.CoordFineToScreen(coord, opts.arrowHeight or ARROW_HEIGHT_FINE)
  local suppressEdge = self:_uses3DPointer() and not opts.onlyShowEdge

  local w, h = self.gameAreaW or 0, self.gameAreaH or 0

  if not screen or tooFar then
    if suppressEdge or not Camera.IsAvailable() then return end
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
    if items then
      self:drawItemIcon(screen, items)
    elseif not native then
      self:drawArrow(screen)
    end
  elseif not suppressEdge then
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

---@param alpha number
---@return integer
local function compassColour(alpha) return Settings.rgba("pointerColour", math.max(0, math.min(1, alpha))) end

---@param target GuidanceTarget
function Overlay:drawNavigationPointer(target)
  if not Settings.get("pointer") or self.inWorldmap then return end
  if not self:_wantsArrow(target.coord, MAX_ARROW_DISTANCE) then return end

  if not self.origin or not Player.IsAvailable() then return end
  local level, from = self.origin.level, Player.GetEntity().position

  local dx = target.coord.x * FINE - from.x + HALF
  local dz = target.coord.z * FINE - from.z + HALF
  local length = math.sqrt(dx * dx + dz * dz)
  if length <= COMPASS_FADE_MIN then return end -- don't show it when we get too close

  local ux, uz = dx / length, dz / length
  local style = Settings.get("pointerStyle") or "ring"

  if style == "2d" then
    local r = math.min(FINE, length)

    local edge = CoordFine.new(level, from.x + ux * r, from.z + uz * r)
    local ahead = CoordFine.new(level, from.x + ux * (r + 2 * FINE), from.z + uz * (r + 2 * FINE))

    local edgeScreen = ScreenConvert.CoordFineToScreen(edge, 0)
    local aheadScreen = ScreenConvert.CoordFineToScreen(ahead, 0)
    if not edgeScreen or not aheadScreen then return end

    local angle = Overlay.angleTo(edgeScreen.x, edgeScreen.y, aheadScreen.x, aheadScreen.y)

    local arrow = self:nextArrow()
    if not arrow then return end
    arrow:SetPos(edgeScreen.x - ARROW_W / 2, edgeScreen.y - ARROW_H / 2)
    arrow.rotationRadians = angle
    arrow.colour = self:_arrowColour()
    arrow.hidden = false
    return
  end

  -- Linearly fade from 0 at 5 tiles to 1 at 10+ tiles.
  local distFade = math.min(1, (length - COMPASS_FADE_MIN) / (COMPASS_FADE_MAX - COMPASS_FADE_MIN))
  local groundY = World.GetGroundHeight(level, from.x, from.z, HeightOffsetType.GROUND_DECOR) or from.y or 0
  local angleBucket = math.floor(math.atan(uz, ux) * CHEVRON_ANGLE_STEPS + 0.5)
  navDirX, navDirZ = ux, uz

  -- Flat horizontal 3D ground compass ring + directional chevron (never warps on slopes).
  -- Ring stays subtle (20-32% opacity); chevron is brighter (up to 72% opacity).
  navSource.x, navSource.y, navSource.z = from.x, groundY, from.z
  local pulse = self.arrowAlpha or 0.75
  local ringAlpha = (0.20 + 0.12 * pulse) * distFade
  local chevAlpha = 0.72 * pulse * distFade

  self.shapes:update("nav-ring", "ring", buildNavRing, navSource, compassColour(ringAlpha), COMPASS_OPTS)
  self.shapes:update("nav-chevron", angleBucket, buildNavChevron, navSource, compassColour(chevAlpha), COMPASS_OPTS)
  self._navActive = true
  self:_drawNavDistance(level, from, target.coord)
end

---Draw the tile count behind the 3D ground pointer so the direction ahead stays clear.
---@param level integer
---@param from Vector3
---@param targetCoord CoordGrid
---@private
function Overlay:_drawNavDistance(level, from, targetCoord)
  if not Settings.get("distance") or self.inWorldmap or not self.navLabel then return end
  local dist = self.origin and Overlay.tileDistance(self.origin, targetCoord) or 0
  if dist < 2 then return end

  local t = self.navLabel
  if not placeNavLabel(t, level, from) then return end

  -- Drop the alpha byte (0xRRGGBBAA -> RRGGBB) for inline text colour markup.
  local rgb = string.format("%06X", (Settings.rgba("pointerColour", 1) >> 8) & 0xFFFFFF)
  local content = formatStr("<col={}>{} tiles</col>", rgb, dist)
  if t.content ~= content then t.content = content end
  t.hidden = false
  self._navLabelShown = true
end

---Keep 3D ground navigation locked to the player's live position on every render frame (Event.Draw).
function Overlay:syncNavigation()
  if not self._navActive or self.inWorldmap or not Player.IsAvailable() then return end
  local p = Player.GetEntity()
  if not p then return end
  local from = p.position
  local level = p.coordGrid and p.coordGrid.level or (self.origin and self.origin.level) or 0
  local groundY = World.GetGroundHeight(level, from.x, from.z, HeightOffsetType.GROUND_DECOR) or from.y or 0

  self.shapes:setTranslation("nav-ring", from.x, groundY, from.z)
  self.shapes:setTranslation("nav-chevron", from.x, groundY, from.z)

  if self._navLabelShown and self.navLabel then placeNavLabel(self.navLabel, level, from) end
end

---@param target GuidanceTarget?
---@return nil
function Overlay:guideTo(target)
  if not Settings.showsNavigation() then return end
  if not target or not self.origin or not self:ensureLayer() then return end
  local mapCoord = RegionMap.toSource(target.coord)
  if mapCoord and Settings.get("worldMap") then self.hints:worldMapTarget("map-target", mapCoord, self.inWorldmap) end
  self:drawNavigationPointer(target)
end

---@return nil
function Overlay:clearHints()
  self.hints:clear()
  if self.shapes then self.shapes:clear() end
  self._navActive = false
  self._navLabelShown = false
  if self.navLabel then self.navLabel.hidden = true end
end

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
  if self.shapes then self.shapes:endFrame() end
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
  for i = self.topIconIndex + 1, POOL_SIZE do
    local s = self.topIcons[i]
    if s then s.hidden = true end
  end
  for i = (self.tileLabelIndex or 0) + 1, POOL_SIZE do
    local t = self.tileLabels and self.tileLabels[i]
    if t then t.hidden = true end
  end
  for i = (self.bubbleIndex or 0) + 1, BUBBLE_POOL do
    local b = self.bubbles and self.bubbles[i]
    if b then b.hidden = true end
  end

  if self.note and not self._noteShown then self.note.hidden = true end
  if self.navLabel and not self._navLabelShown then self.navLabel.hidden = true end
  for i = self.topIconIndex + 1, BUBBLE_POOL do
    local b = self.topBubbles and self.topBubbles[i]
    if b then b.hidden = true end
  end
end

return Overlay
