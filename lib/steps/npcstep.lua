-- NpcStep: highlight an NPC to talk to / interact with.
local Class = loadfile("lib/class")
local DetailedQuestStep = loadfile("lib/steps/detailedqueststep")

local unpack = table.unpack or unpack

local NpcStep = Class(DetailedQuestStep)

function NpcStep:init(helper, npcIds, coord, text, ...)
    local reqs, multi = {}, nil
    for i = 1, select("#", ...) do
        local a = select(i, ...)
        if type(a) == "boolean" and multi == nil then
            multi = a
        elseif a ~= nil then
            reqs[#reqs + 1] = a
        end
    end
    NpcStep.super.init(self, helper, coord, text, unpack(reqs, 1, #reqs))
    self.npcIds = type(npcIds) == "table" and npcIds or { npcIds }
    self.allowMultipleHighlights = multi or false
    self.maxRoamRange = 48
    self.mustBeFocusedOnPlayer = false
    self.npcName = nil
end

function NpcStep:setNpcName(name)
    if name and name ~= "" then self.npcName = name end
    return self
end

function NpcStep:addAlternateNpcs(...)
    for _, id in ipairs({ ... }) do self.npcIds[#self.npcIds + 1] = id end
    return self
end

function NpcStep:setAllowMultipleHighlights(v)
    self.allowMultipleHighlights = v ~= false
    return self
end

function NpcStep:setMaxRoamRange(v)
    self.maxRoamRange = v
    return self
end

function NpcStep:setMustBeFocusedOnPlayer(v)
    self.mustBeFocusedOnPlayer = v ~= false
    if self.mustBeFocusedOnPlayer then self.allowMultipleHighlights = true end
    return self
end

function NpcStep:findEntities()
    local out = {}
    local origin = self.coord
    local range = self.maxRoamRange or 48
    for _, cfgId in ipairs(self.npcIds) do
        if cfgId ~= nil then
            local ok, found = pcall(NPCList.ByConfigID, cfgId)
            if ok and found then
                for _, npc in ipairs(found) do
                    local d = origin
                        and math.max(math.abs(npc.coordGrid.x - origin.x),
                                     math.abs(npc.coordGrid.z - origin.z))
                        or 0
                    if d <= range then out[#out + 1] = { npc = npc, d = d } end
                end
            end
        end
    end
    table.sort(out, function(a, b) return a.d < b.d end)
    return out
end

function NpcStep:findEntity()
    local found = self:findEntities()
    return found[1] and found[1].npc or nil
end

function NpcStep:targetName()
    if self.npcName then return self.npcName end
    for _, cfgId in ipairs(self.npcIds) do
        if cfgId ~= nil then
            local ok, cfg = pcall(function() return config.NPC.FromID(cfgId) end)
            if ok and cfg and cfg.name and cfg.name ~= "" then return cfg.name end
        end
    end
    return nil
end

function NpcStep:findByName()
    local name = self:targetName()
    if name == nil then return {} end
    local origin = self.coord
    local range = self.maxRoamRange or 48
    local out = {}
    local ok, found = pcall(NPCList.ByName, name)
    if ok and found then
        for _, npc in ipairs(found) do
            local d = origin
                and math.max(math.abs(npc.coordGrid.x - origin.x),
                             math.abs(npc.coordGrid.z - origin.z))
                or 0
            if d <= range then out[#out + 1] = { npc = npc, d = d } end
        end
    end
    table.sort(out, function(a, b) return a.d < b.d end)
    return out
end

function NpcStep:resolveHighlight()
    local byId = self:findEntities()
    if #byId > 0 then return "id", byId end
    local byName = self:findByName()
    if #byName > 0 then return "name", byName end
    return "none", {}
end

function NpcStep:render(overlay)
    local mode, found = self:resolveHighlight()
    if mode == "none" then
        if self.coord then overlay:markTarget(self.coord) end
        return
    end

    local colour = (mode == "name") and overlay.WARN or nil
    if self.allowMultipleHighlights then

        for i, e in ipairs(found) do
            if i == 1 then overlay:markTarget(e.npc.coordGrid, colour)
            else overlay:markTile(e.npc.coordGrid, colour) end
        end
    else
        overlay:markEntity(found[1].npc, colour)
    end
end

return NpcStep
