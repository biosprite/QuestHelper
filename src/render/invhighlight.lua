-- Inventory item highlighter — the "use THIS item" cue.
local IfaceWalk = require("src/render/ifacewalk")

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

function InvHighlight:ensureHl(parent, comp, key, x, y, w, h)
  local rec = self.byKey[key]
  if not rec then
    if self._created >= CREATE_CAP then
      self:warnOnce("highlight-creation cap hit")
      return nil
    end
    local host = parent or comp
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
    rec = { layer = layer, rect = rect }
    self.byKey[key] = rec
    self._created = self._created + 1
  end

  rec.layer:SetPos(x or 0, y or 0)
  rec.layer:SetSize(w or 36, h or 32)
  rec.layer:MoveToFront()
  return rec
end

---@param interfaceId integer
---@param wanted any
---@param dt any
---@return integer # The amount of components that were drawn
function InvHighlight:highlight(interfaceId, wanted, dt)
  if self.disabled then return 0 end
  if not interfaceId or not wanted or not next(wanted) then
    self:hideAll()
    return 0
  end

  self.time = self.time + (dt or 0.016)
  local p = 0.5 + 0.5 * math.sin(self.time * 5)
  -- What three stacked layers came to, when every slot got one per visit.
  local alpha = 0.22 + 0.14 * p

  local want, shown, filled = {}, 0, 0
  local loaded = IfaceWalk.walk(interfaceId, function(comp, parent)
    if not comp then return end
    local oid = comp.associatedObjectID
    if type(oid) ~= "number" or oid < 0 then return end
    filled = filled + 1
    if wanted[oid] then
      -- The walk reaches a backpack slot from each static above it, three times. Keyed by its own
      -- ids, every visit lands on one layer, and an item landing in front does not move it to a new one.
      local key = comp.staticID .. ":" .. comp.categoryID .. ":" .. comp.dynamicID
      local x = comp.x
      local y = comp.y
      local w = comp.width
      local h = comp.height
      local rec = self:ensureHl(parent, comp, key, x, y, w, h)
      if rec then
        rec.rect.colour = Vector4.new(0.0, 1.0, 1.0, alpha)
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
function InvHighlight:reset() self.byKey = {} end

function InvHighlight:destroy()
  for _, rec in pairs(self.byKey) do
    pcall(function() rec.layer:Destroy() end)
  end
  self.byKey = {}
end

function InvHighlight:hideAll()
  for _, rec in pairs(self.byKey) do
    rec.layer.hidden = true
  end
end

---@param step Step
---@return table
function InvHighlight.wantedFor(step)
  local wanted = {}
  local function scan(s)
    for _, r in ipairs(s.requirements or {}) do
      if r.highlightInv and (not r.shouldDisplay or r:shouldDisplay()) then
        for _, oid in ipairs(r.ids) do
          wanted[oid] = true
        end
      end
    end
    -- A `{ kind = "item" }` highlight becomes the step's icon (Step:addIcon). That is
    -- the "use this item now" cue, so highlight it in the backpack too.
    if s.iconItemId then wanted[s.iconItemId] = true end
  end
  scan(step)

  for _, sub in ipairs((step and step.substeps) or {}) do
    scan(sub)
  end
  return wanted
end

return InvHighlight
