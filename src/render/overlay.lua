-- World overlay renderer.

---@class Overlay
---@field layer ui.Layer?
---@field canvas ui.Canvas?
---@field arrows any[]
---@field labels any[]
---@field itemIcons any[]
---@field index integer
---@field arrowIndex integer
---@field labelIndex integer
---@field itemIconIndex integer
---@field disabled boolean
---
---@field CYAN number[]
---@field WARN number[]
---
---@field origin any?
---@field iconItem any?
---@field time integer?
---@field boxAlpha number?
---@field arrowAlpha number?
---@field bobY number?
---@field gameAreaW integer?
---@field gameAreaH integer?
---@field private _diag boolean?
---@field private _iconDiag any?
---@field private _probeKey any?
---@field private _warned boolean
local Overlay = {}
Overlay.__index = Overlay

Overlay.CYAN = { 0.0, 1.0, 1.0 }
Overlay.WARN = { 1.0, 0.55, 0.0 }

local POOL_SIZE = 16
local MARKER_PX = 28
local ARROW_W, ARROW_H = 40, 52
local ARROW_HEIGHT_FINE = 900
local ITEM_ICON_PX = 30

---@generic T
---@param self T
---@return T
function Overlay:new()
  local o = setmetatable({}, self)

  o.layer = nil
  o.arrows = {}
  o.labels = {}
  o.itemIcons = {}
  o.index = 0
  o.arrowIndex = 0
  o.labelIndex = 0
  o.itemIconIndex = 0
  o.disabled = false
  o._warned = false
  o.origin = nil

  return o
end

function Overlay:setOrigin(coord) self.origin = coord end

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

function Overlay.tileDistance(a, b)
  if type(a) ~= "table" or type(b) ~= "table" then return nil end
  return math.max(math.abs((a.x or 0) - (b.x or 0)), math.abs((a.z or 0) - (b.z or 0)))
end

function Overlay:warnOnce(msg)
  if not self._warned then
    self._warned = true
    if log then log("[quest-helper] overlay disabled: " .. tostring(msg)) end
  end
end

function Overlay:ensureLayer()
  if self.layer or self.disabled then return self.layer ~= nil end

  -- GAME_AREA since we want the overlay to be actually in game
  local parent = ui.Interfaces:GetComponent(id.Component.TOPLEVEL_V2__GAME_AREA)
  if not parent then error("game area component not loaded") end
  self.gameAreaW, self.gameAreaH = parent.width, parent.height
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
    s:SetSize(ITEM_ICON_PX, ITEM_ICON_PX)
    s.clickthrough = true
    s.hidden = true
    self.itemIcons[i] = s
  end
  self.layer:MoveToFront()

  return true
end

function Overlay:beginFrame(dt)
  self.index = 0
  self.arrowIndex = 0
  self.labelIndex = 0
  self.itemIconIndex = 0
  self.iconItem = nil
  self.time = (self.time or 0) + dt
  local p = 0.5 + 0.5 * math.sin(self.time * 5)
  self.boxAlpha = 0.28 + 0.42 * p
  self.arrowAlpha = 0.40 + 0.60 * p
  self.bobY = math.sin(self.time * 3) * 6
  if self.canvas then self.canvas:Clear() end
end

function Overlay:nextArrow()
  if not self:ensureLayer() then return nil end
  self.arrowIndex = self.arrowIndex + 1
  return self.arrows[self.arrowIndex]
end

function Overlay:nextLabel()
  if not self:ensureLayer() then return nil end
  self.labelIndex = self.labelIndex + 1
  return self.labels[self.labelIndex]
end

function Overlay:nextItemIcon()
  if not self:ensureLayer() then return nil end
  self.itemIconIndex = self.itemIconIndex + 1
  return self.itemIcons[self.itemIconIndex]
end

function Overlay:setIconItem(itemId) self.iconItem = itemId end

function Overlay:drawItemIcon(screen)
  local itemId = self.iconItem
  if itemId == nil or screen == nil then return end
  local s = self:nextItemIcon()
  if s == nil then return end
  local assocOk = pcall(function() s:SetAssociatedObject(itemId) end)
  s:SetPos(screen.x - ITEM_ICON_PX / 2, screen.y - MARKER_PX / 2 - ITEM_ICON_PX - 4)
  s.hidden = false

  if not self._iconDiag and log then
    self._iconDiag = true
    log(
      string.format(
        "[itemicon] item=%s assocOk=%s screen=%d,%d",
        tostring(itemId),
        tostring(assocOk),
        math.floor(screen.x or 0),
        math.floor(screen.y or 0)
      )
    )
  end
end

function Overlay:drawDistanceLabel(x, y, targetCoord)
  if self.origin == nil then return end
  local d = Overlay.tileDistance(self.origin, targetCoord)
  if d == nil or d < 2 then return end
  local t = self:nextLabel()
  if t == nil then return end
  local w = self.gameAreaW or 0
  local lx = x + MARKER_PX / 2 + 4
  if w > 0 and lx > w - 96 then lx = x - MARKER_PX / 2 - 94 end
  t:SetPos(lx, y - 7)
  t.content = "<col=00FFFF>" .. d .. " tiles</col>"
  t.hidden = false
end

---@param coord CoordGrid|CoordFine
---@param isFine boolean?
---@return boolean
function Overlay:drawArrow(coord, isFine)
  local arrow = self:nextArrow()
  if not arrow then return false end
  local p

  if isFine then
    p = ScreenConvert.CoordFineToScreen(coord--[[@as CoordFine]], ARROW_HEIGHT_FINE)
  else
    p = ScreenConvert.CoordGridToScreen(coord--[[@as CoordGrid]], ARROW_HEIGHT_FINE)
  end
  if not p then
    arrow.hidden = true
    return false
  end

  arrow:SetPos(p.x - ARROW_W / 2, p.y - ARROW_H - (self.bobY or 0))
  arrow.colour = Vector4.new(1.0, 1.0, 1.0, self.arrowAlpha or 1.0)
  arrow.hidden = false
  return true
end

local function rgb(c)
  c = c or { 0.0, 1.0, 1.0 }
  return c[1], c[2], c[3]
end

---@param coord CoordGrid|CoordFine
---@param colour { r: number, g: number, b: number}?
---@param isFine boolean?
function Overlay:markTile(coord, colour, isFine)
  if not coord then return end
  local built = self:ensureLayer()
  if not built then return end

  local fineMid = coord --[[@as CoordFine]]
  if not isFine then
    fineMid = coord--[[@as CoordGrid]]:ToCoordFine(true)
  end

  local fineBL = CoordFine.new(fineMid)
  local fineBR = CoordFine.new(fineMid)
  local fineTL = CoordFine.new(fineMid)
  local fineTR = CoordFine.new(fineMid)

  fineBL.position = fineBL.position + Vector3.new(-255.0, 0.0, -255.0)
  fineBR.position = fineBR.position + Vector3.new(255.0, 0.0, -255.0)
  fineTL.position = fineTL.position + Vector3.new(-255.0, 0.0, 255.0)
  fineTR.position = fineTR.position + Vector3.new(255.0, 0.0, 255.0)
  local posBL = ScreenConvert.CoordFineToScreen(fineBL, 0)
  local posBR = ScreenConvert.CoordFineToScreen(fineBR, 0)
  local posTL = ScreenConvert.CoordFineToScreen(fineTL, 0)
  local posTR = ScreenConvert.CoordFineToScreen(fineTR, 0)

  local cr, cg, cb = rgb(colour)
  local col = Vector4.new(cr, cg, cb, 1)

  if posBL ~= nil and posBR ~= nil and posTL ~= nil and posTR ~= nil then
    self.canvas:AddLine(posBL.x, posBL.y, posBR.x, posBR.y, 2, col)
    self.canvas:AddLine(posBL.x, posBL.y, posTL.x, posTL.y, 2, col)
    self.canvas:AddLine(posTL.x, posTL.y, posTR.x, posTR.y, 2, col)
    self.canvas:AddLine(posTR.x, posTR.y, posBR.x, posBR.y, 2, col)

    self.canvas:AddTriangle(posBL.x + 2, posBL.y - 2, posTL.x + 2, posTL.y + 2, posTR.x - 2, posTR.y + 2, 0x00000060)
    self.canvas:AddTriangle(posBL.x + 2, posBL.y - 2, posBR.x - 2, posBR.y - 2, posTR.x - 2, posTR.y + 2, 0x00000060)
  end
end

---Polyline through world coords; unprojectable vertices break the line.
---@param coords CoordGrid[]?
---@param colour number[]? {r,g,b}
function Overlay:drawRoute(coords, colour)
  if coords == nil or #coords < 2 then return end
  if not self:ensureLayer() then return end
  local cr, cg, cb = rgb(colour)
  local col = Vector4.new(cr, cg, cb, 0.85)
  local prev = nil
  for _, c in ipairs(coords) do
    local ok, p = pcall(ScreenConvert.CoordGridToScreen, c, 0)
    local pt = (ok and p) and p or nil
    if prev ~= nil and pt ~= nil then self.markerCanvas:AddLine(prev.x, prev.y, pt.x, pt.y, 3, col) end
    prev = pt
  end
end

function Overlay:markEntity(entity, colour)
  if entity == nil then return end
  self:markTarget(entity.coordGrid, colour)
end

function Overlay:markTarget(coord, colour)
  if not coord then return end
  if not self:ensureLayer() then return end

  local screen = ScreenConvert.CoordGridToScreen(coord, 0)

  local w, h = self.gameAreaW or 0, self.gameAreaH or 0
  local m = 24

  if not screen then
    local ex, ey = self:farTargetEdge(coord, w, h, m)
    self:drawDistanceLabel(ex, ey, coord)
    return
  end

  local onScreen = (w == 0 or h == 0) or (screen.x >= 0 and screen.y >= 0 and screen.x <= w and screen.y <= h)
  if onScreen then
    self:markTile(coord, colour)
    self:drawArrow(coord)
    self:drawItemIcon(screen)
  else
    local cx = (w > 0) and math.max(m, math.min(w - m, screen.x)) or screen.x
    local cy = (h > 0) and math.max(m, math.min(h - m, screen.y)) or screen.y
    self:drawDistanceLabel(cx, cy, coord)
  end
end

-- Build a box shape: 8 corners, positions are LOCAL (relative to translation).
-- BL corner of the base sits at the origin, matching how markBox receives src as BL.
local function buildBoxShape(width, height, depth)
  local shape = ShapeData.new()
  shape.positions = {
    -- bottom face (y = 0)
    Vector3.new(0, 0, 0), -- 0: BL
    Vector3.new(width, 0, 0), -- 1: BR
    Vector3.new(width, 0, depth), -- 2: FR
    Vector3.new(0, 0, depth), -- 3: FL
    -- top face (y = height)
    Vector3.new(0, height, 0), -- 4: BL
    Vector3.new(width, height, 0), -- 5: BR
    Vector3.new(width, height, depth), -- 6: FR
    Vector3.new(0, height, depth), -- 7: FL
  }
  -- shape.lines = {
  --   -- bottom face
  --   0,
  --   1,
  --   1,
  --   2,
  --   2,
  --   3,
  --   3,
  --   0,
  --   -- top face
  --   4,
  --   5,
  --   5,
  --   6,
  --   6,
  --   7,
  --   7,
  --   4,
  --   -- verticals connecting bottom to top
  --   0,
  --   4,
  --   1,
  --   5,
  --   2,
  --   6,
  --   3,
  --   7,
  -- }
  shape.tris = {
    -- bottom face (0,1,2,3) — winding flipped vs top since it faces down
    0,
    2,
    1,
    0,
    3,
    2,
    -- top face (4,5,6,7)
    4,
    5,
    6,
    4,
    6,
    7,
    -- front face (3,2,6,7)
    3,
    2,
    6,
    3,
    6,
    7,
    -- back face (0,1,5,4)
    0,
    5,
    1,
    0,
    4,
    5,
    -- left face (0,3,7,4)
    0,
    3,
    7,
    0,
    7,
    4,
    -- right face (1,2,6,5)
    1,
    2,
    6,
    1,
    6,
    5,
  }
  return shape
end

---@param src CoordFine
---@param width integer
---@param height integer
---@param depth integer?
function Overlay:markBox(src, width, height, depth, colour)
  local shape = buildBoxShape(width * 512, height * 512, (depth or width) * 512)

  ShapeList.Draw({
    shapeData = shape,
    translation = src.position,
    ignoreDepth = false,
    lineWidth = 2,
    colour = colour or 0x00FFFFA0,
  })
end

---@param coord CoordFine
---@param colour {r:  number, g: number, b: number}?
function Overlay:markTargetFine(coord, colour)
  if not coord then return end
  if not self:ensureLayer() then return end

  local screen = ScreenConvert.CoordFineToScreen(coord, 0)

  local w, h = self.gameAreaW or 0, self.gameAreaH or 0
  local m = 24

  if not screen then
    local ex, ey = self:farTargetEdge(coord, w, h, m)
    self:drawDistanceLabel(ex, ey, coord)
    return
  end

  local onScreen = (w == 0 or h == 0) or (screen.x >= 0 and screen.y >= 0 and screen.x <= w and screen.y <= h)
  if onScreen then
    self:markTile(coord, colour, true)
    self:drawArrow(coord, true)
    self:drawItemIcon(screen)
  else
    local cx = (w > 0) and math.max(m, math.min(w - m, screen.x)) or screen.x
    local cy = (h > 0) and math.max(m, math.min(h - m, screen.y)) or screen.y
    self:drawDistanceLabel(cx, cy, coord)
  end
end

function Overlay:farTargetEdge(coord, w, h, m)
  local o = self.origin
  if o == nil or w <= 0 or h <= 0 then return nil end
  local dx, dz = (coord.x or 0) - (o.x or 0), (coord.z or 0) - (o.z or 0)
  local len = math.sqrt(dx * dx + dz * dz)
  if len < 1 then return nil end
  local probe
  pcall(function()
    local Coords = require("src/coords")
    probe = Coords.worldPoint(math.floor((o.x or 0) + dx / len * 4 + 0.5), math.floor((o.z or 0) + dz / len * 4 + 0.5), o.level or 0)
  end)
  if probe == nil then return nil end
  local ok1, po = pcall(ScreenConvert.CoordGridToScreen, o, 0)
  local ok2, pp = pcall(ScreenConvert.CoordGridToScreen, probe, 0)
  if not ok1 or not ok2 or po == nil or pp == nil then return nil end
  return Overlay.edgePoint(po.x, po.y, pp.x, pp.y, w, h, m)
end

function Overlay:endFrame()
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
end

return Overlay
