-- Make a UI window draggable and resizable, with geometry persisted.

---@class Resize
local Resize = {}

local overlay = nil

local function persist(idp, c)
  pcall(function()
    PersistentDB:SetInt(idp .. "_x", c.x)
    PersistentDB:SetInt(idp .. "_y", c.y)
    PersistentDB:SetInt(idp .. "_w", c.width)
    PersistentDB:SetInt(idp .. "_h", c.height)
  end)
end

function Resize.restore(c, idp, dw, dh, minW, minH)
  local w, h
  pcall(function()
    w = PersistentDB:GetInt(idp .. "_w")
    h = PersistentDB:GetInt(idp .. "_h")
  end)
  if type(w) ~= "number" or w < (minW or 120) then w = dw end
  if type(h) ~= "number" or h < (minH or 80) then h = dh end
  c:SetSize(w, h)
end

local function track(x, y)
  local o = overlay
  if not (o and o.active) then return end
  local c = o.target
  if not o.grab then
    o.moves = 0
    o.grab = { x0 = x, y0 = y, w0 = c.width, h0 = c.height }
    return
  end
  o.moves = (o.moves or 0) + 1

  c:SetSize(math.max(o.minW, o.grab.w0 + (x - o.grab.x0)), math.max(o.minH, o.grab.h0 + (y - o.grab.y0)))
end

local function deactivate()
  local o = overlay
  if not o then return end
  if o.active and o.target then persist(o.id, o.target) end
  o.active = false
  o.target = nil
  o.grab = nil
  o.moves = 0
  o.onGrab = nil
  o.onTrack = nil
  pcall(function() o.comp.clickthrough = true end)
  pcall(function() o.comp.hidden = true end)
end

local function dropOnRelease()
  if overlay and overlay.active and (overlay.moves or 0) >= 1 then deactivate() end
end

local function dropOnClick()
  if overlay and overlay.active then deactivate() end
end

local function ensureOverlay()
  if overlay and overlay.comp then return overlay end

  local root = ui.Interfaces:GetComponent(id.Component.TOPLEVEL_V2__PLUGIN_BUILD_LAYER_TOP) --[[@as ui.ComponentCollection?]]
  if not root then return nil end

  overlay = { active = false, moves = 0 }
  local r = ui.Rectangle.new(root)
  r:SetPos(0, 0)
  r:SetSize(0, 0, 1.0, 1.0)
  r.colour = Vector4.new(0, 0, 0, 0)
  r.fill = true
  r.clickthrough = true
  r.hidden = true
  overlay.comp = r
  r:Subscribe(ui.Hook.ONMOUSEREPEAT, function(_s, x, y) track(x, y) end)
  r:Subscribe(ui.Hook.ONCLICK, function() dropOnClick() end)
  r:Subscribe(ui.Hook.ONRELEASE, function() dropOnRelease() end)
  return overlay
end

local function startResize(c, idp, minW, minH)
  local o = ensureOverlay()
  if o == nil or o.active then return end
  o.target = c
  o.id = idp
  o.minW = minW or 0
  o.minH = minH or 0
  o.grab = nil
  o.moves = 0
  o.active = true
  o.comp.hidden = false
  o.comp.clickthrough = false
  o.comp:MoveToFront()
end

function Resize.attachResize(c, handle, minW, minH, idp)
  handle:Subscribe(ui.Hook.ONHOLD, function() startResize(c, idp, minW, minH) end)
  handle:Subscribe(ui.Hook.ONCLICK, function() startResize(c, idp, minW, minH) end)
end

return Resize
