-- World overlay renderer.
local Class = require("lib/class")

---@class (exact) Overlay
---@field new fun(...): Overlay
---@field layer ui.Layer?
---@field markers any[]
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
local Overlay = Class()

Overlay.CYAN = { 0.0, 1.0, 1.0 }
Overlay.WARN = { 1.0, 0.55, 0.0 }

local POOL_SIZE = 16
local MARKER_PX = 28
local ARROW_W, ARROW_H = 40, 52
local ARROW_HEIGHT_FINE = 900
local ITEM_ICON_PX = 30

function Overlay:init()
  self.layer = nil
  self.markers = {}
  self.arrows = {}
  self.labels = {}
  self.itemIcons = {}
  self.index = 0
  self.arrowIndex = 0
  self.labelIndex = 0
  self.itemIconIndex = 0
  self.disabled = false
  self._warned = false
  self.origin = nil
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
  if self.layer ~= nil or self.disabled then return self.layer ~= nil end
  local ok, err = pcall(function()
    local parent = ui.Interfaces:GetComponent(id.Component.TOPLEVEL_V2__GAME_AREA)
    if parent == nil then error("game area component not loaded") end
    pcall(function()
      self.gameAreaW, self.gameAreaH = parent.width, parent.height
    end)
    self.layer = ui.Layer.new(parent --[[@as ui.ComponentCollection]])

    self.layer:SetPos(0, 0)
    self.layer:SetSize(0, 0, 1.0, 1.0)
    for i = 1, POOL_SIZE do
      local m = ui.Rectangle.new(self.layer)
      m:SetSize(MARKER_PX, MARKER_PX)

      pcall(function() m.fill = true end)
      m.colour = Vector4.new(1.0, 1.0, 0.0, 0.5)
      m.hidden = true
      self.markers[i] = m
    end

    local arrowRes = nil
    pcall(function() arrowRes = Plugin.resources.questarrow end)
    if arrowRes == nil then pcall(function() arrowRes = Plugin.resources.images.questarrow end) end
    if log then
      local keys = {}
      pcall(function()
        for k in pairs(Plugin.resources) do
          keys[#keys + 1] = tostring(k)
        end
      end)
      log(
        "[arrowdbg] questarrow present="
          .. tostring(arrowRes ~= nil)
          .. " | Plugin.resources keys: "
          .. table.concat(keys, ",")
      )
    end
    for i = 1, POOL_SIZE do
      local a = ui.Sprite.new(self.layer)
      a:SetSize(ARROW_W, ARROW_H)
      if arrowRes ~= nil then pcall(function() a.sprite = arrowRes end) end
      a.hidden = true
      self.arrows[i] = a
    end

    for i = 1, POOL_SIZE do
      local t = ui.Text.new(self.layer)
      t:SetSize(90, 14)
      pcall(function() t.font = id.Font.MUSEO_SANS_15PT_REGULAR end)
      pcall(function() t.clickthrough = true end)
      t.hidden = true
      self.labels[i] = t
    end

    for i = 1, POOL_SIZE do
      local s = ui.Sprite.new(self.layer)
      s:SetSize(ITEM_ICON_PX, ITEM_ICON_PX)
      pcall(function() s.clickthrough = true end)
      s.hidden = true
      self.itemIcons[i] = s
    end
    pcall(function() self.layer:MoveToFront() end)
  end)
  if not ok then
    self.disabled = true
    self:warnOnce(err)
    return false
  end
  return true
end

function Overlay:beginFrame(dt)
  self.index = 0
  self.arrowIndex = 0
  self.labelIndex = 0
  self.itemIconIndex = 0
  self.iconItem = nil
  self.time = (self.time or 0) + (dt or 0.016)
  local p = 0.5 + 0.5 * math.sin(self.time * 5)
  self.boxAlpha = 0.28 + 0.42 * p
  self.arrowAlpha = 0.40 + 0.60 * p
  self.bobY = math.sin(self.time * 3) * 6
end

function Overlay:nextMarker()
  if not self:ensureLayer() then return nil end
  self.index = self.index + 1
  return self.markers[self.index]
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
  pcall(function() s.hidden = false end)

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
  pcall(function() t.content = "<col=00FFFF>" .. d .. " tiles</col>" end)
  t.hidden = false
end

function Overlay:drawArrow(coord)
  local arrow = self:nextArrow()
  if arrow == nil then return false end
  local ok, p = pcall(ScreenConvert.CoordGridToScreen, coord, ARROW_HEIGHT_FINE)
  if not ok or p == nil then
    arrow.hidden = true
    return false
  end
  arrow:SetPos(p.x - ARROW_W / 2, p.y - ARROW_H - (self.bobY or 0))
  pcall(function() arrow.colour = Vector4.new(1.0, 1.0, 1.0, self.arrowAlpha or 1.0) end)
  arrow.hidden = false
  return true
end

local function rgb(c)
  c = c or { 0.0, 1.0, 1.0 }
  return c[1], c[2], c[3]
end

function Overlay:markTile(coord, colour)
  if coord == nil then return end
  local built = self:ensureLayer()
  local ok, screen = pcall(ScreenConvert.CoordGridToScreen, coord, 0)
  if not self._diag and log then
    self._diag = true
    log(
      string.format(
        "[overlaydbg] built=%s proj_ok=%s screen=%s gameArea=%sx%s",
        tostring(built),
        tostring(ok),
        (ok and screen) and (math.floor(screen.x) .. "," .. math.floor(screen.y)) or "nil",
        tostring(self.gameAreaW),
        tostring(self.gameAreaH)
      )
    )
  end
  if not built then return end
  local marker = self:nextMarker()
  if marker == nil then return end
  if not ok or screen == nil then
    marker.hidden = true
    return
  end
  local cr, cg, cb = rgb(colour)
  pcall(function() marker.colour = Vector4.new(cr, cg, cb, self.boxAlpha or 0.5) end)
  marker:SetPos(screen.x - MARKER_PX / 2, screen.y - MARKER_PX / 2)
  marker.hidden = false
end

function Overlay:markEntity(entity, colour)
  if entity == nil then return end
  self:markTarget(entity.coordGrid, colour)
end

function Overlay:probeLog(coord, ok, screen)
  local key = coord.x .. "," .. coord.z .. "," .. coord.level
  if key == self._probeKey then return end
  self._probeKey = key
  if log then
    log(
      string.format(
        "[stepproj] coord=%s screen=%s gameArea=%sx%s",
        key,
        (ok and screen) and (math.floor(screen.x) .. "," .. math.floor(screen.y)) or "nil",
        tostring(self.gameAreaW),
        tostring(self.gameAreaH)
      )
    )
  end
end

function Overlay:markTarget(coord, colour)
  if coord == nil then return end
  if not self:ensureLayer() then return end
  local cr, cg, cb = rgb(colour)
  local ok, screen = pcall(ScreenConvert.CoordGridToScreen, coord, 0)
  self:probeLog(coord, ok, screen)
  local marker = self:nextMarker()
  if marker == nil then return end

  local w, h = self.gameAreaW or 0, self.gameAreaH or 0
  local m = 24
  local edgeAlpha = 0.55 + 0.35 * ((self.boxAlpha or 0.5) - 0.28) / 0.42

  if not ok or screen == nil then
    local ex, ey = self:farTargetEdge(coord, w, h, m)
    if ex == nil then
      marker.hidden = true
      return
    end
    pcall(function() marker.colour = Vector4.new(cr, cg, cb, edgeAlpha) end)
    marker:SetPos(ex - MARKER_PX / 2, ey - MARKER_PX / 2)
    marker.hidden = false
    self:drawDistanceLabel(ex, ey, coord)
    return
  end

  local onScreen = (w == 0 or h == 0)
    or (screen.x >= 0 and screen.y >= 0 and screen.x <= w and screen.y <= h)
  if onScreen then
    pcall(function() marker.colour = Vector4.new(cr, cg, cb, self.boxAlpha or 0.5) end)
    marker:SetPos(screen.x - MARKER_PX / 2, screen.y - MARKER_PX / 2)
    self:drawArrow(coord)
    self:drawItemIcon(screen)
  else
    local cx = (w > 0) and math.max(m, math.min(w - m, screen.x)) or screen.x
    local cy = (h > 0) and math.max(m, math.min(h - m, screen.y)) or screen.y
    pcall(function() marker.colour = Vector4.new(cr, cg, cb, edgeAlpha) end)
    marker:SetPos(cx - MARKER_PX / 2, cy - MARKER_PX / 2)
    self:drawDistanceLabel(cx, cy, coord)
  end
  marker.hidden = false
end

function Overlay:farTargetEdge(coord, w, h, m)
  local o = self.origin
  if o == nil or w <= 0 or h <= 0 then return nil end
  local dx, dz = (coord.x or 0) - (o.x or 0), (coord.z or 0) - (o.z or 0)
  local len = math.sqrt(dx * dx + dz * dz)
  if len < 1 then return nil end
  local probe
  pcall(function()
    local Coords = require("lib/coords")
    probe = Coords.worldPoint(
      math.floor((o.x or 0) + dx / len * 4 + 0.5),
      math.floor((o.z or 0) + dz / len * 4 + 0.5),
      o.level or 0
    )
  end)
  if probe == nil then return nil end
  local ok1, po = pcall(ScreenConvert.CoordGridToScreen, o, 0)
  local ok2, pp = pcall(ScreenConvert.CoordGridToScreen, probe, 0)
  if not ok1 or not ok2 or po == nil or pp == nil then return nil end
  return Overlay.edgePoint(po.x, po.y, pp.x, pp.y, w, h, m)
end

function Overlay:endFrame()
  for i = self.index + 1, POOL_SIZE do
    local m = self.markers[i]
    if m then m.hidden = true end
  end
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
