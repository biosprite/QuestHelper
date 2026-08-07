-- QuestSpec: the synthesis-spec interpreter (docs/quest.schema.json). A readable flat guide —
local ChatReq = require("src/requirements/chat")
local ConditionalStep = require("src/steps/conditional")
local Coords = require("src/coords")
local DetailedStep = require("src/steps/detailed")
local FreeInvSlotReq = require("src/requirements/freeinvslot")
local Ids = require("src/ids")
local ItemReq = require("src/requirements/item")
local ItemSets = require("src/data/itemsets")
local L = require("src/requirements/logic")
local NpcReq = require("src/requirements/npc")
local NpcStep = require("src/steps/npc")
local ObjectStep = require("src/steps/object")
local QuestHelper = require("src/core/helpers/quest")
local QuestReq = require("src/requirements/quest")
local Rewards = require("src/rewards")
local Section = require("src/section")
local SkillReq = require("src/requirements/skill")
local VarReq = require("src/requirements/var")
local WidgetReq = require("src/requirements/widget")
local WidgetTextReq = require("src/requirements/widgettext")
local ZoneReq = require("src/requirements/zone")

local wp = Coords.worldPoint
local unpack = table.unpack

local function coordOf(c)
  if type(c) ~= "table" then return nil end
  local x, z, l = c[1] or c.x, c[2] or c.z or c.y, c[3] or c.level or c.plane or 0
  if type(x) ~= "number" or type(z) ~= "number" then return nil end
  -- regionRelative = true: offset from the loaded world's SW tile, not a source-world tile
  if c.regionRelative then return Coords.regionRelativePoint(x, z, l) end
  return wp(x, z, l)
end

local function resolveId(v, kind)
  if type(v) == "number" then return v end
  if type(v) ~= "string" then return nil end
  if kind == "loc" then
    local ok, r = pcall(function() return id.Loc[v] end)
    return ok and r or v
  end
  if kind == "npc" then return Ids.npc(v) end
  return Ids.obj(v)
end

local function itemReqOf(it)
  if type(it) == "string" then
    local def = ItemSets[it]
    if def ~= nil then return itemReqOf(def) end
    return ItemReq:new(it, resolveId(it, "item"), 1) -- unknown ref: treat as a plain item name
  end
  if type(it.oneOf) == "table" then
    local of = {}
    for _, o in ipairs(it.oneOf) do
      of[#of + 1] = itemReqOf(o)
    end
    return L.OR(it.name or "", unpack(of))
  end
  if type(it.allOf) == "table" then
    local af = {}
    for _, o in ipairs(it.allOf) do
      af[#af + 1] = itemReqOf(o)
    end
    return L.AND(it.name or "", unpack(af))
  end
  return ItemReq:new(it.name or "", resolveId(it.id or it.name, "item"), it.quantity)
end

local OPS = { "eq", "gte", "lte", "gt", "lt" }
local OPSYM = { eq = "==", gte = ">=", lte = "<=", gt = ">", lt = "<" }

---@class QuestSpec: QuestHelper
---@field data any
local QuestSpec = setmetatable({}, QuestHelper)
QuestSpec.__index = QuestSpec

---@generic T
---@param self T
---@param name string
---@param configName string?
---@param data any
---@return T
function QuestSpec:new(name, configName, data)
  local s = QuestHelper.new(self, name, configName or "")
  s.data = data
  s.sharedDefs = s.data.shared or {}
  s.sharedCache = {}
  s.byId = {}
  s._building = {}
  return s
end

function QuestSpec:_when(list)
  if type(list) ~= "table" then return nil end

  if list[1] == nil and next(list) ~= nil then return self:_cond(list) end
  local parts = {}
  for _, c in ipairs(list) do
    local r = self:_cond(c)
    if r then parts[#parts + 1] = r end
  end
  if #parts == 0 then return nil end
  if #parts == 1 then return parts[1] end
  return L.AND(unpack(parts))
end

local function unsupportedReq()
  return {
    check = function() return false end,
    indeterminate = function() return true end,
    getDisplayText = function() return "(unsupported)" end,
  }
end

-- Resolve a `{ ref = "module/path" }` step/condition: the module returns a callable (function or
-- __call table) that builds the object. A bad/failed ref returns nil so it degrades gracefully.
local function resolveRef(spec, ref)
  local ok, m = pcall(require, ref)
  if not ok or m == nil then return nil end
  local callable = type(m) == "function"
  if not callable and type(m) == "table" then
    local mt = getmetatable(m)
    callable = mt ~= nil and type(mt.__call) == "function"
  end
  if not callable then return nil end
  local ok2, r = pcall(m, spec)
  return ok2 and r or nil
end

function QuestSpec:_cond(c)
  if type(c) ~= "table" then return nil end
  if c.UNSUPPORTED then return unsupportedReq() end

  if type(c.all) == "table" then
    local p = {}
    for _, x in ipairs(c.all) do
      local r = self:_cond(x)
      if r then p[#p + 1] = r end
    end
    if #p == 0 then return nil end
    return c.once and L.ONCEAND(unpack(p)) or L.AND(unpack(p))
  end
  if type(c.any) == "table" then
    local p = {}
    for _, x in ipairs(c.any) do
      local r = self:_cond(x)
      if r then p[#p + 1] = r end
    end
    if #p == 0 then return nil end
    return c.once and L.ONCEOR(unpack(p)) or L.OR(unpack(p))
  end
  if c["not"] ~= nil then
    local r = self:_cond(c["not"])
    if not r then return nil end
    return c.once and L.ONCENOR(r) or L.NOT(r)
  end
  local vn = c.varbit or c.var
  if vn ~= nil then
    local op, val = "==", 1
    for _, k in ipairs(OPS) do
      if c[k] ~= nil then
        op, val = OPSYM[k], c[k]
      end
    end
    -- `{ bit = N, eq = V, var = "X" }` checks a single bit of a varplayer, not the whole value.
    if c.bit ~= nil then return VarReq:playerBit(tostring(vn), c.bit, val, op) end
    return VarReq:player(tostring(vn), val, op)
  end
  if c.has ~= nil then
    local req
    if type(c.has) == "table" then
      local ids = {}
      for _, v in ipairs(c.has) do
        local r = resolveId(v, "item")
        if r ~= nil then ids[#ids + 1] = r end
      end
      if #ids == 0 then return unsupportedReq() end
      req = ItemReq:new("", ids, c.quantity or 1)
    else
      req = ItemReq:new("", resolveId(c.has, "item"), c.quantity or 1)
    end
    -- `tile` counts the item where it lies as well as where it is carried, for the ground spawn
    -- a step sends you to. One coord, or a list of them.
    if type(c.tile) == "table" then
      local t = type(c.tile[1]) == "table" and c.tile or { c.tile }
      for _, one in ipairs(t) do
        req:addTile(wp(one[1], one[2], one[3] or 0))
      end
    end
    return req
  end
  if c.quest ~= nil then return QuestReq:fromName(tostring(c.quest)) end
  if c.npc ~= nil then
    -- NpcRequirement takes a list and a zone, pass both
    local ids = {}
    if type(c.npc) == "table" then
      for _, v in ipairs(c.npc) do
        local r = resolveId(v, "npc")
        if r ~= nil then ids[#ids + 1] = r end
      end
    else
      ids[1] = resolveId(c.npc, "npc")
    end
    if #ids == 0 then return unsupportedReq() end
    local zone = nil
    if type(c.box) == "table" then
      local b = c.box
      zone = Coords.Zone:new(wp(b[1], b[2], b[5] or 0), wp(b[3], b[4], b[5] or 0))
    end
    return NpcReq:new("", ids, zone)
  end
  if c.freeinvslot ~= nil then return FreeInvSlotReq:new(tonumber(c.freeinvslot) or 0) end
  if type(c.box) == "table" then
    local b = c.box
    return ZoneReq:new(Coords.Zone:new(wp(b[1], b[2], b[5] or 0), wp(b[3], b[4], b[5] or 0)))
  end
  if type(c.near) == "table" then
    local n, r = c.near, (c.near[4] or 1)
    return ZoneReq:new(Coords.Zone:new(wp(n[1] - r, n[2] - r, n[3] or 0), wp(n[1] + r, n[2] + r, n[3] or 0)))
  end
  if c.dialog ~= nil then
    if type(c.dialog) == "table" then return self:track(ChatReq:Dialog(c.dialog)) end
    return self:track(ChatReq:Dialog(tostring(c.dialog)))
  end
  -- `{ widgettext = { ids }, text = { "..." } }`, component has to be showing one of the strings
  if c.widgettext ~= nil then
    local ids = c.widgettext
    if type(ids) ~= "table" then ids = { ids } end
    local subs = c.text
    if type(subs) ~= "table" then subs = { tostring(subs or "") } end
    return WidgetTextReq:new(c.dynamic and "dynamic" or "static", ids, subs, c.onlyVisible, c.latch)
  end
  if c.widget ~= nil then
    local t = c.widget
    if type(t) ~= "table" then t = { t } end
    return WidgetReq:new(unpack(t))
  end
  if c.skill ~= nil and c.level ~= nil then
    local st = SkillType and SkillType[tostring(c.skill):upper()]
    if not st then log("could not find skill for " .. c.skill) end
    if st then return SkillReq:new(st, c.level, false, tostring(c.level)) end
  end
  if c.ref ~= nil then return resolveRef(self, c.ref) end
  return nil
end

function QuestSpec:_leaf(node)
  if node.id ~= nil and self.byId[node.id] ~= nil then return self.byId[node.id] end
  local text = node.text or ""
  local npcIds, objId, coord, icon, markers = {}, nil, nil, nil, {}
  for _, h in ipairs(node.highlights or {}) do
    local hc = h.coords and coordOf(h.coords)
    if h.kind == "item" then
      icon = icon or resolveId(h.id or h.name, "item")
    else
      if h.kind == "npc" then
        local nid = resolveId(h.id or h.name, "npc")
        if nid then npcIds[#npcIds + 1] = nid end
      elseif h.kind == "object" and objId == nil then
        objId = resolveId(h.id or h.name, "loc")
      end
      if coord == nil then
        coord = hc
      elseif hc then
        markers[#markers + 1] = hc
      end
    end
  end
  local step
  if #npcIds > 0 then
    step = NpcStep:new(self, text, npcIds, coord)
  elseif objId ~= nil then
    step = ObjectStep:new(self, text, objId, coord)
  elseif coord then
    step = DetailedStep:new(self, text, coord)
  else
    step = DetailedStep:new(self, text)
  end
  if icon then step:addIcon(icon) end
  for _, m in ipairs(markers) do
    pcall(function() step:addTileMarker(m) end)
  end
  for _, d in ipairs(node.dialog or {}) do
    pcall(function() step:addDialogStep(d) end)
  end
  for _, ln in ipairs(node.info or {}) do
    pcall(function() step:addText(ln) end)
  end
  for _, sub in ipairs(node.substeps or {}) do
    local ss = self:_action(sub)
    if ss then pcall(function() step:addSubSteps(ss) end) end
  end
  for _, it in ipairs(node.requires or {}) do
    step:addRequirement(itemReqOf(it))
  end
  for _, it in ipairs(node.recommended or {}) do
    pcall(function() step:addRecommended(itemReqOf(it)) end)
  end
  if node.id ~= nil then self.byId[node.id] = step end
  return step
end

function QuestSpec:_byId(id)
  local s = self.byId[id]
  if s ~= nil then return s end
  if self._building[id] then return nil end
  local def = (self.data.stepDefs or {})[id]
  if def ~= nil then
    self._building[id] = true
    s = self:_step(def)
    self._building[id] = nil
    if s ~= nil then self.byId[id] = s end
    return s
  end
  if self.sharedDefs[id] ~= nil then return self:_shared(id) end
  return nil
end

function QuestSpec:_action(node)
  if type(node) ~= "table" then return nil end
  if node["goto"] ~= nil then return self:_shared(node["goto"]) end
  if node.ref ~= nil then return resolveRef(self, node.ref) end

  if node.id ~= nil and node.text == nil and node.highlights == nil and node.rules == nil then
    local ref = self:_byId(node.id)
    if ref ~= nil then return ref end
  end
  return self:_leaf(node)
end

local NEVER = { check = function() return false end, getDisplayText = function() return "(unsupported)" end }

function QuestSpec:_fromRules(rules, baseAction)
  local default = baseAction and self:_action(baseAction) or nil
  local branches = {}
  for _, rule in ipairs(rules) do
    local hasWhen = type(rule.when) == "table" and #rule.when > 0
    local cond = hasWhen and self:_when(rule.when) or nil
    local step = self:_action(rule)
    if not hasWhen then
      default = step
    else
      if cond == nil then cond = NEVER end
      if rule.lock then cond = L.ONCEAND(cond) end
      branches[#branches + 1] = { cond = cond, step = step }
    end
  end
  local cs = ConditionalStep:new(self, default, baseAction and baseAction.text or nil)
  for _, b in ipairs(branches) do
    cs:addStep(b.cond, b.step)
  end

  if baseAction then
    for _, d in ipairs(baseAction.dialog or {}) do
      pcall(function() cs:addDialogStep(d) end)
    end
  end
  if baseAction and baseAction.id ~= nil then self.byId[baseAction.id] = cs end
  return cs
end

function QuestSpec:_shared(name)
  if type(name) ~= "string" then return nil end
  local c = self.sharedCache[name]
  if c ~= nil then return c or nil end
  self.sharedCache[name] = false
  local node = self.sharedDefs[name] or {}
  local step
  if type(node.rules) == "table" then
    step = self:_fromRules(node.rules, node)
  else
    step = self:_action(node)
  end
  self.sharedCache[name] = step or false
  if step ~= nil then self.byId[name] = step end
  return step
end

function QuestSpec:_step(s)
  if type(s.rules) == "table" and #s.rules > 0 then return self:_fromRules(s.rules, s) end
  return self:_action(s)
end

function QuestSpec:setupSteps() end

function QuestSpec:loadSteps()
  local steps = {}
  for _, s in ipairs(self.data.steps or {}) do
    if s.trackerValue ~= nil then steps[s.trackerValue] = self:_step(s) end
  end

  return steps
end

local function infoReq(t)
  return {
    getDisplayText = function() return tostring(t) end,
    check = function() return false end,
    indeterminate = function() return true end,
  }
end

local function items(list)
  local out = {}
  for _, it in ipairs(list or {}) do
    out[#out + 1] = itemReqOf(it)
  end
  return out
end

function QuestSpec:getItemRequirements() return items(self.data.itemsRequired) end
function QuestSpec:getItemRecommended() return items((self.data.recommended or {}).items) end

function QuestSpec:getSections()
  local secs = self.data.sections
  if type(secs) ~= "table" or #secs == 0 then
    local keys = {}
    for k in pairs(self.steps or {}) do
      keys[#keys + 1] = k
    end
    table.sort(keys)
    local steps = {}
    for _, k in ipairs(keys) do
      steps[#steps + 1] = self.steps[k]
    end
    if #steps == 0 then return {} end
    return { Section:new("Walkthrough", steps) }
  end
  local out = {}
  for _, sec in ipairs(secs) do
    local steps = {}
    for _, sid in ipairs(sec.steps or {}) do
      local st = self:_byId(sid)
      if st then steps[#steps + 1] = st end
    end
    out[#out + 1] = Section:new(sec.name or "", steps, items(sec.requirements), items(sec.recommended))
  end
  return out
end

function QuestSpec:getSkillRequirements()
  if self.cachedSkillReqs then return self.cachedSkillReqs end

  local rq, out = self.data.requirements or {}, {}
  for _, sk in ipairs(rq.skills or {}) do
    local st = SkillType and SkillType[tostring(sk.skill):upper()]

    if not st then log("could not find skill for " .. sk.skill) end
    out[#out + 1] = st and SkillReq:new(st, sk.level, sk.boostable or false, tostring(sk.level))
      or infoReq(sk.text or ((sk.level or "?") .. " " .. tostring(sk.skill)))

    self.cachedSkillReqs = out
  end

  return out
end

-- function QuestSpec:getGeneralRequirements()
--   if self.cachedRequirements then return self.cachedRequirements end
--
--   local rq, out = self.data.requirements or {}, {}
--   for _, q in ipairs(rq.quests or {}) do
--     out[#out + 1] = QuestReq:fromName(q.title or q.id or "")
--   end
--   for _, o in ipairs(rq.other or {}) do
--     local req = (type(o.when) == "table") and self:_when(o.when) or nil
--     if req then
--       req.text = o.text
--       out[#out + 1] = req
--     else
--       out[#out + 1] = infoReq(o.text or o)
--     end
--   end
--
--   self.cachedRequirements = out
--   return out
-- end

function QuestSpec:getCombatRequirements()
  if self.cachedCombatRequirements then return self.cachedCombatRequirements end

  local out = {}
  for _, e in ipairs(self.data.enemies or {}) do
    local t = e.name or tostring(e)
    if e.level then t = t .. " (level " .. e.level .. ")" end
    out[#out + 1] = infoReq(t)
  end

  self.cachedCombatRequirements = out
  return out
end

function QuestSpec:getRewards()
  local out, rw = {}, self.data.rewards or {}
  local qp = rw.questPoints or self.data.questPoints
  if type(qp) == "number" and qp > 0 then out[#out + 1] = Rewards.questPoints(qp) end
  for _, xp in ipairs(rw.experience or {}) do
    out[#out + 1] = Rewards.experience(xp.skill, xp.amount)
  end
  for _, it in ipairs(rw.items or {}) do
    out[#out + 1] = Rewards.item(it.name, it.quantity)
  end
  for _, o in ipairs(rw.other or {}) do
    out[#out + 1] = Rewards.unlock(o.text or o)
  end
  return out
end

return QuestSpec
