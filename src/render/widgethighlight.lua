-- Interface (widget) highlighter — e.g. the correct dialogue option.
local IfaceWalk = require("src/render/ifacewalk")
local Settings = require("src/core/settings")

---@class  WidgetHighlight
---@field matchesAny fun(c: string, t: string[]): boolean
---@field optionIds integer[]
---@field interfaceIds integer[]
---@field maxScan integer
---@field rowMinH integer
---@field rowMaxH integer
---@field rowMinX integer
---@field byKey table
---@field category integer the dynamic category its boxes are made in
---@field time integer
---@field disabled boolean
---@field debugTexts string[]
---@field private _created integer
---@field private _diag boolean
---@field private _diagN integer
---@field private _warned boolean
---@field private _lastComp any
---@field private _lastSig string
local WidgetHighlight = {}
WidgetHighlight.__index = WidgetHighlight

local CREATE_CAP = 64
local HIGHLIGHT_CATEGORY = 224

local function norm(s)
  -- strip RS3 formatting tags (<col=..>, <p=N>, <br>, ...) before comparing
  s = tostring(s or ""):gsub("<[^>]*>", " ")
  return (s:gsub("%s+", " "):gsub("^ ", ""):gsub(" $", ""):lower())
end

---@param content string
---@param texts string[]
---@return boolean
function WidgetHighlight.matchesAny(content, texts)
  local c = norm(content)
  if c == "" then return false end

  for _, t in ipairs(texts) do
    local n = norm(t)
    if n:match("^%d+%.?$") then
      if c:match("^(%d+)%f[%W]") == n:match("^%d+") then return true end
    elseif n ~= "" and c:find(n, 1, true) then
      return true
    end
  end
  return false
end

---@generic T
---@param self T
---@param opts any
---@return T
function WidgetHighlight:new(opts)
  opts = opts or {}
  local w = setmetatable({}, WidgetHighlight)
  w.optionIds = opts.optionIds or {}
  w.interfaceIds = opts.interfaceIds or (opts.interfaceId and { opts.interfaceId }) or {}
  w.maxScan = opts.maxScan or 800

  w.rowMinH = opts.rowMinH or 8
  w.rowMaxH = opts.rowMaxH or 65
  w.rowMinX = opts.rowMinX or 0

  w.byKey = {}
  w.category = opts.category or HIGHLIGHT_CATEGORY
  w.time = 0
  w.disabled = false
  w._created = 0
  w._diag = false
  w._warned = false

  return w
end

function WidgetHighlight:setOptionIds(ids) self.optionIds = ids or {} end
function WidgetHighlight:setInterfaceIds(ids) self.interfaceIds = ids or {} end
function WidgetHighlight:setInterfaceId(id) self.interfaceIds = id and { id } or {} end

function WidgetHighlight:warnOnce(msg)
  if not self._warned and log then
    self._warned = true
    log("[widgethl] disabled: " .. tostring(msg))
  end
end

---@param rec table
---@return ui.Rectangle?
local function findHighlight(rec) return ui.Interfaces:GetComponent(rec.interfaceId, rec.staticId, rec.category, rec.dynamicId) end

---@param key string
---@return nil
function WidgetHighlight:remove(key)
  local rec = self.byKey[key]
  if not rec then return end
  local hl = findHighlight(rec)
  if hl then hl:Destroy() end
  self.byKey[key] = nil
  self._created = self._created - 1
end

---@param target table
---@param key string
---@return ui.Rectangle?
function WidgetHighlight:ensureHl(target, key)
  local parent = target.parent
  if not parent then return nil end
  local rec = self.byKey[key]
  if rec and (rec.interfaceId ~= parent.interfaceID or rec.staticId ~= parent.staticID) then
    self:remove(key)
    rec = nil
  end
  if not rec then
    local used = {}
    for _, entry in pairs(self.byKey) do
      used[entry.dynamicId] = true
    end
    local slot = 0
    while used[slot] do
      slot = slot + 1
    end
    if slot >= CREATE_CAP then
      self:warnOnce("highlight-creation cap hit")
      return nil
    end
    rec = { interfaceId = parent.interfaceID, staticId = parent.staticID, category = self.category, dynamicId = slot }
    self.byKey[key] = rec
    self._created = self._created + 1
  end
  local hl = findHighlight(rec)
  if not hl then
    hl = ui.Rectangle.new(parent, self.category, rec.dynamicId)
    if not hl then
      self.byKey[key] = nil
      self._created = self._created - 1
      return nil
    end
    hl.fill = true
    hl.clickthrough = true
    hl:MoveToFront()
  end
  if hl.x ~= target.x or hl.y ~= target.y then hl:SetPos(target.x, target.y) end
  if hl.width ~= target.w or hl.height ~= target.h then hl:SetSize(target.w, target.h) end
  return hl
end

---@param target table
---@return string
local function keyOf(target)
  local comp = target.comp
  return table.concat({ comp.interfaceID, comp.staticID, comp.categoryID, comp.dynamicID }, ":")
end

local ACCEPT_BUTTON = 409

---@param texts string[]
---@return ui.Component?
function WidgetHighlight.acceptButton(texts)
  for _, t in ipairs(texts) do
    if norm(t):gsub("[%[%]]", "") == "accept quest" then return ui.Interfaces:GetComponent(id.Interface.QUEST_JOURNAL, ACCEPT_BUTTON) end
  end
  return nil
end

---@param texts string[]
---@param extraInterfaceIds integer[]? Interfaces for this scan only; shared defaults are unchanged
---@return table[]
function WidgetHighlight:targets(texts, extraInterfaceIds)
  local out = {}
  local button = WidgetHighlight.acceptButton(texts)
  if button then self:_scanInterface(button.interfaceID, texts, out, button) end
  if #self.optionIds > 0 then
    for _, combinedId in ipairs(self.optionIds) do
      local comp = ui.Interfaces:GetComponent(combinedId)
      if comp and self.matchesAny(comp.content, texts) then self:_scanInterface(comp.interfaceID, texts, out, comp) end
    end
    return out
  end
  local scanned = {}
  for _, ids in ipairs({ self.interfaceIds, extraInterfaceIds or {} }) do
    for _, ifaceId in ipairs(ids) do
      if not scanned[ifaceId] then
        scanned[ifaceId] = true
        self:_scanInterface(ifaceId, texts, out)
      end
    end
  end
  return out
end

---@param ifaceId integer
---@param texts string[]
---@param out table[]
---@param target ui.Component?
---@return nil
function WidgetHighlight:_scanInterface(ifaceId, texts, out, target)
  local nodes, byComponent = {}, {}
  IfaceWalk.walk(ifaceId, function(comp, parent)
    local node = byComponent[comp]
    if node then
      if parent then node.parent = parent end
      return
    end
    node = {
      comp = comp,
      parent = parent,
      visible = comp.visible,
      match = target and comp == target or not target and self.matchesAny(comp.content, texts),
    }
    byComponent[comp] = node
    nodes[#nodes + 1] = node
  end, { maxComps = self.maxScan, maxStatic = math.max(400, target and target.staticID or 0) })

  ---@param node table
  ---@return boolean
  local function isVisible(node)
    while node do
      if node.visible == false then return false end
      node = byComponent[node.parent]
    end
    return true
  end

  local picked = {}
  for _, node in ipairs(nodes) do
    if node.match and isVisible(node) then
      local current = node
      while current do
        local comp = current.comp
        local height = comp.height or 0
        if
          current.visible ~= false
          and current.parent
          and (target or (height >= self.rowMinH and height <= self.rowMaxH and (comp.x or 0) >= self.rowMinX))
        then
          if not picked[comp] then
            picked[comp] = true
            out[#out + 1] = { comp = comp, parent = current.parent, x = comp.x, y = comp.y, w = comp.width, h = height }
          end
          break
        end
        current = byComponent[current.parent]
      end
    end
  end
end

---@param dt number?
---@return number
function WidgetHighlight:_pulseAlpha(dt)
  self.time = self.time + (dt or 0.016)
  local p = Settings.get("pulse") and (0.5 + 0.5 * math.sin(self.time * 5)) or 0.5
  return 0.22 + 0.30 * p
end

---@param pairs_ table[]
---@param dt number?
---@return integer
function WidgetHighlight:showOnly(pairs_, dt)
  if self.disabled then return 0 end
  local alpha = self:_pulseAlpha(dt)

  local want, shown = {}, 0
  for _, target in ipairs(pairs_ or {}) do
    want[keyOf(target)] = true
  end
  for key in pairs(self.byKey) do
    if not want[key] then self:remove(key) end
  end
  for _, t in ipairs(pairs_ or {}) do
    local key = keyOf(t)
    local hl = self:ensureHl(t, key)
    if hl then
      hl.colour = Settings.vector("dialogueColour", alpha)
      hl.hidden = false
      want[key] = true
      shown = shown + 1
    end
  end
  return shown
end

---@param texts string[]?
---@param dt number?
---@param extraInterfaceIds integer[]?
function WidgetHighlight:highlightMatching(texts, dt, extraInterfaceIds)
  if not Settings.get("dialogue") then
    self:hideAll()
    return
  end

  if self.disabled then return end
  local hasTargets = (#self.optionIds > 0 or #self.interfaceIds > 0 or (extraInterfaceIds and #extraInterfaceIds > 0))
  local matched = (texts and #texts > 0 and hasTargets) and self:targets(texts, extraInterfaceIds) or {}

  if #matched == 0 then self:resetCache() end
  local shown = self:showOnly(matched, dt)

  local first = matched[1] and matched[1].comp or nil
  local sameComp = (first ~= nil and first == self._lastComp)
  self._lastComp = first
  local sig = #matched .. "/" .. shown .. "/" .. self._created .. "/" .. tostring(self.disabled) .. "/" .. tostring(sameComp)
  if sig ~= self._lastSig and (self._diagN or 0) < 14 then
    self._lastSig = sig
    self._diagN = (self._diagN or 0) + 1
  end
end

---@return nil
function WidgetHighlight:hideAll() self:resetCache() end

---@param dt number
---@return nil
function WidgetHighlight:animate(dt)
  if not Settings.get("dialogue") then
    self:hideAll()
    return
  end
  if self.disabled then return end
  local alpha = self:_pulseAlpha(dt)
  for key, rec in pairs(self.byKey) do
    local highlight = findHighlight(rec)
    if highlight then
      highlight.colour = Settings.vector("dialogueColour", alpha)
    else
      self.byKey[key] = nil
      self._created = self._created - 1
    end
  end
end

---@return nil
function WidgetHighlight:resetCache()
  for key in pairs(self.byKey) do
    self:remove(key)
  end
end

return WidgetHighlight
