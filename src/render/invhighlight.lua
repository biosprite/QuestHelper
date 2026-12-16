local IfaceWalk = require("src/render/ifacewalk")
local Settings = require("src/core/settings")
local UpdateBudget = require("src/core/update_budget")
local Util = require("src/util")

---A layer of slots, by its ids
---@class SlotHost
---@field static integer
---@field category integer
---@field dynamic integer

---@class InvHighlight
---@field maxComps number
---@field maxStatic number
---@field byKey table<string,any>
---@field time number
---@field disabled boolean
---
---@field private _created number
---@field private _warned table<string, boolean>
---@field private _want table<string, boolean> keys lit by the last scan
---@field private _wanted table<integer, boolean> the items it looked for
---@field private _scannedIn integer? the interface it read, nil to scan again
---@field private _scannedAt integer? its tick
---@field private _walkedAt integer? the tick the whole interface was last read
---@field private _hosts SlotHost[] the layers wanted items were in
---@field package _host ui.ComponentCollection? the one being read
---@field private _visit fun(comp: ui.Component, parent: ui.ComponentCollection?)
---@field private _visitChild fun(comp: ui.Component): boolean
---@field private _shown boolean whether anything may be lit
local InvHighlight = {}
InvHighlight.__index = InvHighlight

local CREATE_CAP = 64
-- ticks between reads of the whole interface
local WALK_TICKS = 50
-- apart from the other highlights' 222 to 226
local LAYER_CATEGORY = 227

---@generic T
---@param self T
---@param opts {maxComps: integer, maxStatic: integer}?
---@return T
function InvHighlight:new(opts)
  local i = setmetatable({}, self) ---@type InvHighlight
  opts = opts or {}
  i.maxComps = opts.maxComps or 600

  i.maxStatic = opts.maxStatic or 200
  i.byKey = {}
  i.time = 0
  i.disabled = false
  i._created = 0
  i._warned = {}
  i._want = {}
  i._wanted = {}
  i._shown = false
  i._hosts = {}
  i._visit = function(comp, parent) i:_lightSlot(comp, parent) end
  i._visitChild = function(comp)
    i:_lightSlot(comp, i._host)
    return false
  end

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
local function isLive(rec) return ui.Interfaces:GetComponent(rec.interfaceId, rec.staticId, LAYER_CATEGORY, rec.slot) == rec.layer end

---@return boolean lost whether the client had removed any
function InvHighlight:prune()
  local lost = false
  for key, rec in pairs(self.byKey) do
    if not isLive(rec) then
      self.byKey[key] = nil
      rec.layer:Destroy()
      self._created = self._created - 1
      lost = true
    end
  end
  return lost
end

---The lowest dynamic id no layer of ours has
---@return integer
---@private
function InvHighlight:_freeSlot()
  local used = {}
  for _, rec in pairs(self.byKey) do
    used[rec.slot] = true
  end
  local slot = 0
  while used[slot] do
    slot = slot + 1
  end
  return slot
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
    local slot = self:_freeSlot()
    local layer = ui.Layer.new(host, LAYER_CATEGORY, slot)
    if not layer then
      self:warnOnce("slot host cannot host a layer")
      return nil
    end

    -- without ids it takes the next box's
    local rect = ui.Rectangle.new(layer, LAYER_CATEGORY, CREATE_CAP + slot)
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
      interfaceId = host.interfaceID,
      staticId = host.staticID,
      slot = slot,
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

---Lights a slot that holds a wanted item
---@param comp ui.Sprite | ui.Component | nil
---@param parent ui.ComponentCollection?
---@package
function InvHighlight:_lightSlot(comp, parent)
  if not comp then return end
  local oid = comp.associatedObjectID
  if type(oid) ~= "number" or oid < 0 or self._wanted[oid] == nil then return end

  local key = comp.interfaceID .. ":" .. comp.staticID .. ":" .. comp.categoryID .. ":" .. comp.dynamicID
  if self._want[key] then return end -- first visit wins

  local rec = self:ensureHl(parent, comp, key, comp.x, comp.y, comp.width, comp.height)
  if not rec then return end
  rec.comp, rec.rightClick = comp, self._wanted[oid] == true
  self._want[key] = true
  if parent ~= self._host then
    self:_rememberHost(parent or comp --[[@as ui.ComponentCollection]])
  end
end

---@param host ui.ComponentCollection
---@private
function InvHighlight:_rememberHost(host)
  for _, h in ipairs(self._hosts) do
    if h.static == host.staticID and h.category == host.categoryID and h.dynamic == host.dynamicID then return end
  end
  self._hosts[#self._hosts + 1] = { static = host.staticID, category = host.categoryID, dynamic = host.dynamicID }
end

---Reads only the layers that held a wanted item
---@param interfaceId integer
---@return boolean # false when one is gone, or none is known
---@private
function InvHighlight:_readHosts(interfaceId)
  if #self._hosts == 0 then return false end
  for _, h in ipairs(self._hosts) do
    local host
    if h.category < 0 then
      host = ui.Interfaces:GetComponent(interfaceId, h.static)
    else
      host = ui.Interfaces:GetComponent(interfaceId, h.static, h.category, h.dynamic)
    end
    ---@cast host ui.ComponentCollection?
    if not host or not host.IterateDynamicComponents then return false end
    self._host = host
    host:IterateDynamicComponents(self._visitChild)
    self._host = nil
  end
  return true
end

---Finds the wanted items' slots, and lights only those
---@param interfaceId integer
---@param wanted table<integer, boolean> ItemID -> rightClick
---@param whole boolean read the whole interface
---@private
function InvHighlight:_scan(interfaceId, wanted, whole)
  local now = IfaceWalk.now()
  self._scannedIn, self._scannedAt, self._shown = interfaceId, now, true
  Util.clear(self._wanted)
  for oid, rightClick in pairs(wanted) do
    self._wanted[oid] = rightClick
  end

  local want = self._want
  Util.clear(want)
  if whole or not self:_readHosts(interfaceId) then
    self._walkedAt, self._host = now, nil
    Util.clear(want)
    Util.trim(self._hosts, 0)
    IfaceWalk.walk(interfaceId, self._visit, self)
  end

  for key, rec in pairs(self.byKey) do
    rec.layer.hidden = not want[key]
  end
end

---Whether the whole interface is due a read
---@param interfaceId integer
---@param wanted table<integer, boolean>
---@return boolean
---@private
function InvHighlight:_walkDue(interfaceId, wanted)
  local now = IfaceWalk.now()
  if self._scannedIn ~= interfaceId or not now or not self._walkedAt then return true end
  return now - self._walkedAt >= WALK_TICKS or not Util.same(wanted, self._wanted)
end

---Whether the last scan still answers for these items
---@param interfaceId integer
---@param wanted table<integer, boolean>
---@return boolean
---@private
function InvHighlight:_isFresh(interfaceId, wanted)
  local now = IfaceWalk.now()
  if self._scannedIn ~= interfaceId or not now or not self._scannedAt then return false end
  return now - self._scannedAt < UpdateBudget.INTERFACE_TICKS and Util.same(wanted, self._wanted)
end

---@param overlay Overlay
---@param interfaceId integer
---@param wanted table<integer, boolean> ItemID -> rightClick
---@param dt any
---@return integer # The amount of components that were drawn
function InvHighlight:highlight(overlay, interfaceId, wanted, dt)
  if self.disabled then return 0 end
  if Settings.get("inventoryStyle") == "none" or not interfaceId or not wanted or not next(wanted) then
    self:hideAll()
    return 0
  end

  local lost = self:prune()
  if lost or not self:_isFresh(interfaceId, wanted) then self:_scan(interfaceId, wanted, lost or self:_walkDue(interfaceId, wanted)) end
  self.time = self.time + (dt or 0.016)
  if not next(self._want) then return 0 end

  local p = Settings.get("pulse") and (0.5 + 0.5 * math.sin(self.time * 5)) or 0.5
  -- What three stacked layers came to, when every slot got one per visit.
  local colour = Settings.vector("inventoryColour", 0.22 + 0.14 * p)
  local filled = Settings.get("inventoryStyle") == "filled"

  local shown = 0
  for key in pairs(self._want) do
    local rec = self.byKey[key]
    rec.rect.fill, rec.rect.colour = filled, colour
    if rec.rightClick then
      local comp = rec.comp
      local at = comp.xyGlobal
      overlay:drawTopIcon({ x = at.x + comp.width, y = at.y + comp.height - 15 }, id.Sprite.ICON_TUTORIAL_DESKTOP_MOUSE_RIGHT)
    end
    shown = shown + 1
  end
  return shown
end

---Drop cached slot layers; they die when the client rebuilds the interface.
---@return nil
function InvHighlight:reset()
  self.byKey = {}
  self._created = 0
  self._scannedIn, self._shown = nil, false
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
  if not self._shown then return end
  self:prune()
  for _, rec in pairs(self.byKey) do
    rec.layer.hidden = true
  end
  self._scannedIn, self._shown = nil, false
end

---@param step Step
---@param reqs Requirement[] the active path's, parents included
---@param wanted table<integer, boolean>? emptied and filled again
---@return table<integer, boolean> # Mapping of item -> rightclick or not
function InvHighlight.wantedFor(step, reqs, wanted)
  wanted = wanted or {}
  Util.clear(wanted)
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
