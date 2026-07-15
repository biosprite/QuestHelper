-- Interface (widget) highlighter — e.g. the correct dialogue option.
local Class = require("src/class")
local IfaceWalk = require("src/render/ifacewalk")

---@class (exact) WidgetHighlight
---@field new fun(...): WidgetHighlight
---@field matchesAny fun(c: string, t: string[]): boolean
---@field optionIds integer[]
---@field interfaceId integer
---@field maxScan integer
---@field rowMinH integer
---@field rowMaxH integer
---@field rowMinX integer
---@field byKey table
---@field time integer
---@field disabled boolean
---@field debugTexts string[]
---@field private _created integer
---@field private _diag boolean
---@field private _diagN integer
---@field private _warned boolean
---@field private _lastComp any
---@field private _lastSig string
local WidgetHighlight = Class()

local CREATE_CAP = 64

local function norm(s)
  return (tostring(s or ""):gsub("%s+", " "):gsub("^ ", ""):gsub(" $", ""):lower())
end

function WidgetHighlight.matchesAny(content, texts)
  local c = norm(content)
  if c == "" then return false end

  for _, t in ipairs(texts) do
    local n = norm(t)
    if n ~= "" and (c == n or c:find(n, 1, true) ~= nil) then return true end
  end
  return false
end

function WidgetHighlight:init(opts)
  opts = opts or {}
  self.optionIds = opts.optionIds or {}
  self.interfaceId = opts.interfaceId
  self.maxScan = opts.maxScan or 400

  self.rowMinH = opts.rowMinH or 8
  self.rowMaxH = opts.rowMaxH or 40
  self.rowMinX = opts.rowMinX or 1

  self.byKey = {}
  self.time = 0
  self.disabled = false
  self._created = 0
  self._diag = false
  self._warned = false
end

function WidgetHighlight:setOptionIds(ids) self.optionIds = ids or {} end
function WidgetHighlight:setInterfaceId(id) self.interfaceId = id end

function WidgetHighlight:warnOnce(msg)
  if not self._warned and log then
    self._warned = true
    log("[widgethl] disabled: " .. tostring(msg))
  end
end

function WidgetHighlight:ensureHl(comp, key)
  local hl = self.byKey[key]
  if hl ~= nil then return hl end
  if self._created >= CREATE_CAP then
    self.disabled = true
    self:warnOnce("highlight-creation cap hit")
    return nil
  end
  hl = ui.Rectangle.new(comp)
  if hl == nil then
    self:warnOnce("row collection cannot parent a child")
    return nil
  end
  hl:SetPos(0, 0)
  hl:SetSize(0, 0, 1.0, 1.0)
  hl.fill = true
  hl:MoveToFront()
  hl.hidden = true
  self.byKey[key] = hl
  self._created = self._created + 1
  return hl
end

local function keyOf(t)
  if t.id ~= nil then return "id:" .. tostring(t.id) end
  return table.concat({ tostring(t.x), tostring(t.y), tostring(t.w), tostring(t.h) }, ",")
end

function WidgetHighlight:targets(texts)
  local out = {}
  if #self.optionIds > 0 then
    for _, combinedId in ipairs(self.optionIds) do
      local c = ui.Interfaces:GetComponent(combinedId) --[[@as ui.Text? ]]
      if c ~= nil and self.matchesAny(c.content, texts) then
        out[#out + 1] = { comp = c, id = combinedId }
      end
    end
    return out
  end
  if self.interfaceId == nil then return out end

  local nodes, idxOf, childCount = {}, {}, {}
  IfaceWalk.walk(self.interfaceId, function(comp, parent, visible, _depth)
    local i = #nodes + 1
    idxOf[comp] = i
    if parent ~= nil then childCount[parent] = (childCount[parent] or 0) + 1 end
    nodes[i] = {
      comp = comp,
      parent = parent,
      visible = visible,
      x = comp.x,
      y = comp.y,
      w = comp.width,
      h = comp.height,
      match = self.matchesAny(comp.content, texts),
    }
  end, { maxComps = self.maxScan })

  local contains = {}
  for _, n in ipairs(nodes) do
    if n.match then
      local cur = n.comp
      while cur ~= nil and not contains[cur] do
        contains[cur] = true
        local pn = nodes[idxOf[cur]]
        cur = pn and pn.parent or nil
      end
    end
  end

  for _, n in ipairs(nodes) do
    local kids = childCount[n.comp] or 0
    local h = n.h or 0
    if
      n.visible ~= false
      and kids > 0
      and contains[n.comp]
      and h >= self.rowMinH
      and h <= self.rowMaxH
      and (n.x or 0) >= self.rowMinX
    then
      out[#out + 1] = { comp = n.comp, x = n.x, y = n.y, w = n.w, h = n.h }
    end
  end
  return out
end

function WidgetHighlight:showOnly(pairs_, dt)
  if self.disabled then return 0 end
  self.time = self.time + (dt or 0.016)
  local p = 0.5 + 0.5 * math.sin(self.time * 5)
  local alpha = 0.22 + 0.30 * p

  local want, shown = {}, 0
  for _, t in ipairs(pairs_ or {}) do
    local key = keyOf(t)
    local hl = self:ensureHl(t.comp, key)
    if hl then
      hl.colour = Vector4.new(0.0, 1.0, 1.0, alpha)
      hl.hidden = false
      want[key] = true
      shown = shown + 1
    end
  end
  for key, hl in pairs(self.byKey) do
    if not want[key] then hl.hidden = true end
  end
  return shown
end

function WidgetHighlight:highlightMatching(texts, dt)
  if self.disabled then return end
  if not texts or #texts == 0 or (#self.optionIds == 0 and self.interfaceId == nil) then
    self:hideAll()
    return
  end
  local matched = self:targets(texts)

  if #matched == 0 then self:resetCache() end
  local shown = self:showOnly(matched, dt)

  if log then
    local first = matched[1] and matched[1].comp or nil
    local sameComp = (first ~= nil and first == self._lastComp)
    self._lastComp = first
    local sig = #matched
      .. "/"
      .. shown
      .. "/"
      .. self._created
      .. "/"
      .. tostring(self.disabled)
      .. "/"
      .. tostring(sameComp)
    if sig ~= self._lastSig and (self._diagN or 0) < 14 then
      self._lastSig = sig
      self._diagN = (self._diagN or 0) + 1
      local g = matched[1]
          and string.format(
            " (%s,%s %sx%s)",
            tostring(matched[1].x),
            tostring(matched[1].y),
            tostring(matched[1].w),
            tostring(matched[1].h)
          )
        or ""
      log(
        string.format(
          "[widgethl] cand=%d shown=%d created=%d disabled=%s sameComp=%s%s",
          #matched,
          shown,
          self._created,
          tostring(self.disabled),
          tostring(sameComp),
          g
        )
      )
    end
  end
end

function WidgetHighlight:hideAll()
  for _, hl in pairs(self.byKey) do
    hl.hidden = true
  end
end

function WidgetHighlight:resetCache()
  for _, hl in pairs(self.byKey) do
    hl.hidden = true
    hl:Destroy()
  end
  self.byKey = {}
end

return WidgetHighlight
