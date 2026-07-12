-- QuestSpec: the synthesis-spec interpreter (docs/quest.schema.json). A readable flat guide —
local Class = loadfile("lib/class")
local QuestHelper = loadfile("lib/core/questhelper")
local Coords = loadfile("lib/coords")
local Rewards = loadfile("lib/core/rewards")
local Panel = loadfile("lib/core/panel")
local Ids = loadfile("lib/ids")
local ItemReq = loadfile("lib/requirements/item")
local VarReq = loadfile("lib/requirements/var")
local ZoneReq = loadfile("lib/requirements/zone")
local SkillReq = loadfile("lib/requirements/skill")
local QuestReq = loadfile("lib/requirements/questreq")
local NpcReq = loadfile("lib/requirements/npc")
local ChatReq = loadfile("lib/requirements/chat")
local WidgetReq = loadfile("lib/requirements/widget")
local L = loadfile("lib/requirements/logic")
local ItemSets = loadfile("lib/data/itemsets")
local NpcStep = loadfile("lib/steps/npcstep")
local ObjectStep = loadfile("lib/steps/objectstep")
local DetailedQuestStep = loadfile("lib/steps/detailedqueststep")
local ConditionalStep = loadfile("lib/steps/conditionalstep")

local wp = Coords.worldPoint
local unpack = table.unpack

local function coordOf(c)
    if type(c) ~= "table" then return nil end
    local x, z, l = c[1] or c.x, c[2] or c.z or c.y, c[3] or c.level or c.plane or 0
    if type(x) ~= "number" or type(z) ~= "number" then return nil end
    return wp(x, z, l)
end

local function resolveId(v, kind)
    if type(v) == "number" then return v end
    if type(v) ~= "string" then return nil end
    if kind == "loc" then local ok, r = pcall(function() return id.Loc[v] end); return ok and r or v end
    if kind == "npc" then return Ids.npc(v) end
    return Ids.obj(v)
end

local function itemReqOf(it)
    if type(it) == "string" then
        local def = ItemSets[it]
        if def ~= nil then return itemReqOf(def) end
        return ItemReq.new(it, resolveId(it, "item"), 1) -- unknown ref: treat as a plain item name
    end
    if type(it.oneOf) == "table" then
        local of = {}
        for _, o in ipairs(it.oneOf) do of[#of + 1] = itemReqOf(o) end
        return L.or_(it.name or "", unpack(of))
    end
    if type(it.allOf) == "table" then
        local af = {}
        for _, o in ipairs(it.allOf) do af[#af + 1] = itemReqOf(o) end
        return L.and_(it.name or "", unpack(af))
    end
    return ItemReq.new(it.name or "", resolveId(it.id or it.name, "item"), it.quantity)
end

local OPS = { "eq", "gte", "lte", "gt", "lt" }
local OPSYM = { eq = "==", gte = ">=", lte = "<=", gt = ">", lt = "<" }

local QuestSpec = Class(QuestHelper)

function QuestSpec:init(data)
    QuestSpec.super.init(self)
    self.data = data or {}
    self.name = self.data.title or self.data.name or "Quest"
    local tr = self.data.tracker
    if type(tr) == "table" and tr.var ~= nil then
        self.questVarName = tostring(tr.var)
        self.questCompleteValue = tr.complete
    end
    self.sharedDefs = self.data.shared or {}
    self.sharedCache = {}
    self.byId = {}
    self._building = {}
end

function QuestSpec:_when(list)
    if type(list) ~= "table" then return nil end

    if list[1] == nil and next(list) ~= nil then
        return self:_cond(list)
    end
    local parts = {}
    for _, c in ipairs(list) do local r = self:_cond(c); if r then parts[#parts + 1] = r end end
    if #parts == 0 then return nil end
    if #parts == 1 then return parts[1] end
    return L.and_(unpack(parts))
end

local function unsupportedReq()
    return { check = function() return false end,
             indeterminate = function() return true end,
             getDisplayText = function() return "(unsupported)" end }
end

function QuestSpec:_cond(c)
    if type(c) ~= "table" then return nil end
    if c.UNSUPPORTED then return unsupportedReq() end

    if type(c.all) == "table" then
        local p = {}; for _, x in ipairs(c.all) do local r = self:_cond(x); if r then p[#p + 1] = r end end
        if #p == 0 then return nil end
        return c.once and L.once_and_(unpack(p)) or L.and_(unpack(p))
    end
    if type(c.any) == "table" then
        local p = {}; for _, x in ipairs(c.any) do local r = self:_cond(x); if r then p[#p + 1] = r end end
        if #p == 0 then return nil end
        return c.once and L.once_or_(unpack(p)) or L.or_(unpack(p))
    end
    if c["not"] ~= nil then
        local r = self:_cond(c["not"])
        if not r then return nil end
        return c.once and L.once_nor_(r) or L.not_(r)
    end
    local vn = c.varbit or c.var
    if vn ~= nil then
        if c.bit ~= nil then
            return VarReq.playerBit(tostring(vn), c.bit, (c.eq == nil or c.eq ~= 0))
        end
        local op, val = "==", 1
        for _, k in ipairs(OPS) do if c[k] ~= nil then op, val = OPSYM[k], c[k] end end
        return VarReq.player(tostring(vn), val, op)
    end
    if c.has ~= nil then

        if type(c.has) == "table" then
            local ids = {}
            for _, v in ipairs(c.has) do
                local r = resolveId(v, "item")
                if r ~= nil then ids[#ids + 1] = r end
            end
            if #ids == 0 then return unsupportedReq() end
            return ItemReq.new("", ids, c.quantity or 1)
        end
        return ItemReq.new("", resolveId(c.has, "item"), c.quantity or 1)
    end
    if c.quest ~= nil then return QuestReq.new(tostring(c.quest)) end
    if c.npc ~= nil then return NpcReq.new(resolveId(c.npc, "npc")) end
    if type(c.box) == "table" then
        local b = c.box
        return ZoneReq.new(Coords.Zone.new(wp(b[1], b[2], b[5] or 0), wp(b[3], b[4], b[5] or 0)))
    end
    if type(c.near) == "table" then
        local n, r = c.near, (c.near[4] or 1)
        return ZoneReq.new(Coords.Zone.new(wp(n[1] - r, n[2] - r, n[3] or 0), wp(n[1] + r, n[2] + r, n[3] or 0)))
    end
    if c.dialog ~= nil then

        if type(c.dialog) == "table" then return self:track(ChatReq.Dialog(c.dialog)) end
        return self:track(ChatReq.Dialog(tostring(c.dialog)))
    end
    if c.widget ~= nil then

        local t = c.widget
        if type(t) ~= "table" then t = { t } end
        return WidgetReq.new(unpack(t))
    end
    if c.skill ~= nil and c.level ~= nil then
        local st = SkillType and SkillType[tostring(c.skill):upper()]
        if st then return SkillReq.new(st, c.level, false) end
    end
    if c.ref ~= nil then local m = loadfile(c.ref); return m and m(self) or nil end
    return nil
end

function QuestSpec:_leaf(node)

    if node.id ~= nil and self.byId[node.id] ~= nil then return self.byId[node.id] end
    local text = node.text or ""
    local npcIds, objId, coord, icon, markers = {}, nil, nil, nil, {}
    for _, h in ipairs(node.highlights or {}) do
        local hc = h.coords and coordOf(h.coords)
        if h.kind == "item" then icon = icon or resolveId(h.id or h.name, "item")
        else
            if h.kind == "npc" then local nid = resolveId(h.id or h.name, "npc"); if nid then npcIds[#npcIds + 1] = nid end
            elseif h.kind == "object" and objId == nil then objId = resolveId(h.id or h.name, "loc") end
            if coord == nil then coord = hc elseif hc then markers[#markers + 1] = hc end
        end
    end
    local step
    if #npcIds > 0 then step = NpcStep.new(self, npcIds, coord, text)
    elseif objId ~= nil then step = ObjectStep.new(self, objId, coord, text)
    elseif coord then step = DetailedQuestStep.new(self, coord, text)
    else step = DetailedQuestStep.new(self, text) end
    if icon then step:addIcon(icon) end
    for _, m in ipairs(markers) do pcall(function() step:addTileMarker(m) end) end
    for _, d in ipairs(node.dialog or {}) do pcall(function() step:addDialogStep(d) end) end
    for _, ln in ipairs(node.info or {}) do pcall(function() step:addText(ln) end) end
    for _, sub in ipairs(node.substeps or {}) do

        local ss = self:_action(sub); if ss then pcall(function() step:addSubSteps(ss) end) end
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
    if node.ref ~= nil then local m = loadfile(node.ref); return m and m(self) or nil end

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
            if rule.lock then cond = L.once_and_(cond) end
            branches[#branches + 1] = { cond = cond, step = step }
        end
    end
    local cs = ConditionalStep.new(self, default, baseAction and baseAction.text or nil)
    for _, b in ipairs(branches) do cs:addStep(b.cond, b.step) end

    if baseAction then
        for _, d in ipairs(baseAction.dialog or {}) do pcall(function() cs:addDialogStep(d) end) end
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
    if type(node.rules) == "table" then step = self:_fromRules(node.rules, node)
    else step = self:_action(node) end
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

local function infoReq(t) return { getDisplayText = function() return tostring(t) end,
    check = function() return false end, indeterminate = function() return true end } end

local function items(list)
    local out = {}
    for _, it in ipairs(list or {}) do out[#out + 1] = itemReqOf(it) end
    return out
end

function QuestSpec:getItemRequirements() return items(self.data.itemsRequired) end
function QuestSpec:getItemRecommended() return items((self.data.recommended or {}).items) end

function QuestSpec:getPanels()
    local secs = self.data.sections
    if type(secs) ~= "table" or #secs == 0 then
        local keys = {}
        for k in pairs(self.steps or {}) do keys[#keys + 1] = k end
        table.sort(keys)
        local steps = {}
        for _, k in ipairs(keys) do steps[#steps + 1] = self.steps[k] end
        if #steps == 0 then return {} end
        return { Panel.new("Walkthrough", steps) }
    end
    local out = {}
    for _, sec in ipairs(secs) do
        local steps = {}
        for _, sid in ipairs(sec.steps or {}) do
            local st = self:_byId(sid)
            if st then steps[#steps + 1] = st end
        end
        out[#out + 1] = Panel.new(sec.name or "", steps, items(sec.requirements), items(sec.recommended))
    end
    return out
end

function QuestSpec:getGeneralRequirements()
    local rq, out = self.data.requirements or {}, {}
    for _, sk in ipairs(rq.skills or {}) do
        local st = SkillType and SkillType[tostring(sk.skill):upper()]
        out[#out + 1] = st and SkillReq.new(st, sk.level, sk.boostable or false, sk.text) or infoReq(sk.text or ((sk.level or "?") .. " " .. tostring(sk.skill)))
    end
    for _, q in ipairs(rq.quests or {}) do out[#out + 1] = QuestReq.new(q.title or q.id or "") end
    for _, o in ipairs(rq.other or {}) do
        local req = (type(o.when) == "table") and self:_when(o.when) or nil
        if req then req.text = o.text; out[#out + 1] = req else out[#out + 1] = infoReq(o.text or o) end
    end
    return out
end

function QuestSpec:getCombatRequirements()
    local out = {}
    for _, e in ipairs(self.data.enemies or {}) do
        local t = e.name or tostring(e); if e.level then t = t .. " (level " .. e.level .. ")" end
        out[#out + 1] = infoReq(t)
    end
    return out
end

function QuestSpec:getRewards()
    local out, rw = {}, self.data.rewards or {}
    local qp = rw.questPoints or self.data.questPoints
    if type(qp) == "number" and qp > 0 then out[#out + 1] = Rewards.questPoints(qp) end
    for _, xp in ipairs(rw.experience or {}) do out[#out + 1] = Rewards.experience(xp.skill, xp.amount) end
    for _, it in ipairs(rw.items or {}) do out[#out + 1] = Rewards.item(it.name, it.quantity) end
    for _, o in ipairs(rw.other or {}) do out[#out + 1] = Rewards.unlock(o.text or o) end
    return out
end

return QuestSpec
