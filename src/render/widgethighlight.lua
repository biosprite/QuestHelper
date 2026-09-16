-- Interface (widget) highlighter — e.g. the correct dialogue option.
local IfaceWalk = require("src/render/ifacewalk")

---@class  WidgetHighlight
---@field matchesAny fun(c: string, t: string[]): boolean
---@field optionIds integer[]
---@field interfaceIds integer[]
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
local WidgetHighlight = {}
WidgetHighlight.__index = WidgetHighlight

local CREATE_CAP = 64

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
  w.rowMaxH = opts.rowMaxH or 40
  w.rowMinX = opts.rowMinX or 1

  w.byKey = {}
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

local ACCEPT_BUTTON = 409

---@param texts string[]
---@return ui.Component?
function WidgetHighlight.acceptButton(texts)
  for _, t in ipairs(texts) do
    if norm(t):gsub("[%[%]]", "") == "accept quest" then return ui.Interfaces:GetComponent(id.Interface.QUEST_JOURNAL, ACCEPT_BUTTON) end
  end
  return nil
end

function WidgetHighlight:targets(texts)
  local out = {}
  local button = WidgetHighlight.acceptButton(texts)
  if button ~= nil then out[1] = { comp = button, id = "accept" } end
  if #self.optionIds > 0 then
    for _, combinedId in ipairs(self.optionIds) do
      local c = ui.Interfaces:GetComponent(combinedId) --[[@as ui.Text? ]]
      if c ~= nil and self.matchesAny(c.content, texts) then out[#out + 1] = { comp = c, id = combinedId } end
    end
    return out
  end
  for _, ifaceId in ipairs(self.interfaceIds) do
    self:_scanInterface(ifaceId, texts, out)
  end
  return out
end

-- Walk one interface tree and append matching option rows to `out`.
function WidgetHighlight:_scanInterface(ifaceId, texts, out)
  if ifaceId == nil then return end
  local nodes, idxOf, childCount = {}, {}, {}
  IfaceWalk.walk(ifaceId, function(comp, parent, visible, _depth)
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

  -- Highlight the matching component itself, or the nearest ancestor whose height
  -- looks like a clickable option row. The old heuristic required kids>0, but RS3's
  -- dialogue options are text leaves (no children), so nothing ever matched.
  local picked = {}
  for _, n in ipairs(nodes) do
    if n.match then
      local cur = n.comp
      while cur ~= nil do
        local cn = nodes[idxOf[cur]]
        if not cn then break end
        local h = cn.h or 0
        if cn.visible ~= false and h >= self.rowMinH and h <= self.rowMaxH and (cn.x or 0) >= self.rowMinX then
          if not picked[cur] then
            picked[cur] = true
            out[#out + 1] = { comp = cur, x = cn.x, y = cn.y, w = cn.w, h = cn.h }
          end
          break
        end
        cur = cn.parent
      end
    end
  end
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
  local hasTargets = (#self.optionIds > 0 or #self.interfaceIds > 0)
  local matched = (texts and #texts > 0 and hasTargets) and self:targets(texts) or {}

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
