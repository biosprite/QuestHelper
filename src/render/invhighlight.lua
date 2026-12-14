local IfaceWalk = require("src/render/ifacewalk")
local Settings = require("src/core/settings")

---@class InvHighlight
---@field maxComps number
---@field maxStatic number
---@field byKey table<string,any>
---@field time number
---@field disabled boolean
---
---@field private _created number
---@field private _warned table<string, boolean>
---@field private _diagN number
---@field private _lastSig string?
local InvHighlight = {}
InvHighlight.__index = InvHighlight

local CREATE_CAP = 64

---@generic T
---@param self T
---@param opts {maxComps: integer, maxStatic: integer}?
---@return T
function InvHighlight:new(opts)
  local i = setmetatable({}, self)
  opts = opts or {}
  i.maxComps = opts.maxComps or 600

  i.maxStatic = opts.maxStatic or 200
  i.byKey = {}
  i.time = 0
  i.disabled = false
  i._created = 0
  i._warned = {}
  i._diagN = 0
  i._lastSig = nil

  return i
end

---Print a warning to the console. Will only do this once per exact message
---@param msg string
function InvHighlight:warnOnce(msg)
  if not self._warned[msg] then
    self._warned[msg] = true
    log("[invhl] warn: " .. tostring(msg))
  end
end

---@param rec table
---@return boolean
local function isLive(rec)
  local host
  if rec.hostCategoryId < 0 then
    host = ui.Interfaces:GetComponent(rec.interfaceId, rec.hostStaticId)
  else
    host = ui.Interfaces:GetComponent(rec.interfaceId, rec.hostStaticId, rec.hostCategoryId, rec.hostDynamicId)
  end
  if host ~= rec.host then return false end
  local found = false
  ---@param child ui.Component
  ---@return boolean
  local function visit(child)
    if child == rec.layer then found = true end
    return found
  end
  ---@cast host ui.ComponentCollection
  host:IterateDynamicComponents(visit)
  return found
end

---@return nil
function InvHighlight:prune()
  for key, rec in pairs(self.byKey) do
    if not isLive(rec) then
      self.byKey[key] = nil
      rec.layer:Destroy()
      self._created = self._created - 1
    end
  end
end

local function hostKey(h) return h.interfaceID .. ":" .. h.staticID .. ":" .. h.categoryID .. ":" .. h.dynamicID end

---@param parent ui.ComponentCollection?
---@param comp ui.Component
---@param key string
---@param x integer?
---@param y integer?
---@param w integer?
---@param h integer?
---@return table?
function InvHighlight:ensureHl(parent, comp, key, x, y, w, h)
  local host = parent or comp

  if not host.IterateDynamicComponents then return nil end
  ---@cast host ui.ComponentCollection

  local rec = self.byKey[key]
  local hk = hostKey(host)
  local isNew = false

  if rec and rec.hostKey ~= hk then
    if isLive(rec) then rec.layer:Destroy() end
    self.byKey[key] = nil
    self._created = self._created - 1
    rec = nil
  end
  if not rec then
    if self._created >= CREATE_CAP then
      self:warnOnce("highlight-creation cap hit")
      return nil
    end
    local layer = ui.Layer.new(host)
    if not layer then
      self:warnOnce("slot host cannot host a layer")
      return nil
    end

    local rect = ui.Rectangle.new(layer)
    if rect == nil then
      self:warnOnce("layer cannot host a rectangle")
      return nil
    end
    rect.fill = true
    rect:SetPos(0, 0)
    rect:SetSize(0, 0, 1.0, 1.0)
    rec = {
      layer = layer,
      rect = rect,
      host = host,
      interfaceId = host.interfaceID,
      hostStaticId = host.staticID,
      hostCategoryId = host.categoryID,
      hostDynamicId = host.dynamicID,
      hostKey = hk,
    }
    self.byKey[key] = rec
    self._created = self._created + 1
    isNew = true
  end

  x, y, w, h = x or 0, y or 0, w or 36, h or 32
  if rec.x ~= x or rec.y ~= y then
    rec.layer:SetPos(x, y)
    rec.x, rec.y = x, y
  end
  if rec.w ~= w or rec.h ~= h then
    rec.layer:SetSize(w, h)
    rec.w, rec.h = w, h
  end
  if isNew then rec.layer:MoveToFront() end
  return rec
end

---@param overlay Overlay
---@param interfaceId integer
---@param wanted table<integer, boolean> ItemID -> rightClick
---@param dt any
---@return integer # The amount of components that were drawn
function InvHighlight:highlight(overlay, interfaceId, wanted, dt)
  if Settings.get("inventoryStyle") == "none" then
    self:hideAll()
    return 0
  end
  self:prune()
  if self.disabled then return 0 end
  if not interfaceId or not wanted or not next(wanted) then
    self:hideAll()
    return 0
  end

  self.time = self.time + (dt or 0.016)
  local p = Settings.get("pulse") and (0.5 + 0.5 * math.sin(self.time * 5)) or 0.5
  -- What three stacked layers came to, when every slot got one per visit.
  local alpha = 0.22 + 0.14 * p

  local want, shown, filled = {}, 0, 0
  local loaded = IfaceWalk.walk(interfaceId, function(comp, parent)
    ---@cast comp ui.Sprite | ui.Component
    if not comp then return end
    local oid = comp.associatedObjectID
    if type(oid) ~= "number" or oid < 0 then return end

    filled = filled + 1
    if wanted[oid] ~= nil then
      local key = interfaceId .. ":" .. comp.staticID .. ":" .. comp.categoryID .. ":" .. comp.dynamicID
      if want[key] then return end -- first fisit wins

      local rightClick = wanted[oid] == true

      local glob = comp.xyGlobal
      local x = comp.x
      local y = comp.y
      local w = comp.width
      local h = comp.height
      local rec = self:ensureHl(parent, comp, key, x, y, w, h)

      if rightClick then overlay:drawTopIcon({ x = glob.x + w, y = glob.y + h - 15 }, id.Sprite.ICON_TUTORIAL_DESKTOP_MOUSE_RIGHT) end

      if rec then
        local tofill = Settings.get("inventoryStyle") == "filled"
        rec.rect.fill = tofill
        rec.rect.colour = Settings.vector("inventoryColour", filled and alpha or 0.5)
        rec.layer.hidden = false
        want[key] = true
        shown = shown + 1
      end
    end
  end, { maxComps = self.maxComps, maxStatic = self.maxStatic })

  for key, rec in pairs(self.byKey) do
    if not want[key] then rec.layer.hidden = true end
  end

  local nWanted = 0
  for _ in pairs(wanted) do
    nWanted = nWanted + 1
  end

  local sig = tostring(loaded) .. "/" .. filled .. "/" .. nWanted .. "/" .. shown
  if sig ~= self._lastSig and self._diagN < 16 then
    self._lastSig = sig
    self._diagN = self._diagN + 1
  end
  return shown
end

---Drop cached slot layers; they die when the client rebuilds the interface.
---@return nil
function InvHighlight:reset()
  self.byKey = {}
  self._created = 0
end

---@return nil
function InvHighlight:destroy()
  self:prune()
  for _, rec in pairs(self.byKey) do
    rec.layer:Destroy()
  end
  self:reset()
end

---@return nil
function InvHighlight:hideAll()
  self:prune()
  for _, rec in pairs(self.byKey) do
    rec.layer.hidden = true
  end
end

---@param step Step
---@param reqs Requirement[] the active path's, parents included
---@return table<integer, bool> # Mapping of item -> rightclick or not
function InvHighlight.wantedFor(step, reqs)
  local wanted = {}
  for _, r in ipairs(reqs) do
    -- items first, counted rows skipped
    local item = r:asItem()
    if not item or not r:shouldDisplay() then goto continue end

    local needsEquip = item.equippedOnly and not item:check()
    if not (item.highlightInv or needsEquip) then goto continue end
    if (item:inventoryCount() or 0) == 0 then goto continue end

    for _, oid in ipairs(item.ids) do
      wanted[oid] = item.rightClick
    end
    ::continue::
  end

  if step.iconItemId then wanted[step.iconItemId] = false end
  return wanted
end

return InvHighlight
