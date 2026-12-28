-- Interface (widget) highlighter, e.g. the correct dialogue option.
local IfaceWalk = require("src/render/ifacewalk")
local Settings = require("src/core/settings")

---@class WidgetHighlightTarget
---@field comp ui.Component the component to highlight
---@field parent ui.Component the component the highlight rectangle is created in
---@field key string
---@field x integer
---@field y integer
---@field w integer
---@field h integer

---@alias HLRec { interfaceID: integer, dynamicID: integer, categoryID: integer, staticID: integer}

---@class WidgetHighlight
---@field interfaceIds integer[]
---@field componentIds table<integer, integer[]> Mapping of interfaceID to componentIDs
---@field maxScan integer
---@field rowMinH integer
---@field rowMaxH integer
---@field rowMinX integer
---@field byKey table<string, HLRec>
---@field category integer the dynamic category its boxes are made in
---@field time number
---@field private _warned boolean
---@field private _acceptButton boolean
local WidgetHighlight = {}
WidgetHighlight.__index = WidgetHighlight

local CREATE_CAP = 64
local HIGHLIGHT_CATEGORY = 224
local ACCEPT_BUTTON = 409

local function visibleText(s)
  -- strip RS3 formatting tags (<col=..>, <p=N>, <br>, ...) before comparing
  s = tostring(s or ""):gsub("<[^>]*>", " ")
  return (s:gsub("%s+", " "):gsub("^ ", ""):gsub(" $", ""))
end

local function norm(s) return visibleText(s):lower() end

---@param content string?
---@param texts (string|ExactDialogChoice)[]
---@return boolean
function WidgetHighlight.matchesAny(content, texts)
  local c = norm(content)
  if c == "" then return false end

  for _, t in ipairs(texts) do
    if type(t) == "table" and t.exact then
      local option = visibleText(content):gsub("^%d+[%.%)]%s+", "")
      local expected = visibleText(t.text)
      if expected ~= "" and option == expected then return true end
    else
      local n = norm(t)
      if n:match("^%d+%.?$") then
        if c:match("^(%d+)%f[%W]") == n:match("^%d+") then return true end
      elseif n ~= "" and c:find(n, 1, true) then
        return true
      end
    end
  end
  return false
end

---@class WidgetHighlightOpts
---@field interfaceIds integer[] | nil If given, will walk these interfaces for all their components and highlight the matching rows. This is expensive; prefer componentIds when the ids are known in advance
---@field componentIds table<integer, integer[]> | nil Mapping of interfaceID -> componentID[]. These are looked up directly and walked in case they are a collection.
---@field category integer? If given, will make the highlights in said category
---@field acceptButton boolean? Whether to check the acceptButton

---@generic T
---@param self T
---@param opts WidgetHighlightOpts
---@return T
function WidgetHighlight:new(opts)
  opts = opts or {}
  local w = setmetatable({}, WidgetHighlight)
  w.interfaceIds = opts.interfaceIds or {}
  w.componentIds = opts.componentIds or {}

  w.maxScan = 800

  w.rowMinH = 8
  w.rowMaxH = 65
  w.rowMinX = 0

  w.byKey = {}
  w.category = opts.category or HIGHLIGHT_CATEGORY
  w.time = 0

  w._warned = false
  w._acceptButton = opts.acceptButton or false

  return w
end

function WidgetHighlight:warnOnce(msg)
  if not self._warned and log then
    self._warned = true
    log("[widgethl] " .. tostring(msg))
  end
end

---@param comp ui.Component?
---@return boolean
local function isVisible(comp)
  while comp do
    if comp.visible == false or comp.hidden == true then return false end
    comp = comp.parent
  end
  return true
end

---@param comp ui.Component
---@return string
local function keyOf(comp) return table.concat({ comp.interfaceID, comp.staticID or -1, comp.categoryID or -1, comp.dynamicID or -1 }, ":") end

---@param rec HLRec
---@return ui.Rectangle?
local function findHighlight(rec)
  return ui.Interfaces:GetComponent(rec.interfaceID, rec.staticID, rec.categoryID, rec.dynamicID) --[[@as ui.Rectangle?]]
end

---@param key string
---@return nil
function WidgetHighlight:remove(key)
  local rec = self.byKey[key]
  if not rec then return end
  local hl = findHighlight(rec)
  if hl then hl:Destroy() end
  self.byKey[key] = nil
end

---@param target WidgetHighlightTarget
---@param key string
---@return ui.Rectangle?
function WidgetHighlight:ensureHl(target, key)
  local parent = target.parent
  if not parent then return nil end

  --TODO: is this always the case? In my eyes a parent MUST be a collection, but the RS docs state 'ui.Component'
  ---@cast parent ui.ComponentCollection

  ---@type HLRec?
  local rec = self.byKey[key]
  if rec and (rec.interfaceID ~= parent.interfaceID or rec.staticID ~= parent.staticID) then
    self:remove(key)
    rec = nil
  end

  -- find proper ids
  if not rec then
    local used = {}
    for _, entry in pairs(self.byKey) do
      used[entry.dynamicID] = true
    end
    local slot = 0
    while used[slot] do
      slot = slot + 1
    end
    if slot >= CREATE_CAP then
      self:warnOnce("highlight-creation cap hit")
      return nil
    end
    rec = { interfaceID = parent.interfaceID, staticID = parent.staticID, categoryID = self.category, dynamicID = slot }
    self.byKey[key] = rec
  end

  local hl = findHighlight(rec)
  if not hl then
    hl = ui.Rectangle.new(parent, self.category, rec.dynamicID)
    if not hl then
      self.byKey[key] = nil
      return nil
    end
    hl.fill = true
    hl.outlineThickness = 3
    hl.clickthrough = true
    hl:MoveToFront()
  end

  --ensure positions and layout match
  if hl.x ~= target.x or hl.y ~= target.y then hl:SetPos(target.x, target.y) end
  if hl.width ~= target.w or hl.height ~= target.h then hl:SetSize(target.w, target.h) end

  return hl
end

---@param texts (string|ExactDialogChoice)[]
---@return ui.Component?
function WidgetHighlight.acceptButton(texts)
  for _, t in ipairs(texts) do
    local text = type(t) == "table" and t.text or t
    if norm(text):gsub("[%[%]]", "") == "accept quest" then return ui.Interfaces:GetComponent(id.Interface.QUEST_JOURNAL, ACCEPT_BUTTON) end
  end
  return nil
end

---@param ... table<integer, integer[]>
---@return table<integer, integer[]>
local function mergeIdMaps(...)
  local out, sets = {}, {}
  for i = 1, select("#", ...) do
    for ifaceId, ids in pairs((select(i, ...))) do
      local list, set = out[ifaceId], sets[ifaceId]
      if not list then
        list, set = {}, {}
        out[ifaceId], sets[ifaceId] = list, set
      end
      for _, compId in ipairs(ids) do
        if not set[compId] then
          set[compId] = true
          list[#list + 1] = compId
        end
      end
    end
  end
  return out
end

---@param comp ui.Component | ui.ComponentCollection
local function isComponentCollection(comp) return comp.IterateDynamicComponents ~= nil end

---Collects everything that should currently be highlighted:
---  1. if enabled, the quest accept button (direct lookup, no walk)
---  2. componentIds whose content matches (direct lookup, no walk)
---  3. matching rows found by walking interfaceIds / extraInterfaceIds
---@param texts (string|ExactDialogChoice)[]
---@param extraComponentIds table<integer, integer[]>?
---@param extraInterfaceIds integer[]? Interfaces for this scan only; shared defaults are unchanged
---@return WidgetHighlightTarget[]
function WidgetHighlight:targets(texts, extraComponentIds, extraInterfaceIds)
  local out, seen = {}, {}

  ---@param comp ui.Component
  local function add(comp)
    local parent = comp.parent
    if not parent then return end
    local key = keyOf(comp)
    if seen[key] then return end
    seen[key] = true
    out[#out + 1] = { comp = comp, parent = parent, key = key, x = comp.x, y = comp.y, w = comp.width, h = comp.height or 0 }
  end

  if self._acceptButton then
    local button = WidgetHighlight.acceptButton(texts)
    if button and isVisible(button) then add(button) end
  end

  for ifaceId, compIds in pairs(mergeIdMaps(self.componentIds, extraComponentIds or {})) do
    for _, compId in ipairs(compIds) do
      local comp = ui.Interfaces:GetComponent(ifaceId, compId) --[[@as ui.Component | ui.Text | nil]]
      if not comp then goto nextcomp end
      if not isVisible(comp) then goto nextcomp end

      --- If the found comp is a collection, iterate it
      if isComponentCollection(comp) then
        ---@cast comp ui.ComponentCollection
        self:_scanComponentCollection(comp, texts, add)
      --- else do the match on the comp itself
      elseif self.matchesAny(comp.content, texts) then
        add(comp)
      end

      ::nextcomp::
    end
  end

  local scanned = {}
  for _, ids in ipairs({ self.interfaceIds, extraInterfaceIds or {} }) do
    for _, ifaceId in ipairs(ids) do
      if not scanned[ifaceId] then
        scanned[ifaceId] = true
        self:_scanInterface(ifaceId, texts, add)
      end
    end
  end

  return out
end

---We only iterate dynamic components, cause if we need to iterate static components we might as well add them
---to the componentIds in the first place
---@param comp ui.ComponentCollection
---@param texts (string|ExactDialogChoice)[]
---@param add fun(c: ui.Component)
function WidgetHighlight:_scanComponentCollection(comp, texts, add)
  comp:IterateDynamicComponents(function(c)
    if isComponentCollection(c) then
      ---@cast c ui.ComponentCollection
      self:_scanComponentCollection(c, texts, add)
      return false
    end

    ---@cast c ui.Component | ui.Text
    if self.matchesAny(c.content, texts) then add(c) end
    return false
  end)
end

---Walks the interface and passes every visible, row-sized ancestor of a text match to `add`
---@param ifaceId integer
---@param texts (string|ExactDialogChoice)[]
---@param add fun(comp: ui.Component)
---@return nil
---@private
function WidgetHighlight:_scanInterface(ifaceId, texts, add)
  local function isRow(comp)
    local h = comp.height or 0
    return h >= self.rowMinH and h <= self.rowMaxH and (comp.x or 0) >= self.rowMinX
  end

  ---@param comp ui.Component | ui.Text
  IfaceWalk.walk(ifaceId, function(comp)
    if not comp or not self.matchesAny(comp.content, texts) or not isVisible(comp) then return end

    -- climb to the nearest row-like ancestor (or the match itself)
    ---@type ui.Component?
    local row = comp
    while row do
      if isRow(row) then
        add(row)
        return
      end
      row = row.parent
    end
  end, { maxComps = self.maxScan })
end

---@param dt number?
---@return number
function WidgetHighlight:_pulseAlpha(dt)
  self.time = self.time + (dt or 0.016)
  local p = Settings.get("pulse") and (0.5 + 0.5 * math.sin(self.time * 5)) or 0.5
  return 0.22 + 0.30 * p
end

---@param texts (string|ExactDialogChoice)[]?
---@param dt number?
---@param extraComponentIds table<integer, integer[]>?
---@param extraInterfaceIds integer[]?
---@param style "outline" | "filled" | "font"
---@return nil
function WidgetHighlight:highlightDialogue(texts, dt, extraComponentIds, extraInterfaceIds, style)
  local targets = (texts and #texts > 0) and self:targets(texts, extraComponentIds, extraInterfaceIds) or {}
  local want = {}
  for _, t in ipairs(targets) do
    want[t.key] = true
  end

  for key in pairs(self.byKey) do
    if not want[key] then self:remove(key) end
  end

  if #targets == 0 then return end

  local alpha = style == "font" and 1 or self:_pulseAlpha(dt)
  if style == "outline" then alpha = math.min(1, alpha * 2) end

  local colour = Settings.vector("dialogueColour", alpha)

  for _, t in ipairs(targets) do
    if style == "font" then
      t.comp.colour = colour
    else
      local hl = self:ensureHl(t, t.key)
      if hl then
        hl.fill = style ~= "outline"
        hl.outlineThickness = 3
        hl.colour = colour
        hl.hidden = false
      end
    end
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

  local outline = Settings.get("dialogueStyle") == "outline"
  local alpha = self:_pulseAlpha(dt)
  if outline then alpha = math.min(1, alpha * 2) end
  if not next(self.byKey) then return end

  local colour = Settings.vector("dialogueColour", alpha)
  for key, rec in pairs(self.byKey) do
    local highlight = findHighlight(rec)
    if highlight then
      highlight.fill = not outline
      highlight.colour = colour
    else
      self.byKey[key] = nil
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
